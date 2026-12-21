;;; Time the reader over a whole source text: rd-all through read-all-from-string.
;;; Usage (from the repository root): emit run bench/read-time.scm
;;; Reads build/embed.scm, the assembled compiler source, REPS times and prints the
;;; median milliseconds and the form count.  The file is read before timing starts.
(import (scheme base) (scheme file) (scheme time) (scheme write) (emit base))

(define reps 5)
(define path "build/embed.scm")

(define text
  (let ((p (open-input-file path)))
    (let ((s (read-string 100000000 p))) (close-input-port p) s)))

(define (time-once)
  (let* ((t0 (current-jiffy)) (forms (read-all-from-string text)) (t1 (current-jiffy)))
    (cons (/ (* 1000.0 (- t1 t0)) (jiffies-per-second)) (length forms))))

(define (median xs)
  (let ((v (list->vector (list-sort < xs)))) (vector-ref v (quotient (vector-length v) 2))))

(define (list-sort less? xs)
  (if (null? xs)
      xs
      (let ((p (car xs)))
        (append (list-sort less? (filter (lambda (x) (less? x p)) (cdr xs)))
                (list p)
                (list-sort less? (filter (lambda (x) (not (less? x p))) (cdr xs)))))))

(define (filter keep? xs)
  (cond ((null? xs) xs) ((keep? (car xs)) (cons (car xs) (filter keep? (cdr xs)))) (else (filter keep? (cdr xs)))))

(define results (let loop ((k 0) (acc '())) (if (= k reps) acc (loop (+ k 1) (cons (time-once) acc)))))
(display "read ")
(display path)
(display ": ")
(display (string-length text))
(display " chars, ")
(display (cdr (car results)))
(display " forms, median ms ")
(display (median (map car results)))
(newline)
