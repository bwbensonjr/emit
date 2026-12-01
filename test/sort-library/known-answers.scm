;;; Known answers for (srfi 132), one per sort-library spec scenario and the edge cases
;;; around them.  A mismatch is reported on stderr and is NOT counted, so the final
;;; (srfi-132-complete N) line comes up short and test/srfi-132-tests.sh rejects the
;;; run even though the program finishes and exits 0.  Long-input checks build their
;;; data with iterative loops; Emit's `append`, `list-copy`, and non-tail recursion are
;;; not usable at a million elements (issue #216).
(import (scheme base) (scheme write) (srfi 132))

(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "SRFI 132 known-answer mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))

;; (descending n) is (n-1 ... 1 0); (ascending-from start step n) counts up.
(define (descending n)
  (let lp ((i 0) (acc '())) (if (= i n) acc (lp (+ i 1) (cons i acc)))))
(define (ascending-from start step n)
  (let lp ((i (- n 1)) (acc '()))
    (if (< i 0) acc (lp (- i 1) (cons (+ start (* i step)) acc)))))
(define (by-abs a b) (< (abs a) (abs b)))
(define (by-car a b) (< (car a) (car b)))

;; --- the library sorts after its import, on every execution path ------------
(check 'list-sort (list 1 2 3) (list-sort < (list 3 1 2)))
(check 'vector-sort (vector 1 3 5 9) (vector-sort < (vector 5 3 9 1)))
(check 'list-stable-sort (list 1 2 3) (list-stable-sort < (list 2 3 1)))
(check 'vector-stable-sort (vector 1 2 3) (vector-stable-sort < (vector 3 2 1)))

;; --- comparison first, and optional vector bounds ----------------------------
(check 'vector-sort-bounds (vector 1 4 7) (vector-sort < (vector 9 4 7 1 8) 1 4))
(check 'vector-stable-sort-start (vector 1 7 8) (vector-stable-sort < (vector 9 8 7 1) 1))
(check 'vector-sort!-bounds
       (vector 5 2 3 4 1)
       (let ((v (vector 5 4 3 2 1))) (vector-sort! < v 1 4) v))
(check 'vector-merge-bounds
       (vector 1 2 3 4 5)
       (vector-merge < (vector 0 1 3 5 9) (vector 2 4 7) 1 4 0 2))
(check 'vector-merge!-start
       (vector 0 1 2 3 4)
       (let ((v (vector 0 0 0 0 0))) (vector-merge! < v (vector 1 3) (vector 2 4) 1) v))

;; --- neighbor duplicates -----------------------------------------------------
(check 'list-delete-neighbor-dups
       (list 1 2 3 1)
       (list-delete-neighbor-dups = (list 1 1 2 3 3 3 1)))
(check 'list-delete-neighbor-dups-unchanged-is-input
       #t
       (let ((l (list 1 2 3))) (eq? l (list-delete-neighbor-dups = l))))
(check 'list-delete-neighbor-dups-shares-tail
       #t
       (let ((l (list 1 1 2 3 4))) (eq? (cddr l) (cdr (list-delete-neighbor-dups = l)))))
(check 'list-delete-neighbor-dups-trailing (list 1 2) (list-delete-neighbor-dups = (list 1 2 2)))
(check 'list-delete-neighbor-dups! (list 1 2 3) (list-delete-neighbor-dups! = (list 1 1 2 2 3)))
(check 'vector-delete-neighbor-dups
       (vector 1 2 3 1)
       (vector-delete-neighbor-dups = (vector 1 1 2 3 3 3 1)))
(check 'vector-delete-neighbor-dups-bounds
       (vector 2 3)
       (vector-delete-neighbor-dups = (vector 1 1 2 3 3 3 1) 2 6))
(check 'vector-delete-neighbor-dups!
       '(3 #(1 2 3))
       (let* ((v (vector 1 1 2 2 3)) (end (vector-delete-neighbor-dups! = v)))
         (list end (vector-copy v 0 end))))

;; --- empty and one-element inputs, every sort --------------------------------
(for-each
  (lambda (entry)
    (let ((name (car entry)) (sort (cdr entry)))
      (check (list name 'empty) '() (sort < (list)))
      (check (list name 'one) (list 7) (sort < (list 7)))))
  (list (cons 'list-sort list-sort) (cons 'list-stable-sort list-stable-sort)
        (cons 'list-sort! list-sort!) (cons 'list-stable-sort! list-stable-sort!)))
(for-each
  (lambda (entry)
    (let ((name (car entry)) (sort (cdr entry)))
      (check (list name 'empty) (vector) (sort < (vector)))
      (check (list name 'one) (vector 7) (sort < (vector 7)))))
  (list (cons 'vector-sort vector-sort) (cons 'vector-stable-sort vector-stable-sort)))
(for-each
  (lambda (entry)
    (let ((name (car entry)) (sort! (cdr entry)))
      (check (list name 'empty) (vector) (let ((v (vector))) (sort! < v) v))
      (check (list name 'one) (vector 7) (let ((v (vector 7))) (sort! < v) v))))
  (list (cons 'vector-sort! vector-sort!) (cons 'vector-stable-sort! vector-stable-sort!)))
(check 'list-merge-empty (list 1 2) (list-merge < '() (list 1 2)))
(check 'list-merge-into-empty (list 1 2) (list-merge < (list 1 2) '()))
(check 'list-delete-neighbor-dups-empty '() (list-delete-neighbor-dups = '()))
(check 'vector-delete-neighbor-dups-empty (vector) (vector-delete-neighbor-dups = (vector)))

;; --- stability, including ties ACROSS the two inputs of a merge ----------------
(check 'list-stable-sort-stable
       (list -1 1 2 3 -3)
       (list-stable-sort by-abs (list 3 -1 1 -3 2)))
(check 'list-stable-sort!-stable
       (list -1 1 2 3 -3)
       (list-stable-sort! by-abs (list 3 -1 1 -3 2)))
(check 'vector-stable-sort-stable
       (vector -1 1 2 3 -3)
       (vector-stable-sort by-abs (vector 3 -1 1 -3 2)))
(check 'vector-stable-sort!-stable
       (vector -1 1 2 3 -3)
       (let ((v (vector 3 -1 1 -3 2))) (vector-stable-sort! by-abs v) v))
(check 'list-merge-ties-favor-first
       '((1 a) (1 b) (2 a) (2 b))
       (list-merge by-car (list '(1 a) '(2 a)) (list '(1 b) '(2 b))))
(check 'list-merge!-ties-favor-first
       '((1 a) (1 b) (2 a) (2 b))
       (list-merge! by-car (list '(1 a) '(2 a)) (list '(1 b) '(2 b))))
(check 'vector-merge-ties-favor-first
       '#((1 a) (1 b) (2 a) (2 b))
       (vector-merge by-car (vector '(1 a) '(2 a)) (vector '(1 b) '(2 b))))

;; --- linear update ------------------------------------------------------------
(check 'vector-sort!-mutates (vector 1 2 3) (let ((v (vector 3 1 2))) (vector-sort! < v) v))
(check 'list-sort!-result (list 1 2 3) (list-sort! < (list 3 1 2)))

;; --- predicates ---------------------------------------------------------------
(check 'list-sorted? '(#t #f #t) (list (list-sorted? < (list 1 2 2 3)) (list-sorted? < (list 2 1))
                                       (list-sorted? < '())))
(check 'vector-sorted? '(#t #f #t)
       (list (vector-sorted? < (vector 1 2 3)) (vector-sorted? < (vector 3 1))
             (vector-sorted? < (vector 3 1 2) 1)))

;; --- selection and the median, within Emit's numeric limits -------------------
(check 'vector-find-median-even 2.5 (vector-find-median < (vector 4 1 3 2) 0))
(check 'vector-find-median-even-equal 3 (vector-find-median < (vector 3 1 3 5) 0))
(check 'vector-find-median-odd 3 (vector-find-median < (vector 5 1 3) 0))
(check 'vector-find-median-empty 'none (vector-find-median < (vector) 'none))
(check 'vector-find-median-mean-procedure '(2 3) (vector-find-median < (vector 4 1 3 2) 0 list))
(check 'vector-find-median! 2.5 (vector-find-median! < (vector 4 1 3 2) 0))
(check 'vector-select! '(1 3 5) (map (lambda (k) (vector-select! < (vector 5 1 4 2 3) k)) '(0 2 4)))
(check 'vector-separate!
       (list 1 2)
       (let ((v (vector 5 1 4 2 3)))
         (vector-separate! < v 2)
         (list-sort < (list (vector-ref v 0) (vector-ref v 1)))))

;; --- long inputs: bounded stack, and no quadratic path ----------------------
;; Descending input is the case the reference's vector merge sort mishandled (its
;; power-of-two step was off by one, so it recursed N deep), and the case a recursive
;; list merge overflows on (issue #216).
(define n 1000000)
(define (sorted-run? name result)
  (check name (list #t n 0 (- n 1))
         (if (vector? result)
             (list (vector-sorted? < result) (vector-length result) (vector-ref result 0)
                   (vector-ref result (- n 1)))
             (list (list-sorted? < result) (length result) (car result)
                   (list-ref result (- n 1))))))
(sorted-run? 'list-stable-sort-1M (list-stable-sort < (descending n)))
(sorted-run? 'list-stable-sort!-1M (list-stable-sort! < (descending n)))
(sorted-run? 'list-sort-1M (list-sort < (descending n)))
(sorted-run? 'list-sort!-1M (list-sort! < (descending n)))
(sorted-run? 'vector-stable-sort-1M (vector-stable-sort < (list->vector (descending n))))
(sorted-run? 'vector-sort-1M (vector-sort < (list->vector (descending n))))
(sorted-run? 'vector-stable-sort!-1M
             (let ((v (list->vector (descending n)))) (vector-stable-sort! < v) v))
(sorted-run? 'vector-sort!-1M
             (let ((v (list->vector (descending n)))) (vector-sort! < v) v))
(sorted-run? 'vector-merge!-1M
             (let ((v (make-vector n 0)))
               (vector-merge! <
                              v
                              (list->vector (ascending-from 0 2 (/ n 2)))
                              (list->vector (ascending-from 1 2 (/ n 2))))
               v))
(sorted-run? 'list-merge-1M
             (list-merge < (ascending-from 0 2 (/ n 2)) (ascending-from 1 2 (/ n 2))))
(sorted-run? 'list-merge!-1M
             (list-merge! < (ascending-from 0 2 (/ n 2)) (ascending-from 1 2 (/ n 2))))
(sorted-run? 'vector-merge-1M
             (vector-merge <
                           (list->vector (ascending-from 0 2 (/ n 2)))
                           (list->vector (ascending-from 1 2 (/ n 2)))))
;; Every element appears twice in a row, so half survive.
(define (make-doubled)
  (let lp ((i 0) (acc '())) (if (= i n) acc (lp (+ i 1) (cons (quotient i 2) acc)))))
(define doubled (make-doubled))
(check 'list-delete-neighbor-dups-1M (/ n 2) (length (list-delete-neighbor-dups = doubled)))
(check 'vector-delete-neighbor-dups-1M
       (/ n 2)
       (vector-length (vector-delete-neighbor-dups = (list->vector doubled))))
(check 'list-delete-neighbor-dups!-1M (/ n 2) (length (list-delete-neighbor-dups! = (make-doubled))))
(check 'vector-delete-neighbor-dups!-1M
       (/ n 2)
       (vector-delete-neighbor-dups! = (list->vector doubled)))
(check 'vector-select!-1M 10 (vector-select! < (list->vector (descending n)) 10))
(check 'vector-separate!-1M
       (ascending-from 0 1 10)
       (let ((v (list->vector (descending n))))
         (vector-separate! < v 10)
         (list-sort < (vector->list v 0 10))))
(check 'vector-find-median-1M
       (/ (- n 1) 2)
       (vector-find-median < (list->vector (descending n)) 0))

(write (list 'srfi-132-complete checks))
(newline)
