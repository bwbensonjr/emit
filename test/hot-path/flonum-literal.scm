;; A flonum literal evaluated in a loop, outside any unboxed region: it must be a
;; constant object, built neither by parsing text nor by allocating (design D5).
(define (halves i acc) (if (= i 0) acc (halves (- i 1) (cons 0.5 acc))))
(define (count l n) (if (null? l) n (count (cdr l) (if (eq? (car l) (car (halves 1 (quote ())))) (+ n 1) n))))
(display (count (halves 1000 (quote ())) 0))
(newline)
