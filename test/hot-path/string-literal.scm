;; A string literal evaluated many times is one constant object: no rt_make_string, and every
;; evaluation returns the same object (change immutable-literals-and-hot-path-sweep, design D3).
;; `twin` repeats the text, so the unit holds one shared string object.
(define (hello) "hello")
(define (twin) "hello")
(define (same n ok) (if (= n 0) ok (same (- n 1) (if (eq? (hello) (hello)) ok #f))))
(display (same 1000 #t))
(display (hello))
(display (string-length (twin)))
(newline)
