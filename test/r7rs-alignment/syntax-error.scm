(import (scheme base))
(define-syntax must-be-pair
  (syntax-rules ()
    ((_ (a . b)) 'ok)
    ((_ x) (syntax-error "must-be-pair: not a pair" x))))
(must-be-pair (1 2))
(must-be-pair 7)
