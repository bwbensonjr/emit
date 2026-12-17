;; A long live list of pairs, boxes (assigned variables), closures, and flonums, checked
;; element by element after each of many allocation rounds.  Run with a small initial heap
;; so the rounds force many collections.  Every element must survive intact: an object the
;; inline allocator held in reserve or handed out must never be reclaimed or reused
;; (change remove-hot-path-overheads, design D3; spec runtime-allocation).
(define (make-element i)
  (let ((n i))
    (set! n (+ n 0))
    (list i (exact->inexact i) (lambda () n) (cons i i))))
(define (build k)
  (let loop ((i 0) (l '()))
    (if (= i k) (reverse l) (loop (+ i 1) (cons (make-element i) l)))))
(define live (build 20000))
(define (intact? e i)
  (and (= (car e) i)
       (= (cadr e) (exact->inexact i))
       (= ((car (cddr e))) i)
       (equal? (cadr (cddr e)) (cons i i))))
(define (check l)
  (let loop ((l l) (i 0) (bad 0))
    (if (null? l) bad (loop (cdr l) (+ i 1) (if (intact? (car l) i) bad (+ bad 1))))))
(define (churn k)
  (let loop ((i 0) (acc 0.0))
    (if (= i k) acc
        (loop (+ i 1) (+ acc (* 0.5 (exact->inexact (length (map (lambda (x) (cons x x)) '(1 2 3 4))))))))))
(define (rounds r bad)
  (if (= r 0) bad
      (begin (churn 20000) (rounds (- r 1) (+ bad (check live))))))
(display (rounds 60 0)) (newline)
(display (check live)) (newline)
