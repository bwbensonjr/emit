(define-library (scope malformed-values)
  (import (scheme base))
  (export x)
  (begin
    (define-values (x x) (values 1 2))))
