;;; Known answers for the prelude's string-map (core-language requirement "string-map
;;; concatenates character and string results").  This program imports no SRFI: the
;;; widened string-map is (scheme base)'s own.  A mismatch is reported on stderr and is
;;; NOT counted, so the final (string-map-complete N) line comes up short and
;;; test/srfi-152-tests.sh rejects the run even though the program exits 0.
(import (scheme base) (scheme char) (scheme write))

(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "string-map known-answer mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))

;; --- character results, as R7RS specifies -----------------------------------
(check 'chars "bcd" (string-map (lambda (c) (integer->char (+ 1 (char->integer c)))) "abc"))
(check 'empty "" (string-map char-upcase ""))
(check 'shortest "ab" (string-map (lambda (a b) (if (char<? a b) a b)) "abc" "zd"))
(check 'non-ascii "HÉLLO" (string-map char-upcase "héllo"))

;; --- string results concatenate (the SRFI 152 extension) --------------------
(check 'string-results "A--B"
       (string-map (lambda (c) (if (char=? c #\-) "--" (char-upcase c))) "a-b"))
(check 'first-result-string "xxbc" (string-map (lambda (c) (if (char=? c #\a) "xx" c)) "abc"))
(check 'last-result-string "abzz" (string-map (lambda (c) (if (char=? c #\c) "zz" c)) "abc"))
(check 'empty-string-results "" (string-map (lambda (c) "") "abc"))
(check 'srfi-152-example "Hear-here!"
       (string-map (lambda (c0 c1 c2)
                     (case c0
                       ((#\1) c1)
                       ((#\2) (string c2))
                       ((#\-) (string #\- c1))))
                   "1222-1111-2222"
                   "Hi There!"
                   "Dear John"))

;; --- the result is fresh, even when a string result is returned whole -------
(check 'fresh "ab"
       (let* ((piece (string #\a #\b)) (out (string-map (lambda (c) piece) "x")))
         (string-set! piece 0 #\z)
         out))

;; --- any other result is an error a guard can catch -------------------------
(check 'non-character-result 'caught
       (guard (e ((error-object? e) 'caught)) (string-map (lambda (c) 1) "ab")))
(check 'non-character-after-string 'caught
       (guard (e ((error-object? e) 'caught))
         (string-map (lambda (c) (if (char=? c #\a) "aa" 'no)) "ab")))

;; --- long strings need no stack per character -------------------------------
(define million (make-string 1000000 #\a))
(check 'long-chars 1000000 (string-length (string-map char-upcase million)))
(check 'long-strings 2000000 (string-length (string-map (lambda (c) "ab") million)))

(write (list 'string-map-complete checks))
(newline)
