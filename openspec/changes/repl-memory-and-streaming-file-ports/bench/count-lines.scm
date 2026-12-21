;; count-lines.scm FILE: count the file's lines with read-line until the eof object.
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define p (open-input-file (cadr (command-line))))
(let loop ((n 0))
  (if (eof-object? (read-line p))
      (begin (write n) (newline))
      (loop (+ n 1))))
