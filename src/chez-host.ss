;;; chez-host.ss -- the (emit base) names the shared compiler core calls, defined over
;;; Chez Scheme for the Chez-hosted entries (change: immutable-literals-and-hot-path-sweep,
;;; design D5).
;;;
;;; The compiler core runs under two hosts.  Under Emit these names come from (emit base),
;;; which every compiler unit imports; Chez has its own eq hashtable under different names.
;;; Each Chez entry that includes the flat core (src/compile.ss and the Chez test drivers)
;;; includes this file first, so both hosts run the same core text.  Only the operations the
;;; core uses are here.  Most of its tables are eq tables, keyed by datums and session
;;; symbols compared by identity; the one equal? table shares a unit's string literals by
;;; their text (design D3).
;;;
;;; This file is not a compiler input: Emit never reads it.

(define (make-eq-hash-table) (make-eq-hashtable))
(define (make-hash-table) (make-hashtable equal-hash equal?))
(define (hash-table-ref/default table key default) (hashtable-ref table key default))
(define (hash-table-set! table key value) (hashtable-set! table key value))
;; The simplify pass's occurrence summaries (change: ci-time-and-large-body-compile, D4).
(define (hash-table-delete! table key) (hashtable-delete! table key))
(define (hash-table-size table) (hashtable-size table))
(define (hash-table->alist table)
  (let-values ([(keys values) (hashtable-entries table)])
    (map cons (vector->list keys) (vector->list values))))
