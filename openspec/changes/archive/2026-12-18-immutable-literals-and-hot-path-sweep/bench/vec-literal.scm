;; #253 / P14: a procedure returning the vector literal '#(1 2 3), called 20M times.
(define (f) '#(1 2 3))
(define (loop n acc) (if (= n 0) acc (loop (- n 1) (+ acc (vector-ref (f) 1)))))
(display (loop 20000000 0)) (newline)
