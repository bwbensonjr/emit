;; #291: read N datums from fresh string ports.  MODE `read` calls `read`,
;; `readchar` calls `read-char` (the control: same port, no global store),
;; `rfs` calls `read-from-string`.  Usage: read-loop N MODE
(import (scheme base) (scheme write) (scheme read) (scheme process-context) (emit base))
(define n (string->number (cadr (command-line))))
(define mode (string->symbol (car (cddr (command-line)))))
(let loop ((i 0))
  (if (< i n)
      (begin
        (case mode
          ((read) (read (open-input-string "12345")))
          ((readchar) (read-char (open-input-string "12345")))
          ((rfs) (read-from-string "12345")))
        (loop (+ i 1)))
      (begin (write i) (newline))))
