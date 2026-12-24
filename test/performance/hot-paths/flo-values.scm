(import (scheme base) (scheme read) (scheme write))

(define (scale n s step)
  (if (= n 0) (list s)
      (scale (- n 1) (* s step) step)))

(define (countdown n)
  (if (= n 0) n (countdown (- n 1))))

(define (rotate n a b sum)
  (if (= n 0) (list a b sum)
      (rotate (- n 1) b (+ a b) (+ sum 0.5))))

(define initial (read (open-input-string "-0.0")))
(write
  (list (eq? initial (car (scale 0 initial 1)))
        (scale 4 initial 1)
        (scale 4 +inf.0 1)
        (scale 4 +nan.0 1)
        (scale 4 0.5 2)
        (scale 4 1 2)
        (rotate 4 1 2 0.0)
        (countdown 200000)
        (guard (condition
                 ((error-object? condition) (error-object-message condition)))
          (apply scale (read (open-input-string "(0)"))))))
(newline)
