;; A variadic primitive used as a value and called with two arguments (change
;; remove-hot-path-overheads, design D6): each result and error matches the direct call,
;; and zero, one, and three arguments keep their behaviour.  Printed #t means it matched.
(define (call2 f a b) (f a b))
(define (show x) (write x) (newline))
;; each listed procedure as a value, two arguments, against the direct call
(define (same? name v d) (if (equal? v d) #t (begin (display "MISMATCH ") (display name) (newline) #f)))
(show (list
  (same? '+ (call2 + 1 2) (+ 1 2)) (same? '+f (call2 + 1.5 2) (+ 1.5 2))
  (same? '+z (call2 + -0.0 -0.0) (+ -0.0 -0.0))
  (same? '- (call2 - 7 2) (- 7 2)) (same? '-f (call2 - 7.5 2.25) (- 7.5 2.25))
  (same? '* (call2 * 6 7) (* 6 7)) (same? '*f (call2 * 1.5 4) (* 1.5 4))
  (same? '/ (call2 / 1 4.0) (/ 1 4.0)) (same? '/i (call2 / 8 2) (/ 8 2))
  (same? '= (call2 = 1 1.0) (= 1 1.0)) (same? '< (call2 < 1 2) (< 1 2))
  (same? '> (call2 > 1 2) (> 1 2)) (same? '>t (call2 > 2 1) (> 2 1))
  (same? '<= (call2 <= +nan.0 1.0) (<= +nan.0 1.0)) (same? '<=e (call2 <= 2 2) (<= 2 2))
  (same? '>= (call2 >= 1.0 +nan.0) (>= 1.0 +nan.0)) (same? '>=e (call2 >= 3 2) (>= 3 2))
  (same? 'string=? (call2 string=? "ab" "ab") (string=? "ab" "ab"))
  (same? 'string=?n (call2 string=? "ab" "ac") (string=? "ab" "ac"))
  (same? 'string-append (call2 string-append "ab" "cd") (string-append "ab" "cd"))))
;; errors match the direct call
(define (msg thunk) (guard (e (#t (if (error-object? e) (cons (error-object-message e) (error-object-irritants e)) e))) (thunk) "no error"))
(define f +)
(show (equal? (msg (lambda () (f 1 'a))) (msg (lambda () (+ 1 'a)))))
(show (msg (lambda () (f 1 'a))))
;; other argument counts keep their behaviour
(define s "xy")
(show (list (f) (f 5) (f 1 2 3) (- 4) (string-append s) (eq? (string-append s) s)))
;; fold with + as a value
(define (fold g z l) (if (null? l) z (fold g (g z (car l)) (cdr l))))
(show (fold + 0 '(1 2 3 4 5)))
(show (fold string-append "" '("a" "b" "c")))
