(import (scheme base) (scheme write))

(define (sum-steps f n)
  (let loop ((i 0) (sum 0.0))
    (if (= i n) sum (loop (+ i 1) (+ sum (f i))))))

(define (sample value)
  (let ((calls 0))
    (define (step i)
      (set! calls (+ calls 1))
      (if (= i 3) value 0.5))
    (guard (condition
             ((error-object? condition)
              (list (error-object-message condition) calls)))
      (let ((answer (sum-steps step 10)))
        (list answer calls)))))

(write (list (sample 0.5) (sample 2) (sample 'bad)))
(newline)
