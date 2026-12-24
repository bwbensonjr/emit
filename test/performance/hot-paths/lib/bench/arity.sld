(define-library (bench arity)
  (export step8 step9)
  (import (scheme base))
  (begin
    (define (step8 a b c d e f g i)
      (if (< a i) (+ a b c d e f g) (- a i)))
    (define (step9 a b c d e f g i j)
      (if (< a j) (+ a b c d e f g) (- a i)))))
