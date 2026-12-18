;; string-append used as a value joins its argument list in one runtime walk (design D6).
(define sa string-append)
(display (sa "a" "b" "c"))
(display (string-length (sa)))
(newline)
