(import (scheme base) (scheme write) (bench arity))
(write
  (let loop ((i 0) (sum 0))
    (if (= i 10000000)
        sum
        (loop (+ i 1) (step9 sum 1 2 3 4 5 6 i i)))))
(newline)
