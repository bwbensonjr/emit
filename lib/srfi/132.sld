;;; Emit port of the SRFI 132 reference implementation at srfi-132 commit 3e94af4; see
;;; lib/srfi/README.md and test/snow/README.md.
;;;
;;; The reference 132.sld defines (srfi 132 sorting) and (srfi 132) in one file, and Emit
;;; requires exactly one define-library per file, so this single library replaces both.
;;; Its body is the reference's portable (else) branch.  The (rnrs sorting) fast path and
;;; its merge.scm and sortfaster.scm are not shipped: Emit has no R6RS libraries.
(define-library (srfi 132)
  (export
    list-sorted? vector-sorted? list-sort vector-sort list-stable-sort
    vector-stable-sort list-sort! vector-sort! list-stable-sort! vector-stable-sort!
    list-merge vector-merge list-merge! vector-merge! list-delete-neighbor-dups
    vector-delete-neighbor-dups list-delete-neighbor-dups! vector-delete-neighbor-dups!
    vector-find-median vector-find-median! vector-select! vector-separate!)
  (import
    (except (scheme base) vector-copy vector-copy!)
    (rename (only (scheme base) vector-copy vector-copy! vector-fill!)
            (vector-copy r7rs-vector-copy)
            (vector-copy! r7rs-vector-copy!)
            (vector-fill! r7rs-vector-fill!))
    (scheme cxr)
    (only (srfi 27) random-integer))
  (begin (define (assert x) (if (not x) (error "assertion failure"))))
  ;; list-delete-neighbor-dups etc
  (include "132/delndups.scm")
  ;; list-merge, list-merge!
  (include "132/lmsort.scm")
  ;; list-sorted?, vector-sorted?
  (include "132/sortp.scm")
  (include "132/vector-util.scm")
  (include "132/vhsort.scm")
  (include "132/visort.scm")
  ;; vector-merge, vector-merge!
  (include "132/vmsort.scm")
  (include "132/vqsort2.scm")
  (include "132/vqsort3.scm")
  (include "132/sort.scm")
  (include "132/select.scm"))
