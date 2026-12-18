;; #265 / P34: a procedure returning a 31-byte string literal, called 20M times.
(define (f) "0123456789012345678901234567890")
(define (loop n acc) (if (= n 0) acc (loop (- n 1) (+ acc (string-length (f))))))
(display (loop 20000000 0)) (newline)
