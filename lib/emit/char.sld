;;; char.sld -- (emit char), Emit's character extensions (change: r7rs-small-alignment,
;;; design D11).  R7RS-small has no general-category procedure, so it is not exported by
;;; (scheme char).  This library includes only the generated Unicode 17.0.0
;;; general-category table, which (scheme char) does not read, so a cold cache compiles
;;; each table once.
(define-library (emit char)
  (import (scheme base))
  (export char-general-category)
  (include "../scheme/char-category.scm")
  (begin
    (define (char-general-category ch)
      (let ((cp (char->integer ch)))
        (let loop ((lo 0)
                   (hi (- (quotient (vector-length %unicode-general-category) 3) 1)))
          (if (> lo hi)
              'Cn
              (let* ((mid (quotient (+ lo hi) 2))
                     (i (* mid 3))
                     (a (vector-ref %unicode-general-category i))
                     (b (vector-ref %unicode-general-category (+ i 1))))
                (cond
                  ((< cp a) (loop lo (- mid 1)))
                  ((> cp b) (loop (+ mid 1) hi))
                  (else (vector-ref %unicode-category-names
                                    (vector-ref %unicode-general-category
                                                (+ i 2))))))))))))
