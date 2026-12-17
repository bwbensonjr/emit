;; list allocation, map, reverse, length -- GC pressure
(define (build n) (let loop ((i 0) (l '())) (if (= i n) l (loop (+ i 1) (cons i l)))))
(define (run k acc)
  (if (= k 0) acc
      (let* ((l (build 100000)) (m (map (lambda (x) (+ x 1)) l)) (r (reverse m)))
        (run (- k 1) (+ acc (length r) (car r))))))
(display (run 200 0)) (newline)
