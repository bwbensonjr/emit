;; Control for str-literal.scm: the same loop returning one shared string.
(define s (make-string 31 #\a))
(define (f) s)
(define (loop n acc) (if (= n 0) acc (loop (- n 1) (+ acc (string-length (f))))))
(display (loop 20000000 0)) (newline)
