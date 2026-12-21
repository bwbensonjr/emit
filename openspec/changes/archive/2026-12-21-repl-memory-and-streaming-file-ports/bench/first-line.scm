;; first-line.scm FILE: write the length of the file's first line (#289's reproduction).
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define p (open-input-file (cadr (command-line))))
(write (string-length (read-line p)))
(newline)
