;; #290: write three bytes and end without flushing or closing.  MODE `exit`
;; returns from the last form; `error` raises an uncaught error after writing
;; #u8(7 8).  Usage: no-close PATH MODE
(import (scheme base) (scheme file) (scheme process-context))
(define path (cadr (command-line)))
(define mode (string->symbol (car (cddr (command-line)))))
(define p (open-binary-output-file path))
(case mode
  ((exit) (write-bytevector (bytevector 1 2 3) p))
  ((error) (write-bytevector (bytevector 7 8) p) (error "no-close: deliberate")))
