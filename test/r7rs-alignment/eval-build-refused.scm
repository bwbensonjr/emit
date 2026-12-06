;; emit build refuses a program that references eval; emit run provides it.
(import (scheme base) (scheme write) (scheme eval))
(write (eval '(+ 1 2) (environment '(scheme base))))
(newline)
