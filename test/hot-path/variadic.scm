;; A variadic entry allocates only its rest list (design D7): its positional arguments
;; are staged on the stack, and a variadic self tail call still runs in bounded stack.
(define (f . xs) xs)
;; A two-parameter procedure pins the unit's register arity K at 2, so a two-argument
;; call passes no overflow vector (that allocation is P27, outside this check).
(define (second a b) (if (= a 0) b (second (- a 1) b)))
(define (spin n . acc) (if (= n 0) (car acc) (spin (- n 1) (+ (car acc) 1))))
(display (f 1 2))
(display (second 0 (spin 10000000 0)))
(newline)
