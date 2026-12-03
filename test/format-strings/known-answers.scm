;;; Known answers for (srfi 28), one per format-strings spec scenario.  A mismatch is
;;; reported on stderr and is NOT counted, so the final (srfi-28-complete N) line comes
;;; up short and test/srfi-28-tests.sh rejects the run even though it exits 0.
(import (scheme base) (scheme write) (srfi 28))

(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "SRFI 28 known-answer mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))

;; A malformed request must raise an error object whose message names `format`: Emit
;; folds the reference's leading `'format` symbol into "format: ...".  The result is
;; the message, so a request that raises something else, or nothing, fails the check.
(define (format-error . args)
  (guard (e ((error-object? e) (error-object-message e)) (else (list 'not-an-error-object e)))
    (apply format args)
    'no-error))

;; --- the issue's example -------------------------------------------------------
(check 'example "alice scored 17\n" (format "~a scored ~a~%" "alice" 17))

;; --- each directive --------------------------------------------------------------
(check 'display-directive "hi" (format "~a" "hi"))
(check 'write-directive "\"hi\"" (format "~s" "hi"))
(check 'newline-directive "\n" (format "~%"))
(check 'tilde-directive "~" (format "~~"))
(check 'all-directives "hi|\"hi\"|\n|~" (format "~a|~s|~%|~~" "hi" "hi"))
(check 'display-of-structure "(1 \"two\" #\\3)" (format "~s" (list 1 "two" #\3)))
(check 'display-of-char "x" (format "~a" #\x))

;; --- templates without directives, and extra arguments ---------------------------
(check 'plain "plain text" (format "plain text"))
(check 'empty "" (format ""))
(check 'extra-arguments "1" (format "~a" 1 2))
(check 'result-is-a-string #t (string? (format "~a" 'sym)))

;; --- malformed requests raise catchable errors -----------------------------------
(check 'missing-argument "format: No value for escape sequence" (format-error "~a"))
(check 'missing-write-argument "format: No value for escape sequence" (format-error "x~s"))
(check 'incomplete-escape "format: Incomplete escape sequence" (format-error "abc~"))
(check 'unknown-directive "format: Unrecognized escape sequence" (format-error "~q" 1))

(write (list 'srfi-28-complete checks))
(newline)
