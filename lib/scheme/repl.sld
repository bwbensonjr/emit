;;; repl.sld -- R7RS-small (scheme repl) (change: r7rs-small-alignment, design D9).
;;;
;;; The interaction environment is the interaction scope (scheme eval) evaluates into:
;;; under `emit repl` that is the session's own top level, so a definition made through
;;; eval is visible at the prompt; under `emit run` it starts with the program's implicit
;;; default view.  It adds no imports of its own.
(define-library (scheme repl)
  (export interaction-environment)
  (import (scheme base) (scheme eval))
  (begin (define (interaction-environment) (environment))))
