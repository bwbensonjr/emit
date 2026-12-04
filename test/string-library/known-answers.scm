;;; Known answers for (srfi 152), one per string-library spec scenario and the edge cases
;;; around them.  A mismatch is reported on stderr and is NOT counted, so the final
;;; (srfi-152-complete N) line comes up short and test/srfi-152-tests.sh rejects the run
;;; even though the program finishes and exits 0.
;;;
;;; The import is the one a portable R7RS program writes, with no `except`: (srfi 152)
;;; re-exports the standard bindings for the R7RS names it lists, so nothing conflicts.
(import (scheme base) (scheme char) (scheme write) (srfi 152))

(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "SRFI 152 known-answer mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))

;; An error a guard catches becomes 'caught.
(define-syntax caught
  (syntax-rules ()
    ((_ expr) (guard (e (#t 'caught)) expr 'returned))))

;; The procedures in XS, so a count of them shows every name resolved to one.
(define (filter-procedures xs)
  (let lp ((xs xs) (acc '()))
    (cond ((null? xs) (reverse acc))
          ((procedure? (car xs)) (lp (cdr xs) (cons (car xs) acc)))
          (else (lp (cdr xs) acc)))))

;; Insertion sort taking the comparison as a value, to use a re-exported comparison
;; procedure in argument position.
(define (list-sort-strings less? xs)
  (define (insert x sorted)
    (if (or (null? sorted) (less? x (car sorted)))
        (cons x sorted)
        (cons (car sorted) (insert x (cdr sorted)))))
  (let lp ((xs xs) (acc '())) (if (null? xs) acc (lp (cdr xs) (insert (car xs) acc)))))

;; --- the library searches and splits after its import -----------------------
(check 'string-index 5 (string-index "hello world" char-whitespace?))
(check 'string-split '("a" "b" "" "c") (string-split "a,b,,c" ","))
(check 'string-join "a, b, c" (string-join (list "a" "b" "c") ", "))

;; --- every exported name is a procedure -------------------------------------
(check 'additions-are-procedures 44
       (length
        (filter-procedures
         (list string-null? string-every string-any string-tabulate string-unfold
               string-unfold-right reverse-list->string string-take string-drop
               string-take-right string-drop-right string-pad string-pad-right string-trim
               string-trim-right string-trim-both string-replace string-prefix-length
               string-suffix-length string-prefix? string-suffix? string-index
               string-index-right string-skip string-skip-right string-contains
               string-contains-right string-take-while string-take-while-right
               string-drop-while string-drop-while-right string-break string-span
               string-concatenate string-concatenate-reverse string-join string-fold
               string-fold-right string-count string-filter string-remove string-replicate
               string-segment string-split))))
(check 'r7rs-names-are-procedures 29
       (length
        (filter-procedures
         (list string? make-string string string->vector string->list vector->string
               list->string string-length string-ref substring string-copy string=?
               string<? string>? string<=? string>=? string-ci=? string-ci<? string-ci>?
               string-ci<=? string-ci>=? string-append string-map string-for-each
               read-string write-string string-set! string-fill! string-copy!))))

;; --- R7RS names are the standard bindings, in value and call position --------
(check 'base-and-srfi-together #t (string=? "abc" (string-take "abcdef" 3)))
(check 'comparison-as-value '("a" "b" "c") (list-sort-strings string<? (list "c" "a" "b")))
(check 'string-length-as-value '(1 2) (map string-length (list "a" "bb")))
(check 'string-append-as-value "abcd" (apply string-append (list "ab" "cd")))
(check 'string-map-string-results "a--b"
       (string-map (lambda (c) (if (char=? c #\-) "--" c)) "a-b"))
(check 'string-ci=? #t (string-ci=? "Straße" "STRASSE"))

;; --- comparisons accept zero or one argument, as the reference's do ----------
(check 'one-argument-comparison #t (apply string=? (list "a")))
(check 'zero-argument-comparisons '(#t #t)
       (map (lambda (f) (f)) (list string<? string-ci>=?)))
(check 'string-append-one-fresh #f (let ((s (string #\a))) (eq? s (string-append s))))

;; --- selection, padding, and trimming ---------------------------------------
(check 'string-pad "00042" (string-pad "42" 5 #\0))
(check 'string-pad-truncates "345" (string-pad "12345" 3))
(check 'string-pad-right "ab   " (string-pad-right "ab" 5))
(check 'string-trim-both "hi" (string-trim-both "  hi  "))
(check 'string-trim "hi  " (string-trim "  hi  "))
(check 'string-trim-right "  hi" (string-trim-right "  hi  "))
(check 'string-take-right "de" (string-take-right "abcde" 2))
(check 'string-drop "cde" (string-drop "abcde" 2))
(check 'string-drop-right "abc" (string-drop-right "abcde" 2))
(check 'string-replace "abXYe" (string-replace "abcde" "XY" 2 4))

;; --- searching returns an index or false ------------------------------------
(check 'string-contains 2 (string-contains "banana" "nan"))
(check 'string-contains-miss #f (string-contains "banana" "xyz"))
(check 'string-contains-right 3 (string-contains-right "abcabc" "abc"))
(check 'string-prefix-length 2 (string-prefix-length "abcde" "abxy"))
(check 'string-suffix? #t (string-suffix? "de" "abcde"))
(check 'string-prefix? #f (string-prefix? "b" "abc"))
(check 'string-index-miss #f (string-index "abc" char-numeric?))
(check 'string-skip 2 (string-skip "  x" char-whitespace?))

;; --- optional bounds restrict a search --------------------------------------
(check 'string-index-start 3 (string-index "a-b-c" (lambda (c) (char=? c #\-)) 2))
(check 'string-index-end #f (string-index "a-b-c" (lambda (c) (char=? c #\-)) 2 3))

;; --- split and join grammars -------------------------------------------------
(check 'split-empty '() (string-split "" ","))
(check 'split-multichar '("a" "b") (string-split "a\r\nb" "\r\n"))
(check 'split-limit '("a" "b,c") (string-split "a,b,c" "," 'infix 1))
(check 'split-prefix '("a" "b") (string-split ",a,b" "," 'prefix))
(check 'split-suffix '("a" "b") (string-split "a,b," "," 'suffix))
(check 'join-suffix "a:b:" (string-join (list "a" "b") ":" 'suffix))
(check 'join-prefix ":a:b" (string-join (list "a" "b") ":" 'prefix))
(check 'join-default "a b" (string-join (list "a" "b")))
(check 'join-empty "" (string-join '()))
(check 'string-segment '("abc" "def" "g") (string-segment "abcdefg" 3))
(check 'string-segment-empty '() (string-segment "" 3))

;; --- spans, folds, and replication ------------------------------------------
(check 'string-span '("12345" "abcde")
       (call-with-values (lambda () (string-span "12345abcde" char-numeric?)) list))
(check 'string-break '("12345" "abcde")
       (call-with-values (lambda () (string-break "12345abcde" char-alphabetic?)) list))
(check 'string-fold '(#\c #\b #\a) (string-fold cons '() "abc"))
(check 'string-fold-right '(#\a #\b #\c) (string-fold-right cons '() "abc"))
(check 'string-concatenate-reverse "abc" (string-concatenate-reverse (list "c" "b" "a")))
(check 'string-concatenate "abc" (string-concatenate (list "a" "b" "c")))
(check 'string-replicate "cdefab" (string-replicate "abcdef" 2))
(check 'string-replicate-repeat "abcabca" (string-replicate "abc" 0 7))
(check 'string-count 3 (string-count "banana" (lambda (c) (char=? c #\a))))
(check 'string-filter "aaa" (string-filter (lambda (c) (char=? c #\a)) "banana"))
(check 'string-remove "bnn" (string-remove (lambda (c) (char=? c #\a)) "banana"))
(check 'string-tabulate "0123" (string-tabulate (lambda (i) (integer->char (+ 48 i))) 4))
(check 'reverse-list->string "cba" (reverse-list->string (list #\a #\b #\c)))
(check 'string-null? #t (string-null? ""))
(check 'string-every #t (string-every char-numeric? "123"))
(check 'string-any #f (string-any char-numeric? "abc"))
(check 'string-unfold "abc"
       (string-unfold null? car cdr (list #\a #\b #\c)))

;; --- non-ASCII text is indexed by character ---------------------------------
(check 'non-ascii-index 5 (string-index "naïve café" char-whitespace?))
(check 'non-ascii-take "hé" (string-take "héllo" 2))
(check 'non-ascii-split '("ü" "ß") (string-split "ü,ß" ","))

;; --- invalid arguments are errors a guard catches ---------------------------
(check 'take-out-of-range 'caught (caught (string-take "abc" 5)))
(check 'start-after-end 'caught (caught (string-index "abc" char-alphabetic? 2 1)))
(check 'unknown-join-grammar 'caught (caught (string-join (list "a") "," 'sideways)))
(check 'strict-infix-empty 'caught (caught (string-join '() "," 'strict-infix)))
(check 'segment-zero 'caught (caught (string-segment "abc" 0)))
(check 'split-unknown-grammar 'caught (caught (string-split "a,b" "," 'sideways)))

;; --- long inputs run in bounded stack ---------------------------------------
(define (repeat-list n x)
  (let lp ((i 0) (acc '())) (if (= i n) acc (lp (+ i 1) (cons x acc)))))
(define million 1000000)
(define fields (string-join (repeat-list million "x") ","))
(check 'join-1M 2999999 (string-length (string-join (repeat-list million "ab") ",")))
(check 'split-1M million (length (string-split fields ",")))
(check 'split-chars-1M million (length (string-split (make-string million #\a) "")))
(check 'concatenate-1M million (string-length (string-concatenate (repeat-list million "a"))))
(check 'fold-1M million (string-fold (lambda (c n) (+ n 1)) 0 (make-string million #\a)))
(check 'map-1M million (string-length (string-map char-upcase (make-string million #\a))))
(check 'contains-1M (- million 1)
       (string-contains (string-append (make-string (- million 1) #\a) "b") "b"))

(write (list 'srfi-152-complete checks))
(newline)
