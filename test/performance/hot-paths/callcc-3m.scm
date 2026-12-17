(define (find-first pred l)
  (call-with-current-continuation
    (lambda (k) (for-each (lambda (x) (if (pred x) (k x))) l) #f)))
(define lst (let loop ((i 0) (l '())) (if (= i 100) l (loop (+ i 1) (cons i l)))))
(define (rep k r) (if (= k 0) r (rep (- k 1) (+ r (find-first (lambda (x) (= x 50)) lst)))))
(display (rep 3000000 0)) (newline)
