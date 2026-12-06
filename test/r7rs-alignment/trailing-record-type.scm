(import (scheme base) (scheme write))
(display "rec")
(define-record-type point (make-point x) point? (x point-x))
