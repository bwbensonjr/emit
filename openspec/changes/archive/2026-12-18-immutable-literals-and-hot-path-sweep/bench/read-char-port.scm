;; #259 / P26: 10M explicit-port read-char calls over a 10 MB string port.
(define p (open-input-string (make-string 10000000 #\a)))
(define (loop n) (let ((c (read-char p))) (if (eof-object? c) n (loop (+ n 1)))))
(display (loop 0)) (newline)
