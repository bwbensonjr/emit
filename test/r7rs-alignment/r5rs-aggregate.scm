;; (scheme r5rs) beside (scheme base): shared names are the same binding, and a program
;; that references no eval-family binding builds.
(import (scheme r5rs) (scheme base))
(define p (delay (exact->inexact (/ 1 4))))
(display (force p))
(newline)
(display (caddr '(1 2 3)))
(newline)
(call-with-output-file "alignment-r5rs.txt" (lambda (port) (write 'ok port)))
(display (call-with-input-file "alignment-r5rs.txt" read))
(newline)
(display (inexact->exact 2.0))
(newline)
