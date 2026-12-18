(import (scheme base) (scheme write) (scheme process-context))
;; P26 user-level control: 10M calls to a fixed-arity procedure and to the same
;; body behind a rest parameter, called with its one optional argument.
;; Usage: optional-user fixed|rest
(define mode (cadr (command-line)))
(define (g-fixed x y) (if (eq? y #f) x y))
(define (g-rest x . r) (if (null? r) x (car r)))
(define (loop-fixed n acc) (if (= n 0) acc (loop-fixed (- n 1) (+ acc (g-fixed 1 n)))))
(define (loop-rest n acc) (if (= n 0) acc (loop-rest (- n 1) (+ acc (g-rest 1 n)))))
(display (if (string=? mode "fixed") (loop-fixed 10000000 0) (loop-rest 10000000 0))) (newline)
