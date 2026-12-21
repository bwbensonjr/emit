;;; file.sld -- GENERATED from src/prelude.scm by tools/gen-scheme-base.ss
;;; -- DO NOT EDIT BY HAND.  Edit src/prelude.scm (or the partition in
;;; src/prelude-surface.scm) and regenerate; guarded by
;;; test/scheme-base-gen-check.sh.
;;;
;;; One member of the prelude's partition: the definitions the declaration
;;; homes here, exporting the declared public ones.  Private helpers and the
;;; derived-form macros stay in the body, where the exported procedures still
;;; call them.  One export per line, so a surface change is a reviewable
;;; one-line diff.
(define-library (scheme file)
  (import (scheme base))
  (import (emit internal))
  (export
    open-input-file
    open-output-file
    open-binary-input-file
    open-binary-output-file
    with-output-to-file
    with-input-from-file
    call-with-output-file
    call-with-input-file
    file-exists?
    delete-file
    )
  (begin
    (define (%raise-kinded kind a rest) (if (string? a) (raise (%make-error-object/kind a rest kind)) (raise (%make-error-object/kind (string-append (symbol->string a) (string-append ": " (car rest))) (cdr rest) kind))))
    (define (%file-error a . rest) (%raise-kinded (quote file) a rest))
    (define (open-input-file path) (let ((s (%file-source-open path #f))) (cond ((string? s) (%make-port #f #t s 0 #f #f)) (s (let ((p (%make-port #f #t "" 0 #f #f))) (%record-set! p 4 (cons (%file-source p s) s)) p)) (else (%file-error (quote open-input-file) "cannot open file for input" path)))))
    (define (open-output-file path) (let ((h (%port-open-output-file path))) (if h (%make-port h #f #f 0 #f #f) (%file-error (quote open-output-file) "cannot open file for output" path))))
    (define (open-binary-input-file path) (let ((bv (%file-source-open path #t))) (cond ((bytevector? bv) (%make-binary-port #t bv 0 #f)) (bv (let ((p (%make-binary-port #t (make-bytevector 0 0) 0 #f))) (%record-set! p 4 (cons (%file-source p bv) bv)) p)) (else (%file-error (quote open-binary-input-file) "cannot open file for input" path)))))
    (define (open-binary-output-file path) (if (%write-file-bytes path (make-bytevector 0 0) 0) (%make-binary-port #f (make-bytevector 16 0) 0 path) (%file-error (quote open-binary-output-file) "cannot open file for output" path)))
    (define (with-output-to-file path thunk) (let ((p (open-output-file path)) (saved (current-output-port))) (dynamic-wind (lambda () (current-output-port p)) thunk (lambda () (current-output-port saved #f) (close-port p)))))
    (define (with-input-from-file path thunk) (let ((p (open-input-file path)) (saved (current-input-port))) (dynamic-wind (lambda () (current-input-port p)) thunk (lambda () (current-input-port saved #f) (close-port p)))))
    (define (call-with-output-file path proc) (call-with-port (open-output-file path) proc))
    (define (call-with-input-file path proc) (call-with-port (open-input-file path) proc))
    (define (file-exists? path) (%file-exists? path))
    (define (delete-file path) (if (%delete-file path) (if #f #f) (%file-error (quote delete-file) "cannot delete file" path)))
    ))
