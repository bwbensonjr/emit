(import (scheme base) (scheme write))
(write
  (let loop ((i 0) (sum 0.0))
    (if (= i 1000000)
        sum
        (loop (+ i 1) (+ sum 0.5)))))
(newline)
