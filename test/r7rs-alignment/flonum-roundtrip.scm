;; number->string round-trips over doubles spread across the whole exponent range,
;; subnormals included, and exponent form uses the canonical spelling (design D4a).
(import (scheme base) (scheme inexact) (scheme write))
(define seed 12345)
(define (next!)
  (set! seed (modulo (* seed 48271) 2147483647))
  seed)
(define (spelling-ok? s)
  ;; an exponent form carries a '.', no '+', and no leading exponent zero
  (let loop ([i 0])
    (cond
      [(= i (string-length s)) #t]
      [(char=? (string-ref s i) #\e)
        (let ([rest (substring s (+ i 1) (string-length s))])
          (and (not (char=? (string-ref rest 0) #\+))
               (not (and (char=? (string-ref rest 0) #\-) (char=? (string-ref rest 1) #\0)))
               (not (char=? (string-ref rest 0) #\0))
               (let dot ([j 0]) (and (< j i) (or (char=? (string-ref s j) #\.) (dot (+ j 1)))))))]
      [else (loop (+ i 1))])))
(define failures 0)
(do ([k 0 (+ k 1)]) ((= k 4000))
  (let* ([m (+ 1.0 (/ (next!) 2147483647.0))]
         [e (- (modulo (next!) 2100) 1074)]
         [x (* (if (even? k) m (- m)) (expt 2.0 e))]
         [s (number->string x)])
    (unless (and (or (= x (string->number s)) (not (finite? x))) (spelling-ok? s))
      (set! failures (+ failures 1))
      (write s) (newline))))
(write (list 'failures failures))
(write (map number->string (list 5e-324 (* 3.0 5e-324) 2.2250738585072014e-308)))
(newline)
