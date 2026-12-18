;;; r7rs-alignment-units.ss -- source-level unit tests for change r7rs-small-alignment.
;;; Run from the repo root:  chez --libdirs src --script test/r7rs-alignment-units.ss
;;;
;;; Exercises the frontend directly (parse.ss, expand.ss) before regeneration, so a
;;; compiler-source edit is checked under Chez without a native rebuild.

(import (chezscheme))
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
(include "src/match.scm")
(include "src/util.scm")
(include "src/parse.ss")
(include "src/passes/expand.ss")

(define pass 0)
(define fail 0)
(define (check name got want)
  (if (equal? got want)
      (begin (set! pass (+ pass 1)) (printf "  [OK  ] ~a\n" name))
      (begin (set! fail (+ fail 1))
             (printf "  [FAIL] ~a\n         got:  ~s\n         want: ~s\n" name got want))))
(define (raises? thunk)
  (guard (c (#t #t)) (thunk) #f))

(printf "r7rs-small-alignment unit tests\n")

;; ---- B1: a program may end in a definition (core-language) ----
(check "a trailing define keeps the effect and the binding, then yields (if #f #f)"
       (let ([p (collect-toplevel '((display "hi") (define x 1)))])
         (list (car p) (cadr (car (cadr p))) (cadr (cadr p)) (caddr p)))
       '(letrec (display "hi") (x 1) (if #f #f)))
(check "a trailing define is not an error"
       (raises? (lambda () (collect-toplevel '((display "hi") (define x 1)))))
       #f)
(check "a definitions-only program's value is (if #f #f)"
       (let ([p (collect-toplevel '((define (f) 1)))])
         (and (pair? p) (eq? (car p) 'letrec) (caddr p)))
       '(if #f #f))
(check "an empty program is still an error"
       (raises? (lambda () (collect-toplevel '())))
       #t)
(check "a final expression is still the program's value"
       (let ([p (collect-toplevel '((define x 1) x))]) (caddr p))
       'x)

(printf "~a passed, ~a failed\n" pass fail)
(exit (if (zero? fail) 0 1))
