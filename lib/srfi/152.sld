;;; Emit port of the SRFI 152 reference implementation at srfi-152 commit 3462b35; see
;;; lib/srfi/README.md and test/snow/README.md.
;;;
;;; The reference declares (srfi-152) and redefines the ten string comparisons (to accept
;;; zero or one argument) and string-map.  This declaration is (srfi 152), and it
;;; re-exports the (scheme base) and (scheme char) bindings for every R7RS name in the
;;; SRFI 152 procedure index, so a program may import (scheme base) and (srfi 152)
;;; together without an import conflict.  Those comparisons already accept zero or one
;;; argument, and the prelude's string-map already accepts the string results SRFI 152
;;; requires.  portable.scm still defines its own string-map, which nothing calls; base's
;;; is imported as base-string-map so that definition is legal.
(define-library (srfi 152)
  (import
    (rename (scheme base) (string-map base-string-map))
    (scheme char)
    (scheme cxr))
  ;; The 29 R7RS names in the SRFI 152 procedure index, as the standard bindings.
  (export
    string? make-string string string->vector string->list vector->string list->string
    string-length string-ref substring string-copy string=? string<? string>? string<=?
    string>=? string-ci=? string-ci<? string-ci>? string-ci<=? string-ci>=?
    string-append (rename base-string-map string-map) string-for-each read-string
    write-string string-set! string-fill! string-copy!)
  ;; The 44 procedures SRFI 152 adds, grouped as in the SRFI.
  (export string-null? string-every string-any)
  (export string-tabulate string-unfold string-unfold-right)
  (export reverse-list->string)
  (export
    string-take string-drop string-take-right string-drop-right string-pad
    string-pad-right string-trim string-trim-right string-trim-both)
  (export string-replace)
  (export string-prefix-length string-suffix-length string-prefix? string-suffix?)
  (export
    string-index string-index-right string-skip string-skip-right string-contains
    string-contains-right string-take-while string-take-while-right string-drop-while
    string-drop-while-right string-break string-span)
  (export string-concatenate string-concatenate-reverse string-join)
  (export string-fold string-fold-right string-count string-filter string-remove)
  (export string-replicate string-segment string-split)
  (include "152/macros.scm")
  (include "152/portable.scm"))
