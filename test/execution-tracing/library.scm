;;; Tracing inside a library: its own recursion, an export traced in its body, and a
;;; trace-define export, all called from an importing program.
(import (scheme base) (scheme write) (trace-test m))
(write (list (count-down 1) (sq 3) (run-inner)))
(newline)
