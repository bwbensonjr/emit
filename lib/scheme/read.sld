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
    (define (rd-report s n r file) (let* ((why (car r)) (p (rd-fail-pos (cdr r))) (m (cond ((eq? why (quote rd-block-comment)) (cons "unterminated block comment #|" " opened at index")) ((eq? why (quote rd-bar)) (cons "unterminated |identifier|" " opened at index")) ((eq? why (quote rd-unterminated-list)) (cons (string-append "unterminated " (let ((k (char->integer (string-ref s p)))) (cond ((= k 91) "list [") ((and (= k 35) (< (+ p 1) n) (= (char->integer (string-ref s (+ p 1))) 117)) "bytevector #u8(") ((= k 35) "vector #(") (else "list (")))) " opened at index")) ((eq? why (quote rd-unterminated-string)) (cons "unterminated string \"" " opened at index")) ((eq? why (quote rd-char-name)) (cons "unknown character name" #f)) ((eq? why (quote rd-hash-token)) (cons "not a boolean; write #t, #true, #f or #false" #f)) ((eq? why (quote rd-label-duplicate)) (cons "duplicate datum label" #f)) ((eq? why (quote rd-label-unresolved)) (cons "datum label reference has no earlier definition" #f)) ((eq? why (quote rd-label-self)) (cons "datum label cannot be defined as only its own reference" #f)) ((eq? why (quote rd-label)) (cons "malformed datum label" #f)) ((eq? why (quote rd-eof)) (cons "end of input where a datum was expected" ", at index")) ((eq? why (quote rd-unexpected)) (cons "no datum here" ", at index")) ((eq? why (quote rd-rational)) (cons (string-append "rational literal syntax is not supported -- Emit has no " "exact rationals; write 0.5, or (/ 1 2)") #f)) (else (cons "unrecognized syntax" #f)))) (stem (car m)) (at (cdr m))) (cond (file (let ((where (let loop ((i 0) (line 1) (bol 0)) (cond ((>= i p) (string-append file ":" (number->string line) ":" (number->string (+ (- p bol) 1)) ": read: ")) ((char=? (string-ref s i) #\newline) (loop (+ i 1) (+ line 1) (+ i 1))) (else (loop (+ i 1) line bol)))))) (if at (%read-error (string-append where stem)) (%read-error (string-append where stem) (rd-token-at s n p))))) (at (%read-error (quote read) (string-append stem at) p)) (else (%read-error (quote read) stem (rd-token-at s n p))))))
    (define (%check-input-port p who) (if (not (input-port? p)) (error who "not an input port" p) (if (%record-ref p 5) (error who "port is closed" p) (if (%record-ref p 7) (error who "binary port where a textual port is required" p) p))))
    (define (%input-port-arg1 p more who) (if (null? more) (%check-input-port p who) (error who "too many arguments" (cons p more))))
    (define (read . port) (%read-port (if (null? port) (%check-input-port (current-input-port) (quote read)) (%input-port-arg1 (car port) (cdr port) (quote read))) #f))
    (define (%read-port p file) (%port-compact! p) (rd-set-more! (%port-more p)) (let* ((st (rd-state-from-cell (%record-ref p 6))) (s (%port-buf p)) (i (rd-skip-ws s (string-length s) (%record-ref p 3) st)) (r (cond ((rd-fail? i) (cons (quote rd-block-comment) i)) ((< i (string-length (%port-buf p))) (let ((s (%port-buf p))) (rd-finish st (rd-datum s (string-length s) i st)))) (else #f)))) (rd-set-more! #f) (cond ((not r) (%record-set! p 3 i) (eof-object)) ((rd-fail? (cdr r)) (let ((s (%port-buf p))) (rd-report s (string-length s) r file))) (else (%record-set! p 3 (cdr r)) (car r)))))
    ))
