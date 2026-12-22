;; #290: write MB megabytes to a binary output file in 64 KiB blocks, no
;; flushes, then close.  Usage: write-large MB PATH
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define mb (string->number (cadr (command-line))))
(define path (car (cddr (command-line))))
(define block (make-bytevector 65536 66))
(define p (open-binary-output-file path))
(let loop ((i 0))
  (when (< i (* mb 16))
    (write-bytevector block p)
    (loop (+ i 1))))
(close-port p)
(write (* mb 1048576)) (newline)
