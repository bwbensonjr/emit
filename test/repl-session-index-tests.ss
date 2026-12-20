;;; repl-session-index-tests.ss -- the REPL session index answers as the session lists would
;;; (issue #270; change: repl-incremental-session-index, design D8).
;;;
;;; Run from the repo root:  chez --libdirs src --script test/repl-session-index-tests.ss
;;;
;;; The session keeps its state in lists, and the index caches what those lists answer:
;;; first entries of the environment, membership sets, the session's binding rows, and the
;;; symbols the expander reserves.  A cache that drifts from its list miscompiles quietly, so
;;; after every form of a transcript this test derives each answer from the lists, the way
;;; the compiler derived it before the index existed, and requires the index to agree.  On a
;;; tree without the index (no `repl-session-index-views`), the reference is compared with
;;; itself, so the test also runs before the change.
;;;
;;; Chez-hosted for the same reason as test/artifact-cache-core-tests.ss: repl-core.ss reaches
;;; the shipped binary only through `make regen`, so this is how an edit is checked before it.
(import (chezscheme))
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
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

(define (read-source-text path)
  (call-with-input-file path
    (lambda (port)
      (let loop ([chars '()])
        (let ([c (read-char port)])
          (if (eof-object? c) (list->string (reverse chars)) (loop (cons c chars))))))))
(set! *baked-library-source*
  (apply string-append
    (map (lambda (entry) (read-source-text (cadddr entry))) (baked-library-entries))))

(define pass 0)
(define fail 0)
(define (check name got want)
  (if (equal? got want)
      (set! pass (+ pass 1))
      (begin
        (set! fail (+ fail 1))
        (printf "  [FAIL] ~a\n         got:  ~s\n         want: ~s\n" name got want))))

;; --- the reference: each answer derived from the lists, as before the index -------------

;; Each key's first entry, as `assq` finds it.
(define (first-entries alist)
  (let ([seen (make-eq-hashtable)])
    (let loop ([l alist] [acc '()])
      (cond
        [(null? l) acc]
        [(hashtable-ref seen (caar l) #f) (loop (cdr l) acc)]
        [else (hashtable-set! seen (caar l) #t) (loop (cdr l) (cons (car l) acc))]))))

;; The session's binding rows as `repl-session-bindings` derived them before the index: the
;; alias list held one entry per source name (a merge removed the older one), so it is
;; reduced to first entries here, which is what that removal left.
(define (reference-bindings)
  (let ([aliases (reverse (first-entries *repl-source-aliases*))]
        [env0 (vector-ref *repl-env* 0)])
    (append
      (map (lambda (alias)
             (let ([m (assq (cdr alias) *repl-own-macros*)])
               (list (car alias) 'macro (transformer-origin m) m)))
           (filter (lambda (alias)
                     (and (memq (cdr alias) *repl-source-names*)
                          (assq (cdr alias) *repl-own-macros*)))
                   aliases))
      (map (lambda (alias)
             (let* ([p (assq (cdr alias) env0)] [sym (and p (cdr p))])
               (list (car alias) 'runtime (list 'session sym) sym)))
           (filter (lambda (alias)
                     (and (memq (cdr alias) *repl-source-names*)
                          (memq (cdr alias) *repl-own-names*)))
                   aliases))
      (import-tables->bindings *repl-import-views*)
      (if *repl-implicit-base?* '() (compiler-builtin-bindings))
      (list (list '%form-location 'primitive (list 'builtin 'primitive '%form-location)
                  '%form-location)))))

;; Every symbol `reserve-data!` collects from DATA: symbols inside pairs and vectors.
(define (symbols-of data acc)
  (let ([seen (make-eq-hashtable)])
    (let walk ([x data])
      (cond
        [(symbol? x) (hashtable-set! acc x #t)]
        [(or (pair? x) (vector? x))
          (unless (hashtable-ref seen x #f)
            (hashtable-set! seen x #t)
            (if (pair? x)
                (begin (walk (car x)) (walk (cdr x)))
                (vector-for-each walk x)))]
        [else #f]))))

(define (reference-views)
  (let ([reserved (make-eq-hashtable)] [bindings (reference-bindings)])
    (symbols-of bindings reserved)
    (symbols-of *repl-known* reserved)
    (symbols-of *repl-macro-env* reserved)
    (list (cons 'env-first (first-entries (vector-ref *repl-env* 0)))
          (cons 'own *repl-own-names*)
          (cons 'owned *repl-owned-globals*)
          (cons 'source *repl-source-names*)
          (cons 'known *repl-known*)
          (cons 'slots (map cdr (vector-ref *repl-env* 0)))
          (cons 'bindings bindings)
          (cons 'reserved (vector->list (hashtable-keys reserved))))))

;; --- comparison ---------------------------------------------------------------------------

;; What the compiler will answer from: each index's table, asked for exactly as the compiler
;; asks, so an index that would rebuild itself here would also have rebuilt at the next form.
;; A view the tree does not maintain yet is its reference derivation.
(define index? (top-level-bound? 'repl-scope-sync!))
(define (bound-or name default) (if (top-level-bound? name) (top-level-value name) default))
(define (table-keys t) (vector->list (hashtable-keys t)))
(define (actual-views)
  (let ([ref (reference-views)])
    (if (not index?)
        ref
        (list (cons 'env-first (vector->list (hashtable-values (repl-env-first *repl-env*))))
              (cons 'own (table-keys (repl-own-set)))
              (cons 'owned (table-keys (repl-owned-set)))
              (cons 'source (table-keys (repl-source-set)))
              (cons 'known (table-keys (repl-known-set)))
              (cons 'slots (table-keys (list-index-table (vector-ref *repl-index* 5)
                                                         (vector-ref *repl-env* 0))))
              ;; The maintained bindings, and the symbols the reserved base counts above zero.
              (cons 'bindings (repl-session-bindings))
              (cons 'reserved
                    (let ([base (vector-ref (repl-scope-sync!) 7)])
                      (filter (lambda (x) (> (hashtable-ref base x 0) 0)) (table-keys base))))))))
(define (rebuild-count) (bound-or '*list-index-rebuilds* 0))

(define (same-set? a b)
  (let ([ta (make-eq-hashtable)] [tb (make-eq-hashtable)])
    (for-each (lambda (x) (hashtable-set! ta x #t)) a)
    (for-each (lambda (x) (hashtable-set! tb x #t)) b)
    (and (= (hashtable-size ta) (hashtable-size tb))
         (for-all (lambda (x) (hashtable-ref tb x #f)) a))))

;; First row per key, as an order-free comparison: each key maps to the same row.
(define (same-first-rows? a b)
  (let ([fa (first-entries a)] [fb (first-entries b)])
    (and (= (length fa) (length fb))
         (for-all (lambda (row) (equal? (assq (car row) fb) row)) fa))))

(define (compare-views! label)
  (let ([ref (reference-views)] [act (actual-views)])
    (define (view name views) (cdr (assq name views)))
    (check (format "~a: environment first entries" label)
           (same-first-rows? (view 'env-first act) (view 'env-first ref)) #t)
    (for-each
      (lambda (name)
        (check (format "~a: ~a set" label name) (same-set? (view name act) (view name ref)) #t))
      '(own owned source known slots reserved))
    (check (format "~a: binding rows, first per key" label)
           (same-first-rows? (view 'bindings act) (view 'bindings ref)) #t)))

;; --- the transcript -----------------------------------------------------------------------
;; (FORM EXPECTED-STATUS REBUILD)  REBUILD says whether the form may rebuild an index rather
;; than extend it: #f never, #t allowed, `must` required.  The design allows one where the
;; form changes the macro environment or the imports, and where a failed form restored lists
;; an index had already been extended past.
;;
;; A failure the expander reports comes before any index sees the form, so it rebuilds
;; nothing.  `(fail-late FORM)` compiles FORM with emission made to raise: the failure
;; comes after the form's definitions were noted and the environment extended, which is the
;; case where the restored lists are tails of what the indexes cover.
(define transcript
  '(((define x 1) ok #f)
    ((define (f n) (+ n x)) ok #f)
    ((f 1) ok #f)
    ((define (call-f) (f 10)) ok #f)
    ((define (f n) (* n 100)) ok #f)
    ((list (f 2) (call-f)) ok #f)
    ((define x 2) ok #f)
    ((define-syntax swap!
       (syntax-rules () ((_ a b) (let ((tmp a)) (set! a b) (set! b tmp))))) syntax #t)
    ((define p 1) ok #f)
    ((define q 2) ok #f)
    ((swap! p q) ok #f)
    ((define-syntax twice (syntax-rules () ((_ e) (begin e e)))) syntax #t)
    ((define twice 7) ok #t)
    (twice ok #f)
    ((define shadowed 5) ok #f)
    ((define-syntax shadowed (syntax-rules () ((_) 'macro))) syntax #t)
    ((shadowed) ok #f)
    ;; A macro holding a symbol nothing else does, then a definition of its name.  The name
    ;; is known, so the definition takes a new target and shadows the macro through its
    ;; alias; the macro stays in the macro environment, and its symbols stay reserved.
    ((define-syntax only-here (syntax-rules () ((_) 'symbol-only-in-this-template))) syntax #t)
    ((only-here) ok #f)
    ((define only-here 1) ok #t)
    ((define-syntax def-pair
       (syntax-rules ()
         ((_ a b) (begin (define tmp 40) (define a tmp) (define b (+ tmp 2)))))) syntax #t)
    ((def-pair a1 b1) ok #f)
    ((def-pair a2 b2) ok #f)
    ((list a1 b1 a2 b2) ok #f)
    ((define-syntax uses-f (syntax-rules () ((_ v) (f v)))) syntax #t)
    ((uses-f 3) ok #f)
    ((define-record-type point (make-point px py) point? (px point-px) (py point-py set-point-py!))
     ok #f)
    ((define pt (make-point 3 4)) ok #f)
    ((list (point-px pt) (point-py pt)) ok #f)
    ((begin (define early (late 1)) (define (late v) (+ v 1))) ok #f)
    (early ok #f)
    ((begin (define (h) 1) (undefined-thing)) error #f)
    ((h) error #f)
    ((define (k) (also-undefined)) error #f)
    ((fail-late (define (late-only) 1)) error must)
    ((late-only) error #f)
    ((fail-late (begin (define x 99) (define (late-group) x))) error must)
    ((late-group) error #f)
    (x ok #f)
    ((define g10 'old) ok #t)
    ((define (call-g10) g10) ok #f)
    ((define g10 'new) ok #f)
    ((list g10 (call-g10)) ok #f)
    ;; A second redefinition of a name reuses its first one's target key, `%binding.0.g10`,
    ;; so the first-entry index has to let the newer entry replace the older one.
    ((define g10 'newest) ok #f)
    ((define (call-g10-again) g10) ok #f)
    ((define (f n) (* n 1000)) ok #f)
    ((define (f n) (* n 10000)) ok #f)
    ;; Across forms a key is never entered twice: the reserved set moves a later
    ;; redefinition to `%binding.1.g10`.  Within one form it can be, when a group defines a
    ;; name twice; both entries arrive in one front, and the newer must win.
    ((begin (define dup 1) (define dup 2)) ok #f)
    ((begin (define (dup2) 1) (define x2 (dup2)) (define (dup2) 2)) ok #f)
    ((list dup x2 (dup2)) ok #f)
    ;; Assigning an existing global introduces no slot (issue #5).
    ((define assigned 0) ok #f)
    ((set! assigned 7) ok #f)
    ((begin (set! assigned (+ assigned 1)) assigned) ok #f)
    ((import (only (scheme base) car cdr cons list + define)) import #t)
    ((car (list 1 2)) ok #t)
    ((f 1) ok #f)))

(printf "REPL session index tests (~a)\n"
        (if index? "index present" "no index: reference compared with itself"))
(init-session *baked-library-source*)
(unless (eq? (car (run-register-baked-set)) 'ok) (error 'repl-session-index-tests "baked set"))
(unless (eq? (car (repl-autoimport "")) 'ok) (error 'repl-session-index-tests "base import"))
(compare-views! "startup")

(let loop ([entries transcript] [i 1])
  (unless (null? entries)
    (let* ([entry (car entries)]
           [form (car entry)]
           [before (rebuild-count)]
           [x-before (repl-env-lookup *repl-env* 'x)]
           [late? (and (pair? form) (eq? (car form) 'fail-late))]
           [r (if late?
                  (let ([emit emit-repl-module])
                    (set! emit-repl-module
                      (lambda args (error 'emit-repl-module "injected late failure")))
                    (let ([r (compile-one-form (cadr form))])
                      (set! emit-repl-module emit)
                      r))
                  (compile-one-form form))]
           [label (format "form ~a ~s" i form)])
      (when (eq? (car r) 'import) (repl-autoimport (format "~s" form)))
      (check (format "~a: status" label) (car r) (cadr entry))
      ;; The state crosses a host call between forms: save it and restore it, as
      ;; repl-dispatch does, so a slot missing from either side shows up here.
      (repl-save-state!)
      (repl-restore-state!)
      (compare-views! label)
      (case (caddr entry)
        [(#f) (check (format "~a: no index rebuild" label) (- (rebuild-count) before) 0)]
        [(must) (check (format "~a: an index rebuilt" label) (> (rebuild-count) before) #t)]
        [else #f])
      (when late?
        (check (format "~a: x keeps its generation" label)
               (repl-env-lookup *repl-env* 'x) x-before))
      (loop (cdr entries) (+ i 1)))))

;; A failed form leaves the session as if it had never been entered.
(check "failed group defined nothing" (assq 'h (vector-ref *repl-env* 0)) #f)

(printf "~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
