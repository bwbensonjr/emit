;;; base.sld -- GENERATED from src/prelude.scm by tools/gen-scheme-base.ss
;;; -- DO NOT EDIT BY HAND.  Edit src/prelude.scm (or the partition in
;;; src/prelude-surface.scm) and regenerate; guarded by
;;; test/scheme-base-gen-check.sh.
;;;
;;; One member of the prelude's partition: the definitions the declaration
;;; homes here, exporting the declared public ones.  Private helpers and the
;;; derived-form macros stay in the body, where the exported procedures still
;;; call them.  One export per line, so a surface change is a reviewable
;;; one-line diff.
(define-library (emit base)
  (import (emit internal))
  (import (scheme base))
  (export
    fold-left
    andmap
    memp
    list-head
    void
    unwind-all!
    with-parameters
    list->bytevector
    make-hash-table
    make-eq-hash-table
    hash-table?
    hash-table-ref/default
    hash-table-contains?
    hash-table-ref
    hash-table-set!
    hash-table-delete!
    hash-table-size
    hash-table->alist
    hash-table-keys
    hash-table-values
    read-from-string
    read-all-from-string
    read-all-from-string-ci
    read-all-from-source
    read-all-from-source-ci
    port-closed?
    flonum?
    exact->inexact
    inexact->exact
    read-all-stdin
    )
  (begin
    (define (fold-left f acc xs) (if (null? xs) acc (fold-left f (f acc (car xs)) (cdr xs))))
    (define (andmap p xs) (if (null? xs) #t (if (p (car xs)) (andmap p (cdr xs)) #f)))
    (define (memp p xs) (if (null? xs) #f (if (p (car xs)) xs (memp p (cdr xs)))))
    (define (list-head xs n) (if (zero? n) (quote ()) (cons (car xs) (list-head (cdr xs) (- n 1)))))
    (define (%raise-kinded kind a rest) (if (string? a) (raise (%make-error-object/kind a rest kind)) (raise (%make-error-object/kind (string-append (symbol->string a) (string-append ": " (car rest))) (cdr rest) kind))))
    (define (%read-error a . rest) (%raise-kinded (quote read) a rest))
    (define (with-parameters params vals thunk) (let ((olds (map (lambda (p) (p)) params))) (dynamic-wind (lambda () (for-each (lambda (p v) (p v)) params vals)) thunk (lambda () (for-each (lambda (p v) (p v #f)) params olds)))))
    (define %ht-initial-buckets 8)
    (define %ht-load-factor 3)
    (define (make-hash-table) (%make-hash-table (vector 0 (make-vector %ht-initial-buckets (quote ())) #f)))
    (define (make-eq-hash-table) (%make-hash-table (vector 0 (make-vector %ht-initial-buckets (quote ())) #t)))
    (define (hash-table? x) (%hash-table? x))
    (define (%ht-count ht) (vector-ref (%hash-table-spine ht) 0))
    (define (%ht-buckets ht) (vector-ref (%hash-table-spine ht) 1))
    (define (%ht-identity? ht) (vector-ref (%hash-table-spine ht) 2))
    (define (%ht-set-count! ht n) (vector-set! (%hash-table-spine ht) 0 n))
    (define (%ht-set-buckets! ht b) (vector-set! (%hash-table-spine ht) 1 b))
    (define (%ht-hash ht key) (if (%ht-identity? ht) (%eq-hash key) (%hash key)))
    (define (%ht-key=? ht a b) (if (%ht-identity? ht) (eq? a b) (equal? a b)))
    (define (%ht-index ht key nbuckets) (remainder (%ht-hash ht key) nbuckets))
    (define (%ht-assoc ht key al) (if (null? al) #f (if (%ht-key=? ht key (car (car al))) (car al) (%ht-assoc ht key (cdr al)))))
    (define (%ht-remove ht key al) (if (null? al) (quote ()) (if (%ht-key=? ht key (car (car al))) (cdr al) (cons (car al) (%ht-remove ht key (cdr al))))))
    (define (hash-table-ref/default ht key default) (let* ((bs (%ht-buckets ht)) (p (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs)))))) (if p (cdr p) default)))
    (define (hash-table-contains? ht key) (let ((bs (%ht-buckets ht))) (if (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs)))) #t #f)))
    (define (hash-table-ref ht key) (let* ((bs (%ht-buckets ht)) (p (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs)))))) (if p (cdr p) (error "hash-table-ref: key not found" key))))
    (define (hash-table-set! ht key val) (let* ((bs (%ht-buckets ht)) (n (vector-length bs)) (i (%ht-index ht key n)) (al (vector-ref bs i)) (existed (%ht-assoc ht key al))) (vector-set! bs i (cons (cons key val) (if existed (%ht-remove ht key al) al))) (if existed #f (begin (%ht-set-count! ht (+ (%ht-count ht) 1)) (if (> (%ht-count ht) (* %ht-load-factor n)) (%ht-grow! ht) #f)))))
    (define (hash-table-delete! ht key) (let* ((bs (%ht-buckets ht)) (i (%ht-index ht key (vector-length bs))) (al (vector-ref bs i))) (if (%ht-assoc ht key al) (begin (vector-set! bs i (%ht-remove ht key al)) (%ht-set-count! ht (- (%ht-count ht) 1))) #f)))
    (define (%ht-grow! ht) (let* ((old (%ht-buckets ht)) (newn (* 2 (vector-length old))) (newb (make-vector newn (quote ())))) (let loop ((i 0)) (if (< i (vector-length old)) (begin (let bloop ((al (vector-ref old i))) (if (null? al) #f (let* ((kv (car al)) (j (%ht-index ht (car kv) newn))) (vector-set! newb j (cons kv (vector-ref newb j))) (bloop (cdr al))))) (loop (+ i 1))) #f)) (%ht-set-buckets! ht newb)))
    (define (hash-table-size ht) (%ht-count ht))
    (define (%ht-fold-buckets al acc) (if (null? al) acc (cons (cons (car (car al)) (cdr (car al))) (%ht-fold-buckets (cdr al) acc))))
    (define (hash-table->alist ht) (let ((bs (%ht-buckets ht))) (let loop ((i 0) (acc (quote ()))) (if (< i (vector-length bs)) (loop (+ i 1) (%ht-fold-buckets (vector-ref bs i) acc)) acc))))
    (define (hash-table-keys ht) (map car (hash-table->alist ht)))
    (define (hash-table-values ht) (map cdr (hash-table->alist ht)))
    (define (rd-report s n r file) (let* ((why (car r)) (p (rd-fail-pos (cdr r))) (m (cond ((eq? why (quote rd-block-comment)) (cons "unterminated block comment #|" " opened at index")) ((eq? why (quote rd-bar)) (cons "unterminated |identifier|" " opened at index")) ((eq? why (quote rd-unterminated-list)) (cons (string-append "unterminated " (let ((k (char->integer (string-ref s p)))) (cond ((= k 91) "list [") ((and (= k 35) (< (+ p 1) n) (= (char->integer (string-ref s (+ p 1))) 117)) "bytevector #u8(") ((= k 35) "vector #(") (else "list (")))) " opened at index")) ((eq? why (quote rd-unterminated-string)) (cons "unterminated string \"" " opened at index")) ((eq? why (quote rd-char-name)) (cons "unknown character name" #f)) ((eq? why (quote rd-hash-token)) (cons "not a boolean; write #t, #true, #f or #false" #f)) ((eq? why (quote rd-label-duplicate)) (cons "duplicate datum label" #f)) ((eq? why (quote rd-label-unresolved)) (cons "datum label reference has no earlier definition" #f)) ((eq? why (quote rd-label-self)) (cons "datum label cannot be defined as only its own reference" #f)) ((eq? why (quote rd-label)) (cons "malformed datum label" #f)) ((eq? why (quote rd-eof)) (cons "end of input where a datum was expected" ", at index")) ((eq? why (quote rd-unexpected)) (cons "no datum here" ", at index")) ((eq? why (quote rd-rational)) (cons (string-append "rational literal syntax is not supported -- Emit has no " "exact rationals; write 0.5, or (/ 1 2)") #f)) (else (cons "unrecognized syntax" #f)))) (stem (car m)) (at (cdr m))) (cond (file (let ((where (let loop ((i 0) (line 1) (bol 0)) (cond ((>= i p) (string-append file ":" (number->string line) ":" (number->string (+ (- p bol) 1)) ": read: ")) ((char=? (string-ref s i) #\newline) (loop (+ i 1) (+ line 1) (+ i 1))) (else (loop (+ i 1) line bol)))))) (if at (%read-error (string-append where stem)) (%read-error (string-append where stem) (rd-token-at s n p))))) (at (%read-error (quote read) (string-append stem at) p)) (else (%read-error (quote read) stem (rd-token-at s n p))))))
    (define (read-from-string s) (rd-set-more! #f) (let ((n (string-length s)) (st (rd-state #f))) (let ((r (rd-finish st (rd-datum s n (rd-skip-ws s n 0 st) st)))) (if (rd-fail? (cdr r)) (rd-report s n r #f) (car r)))))
    (define (read-all-from-string s) (rd-all s #f #f))
    (define (read-all-from-string-ci s) (rd-all s #t #f))
    (define (read-all-from-source s file) (rd-all s #f file))
    (define (read-all-from-source-ci s file) (rd-all s #t file))
    (define (rd-all s ci file) (rd-set-more! #f) (let ((n (string-length s)) (base (rd-state ci))) (let loop ((i (rd-skip-ws s n 0 base)) (acc (quote ()))) (cond ((rd-fail? i) (rd-report s n (cons (quote rd-block-comment) i) file)) ((< i n) (let* ((st (rd-state-child base)) (r (rd-finish st (rd-datum s n i st)))) (if (rd-fail? (cdr r)) (rd-report s n r file) (loop (rd-skip-ws s n (cdr r) base) (cons (car r) acc))))) (else (reverse acc))))))
    (define (port-closed? p) (%record-ref p 5))
    ))
