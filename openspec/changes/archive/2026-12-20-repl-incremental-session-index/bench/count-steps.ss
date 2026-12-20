;;; count-steps.ss -- attribute REPL per-form work to its steps, under Chez (issue #270,
;;; change repl-incremental-session-index, task 1.2 / 4.4).
;;;
;;; Run from the repository root:
;;;   chez --script openspec/changes/archive/2026-12-20-repl-incremental-session-index/bench/count-steps.ss N [M [K]]
;;;
;;; Builds a real session (baked libraries registered, (scheme base) imported), compiles a
;;; group of N definitions as one form, then K macros that each call g0, then M late
;;; definitions each followed by #t, one form at a time.  During the late forms only, every step named in design.md's Context table is
;;; wrapped: each step's EXCLUSIVE time, calls, and the list elements and table operations
;;; done while it was the innermost step.  Output is a table on stdout.
(import (chezscheme))

;; --- counted list primitives, defined BEFORE the core is included so its references
;; resolve to these.  Each charges the innermost running step.
(define *counting* #f)
(define *step-stack* '()) ; ((name start-ns child-ns) ...)
(define *stats* (make-eq-hashtable)) ; name -> #(calls excl-ns elements table-ops)
(define (stat name)
  (or (hashtable-ref *stats* name #f)
      (let ([v (vector 0 0 0 0)]) (hashtable-set! *stats* name v) v)))
(define (charge! slot n)
  (when (and *counting* (pair? *step-stack*))
    (let ([v (stat (car (car *step-stack*)))])
      (vector-set! v slot (+ (vector-ref v slot) n)))))
(define (now-ns)
  (let ([t (current-time 'time-monotonic)])
    (+ (* (time-second t) 1000000000) (time-nanosecond t))))

(define %filter filter)
(define %memq memq)
(define %assq assq)
(define %append append)
(define (filter p l) (charge! 2 (length l)) (%filter p l))
(define (memq x l)
  (let ([r (%memq x l)])
    (charge! 2 (if r (- (length l) (length r) -1) (length l)))
    r))
(define (assq x l)
  (let loop ([l l] [k 0])
    (cond
      [(null? l) (charge! 2 k) #f]
      [(eq? x (caar l)) (charge! 2 (+ k 1)) (car l)]
      [else (loop (cdr l) (+ k 1))])))
(define (append . ls)
  (when (pair? ls) (charge! 2 (apply + (map length (reverse (cdr (reverse ls)))))))
  (apply %append ls))

(include "src/chez-host.ss")
(define %ht-set! hash-table-set!)
(define %ht-ref hash-table-ref/default)
(set! hash-table-set! (lambda (t k v) (charge! 3 1) (%ht-set! t k v)))
(set! hash-table-ref/default (lambda (t k d) (charge! 3 1) (%ht-ref t k d)))
(include "src/match.scm") (include "src/util.scm") (include "src/parse.ss")
(include "src/passes/expand.ss") (include "src/passes/recognize-let.ss")
(include "src/passes/convert-assignments.ss") (include "src/passes/simplify.ss")
(include "src/passes/convert-closures.ss") (include "src/passes/lower.ss")
(include "src/emit.ss") (include "src/prelude-surface.scm") (include "src/core.ss")

;; Stand-ins for what repl-core.ss reaches outside the flat core, as
;; test/artifact-cache-core-tests.ss supplies them.
(define (read-all-from-string s)
  (let ([p (open-input-string s)])
    (let loop ([acc '()])
      (let ([d (read p)]) (if (eof-object? d) (reverse acc) (loop (cons d acc)))))))
(define (read-all-from-source s file) (read-all-from-string s))
(define (rd-skip-ws s i) i)
(define (rd-token-end s i) i)
(define (error-object? e) (condition? e))
(define (error-object-message e) (if (message-condition? e) (condition-message e) "error"))
(define (error-object-irritants e) (if (irritants-condition? e) (condition-irritants e) '()))
(define *baked-library-source* "")
(define *includes-read* '())
(define (reset-includes-read!) (set! *includes-read* '()))
(define (includes-read) (reverse *includes-read*))
(define (set-includes-read! ps) (set! *includes-read* (reverse ps)))
(define *source-home* "")
(define (set-source-home! p) (set! *source-home* p))
(define (source-home) *source-home*)
(define saved-session-state #f)
(define (repl-state-set! state) (set! saved-session-state state))
(define (repl-state-ref) saved-session-state)
(include "src/repl-core.ss")
(set! make-dumper (lambda (name) no-dump))

;; --- step wrappers: exclusive time per step, nested steps pause their parent's clock.
(define-syntax wrap-step!
  (syntax-rules ()
    ;; A step absent from the tree under measurement (one an edit removed) is skipped.
    [(_ name)
      (when (top-level-bound? 'name)
      (let ([orig (top-level-value 'name)])
        (set-top-level-value! 'name
          (lambda args
            (if (not *counting*)
                (apply orig args)
                (let ([frame (list 'name (now-ns) 0)])
                  (set! *step-stack* (cons frame *step-stack*))
                  (call-with-values
                    (lambda () (apply orig args))
                    (lambda results
                      (let* ([elapsed (- (now-ns) (cadr frame))]
                             [v (stat 'name)])
                        (vector-set! v 0 (+ (vector-ref v 0) 1))
                        (vector-set! v 1 (+ (vector-ref v 1) (- elapsed (caddr frame))))
                        (set! *step-stack* (cdr *step-stack*))
                        (when (pair? *step-stack*)
                          (set-car! (cddr (car *step-stack*))
                                    (+ (caddr (car *step-stack*)) elapsed))))
                      (apply values results)))))))))]))

(define (read-source-text path)
  (call-with-input-file path
    (lambda (port)
      (let loop ([chars '()])
        (let ([c (read-char port)])
          (if (eof-object? c) (list->string (reverse chars)) (loop (cons c chars))))))))
(set! *baked-library-source*
  (apply string-append
    (map (lambda (entry) (read-source-text (cadddr entry))) (baked-library-entries))))

(define args (command-line-arguments))
(define n (if (pair? args) (string->number (car args)) 1000))
(define m (if (and (pair? args) (pair? (cdr args))) (string->number (cadr args)) 200))
(define k (if (and (pair? args) (pair? (cdr args)) (pair? (cddr args)))
              (string->number (caddr args))
              0))

(init-session *baked-library-source*)
(unless (eq? (car (run-register-baked-set)) 'ok) (error 'count-steps "baked registration failed"))
(unless (eq? (car (repl-autoimport "")) 'ok) (error 'count-steps "(scheme base) import failed"))
(define (must-compile form)
  (let ([r (compile-one-form form)])
    (unless (memq (car r) '(ok syntax)) (error 'count-steps "form failed" form r))
    r))
(when (> n 0)
  (must-compile
    (cons 'begin
          (let loop ([i 0] [acc '()])
            (if (= i n)
                (reverse acc)
                (loop (+ i 1)
                      (cons (list 'define
                                  (list (string->symbol (format "g~a" i)) 'x)
                                  (list '+ 'x i))
                            acc)))))))

(do ([i 0 (+ i 1)]) ((= i k))
  (must-compile
    (list 'define-syntax (string->symbol (format "m~a" i))
          '(syntax-rules () ((_ x) (g0 x))))))

(wrap-step! compile-one-form)
(wrap-step! repl-source-splicing-form)
(wrap-step! repl-compile-source-form)
(wrap-step! repl-session-bindings)
(wrap-step! frontend-expand-forms)
(wrap-step! repl-note-defines!)
(wrap-step! repl-merge-source-aliases!)
(wrap-step! repl-eq-set)
(wrap-step! repl-env-first-table)
(wrap-step! repl-env-first)
(wrap-step! repl-env-lookup)
(wrap-step! list-index-table)
(wrap-step! list-index-cons-new)
(wrap-step! repl-scope-sync!)
(wrap-step! repl-scope-rebuild!)
(wrap-step! repl-scope-add-alias!)
(wrap-step! repl-base-adjust!)
(wrap-step! repl-alias-rows)
(wrap-step! repl-expansion-scope)
(wrap-step! syntax-env-index)
(wrap-step! list-index-front)
(wrap-step! prune-shadowed-macros)
(wrap-step! union)
(wrap-step! diff)
(wrap-step! import-tables->bindings)
(wrap-step! compiler-builtin-bindings)
(wrap-step! repl-finalize-transformer-globals!)
(wrap-step! repl-lcode)
(wrap-step! emit-repl-module)
;; Inside frontend-expand-forms: its top-level helpers, so its own exclusive time is the
;; internal `reserve-data!` walk and the rest of expansion (design D5).
(wrap-step! source-syntax)
(wrap-step! syntax-lookup-index!)
(wrap-step! syntax-lookup)
(wrap-step! serialize-transformer-context)
(wrap-step! contextualize-macro-entry)

(set! *counting* #t)
(define t0 (now-ns))
(do ([i 0 (+ i 1)]) ((= i m))
  (must-compile (list 'define (list (string->symbol (format "f~a" i)) 'x) (list '+ 'x i)))
  (must-compile #t))
(define total (- (now-ns) t0))
(set! *counting* #f)

(define forms (* 2 m))
(printf "count-steps: N=~a prior definitions, K=~a macros, ~a late forms, ~,2f ms per late form\n"
        n k forms (/ total forms 1e6))
(printf "| step | calls/form | excl ms/form | list elements/form | table ops/form |\n")
(printf "|---|---:|---:|---:|---:|\n")
(for-each
  (lambda (row)
    (let ([v (cdr row)])
      (printf "| `~a` | ~,1f | ~,3f | ~,0f | ~,0f |\n"
              (car row)
              (/ (vector-ref v 0) forms)
              (/ (vector-ref v 1) forms 1e6)
              (/ (vector-ref v 2) forms)
              (/ (vector-ref v 3) forms))))
  (sort (lambda (a b) (> (vector-ref (cdr a) 1) (vector-ref (cdr b) 1)))
        (let-values ([(ks vs) (hashtable-entries *stats*)])
          (map cons (vector->list ks) (vector->list vs)))))
