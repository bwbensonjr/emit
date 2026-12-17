(define (count n) (let loop ((i 0) (acc 0)) (if (= i n) acc (loop (+ i 1) (+ acc 2)))))
(display (count 1000))
(newline)
