;;; read.sld -- GENERATED from src/prelude.scm by tools/gen-scheme-base.ss
;;; -- DO NOT EDIT BY HAND.  Edit src/prelude.scm (or the partition in
;;; src/prelude-surface.scm) and regenerate; guarded by
;;; test/scheme-base-gen-check.sh.
;;;
;;; One member of the prelude's partition: the definitions the declaration
;;; homes here, exporting the declared public ones.  Private helpers and the
;;; derived-form macros stay in the body, where the exported procedures still
;;; call them.  One export per line, so a surface change is a reviewable
;;; one-line diff.
(define-library (scheme read)
  (import (scheme base))
  (import (emit internal))
  (export
    read
    )
  (begin
    (define (%raise-kinded kind a rest) (if (string? a) (raise (%make-error-object/kind a rest kind)) (raise (%make-error-object/kind (string-append (symbol->string a) (string-append ": " (car rest))) (cdr rest) kind))))
    (define (%read-error a . rest) (%raise-kinded (quote read) a rest))
    (define (rd-report s n r) (let ((why (car r)) (p (rd-fail-pos (cdr r)))) (cond ((eq? why (quote rd-block-comment)) (%read-error (quote read) "unterminated block comment #| opened at index" p)) ((eq? why (quote rd-bar)) (%read-error (quote read) "unterminated |identifier| opened at index" p)) ((eq? why (quote rd-unterminated-list)) (%read-error (quote read) (string-append "unterminated " (let ((k (char->integer (string-ref s p)))) (cond ((= k 91) "list [") ((and (= k 35) (< (+ p 1) n) (= (char->integer (string-ref s (+ p 1))) 117)) "bytevector #u8(") ((= k 35) "vector #(") (else "list ("))) " opened at index") p)) ((eq? why (quote rd-unterminated-string)) (%read-error (quote read) "unterminated string \" opened at index" p)) ((eq? why (quote rd-char-name)) (%read-error (quote read) "unknown character name" (rd-token-at s n p))) ((eq? why (quote rd-hash-token)) (%read-error (quote read) "not a boolean; write #t, #true, #f or #false" (rd-token-at s n p))) ((eq? why (quote rd-label-duplicate)) (%read-error (quote read) "duplicate datum label" (rd-token-at s n p))) ((eq? why (quote rd-label-unresolved)) (%read-error (quote read) "datum label reference has no earlier definition" (rd-token-at s n p))) ((eq? why (quote rd-label-self)) (%read-error (quote read) "datum label cannot be defined as only its own reference" (rd-token-at s n p))) ((eq? why (quote rd-label)) (%read-error (quote read) "malformed datum label" (rd-token-at s n p))) ((eq? why (quote rd-eof)) (%read-error (quote read) "end of input where a datum was expected, at index" p)) ((eq? why (quote rd-unexpected)) (%read-error (quote read) "no datum here, at index" p)) ((eq? why (quote rd-rational)) (%read-error (quote read) (string-append "rational literal syntax is not supported -- Emit has no " "exact rationals; write 0.5, or (/ 1 2)") (rd-token-at s n p))) (else (%read-error (quote read) "unrecognized syntax" (rd-token-at s n p))))))
    (define (%check-input-port p who) (if (not (input-port? p)) (error who "not an input port" p) (if (%record-ref p 5) (error who "port is closed" p) (if (%record-ref p 7) (error who "binary port where a textual port is required" p) p))))
    (define (%input-port-arg rest who) (cond ((null? rest) (%check-input-port (current-input-port) who)) ((null? (cdr rest)) (%check-input-port (car rest) who)) (else (error who "too many arguments" rest))))
    (define (read . port) (let ((p (%input-port-arg port (quote read)))) (let* ((s (%port-buf p)) (n (string-length s)) (st (rd-state-from-cell (%record-ref p 6))) (i (rd-skip-ws s n (%record-ref p 3) st))) (cond ((rd-fail? i) (rd-report s n (cons (quote rd-block-comment) i))) ((>= i n) (%record-set! p 3 n) (eof-object)) (else (let ((r (rd-finish st (rd-datum s n i st)))) (if (rd-fail? (cdr r)) (rd-report s n r) (begin (%record-set! p 3 (cdr r)) (car r)))))))))
    ))
