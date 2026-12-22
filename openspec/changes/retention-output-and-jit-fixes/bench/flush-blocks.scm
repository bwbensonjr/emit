;; #290: write K blocks of 4,096 bytes to a binary output file, flushing after
;; each.  Usage: flush-blocks K PATH
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define k (string->number (cadr (command-line))))
(define path (car (cddr (command-line))))
(define block (make-bytevector 4096 65))
(define p (open-binary-output-file path))
(let loop ((i 0))
  (when (< i k)
    (write-bytevector block p)
    (flush-output-port p)
    (loop (+ i 1))))
(close-port p)
(write (* k 4096)) (newline)
