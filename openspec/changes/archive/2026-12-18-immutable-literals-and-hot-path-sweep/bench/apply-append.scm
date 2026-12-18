(import (scheme base) (scheme write) (scheme process-context))
;; #254 / P28: (apply string-append pieces) over N ten-character strings, REPS times.
;; Usage: apply-append N REPS
(define args (cdr (command-line)))
(define n (string->number (car args)))
(define reps (string->number (cadr args)))
(define pieces (let loop ((i 0) (acc '())) (if (= i n) acc (loop (+ i 1) (cons (make-string 10 #\a) acc)))))
(define (go k total)
  (if (= k 0) total (go (- k 1) (+ total (string-length (apply string-append pieces))))))
(display (go reps 0)) (newline)
