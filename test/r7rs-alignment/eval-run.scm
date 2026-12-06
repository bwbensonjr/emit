;; (scheme eval) and (scheme repl) under emit run: evaluation in a constructed
;; environment, persistent definitions, catchable compile and runtime errors, an unknown
;; library, and the R5RS environment procedures.
(import (scheme base) (scheme write) (scheme eval) (scheme repl) (scheme r5rs))

(write (eval '(* 7 3) (environment '(scheme base))))
(newline)
(write (let ((e (environment '(scheme base)))) (eval '(define z 4) e) (eval 'z e)))
(newline)
(write (guard (c (#t 'caught)) (eval '(if) (environment '(scheme base)))))
(newline)
(write (guard (c ((error-object? c) (error-object-message c))) (eval '(car 1) (environment '(scheme base)))))
(newline)
(write (guard (c (#t 'unknown-library)) (environment '(no such lib))))
(newline)
(write (call-with-values (lambda () (eval '(values 1 2) (environment '(scheme base)))) list))
(newline)
(write (eval '(begin (define (sq v) (* v v)) (sq 9)) (interaction-environment)))
(newline)
(write (eval '(cadr '(1 2 3)) (scheme-report-environment 5)))
(newline)
(write (eval '(if #t 'yes 'no) (null-environment 5)))
(newline)
