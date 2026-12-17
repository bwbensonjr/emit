;; apply1 is recursive so the simplifier cannot inline it away: the lambda passed to
;; it must stay a real closure value, and capturing nothing, a constant global.
(define (apply1 f x n) (if (= n 0) (f x) (apply1 f x (- n 1))))
(define (run i acc) (if (= i 0) acc (run (- i 1) (apply1 (lambda (x) (+ x 1)) acc 1))))
(display (run 1000 0))
(newline)
