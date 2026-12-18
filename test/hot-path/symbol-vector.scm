;; A vector holding a symbol cannot be static data: it is built at run time on each
;; evaluation, then frozen (design D3).
(define (sv) (quote #(a 1)))
(display (sv))
(display (eq? (vector-ref (sv) 0) (quote a)))
(newline)
