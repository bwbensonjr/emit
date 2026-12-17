(define (rep k acc)
  (if (= k 0) acc
      (let ((s (number->string k)))
        (rep (- k 1) (+ acc (string-length (string-append s "-" (symbol->string 'abc))))))))
(display (rep 2000000 0)) (newline)
(define (chars n) (let ((s (make-string n #\a))) (let loop ((i 0) (c 0)) (if (= i n) c (loop (+ i 1) (if (char=? (string-ref s i) #\a) (+ c 1) c))))))
(define (rep2 k r) (if (= k 0) r (rep2 (- k 1) (chars 1000000))))
(display (rep2 30 0)) (newline)
