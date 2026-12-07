;;; A program that does not import (emit trace) carries none of it.
(import (scheme base) (scheme write))
(write (list 1 2))
(newline)
