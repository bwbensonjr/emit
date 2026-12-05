;; The extensions are available from (emit base) and (emit char).
(import (scheme base) (scheme write) (emit base) (emit char))
(write (list (fold-left + 0 '(1 2 3)) (read-from-string "(a . b)") (char-general-category #\a)))
(newline)
