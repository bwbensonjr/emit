(define-library (trace-test m)
  (import (scheme base) (emit trace))
  (export count-down sq run-inner)
  (begin
    (define (count-down n) (if (= n 0) 'done (count-down (- n 1))))
    (define (inner n) (if (= n 0) 0 (+ 1 (inner (- n 1)))))
    (define (run-inner) (inner 1))
    (trace count-down inner)
    (trace-define (sq n) (* n n))))
