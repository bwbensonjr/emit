;;; The call line is on standard error before an uncaught error ends the process.
(import (scheme base) (emit trace))
(define crash (trace-lambda crash (x) (car x)))
(crash 5)
