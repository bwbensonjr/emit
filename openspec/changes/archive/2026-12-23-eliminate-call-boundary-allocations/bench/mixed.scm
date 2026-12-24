(define (mixed step)
  (let loop ((i 0) (sum 0.0))
    (if (= i 1000000) sum
        (loop (+ i 1) (+ sum (if (= i 0) 0.5 step))))))
(display (mixed 1)) (newline)
