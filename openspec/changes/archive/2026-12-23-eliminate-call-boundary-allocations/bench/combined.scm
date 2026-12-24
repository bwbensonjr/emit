(import (scheme base) (scheme write) (bench arity))

(define calls 0)
(define checksum 0)

(define (integrate n f)
  (let loop ((i 0) (sum 0.0))
    (if (= i n)
        sum
        (loop (+ i 1) (+ sum (f i))))))

(define (step i)
  (set! calls (+ calls 1))
  (set! checksum (step9 checksum 1 2 3 4 5 6 i i))
  (if (= i 4) 2 0.5))

(write (list (integrate 10 step) calls checksum))
(newline)
(write
  (guard (condition
           ((error-object? condition) (list (error-object-message condition) calls)))
    (integrate 10 (lambda (i)
                    (set! calls (+ calls 1))
                    (if (= i 3) 'bad 0.5)))))
(newline)
