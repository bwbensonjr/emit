(define-library (t g)
  (import (scheme base))
  (export g set-g!)
  (begin
    (define g #f)
    (define (set-g! v) (set! g v))))
