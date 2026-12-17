;; A quoted symbol is interned on its first evaluation only, and every evaluation
;; returns the symbol string->symbol names (design D5).
(define (sym) (quote abc))
(define (same n ok) (if (= n 0) ok (same (- n 1) (if (eq? (sym) (string->symbol "abc")) ok #f))))
(display (same 1000 #t))
(display (eq? (quote abc) (sym)))
(display (quote (abc def abc)))
(newline)
