;;; repl-ir-dump.ss -- compile REPL transcripts form by form and write each form's result
;;; (change repl-incremental-session-index, design D8, task 1.4).
;;;
;;; Run with the compiler tree under test as the current directory:
;;;   chez --script .../bench/repl-ir-dump.ss OUT_DIR TRANSCRIPT...
;;;
;;; Each transcript gets a fresh session: the baked set registered, (scheme base) imported,
;;; as `emit repl` starts.  Every top-level datum is then compiled with `compile-one-form`,
;;; the entry mode 3 reaches after reading.  An import is committed with `repl-autoimport`,
;;; as the host's mode 6 does, and a spliced form's queue is drained as mode 22 does.  For
;;; each form, OUT_DIR/NAME.ir receives its status and payload: the IR module text for `ok`.
(import (chezscheme))
(include "src/chez-host.ss")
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

(define (read-forms path)
  (call-with-input-file path
    (lambda (p)
      (let loop ([acc '()])
        (let ([d (read p)]) (if (eof-object? d) (reverse acc) (loop (cons d acc))))))))

(define (payload-text r)
  (let ([p (cdr r)])
    (cond
      [(string? p) p]
      [(and (pair? p) (string? (car p))) (string-append (car p) "\n;; entry " (cdr p))]
      [else (format "~s" p)])))

(define (dump-transcript out-dir path)
  (let* ([name (path-root (path-last path))]
         [out (open-output-file (format "~a/~a.ir" out-dir name) 'replace)]
         [i 0])
    (define (emit! label r)
      (set! i (+ i 1))
      (fprintf out "=== ~a ~a ~a\n~a\n" i label (car r) (payload-text r)))
    (init-session *baked-library-source*)
    (unless (eq? (car (run-register-baked-set)) 'ok)
      (error 'repl-ir-dump "baked registration failed"))
    (unless (eq? (car (repl-autoimport "")) 'ok)
      (error 'repl-ir-dump "(scheme base) import failed"))
    (for-each
      (lambda (form)
        (let ([r (compile-one-form form)])
          (emit! "form" r)
          (case (car r)
            [(import) (emit! "commit" (repl-autoimport (format "~s" form)))]
            [(splice)
              (let drain ()
                (let ([q (repl-next-pending)])
                  (unless (eq? (car q) 'done)
                    (emit! "pending" q)
                    (drain))))]
            [else #f])))
      (read-forms path))
    (close-output-port out)
    (printf "repl-ir-dump: ~a -> ~a forms\n" path i)))

(let ([args (command-line-arguments)])
  (for-each (lambda (t) (dump-transcript (car args) t)) (cdr args)))
