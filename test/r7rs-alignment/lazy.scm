;; (scheme lazy): memoization, reentrant force (R7RS 4.2.5), iterative delay-force,
;; make-promise, and promise? -- identical on emit run and emit build.
(import (scheme base) (scheme write) (scheme lazy))

(define n 0)
(define p (delay (begin (set! n (+ n 1)) n)))
(write (list (force p) (force p) n))
(newline)

;; The R7RS 4.2.5 reentrancy example.
(define count 0)
(define q
  (delay (begin (set! count (+ count 1))
                (if (> count x) count (force q)))))
(define x 5)
(write (force q))
(newline)

(define (loop k) (delay-force (if (= k 0) (delay 'done) (loop (- k 1)))))
(write (force (loop 1000000)))
(newline)

(write (list (force (make-promise 5))
             (let ((r (delay 1))) (eq? r (make-promise r)))
             (promise? (delay 1))
             (promise? 1)
             (force 7)))
(newline)

;; A stream of the naturals, the classic delay-force use.
(define (from k) (delay (cons k (from (+ k 1)))))
(define (take s k)
  (if (= k 0) '() (let ((c (force s))) (cons (car c) (take (cdr c) (- k 1))))))
(write (take (from 0) 5))
(newline)
