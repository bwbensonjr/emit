;;; char.sld -- Unicode-aware R7RS-small (scheme char), Unicode 17.0.0.
(define-library (scheme char)
  (import (scheme base))
  (export
    char-alphabetic? char-numeric? char-whitespace? char-upper-case? char-lower-case?
    digit-value char-upcase char-downcase char-foldcase char-ci=? char-ci<? char-ci>?
    char-ci<=? char-ci>=? string-upcase string-downcase string-foldcase string-ci=?
    string-ci<? string-ci>? string-ci<=? string-ci>=?)
  (include "char-data.scm")
  (begin
    ;; Flat vectors keep generated source compact.  These searches use entry indexes,
    ;; not raw vector indexes, so every midpoint is aligned to an entry boundary.
    (define (uc-in-ranges? table cp)
      (let loop ((lo 0) (hi (- (quotient (vector-length table) 2) 1)))
        (if (> lo hi)
            #f
            (let* ((mid (quotient (+ lo hi) 2))
                   (i (* mid 2))
                   (a (vector-ref table i))
                   (b (vector-ref table (+ i 1))))
              (cond
                ((< cp a) (loop lo (- mid 1)))
                ((> cp b) (loop (+ mid 1) hi))
                (else #t))))))

    (define (uc-full-map-index table cp)
      (let loop ((lo 0) (hi (- (quotient (vector-length table) 3) 1)))
        (if
          (> lo hi)
          #f
          (let* ((mid (quotient (+ lo hi) 2)) (i (* mid 3)) (key (vector-ref table i)))
            (cond
              ((< cp key) (loop lo (- mid 1)))
              ((> cp key) (loop (+ mid 1) hi))
              (else i))))))

    (define (char-alphabetic? ch)
      (uc-in-ranges? %unicode-alphabetic (char->integer ch)))
    (define (char-numeric? ch) (uc-in-ranges? %unicode-decimal (char->integer ch)))
    (define (char-whitespace? ch)
      (uc-in-ranges? %unicode-whitespace (char->integer ch)))
    (define (char-upper-case? ch) (uc-in-ranges? %unicode-uppercase (char->integer ch)))
    (define (char-lower-case? ch) (uc-in-ranges? %unicode-lowercase (char->integer ch)))

    (define (digit-value ch)
      (let ((cp (char->integer ch)))
        (let loop ((lo 0) (hi (- (vector-length %unicode-digit-zeroes) 1)))
          (if (> lo hi)
              #f
              (let* ((mid (quotient (+ lo hi) 2))
                     (zero (vector-ref %unicode-digit-zeroes mid)))
                (cond
                  ((< cp zero) (loop lo (- mid 1)))
                  ((> cp (+ zero 9)) (loop (+ mid 1) hi))
                  (else (- cp zero))))))))

    (define (uc-simple table ch)
      (let ((cp (char->integer ch)))
        (let loop ((lo 0) (hi (- (quotient (vector-length table) 2) 1)))
          (if (> lo hi)
              ch
              (let* ((mid (quotient (+ lo hi) 2))
                     (i (* mid 2))
                     (key (vector-ref table i)))
                (cond
                  ((< cp key) (loop lo (- mid 1)))
                  ((> cp key) (loop (+ mid 1) hi))
                  (else (integer->char (vector-ref table (+ i 1))))))))))
    (define (char-upcase ch) (uc-simple %unicode-simple-up ch))
    (define (char-downcase ch) (uc-simple %unicode-simple-down ch))
    (define (char-foldcase ch) (uc-simple %unicode-simple-fold ch))

    (define (uc-char-chain op a b rest)
      (let ((fa (char->integer (char-foldcase a)))
            (fb (char->integer (char-foldcase b))))
        (if (not (op fa fb))
            #f
            (if (null? rest) #t (uc-char-chain op b (car rest) (cdr rest))))))
    (define (char-ci=? a b . rest) (uc-char-chain = a b rest))
    (define (char-ci<? a b . rest) (uc-char-chain < a b rest))
    (define (char-ci>? a b . rest) (uc-char-chain > a b rest))
    (define (char-ci<=? a b . rest) (uc-char-chain <= a b rest))
    (define (char-ci>=? a b . rest) (uc-char-chain >= a b rest))

    ;; Prepend one forward mapping to a reverse accumulator.  Each output scalar is
    ;; consed exactly once; the final reverse/list->string makes construction linear.
    (define (uc-prepend-reversed scalars i end acc)
      (if (= i end)
          acc
          (uc-prepend-reversed scalars
                               (+ i 1)
                               end
                               (cons (integer->char (vector-ref scalars i)) acc))))
    (define (uc-string-map table scalars s)
      (let ((length (string-length s)))
        (let loop ((i 0) (acc '()))
          (if (= i length)
              (list->string (reverse acc))
              (let* ((ch (string-ref s i))
                     (index (uc-full-map-index table (char->integer ch))))
                (if index
                    (let ((start (vector-ref table (+ index 1)))
                          (width (vector-ref table (+ index 2))))
                      (loop (+ i 1)
                            (uc-prepend-reversed scalars start (+ start width) acc)))
                    (loop (+ i 1) (cons ch acc))))))))
    (define (string-upcase s)
      (uc-string-map %unicode-full-up %unicode-full-up-scalars s))
    (define (string-downcase s)
      (uc-string-map %unicode-full-down %unicode-full-down-scalars s))
    (define (string-foldcase s)
      (uc-string-map %unicode-full-fold %unicode-full-fold-scalars s))

    (define (uc-string-chain op a b rest)
      (if (not (op (string-foldcase a) (string-foldcase b)))
          #f
          (if (null? rest) #t (uc-string-chain op b (car rest) (cdr rest)))))
    ;; Zero or one string compares true, as the (scheme base) comparisons do
    ;; (change: add-srfi-152-strings).
    (define (uc-string-chain-list op ss)
      (if (or (null? ss) (null? (cdr ss)))
          #t
          (uc-string-chain op (car ss) (cadr ss) (cddr ss))))
    (define (string-ci=? . ss) (uc-string-chain-list string=? ss))
    (define (string-ci<? . ss) (uc-string-chain-list string<? ss))
    (define (string-ci>? . ss) (uc-string-chain-list string>? ss))
    (define (string-ci<=? . ss) (uc-string-chain-list string<=? ss))
    (define (string-ci>=? . ss) (uc-string-chain-list string>=? ss))))
