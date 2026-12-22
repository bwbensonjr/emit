;; #291 cost gate: N stores to a library global through `rd-set-more!`.
;; Usage: store-loop N  (the gate uses 10,000,000)
(import (scheme base) (scheme write) (scheme process-context) (emit internal))
(define n (string->number (cadr (command-line))))
(let loop ((i 0))
  (if (< i n)
      (begin (rd-set-more! #f) (loop (+ i 1)))
      (begin (write i) (newline))))
