;; Variadic string-append through apply (issue #254, change immutable-literals-and-hot-path-sweep,
;; design D6): each piece is copied once, so time per character stays flat as the piece count
;; doubles.  The 1,000/2,000/4,000 ten-character inputs are those of the change's
;; bench/apply-append.scm baseline; timing is measured by hand (test/performance/README.md), and
;; this fixture checks the results, including the zero- and one-argument cases.
(define piece "abcdefghij")
(define (pieces n)
  (let loop ((i 0) (acc '())) (if (= i n) acc (loop (+ i 1) (cons piece acc)))))
(define (check n reps)
  (let ((ps (pieces n)) (len (* 10 n)))
    (let loop ((r 0) (ok #t))
      (if (= r reps)
          ok
          (let ((s (apply string-append ps)))
            (loop (+ r 1)
                  (and ok
                       (= (string-length s) len)
                       (string=? (substring s (- len 10) len) piece)
                       (string=? (substring s 0 10) piece))))))))
(for-each (lambda (n) (display n) (display " ") (display (check n 50)) (newline))
          '(1000 2000 4000))
(define multi (apply string-append (list "é" "x" "λ")))
(display (string=? multi "éxλ")) (display " ") (display (string-length multi)) (newline)
(display (string-length (apply string-append '()))) (newline)
(display (let ((s (string #\a))) (eq? s (apply string-append (list s))))) (newline)
(display (guard (e (#t 'error)) (apply string-append (list "a" 1 "b")))) (newline)
