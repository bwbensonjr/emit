;; An explicit-port read-char loop (issue #259, change immutable-literals-and-hot-path-sweep,
;; design D7): `(read-char p)` calls read-char's minimum + 1 entry, so no call builds a rest
;; list.  test/cross-unit-direct-call-tests.sh pins the call target; this checks the result.
(define n 10000000)
(define p (open-input-string (make-string n #\a)))
(define (count k)
  (let ((c (read-char p)))
    (if (eof-object? c) k (count (if (char=? c #\a) (+ k 1) k)))))
(display (count 0))
(newline)
