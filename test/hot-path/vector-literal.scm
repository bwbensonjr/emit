;; A vector of constants, with its flonum, string, bytevector, and inner vector, is static
;; data, and a cyclic vector literal refers to itself (design D3).
(define (v) (quote #(1 2.5 "x" #u8(7) #(3))))
(define (cyc) (quote #0=#(1 #0#)))
(display (eq? (v) (v)))
(display (v))
(display (eq? (cyc) (vector-ref (cyc) 1)))
(newline)
