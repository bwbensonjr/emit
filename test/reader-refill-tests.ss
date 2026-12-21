;;; The reader asks for more input at the end of its buffer (change: reader-input-on-demand,
;;; design D1, D2, D8).  Run from the repo root: chez --libdirs src --script test/reader-refill-tests.ss
;;;
;;; The property: reading an input through a source that delivers it in pieces gives exactly
;;; the result of reading it whole -- the same data, or the same failure code at the same
;;; position.  Each input is split at every position into two pieces, and separately before
;;; every line feed, which is how the standard input port delivers it.  A source answers the
;;; reader's `(rd-more N)` with the latest view when that view is longer than N, appends the
;;; next piece otherwise, and answers #f once the pieces are spent.
;;;
;;; The corpus is every reader input the reader unit tests and the vendored R7RS suite pass to
;;; a reader entry point, plus extracts of the compiler's own source.  The two test files are
;;; searched textually; see inputs-of.
;;;
;;; The stand-ins are the ones test/read-all-tests.ss defines; see its header for why each one
;;; exists.  The port record primitives are emulated with vectors so a string port can be read
;;; with `read` here too.
(define host-open-input-file open-input-file)
(define host-read-char read-char)
(define host-eof-object? eof-object?)
(define host-close-port close-port)
(define host-raise raise)
(define host-truncate truncate)
(define host-string->number string->number)
(define (%set-trap-raiser! thunk) #f)
;;; The prelude defines its own `guard` over Emit primitives, so the host's is captured
;;; here, before the load, as a procedure: (host-try THUNK HANDLER).
(define (host-try thunk handler) (guard (e (#t (handler e))) (thunk)))

(load "src/prelude.scm")

(define (%flo-truncate x) (host-truncate x))
(define (%string->flonum s)
  (cond [(string=? s "inf") +inf.0]
        [(string=? s "-inf") -inf.0]
        [(string=? s "nan") +nan.0]
        [else (host-string->number s)]))
(define (error who . rest) (host-raise (cons 'read-report (cons who rest))))
(define (%read-error who . rest) (host-raise (cons 'read-report (cons who rest))))
;;; A record is a vector whose slot 0 is its type; enough for the port procedures.
(define (%make-record-type name) (list 'record-type name))
(define (%make-record rtd fields) (list->vector (cons rtd fields)))
(define (%record-of-type? x rtd) (and (vector? x) (> (vector-length x) 0) (eq? (vector-ref x 0) rtd)))
(define (%record-ref r i) (vector-ref r (+ i 1)))
(define (%record-set! r i v) (vector-set! r (+ i 1) v))
(define (%eof-object) (eof-object))

(define pass 0)
(define fail 0)
(define (check name got want)
  (if (equal? got want)
      (set! pass (+ pass 1))
      (begin (set! fail (+ fail 1))
             (printf "  [FAIL] ~a\n         got:  ~s\n         want: ~s\n" name got want))))

;;; Without the hook there is nothing to test: say so once rather than failing every case
;;; for the same reason.
(unless (top-level-bound? 'rd-set-more!)
  (printf "reader refill tests\n  [FAIL] the reader has no refill hook (rd-set-more! is unbound)\n")
  (exit 1))

;;; --- the corpus ---------------------------------------------------------------------
(define (file->string path)
  (let ([p (host-open-input-file path)])
    (let loop ([acc '()])
      (let ([c (host-read-char p)])
        (if (host-eof-object? c)
            (begin (host-close-port p) (list->string (reverse acc)))
            (loop (cons c acc)))))))

;;; Every string literal handed straight to a reader entry point, in source order: each
;;; `(NAME "` in the text, with the literal decoded by the prelude's own string reader.
;;; Found textually because neither reader accepts both files whole -- the host refuses
;;; `#u8(`, and the prelude refuses the R7RS suite's rational literals.
(define reader-entry-points
  '("read-from-string" "read-all-from-string" "read-all-from-string-ci"
    "read-all-from-source" "read-all-from-source-ci" "open-input-string"))
(define (inputs-of path)
  (let* ([text (file->string path)] [n (string-length text)])
    (rd-set-more! #f)
    (let loop ([i 0] [acc '()])
      (if (>= i n)
          (reverse acc)
          (let ([hit (let try ([names reader-entry-points])
                       (cond
                         [(null? names) #f]
                         [(rd-match-at? text n i (string-append "(" (car names) " \""))
                           (+ i (string-length (car names)) 3)]
                         [else (try (cdr names))]))])
            (if hit
                (let ([r (rd-string text n hit (- hit 1))])
                  (if (rd-fail? (cdr r)) (loop (+ i 1) acc) (loop (cdr r) (cons (car r) acc))))
                (loop (+ i 1) acc)))))))

;;; COUNT lines of a file, starting with the first line that begins with MARKER.  Anchored
;;; on a definition rather than a line number, so an edit elsewhere does not move it.
(define (lines-from path marker count)
  (let* ([s (file->string path)] [n (string-length s)])
    (let find ([i 0])
      (cond
        [(>= i n) (error 'lines-from "marker not found" marker)]
        [(and (or (= i 0) (char=? (string-ref s (- i 1)) #\newline))
              (rd-match-at? s n i marker))
          (let take ([j i] [left count])
            (cond
              [(= j n) (substring s i j)]
              [(char=? (string-ref s j) #\newline)
                (if (= left 1) (substring s i (+ j 1)) (take (+ j 1) (- left 1)))]
              [else (take (+ j 1) left)]))]
        [else (find (+ i 1))]))))

;;; Extracts of the compiler's own source: the reader's character names, strings, labels and
;;; comments; the include reader, with its quoted characters; and the cross-check sample.  They
;;; are not form-aligned, so some end inside a form and exercise the failure path.
(define source-extracts
  (list (lines-from "src/prelude.scm" "(define (rd-ws? c)" 60)
        (lines-from "src/prelude.scm" "(define (rd-str-esc c)" 80)
        (lines-from "src/prelude.scm" "(define (rd-char-name tok)" 55)
        (lines-from "src/prelude.scm" "(define (rd-report s n r file)" 90)
        (lines-from "src/include-reader.ss" ";" 90)
        (lines-from "src/core.ss" ";" 60)
        (file->string "test/read-all-sample.scm")))

;;; Inputs the corpus files do not hold but the refill boundaries need: a construct opened at
;;; the very end of a piece, each lexeme a refill can fall inside, and a trailing #\.
(define boundary-inputs
  '("#|a|# b" "#| #| |# |# x" "#;a b" "(a #;b)" "#!fold-case ABC #!no-fold-case DEF"
    "#!fold-cas" "#0=(a . #0#)" "(#1=x #1#)" "#u8(1 2 3)" "#(a #(b))" "\"a\\\n   b\""
    "\"a\\x41;b\"" "|a\\|b|" "#\\x41 #\\space #\\a" "#\\" "#" "'a `(b ,c ,@d)" "(a . b)"
    "(a . b c)" "#t #true #f #false #tx" "#x1F #e1.0 #i3 1/2" "+inf.0 -nan.0" ")"
    "(a\r\nb)" "; only a comment" "(a" "\"abc" "#|" "|ab" "abc\n" ""))

(define corpus
  (append (inputs-of "test/read-all-tests.ss")
          (inputs-of "test/r7rs/r7rs-tests.scm")
          boundary-inputs
          source-extracts))

;;; --- reading through a source ---------------------------------------------------------
;;; A source over PIECES: (view) is the latest view, and (more N) is the reader's hook.
(define (make-source pieces)
  (let ([latest (car pieces)] [rest (cdr pieces)] [calls 0])
    (define (more n)
      (set! calls (+ calls 1))
      (cond
        [(> (string-length latest) n) latest]
        [(null? rest) #f]
        [else (set! latest (string-append latest (car rest))) (set! rest (cdr rest)) (more n)]))
    (list (lambda () latest) more (lambda () calls))))
(define (source-view src) ((car src)))
(define (source-more src) (cadr src))

;;; Every top-level datum, as rd-all reads them, through SRC.  The result is (ok DATUM ...),
;;; (fail REASON POSITION), or (raised CONDITION) if the reader escaped by raising.
(define (read-through src)
  (host-try
    (lambda ()
    (rd-set-more! (source-more src))
    (let ([base (rd-state #f)])
      (let loop ([i 0] [acc '()])
        (let* ([s (source-view src)] [j (rd-skip-ws s (string-length s) i base)])
          (cond
            [(rd-fail? j) (list 'fail 'rd-block-comment (rd-fail-pos j))]
            [(< j (string-length (source-view src)))
              (let* ([s (source-view src)]
                     [st (rd-state-child base)]
                     [r (rd-finish st (rd-datum s (string-length s) j st))])
                (if (rd-fail? (cdr r))
                    (list 'fail (car r) (rd-fail-pos (cdr r)))
                    (loop (cdr r) (cons (car r) acc))))]
            [else (cons 'ok (reverse acc))])))))
    (lambda (e) (list 'raised (if (condition? e) (condition-message e) e)))))

(define (whole text) (read-through (make-source (list text))))
(define (split-at text k) (list (substring text 0 k) (substring text k (string-length text))))
;;; TEXT cut before every line feed: "a\nb\n" -> ("a" "\nb" "\n").
(define (split-before-lines text)
  (let loop ([i 0] [start 0] [acc '()])
    (cond
      [(= i (string-length text)) (reverse (cons (substring text start i) acc))]
      [(and (char=? (string-ref text i) #\newline) (> i 0))
        (loop (+ i 1) i (cons (substring text start i) acc))]
      [else (loop (+ i 1) start acc)])))

(printf "reader refill tests\n")
(printf "  corpus: ~a inputs, ~a characters\n" (length corpus)
        (apply + (map string-length corpus)))

(let ([splits 0])
  (for-each
    (lambda (text)
      (let ([want (whole text)])
        (let loop ([k 0])
          (when (<= k (string-length text))
            (set! splits (+ splits 1))
            (check (list 'split-at k text) (read-through (make-source (split-at text k))) want)
            (loop (+ k 1))))
        (check (list 'split-before-lines text)
               (read-through (make-source (split-before-lines text)))
               want)))
    corpus)
  (printf "  ~a two-piece splits and ~a line splits compared\n" splits (length corpus)))

;;; Every piece delivered one character at a time: the finest a source can be.
(for-each
  (lambda (text)
    (check (list 'one-character-pieces text)
           (read-through (make-source (cons "" (map string (string->list text)))))
           (whole text)))
  boundary-inputs)

;;; --- the source does not outlive its read (design D2) ---------------------------------
(define (report-kind e) (and (pair? e) (eq? (car e) 'read-report) (car e)))
;;; A read through a source that raises leaves the source installed, because nothing ran
;;; after the raise.  The next entry point must replace it: a string read that reaches the
;;; end of its text reports the unterminated list rather than asking the dead source.
(let* ([calls 0]
       [raising (lambda (n) (set! calls (+ calls 1)) (host-raise 'source-failed))])
  (check 'raise-inside-a-read
         (host-try (lambda () (rd-set-more! raising) (rd-datum "(a" 2 0 (rd-state #f)))
                   (lambda (e) e))
         'source-failed)
  (let ([before calls])
    (check 'string-read-after-a-raise
           (host-try (lambda () (read-from-string "(a")) report-kind)
           'read-report)
    (check 'string-read-after-a-raise-does-not-refill calls before)
    (check 'string-port-read-after-a-raise
           (host-try (lambda () (rd-set-more! raising) (read (open-input-string "(b")))
                     report-kind)
           'read-report)
    (check 'string-port-read-after-a-raise-does-not-refill calls before)))

(printf "  ~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
