;;; Known answers for the string comparisons' zero- and one-argument forms and for a
;;; freshly allocated string-append result (core-language requirements "String comparisons
;;; accept any number of strings" and "string-append returns a newly allocated string").
;;; This program imports no SRFI: both are (scheme base) and (scheme char) behavior.  A
;;; mismatch is reported on stderr and is NOT counted, so the final (comparisons-complete N)
;;; line comes up short and test/srfi-152-tests.sh rejects the run.
(import (scheme base) (scheme char) (scheme write))

(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "comparisons known-answer mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))

;; --- zero and one argument, called directly ---------------------------------
(check 'string=?-0 #t (string=?))
(check 'string=?-1 #t (string=? "a"))
(check 'string<?-0 #t (string<?))
(check 'string<?-1 #t (string<? "a"))
(check 'string>=?-1 #t (string>=? "a"))
(check 'string-ci=?-0 #t (string-ci=?))
(check 'string-ci=?-1 #t (string-ci=? "A"))
(check 'string-ci<?-1 #t (string-ci<? "A"))

;; A lone operand is still evaluated.
(check 'lone-operand-evaluated 1
       (let ((n 0)) (string=? (begin (set! n (+ n 1)) "a")) n))

;; --- zero and one argument, through a value ---------------------------------
(check 'as-values (list #t #t #t #t #t #t #t #t #t #t)
       (map (lambda (f) (and (f) (f "foo")))
            (list string=? string<? string>? string<=? string>=?
                  string-ci=? string-ci<? string-ci>? string-ci<=? string-ci>=?)))
(check 'apply-one #t (apply string=? (list "a")))

;; --- two or more arguments are unchanged -------------------------------------
(check 'chain-true #t (string<? "a" "b" "c"))
(check 'chain-false #f (string<? "a" "c" "b"))
(check 'apply-three #t (apply string=? (list "x" "x" "x")))
(check 'apply-three-false #f (apply string=? (list "x" "x" "y")))
(check 'two-false #f (string=? "a" "b"))
(check 'ci-chain #t (string-ci<=? "a" "B" "b" "C"))
(check 'ci-chain-false #f (string-ci>? "c" "B" "b"))
(check 'ordering-values '(#t #f #t #f)
       (map (lambda (f) (f "a" "b")) (list string<? string>? string<=? string>=?)))

;; --- string-append always allocates ------------------------------------------
(check 'append-one-fresh '(#f #t)
       (let ((s (string #\a))) (list (eq? s (string-append s)) (equal? s (string-append s)))))
(check 'append-one-applied '(#f #t)
       (let ((s (string #\a)))
         (let ((t (apply string-append (list s)))) (list (eq? s t) (equal? s t)))))
(check 'append-one-independent "ab"
       (let* ((s (string #\a #\b)) (t (string-append s))) (string-set! t 0 #\x) s))
(check 'append-zero "" (string-append))

(write (list 'comparisons-complete checks))
(newline)
