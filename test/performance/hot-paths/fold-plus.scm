(define (fold f z l) (if (null? l) z (fold f (f z (car l)) (cdr l))))
(define big (let loop ((i 0) (l '())) (if (= i 1000000) l (loop (+ i 1) (cons i l)))))
(define (rep k r) (if (= k 0) r (rep (- k 1) (fold + 0 big))))
(display (rep 50 0)) (newline)
