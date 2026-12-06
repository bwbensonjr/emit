(import (scheme base) (scheme write))
(define (f . xs) xs)
(write (apply f 1 (list 2 3)))
