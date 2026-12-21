;; first-bytes.scm FILE: write the length of the file's first 100-byte block.
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define p (open-binary-input-file (cadr (command-line))))
(write (bytevector-length (read-bytevector 100 p)))
(newline)
