;; #291: call a two-line library's exported setter N times with a fresh pair.
;; Each replaced pair is garbage.  Usage: setter-loop N
(import (scheme base) (scheme write) (scheme process-context) (t g))
(define n (string->number (cadr (command-line))))
(let loop ((i 0))
  (if (< i n)
      (begin (set-g! (cons i i)) (loop (+ i 1)))
      (begin (write (car g)) (newline))))
