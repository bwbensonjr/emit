;;; Time the reader under Chez: rd-all over the assembled compiler source.
;;; Usage (from the repository root): chez --script bench/read-time-chez.ss
;;; Each sample is 10 reads, so the millisecond clock resolves it.
;;; The stand-ins are the ones test/read-all-tests.ss defines before loading the prelude.
(define host-open-input-file open-input-file)
(define host-read-char read-char)
(define host-eof-object? eof-object?)
(define host-close-port close-port)
(define host-truncate truncate)
(define host-string->number string->number)
(define host-raise raise)
(define (%set-trap-raiser! thunk) #f)
(load "src/prelude.scm")
(define (%flo-truncate x) (host-truncate x))
(define (%string->flonum s)
  (cond [(string=? s "inf") +inf.0]
        [(string=? s "-inf") -inf.0]
        [(string=? s "nan") +nan.0]
        [else (host-string->number s)]))
(define (%read-error who . rest) (host-raise (cons 'read-report (cons who rest))))

(define path "build/embed.scm")
(define text
  (let ([p (host-open-input-file path)])
    (let loop ([acc '()])
      (let ([c (host-read-char p)])
        (if (host-eof-object? c)
            (begin (host-close-port p) (list->string (reverse acc)))
            (loop (cons c acc)))))))

(define (time-once)
  (collect)
  (let* ([t0 (real-time)]
         [forms (let loop ([k 1] [f (read-all-from-string text)])
                  (if (= k 10) f (loop (+ k 1) (read-all-from-string text))))]
         [t1 (real-time)])
    (cons (/ (- t1 t0) 10.0) (length forms))))

(define results (let loop ([k 0] [acc '()]) (if (= k 7) acc (loop (+ k 1) (cons (time-once) acc)))))
(define sorted (sort < (map car results)))
(printf "read ~a under Chez: ~a chars, ~a forms, median ms ~a\n"
        path (string-length text) (cdr (car results)) (list-ref sorted 3))
