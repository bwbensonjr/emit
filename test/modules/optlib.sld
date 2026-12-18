;;; optlib.sld -- exports for the optional-argument entry (change:
;;; immutable-literals-and-hot-path-sweep, design D7).  `opt-first` only takes its rest
;;; list apart, so its export row carries an optional-entry label; `rest-escapes` returns
;;; the list itself, so it keeps the general entry; `probe` calls two eligible (scheme base)
;;; procedures with their optional argument from inside a user library.
(define-library (optlib)
  (import (scheme base))
  (export opt-first rest-escapes probe)
  (begin
    (define (opt-first x . r) (if (null? r) x (car r)))
    (define (rest-escapes x . r) r)
    (define (probe p) (list (number->string 255 16) (peek-char p)))))
