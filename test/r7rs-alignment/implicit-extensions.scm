;; With no import declaration the implicit view is (scheme base) plus (emit base), so
;; the extensions keep working.
(define h (make-eq-hash-table))
(hash-table-set! h 'k 1)
(display (list (hash-table? h) (hash-table-ref/default h 'k 0) (eq? (void) (if #f #f))
               (fold-left + 0 '(1 2 3)) (flonum? 1.5)))
(newline)
