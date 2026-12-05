;;; eval.sld -- R7RS-small (scheme eval) (change: r7rs-small-alignment, design D9).
;;;
;;; `eval` compiles its datum with the in-process compiler core, through the same host
;;; request channel `load` uses (%load-request, src/emit.cpp's source_load_request): the
;;; datum is rendered as text, compiled as one interaction-scope form, and the entry the
;;; host returns is invoked here, in Scheme, so its value, its raises, and any escape it
;;; makes behave as an ordinary call's.  `emit run` and `emit repl` install that channel;
;;; a standalone executable has none -- `emit build` refuses a program that references
;;; eval or environment, and the runtime's null-host error is the backstop behind that.
;;;
;;; LIMITATION, documented in docs/MODULES.md: every environment shares the ONE
;;; interaction scope `load` evaluates into.  `environment` merges its import sets into
;;; that scope, so its bindings are present, but definitions and imports made through one
;;; environment are visible through every other.  Under `emit repl` the interaction scope
;;; is the session's own top level.
(define-library (scheme eval)
  (export environment eval)
  (import (scheme base))
  (begin
    (define-record-type environment-specifier (%make-environment imports) %environment?
      (imports %environment-imports))

    (define (%eval-request op text)
      (let ((r (%load-request op text "<eval>")))
        (if (eq? (car r) 'error) (error 'eval (cdr r)) r)))

    (define (%eval-render form)
      (let ((out (open-output-string))) (write form out) (get-output-string out)))

    ;; The host brackets a request sequence with a source context, as `load` does for
    ;; each file, and restores it on every exit.
    (define (%eval-scoped thunk)
      (dynamic-wind (lambda () (%eval-request 0 ""))
                    thunk
                    (lambda () (%eval-request 5 ""))))

    ;; One compiled form: run what the host hands back and answer the form's value.
    (define (%eval-result r text)
      (let ((status (car r)))
        (cond
          ((eq? status 'ok) (%load-invoke (cdr r)))
          ((eq? status 'syntax) (if #f #f))
          ((eq? status 'import)
            (for-each
              (lambda (entry) (%eval-request 3 (car entry)) (%load-invoke (cdr entry)))
              (cdr r))
            (%eval-request 2 text)
            (if #f #f))
          ;; A top-level `begin` splices: its forms arrive one at a time, and the value
          ;; of the last is the value of the whole.
          ((eq? status 'splice)
            (let drain ((last (if #f #f)))
              (let ((next (%load-request 4 "" "<eval>")))
                (cond
                  ((eq? (car next) 'done) last)
                  ((eq? (car next) 'text) (drain (%eval-text (cdr next))))
                  ((eq? (car next) 'error) (error 'eval (cdr next)))
                  (else (drain (%eval-result next "")))))))
          (else (error 'eval "unexpected compiler response" status)))))

    (define (%eval-text text) (%eval-result (%eval-request 1 text) text))

    ;; The import sets resolve exactly as an import declaration does, and eagerly, so an
    ;; unknown library is reported here rather than at the first eval.
    (define (environment . sets)
      (%eval-scoped
        (lambda ()
          (for-each (lambda (s) (%eval-text (%eval-render (list 'import s)))) sets)))
      (%make-environment sets))

    (define (eval expr env)
      (if (not (%environment? env)) (error 'eval "not an environment specifier" env))
      (%eval-scoped (lambda () (%eval-text (%eval-render expr)))))))
