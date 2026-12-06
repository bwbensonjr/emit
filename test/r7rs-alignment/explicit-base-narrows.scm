;; An explicit (scheme base) import sees only R7RS names: the program's own `void` is
;; the only one in scope, and parameterize still works under the standard-only import.
(import (scheme base) (scheme write))
(define (void) 'mine)
(define p (make-parameter 1))
(write (list (void) (parameterize ((p 2)) (p)) (p)))
(newline)
