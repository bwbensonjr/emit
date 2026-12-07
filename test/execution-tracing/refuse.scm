;;; trace refuses a binding this program does not own; the program never runs.
(import (scheme base) (scheme write) (emit trace))
(display "ran")
(trace list-tail)
