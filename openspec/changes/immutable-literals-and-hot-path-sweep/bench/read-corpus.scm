;; #263 / P12: read every datum of the reader-bench corpus from stdin.
(display (length (read-all-from-string (read-string 4000000)))) (newline)
