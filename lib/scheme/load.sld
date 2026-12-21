;;; load.sld -- GENERATED from src/prelude.scm by tools/gen-scheme-base.ss
;;; -- DO NOT EDIT BY HAND.  Edit src/prelude.scm (or the partition in
;;; src/prelude-surface.scm) and regenerate; guarded by
;;; test/scheme-base-gen-check.sh.
;;;
;;; One member of the prelude's partition: the definitions the declaration
;;; homes here, exporting the declared public ones.  Private helpers and the
;;; derived-form macros stay in the body, where the exported procedures still
;;; call them.  One export per line, so a surface change is a reviewable
;;; one-line diff.
(define-library (scheme load)
  (import (scheme base))
  (import (scheme read))
  (import (scheme file))
  (import (emit internal))
  (export
    load
    )
  (begin
    (define (%raise-kinded kind a rest) (if (string? a) (raise (%make-error-object/kind a rest kind)) (raise (%make-error-object/kind (string-append (symbol->string a) (string-append ": " (car rest))) (cdr rest) kind))))
    (define (%read-error a . rest) (%raise-kinded (quote read) a rest))
    (define (rd-report s n r file) (let* ((why (car r)) (p (rd-fail-pos (cdr r))) (m (cond ((eq? why (quote rd-block-comment)) (cons "unterminated block comment #|" " opened at index")) ((eq? why (quote rd-bar)) (cons "unterminated |identifier|" " opened at index")) ((eq? why (quote rd-unterminated-list)) (cons (string-append "unterminated " (let ((k (char->integer (string-ref s p)))) (cond ((= k 91) "list [") ((and (= k 35) (< (+ p 1) n) (= (char->integer (string-ref s (+ p 1))) 117)) "bytevector #u8(") ((= k 35) "vector #(") (else "list (")))) " opened at index")) ((eq? why (quote rd-unterminated-string)) (cons "unterminated string \"" " opened at index")) ((eq? why (quote rd-char-name)) (cons "unknown character name" #f)) ((eq? why (quote rd-hash-token)) (cons "not a boolean; write #t, #true, #f or #false" #f)) ((eq? why (quote rd-label-duplicate)) (cons "duplicate datum label" #f)) ((eq? why (quote rd-label-unresolved)) (cons "datum label reference has no earlier definition" #f)) ((eq? why (quote rd-label-self)) (cons "datum label cannot be defined as only its own reference" #f)) ((eq? why (quote rd-label)) (cons "malformed datum label" #f)) ((eq? why (quote rd-eof)) (cons "end of input where a datum was expected" ", at index")) ((eq? why (quote rd-unexpected)) (cons "no datum here" ", at index")) ((eq? why (quote rd-rational)) (cons (string-append "rational literal syntax is not supported -- Emit has no " "exact rationals; write 0.5, or (/ 1 2)") #f)) (else (cons "unrecognized syntax" #f)))) (stem (car m)) (at (cdr m))) (cond (file (let ((where (let loop ((i 0) (line 1) (bol 0)) (cond ((>= i p) (string-append file ":" (number->string line) ":" (number->string (+ (- p bol) 1)) ": read: ")) ((char=? (string-ref s i) #\newline) (loop (+ i 1) (+ line 1) (+ i 1))) (else (loop (+ i 1) line bol)))))) (if at (%read-error (string-append where stem)) (%read-error (string-append where stem) (rd-token-at s n p))))) (at (%read-error (quote read) (string-append stem at) p)) (else (%read-error (quote read) stem (rd-token-at s n p))))))
    (define (%read-port p file) (%port-compact! p) (rd-set-more! (%port-more p)) (let* ((st (rd-state-from-cell (%record-ref p 6))) (s (%port-buf p)) (i (rd-skip-ws s (string-length s) (%record-ref p 3) st)) (r (cond ((rd-fail? i) (cons (quote rd-block-comment) i)) ((< i (string-length (%port-buf p))) (let ((s (%port-buf p))) (rd-finish st (rd-datum s (string-length s) i st)))) (else #f)))) (rd-set-more! #f) (cond ((not r) (%record-set! p 3 i) (eof-object)) ((rd-fail? (cdr r)) (let ((s (%port-buf p))) (rd-report s (string-length s) r file))) (else (%record-set! p 3 (cdr r)) (car r)))))
    (define %load-path "")
    (define (%load-resolve filename) (if (or (string=? filename "") (char=? (string-ref filename 0) #\/)) filename (let loop ((i (- (string-length %load-path) 1))) (cond ((< i 0) filename) ((char=? (string-ref %load-path i) #\/) (string-append (substring %load-path 0 (+ i 1)) filename)) (else (loop (- i 1)))))))
    (define (%load-check result path) (if (eq? (car result) (quote error)) (error (cdr result)) (cdr result)))
    (define (%load-render form) (let ((out (open-output-string))) (call-with-port out (lambda (p) (write form p) (get-output-string p)))))
    (define (%load-result result text path) (let ((status (car result))) (cond ((eq? status (quote ok)) (%load-invoke (cdr result)) (if #f #f)) ((eq? status (quote syntax)) (if #f #f)) ((eq? status (quote import)) (for-each (lambda (entry) (%load-check (%load-request 3 (car entry) path) path) (%load-invoke (cdr entry))) (cdr result)) (%load-check (%load-request 2 text path) path) (if #f #f)) ((eq? status (quote splice)) (let drain () (let ((next (%load-request 4 "" path))) (if (eq? (car next) (quote done)) (if #f #f) (begin (if (eq? (car next) (quote text)) (%load-evaluate (cdr next) path) (%load-result next "" path)) (drain)))))) (else (%load-check result path) (if #f #f)))))
    (define (%load-evaluate text path) (%load-result (%load-request 1 text path) text path))
    (define (%load-form-start port) (rd-set-more! #f) (let* ((s (%port-buf port)) (n (string-length s)) (i (rd-skip-ws s n (%record-ref port 3) (rd-state #f)))) (and (not (rd-fail? i)) (< i n) i)))
    (define (%load-count-lines s from to line) (if (>= from to) line (%load-count-lines s (+ from 1) to (if (char=? (string-ref s from) #\newline) (+ line 1) line))))
    (define (%load-render-located form path line) (%load-render (if (or (not line) (and (pair? form) (memq (car form) (quote (import define-library))))) form (list (quote begin) (list (quote %form-location) path line) form))))
    (define (%load-reraise path obj) (raise (if (error-object? obj) (%make-error-object/kind (string-append "load: " (%load-file-prefix path (error-object-message obj)) (error-object-message obj)) (error-object-irritants obj) (%error-object-kind obj)) obj)))
    (define (%load-file-prefix path message) (let ((k (+ (string-length path) 1))) (if (and (>= (string-length message) k) (string=? (substring message 0 k) (string-append path ":"))) "" (string-append path ": "))))
    (define (%load-definition? form) (and (pair? form) (memq (car form) (quote (define define-values define-record-type define-syntax))) #t))
    (define (%load-run-add run form path line) (if line (cons form (cons (list (quote %form-location) path line) run)) (cons form run)))
    (define (%load-flush-run run path) (if (pair? run) (%load-evaluate (%load-render (cons (quote begin) (reverse run))) path)))
    (define (%load-read-after-run port path run) (if (null? run) (%read-port port path) (guard (e (#t (%load-flush-run run path) (%form-location "" 0) (raise e))) (%read-port port path))))
    (define (%open-input-file-whole path) (let ((s (%read-file path))) (if s (%make-port #f #t s 0 #f #f) (open-input-file path))))
    (define (load . args) (if (not (= (length args) 1)) (error (quote load) "expected one filename; environment argument unsupported") (if (not (string? (car args))) (error (quote load) "filename must be a string" (car args)) (let ((path (%load-resolve (car args))) (saved-path %load-path) (port #f)) (guard (obj (else (%load-reraise path obj))) (dynamic-wind (lambda () (%load-check (%load-request 0 "" path) path) (set! %load-path path)) (lambda () (set! port (%open-input-file-whole path)) (let loop ((at 0) (line 1) (run (quote ()))) (%form-location "" 0) (let* ((start (%load-form-start port)) (line (if start (%load-count-lines (%port-buf port) at start line) line)) (form (%load-read-after-run port path run))) (cond ((eof-object? form) (%load-flush-run run path) (%form-location "" 0) (if #f #f)) ((%load-definition? form) (loop (or start at) line (%load-run-add run form path (and start line)))) (else (%load-flush-run run path) (%load-evaluate (%load-render-located form path (and start line)) path) (loop (or start at) line (quote ()))))))) (lambda () (if port (close-input-port port)) (set! %load-path saved-path) (%load-check (%load-request 5 "" path) path))))))))
    ))
