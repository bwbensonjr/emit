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
;;; A file source (change: repl-memory-and-streaming-file-ports, design D6) is checked the
;;; same way, in bytes: the input's UTF-8 is delivered in chunks, and each refill appends only
;;; whole characters, carrying an incomplete sequence's bytes to the next, as the runtime's
;;; %input-refill does.  Chunks of 64 KiB, the runtime's size, run over files larger than one
;;; chunk; two-chunk splits fall at every byte of every corpus input, so inside every 2-, 3-
;;; and 4-byte character it holds.
;;;
;;; The last section drives the prompt's form reader, mode 31 of src/repl-core.ss (design D6),
;;; over a port fed a line at a time, as the standard input port is.  Its procedures are taken
;;; from that file itself, so this checks the source the next regeneration compiles.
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
(define host-read read)
(define host-eval eval)
(define (%set-trap-raiser! thunk) #f)
;;; The prelude defines its own `guard` over Emit primitives, so the host's is captured
;;; here, before the load, as a procedure: (host-try THUNK HANDLER).
(define (host-try thunk handler) (guard (e (#t (handler e))) (thunk)))
;;; The prelude redefines these over Emit primitives; the file source needs the host's.
(define host-string->utf8 string->utf8)
(define host-utf8->string utf8->string)
(define host-bytevector-copy! bytevector-copy!)
(define host-make-bytevector make-bytevector)
(define host-bytevector-length bytevector-length)
(define host-bytevector-u8-ref bytevector-u8-ref)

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

;;; Inputs holding a character of each UTF-8 width, in each lexical context the reader
;;; decodes: a string, a character literal, a |symbol|, a bare symbol, and a comment.
(define multibyte-inputs
  '("\"\x3bb;\x20ac;\x1d11e;\"" "(\x3bb; x)" "#\\\x3bb; #\\\x20ac; #\\\x1d11e;" "|a\x1d11e;b|"
    "\x3bb;\x20ac;\x1d11e;" "; \x2014; a dash\n(a)" "#| \x20ac; |# \x1d11e;"))

(define corpus
  (append (inputs-of "test/read-all-tests.ss")
          (inputs-of "test/r7rs/r7rs-tests.scm")
          boundary-inputs
          multibyte-inputs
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

;;; --- a file source (change: repl-memory-and-streaming-file-ports, design D6) ------------
;;; The length of the longest prefix of BV[0, N) that is whole UTF-8 sequences, stepping by
;;; each lead byte's length as the runtime's utf8_whole_prefix does.
(define (utf8-whole-prefix bv n)
  (let loop ([i 0])
    (if (>= i n)
        i
        (let* ([b (host-bytevector-u8-ref bv i)]
               [len (cond [(< b #x80) 1] [(< b #xE0) 2] [(< b #xF0) 3] [else 4])])
          (if (<= (+ i len) n) (loop (+ i len)) i)))))
;;; BV[START, END) as a new bytevector.
(define (bytes-slice bv start end)
  (let ([out (host-make-bytevector (- end start))])
    (host-bytevector-copy! bv start out 0 (- end start))
    out))
;;; A source over TEXT's UTF-8, read in chunks: the Kth refill reads (CHUNK K) bytes.  Each
;;; refill appends the whole characters of the carried bytes and the chunk, and carries the
;;; rest; at end of input the carried bytes are appended as they are.  The third procedure
;;; answers how many refills read bytes.
(define (make-file-source text chunk)
  (let* ([bv (host-string->utf8 text)]
         [n (host-bytevector-length bv)]
         [pos 0]
         [carry (host-make-bytevector 0)]
         [latest ""]
         [reads 0]
         [eof #f])
    (define (refill)
      (cond
        [eof #f]
        [(= pos n) (set! eof #t)
                   (and (> (host-bytevector-length carry) 0)
                        (begin (set! latest (string-append latest (host-utf8->string carry)))
                               #t))]
        [else
          (let* ([take (min (chunk reads) (- n pos))]
                 [have (host-make-bytevector (+ (host-bytevector-length carry) take))])
            (host-bytevector-copy! carry 0 have 0 (host-bytevector-length carry))
            (host-bytevector-copy! bv pos have (host-bytevector-length carry) take)
            (set! pos (+ pos take))
            (set! reads (+ reads 1))
            (let ([w (utf8-whole-prefix have (host-bytevector-length have))])
              (set! latest
                (string-append latest (host-utf8->string (bytes-slice have 0 w))))
              (set! carry (bytes-slice have w (host-bytevector-length have))))
            #t)]))
    (define (more n)
      (cond
        [(> (string-length latest) n) latest]
        [(refill) (more n)]
        [else #f]))
    (list (lambda () latest) more (lambda () reads))))
(define (file-source-reads src) ((caddr src)))
(define file-chunk 65536)

;;; Two chunks, split at every byte of every corpus input.
(let ([splits 0])
  (for-each
    (lambda (text)
      (let ([want (whole text)] [n (host-bytevector-length (host-string->utf8 text))])
        (let loop ([k 0])
          (when (<= k n)
            (set! splits (+ splits 1))
            (check (list 'file-split-at-byte k text)
                   (read-through (make-file-source text (lambda (i) (if (= i 0) k n))))
                   want)
            (loop (+ k 1))))))
    corpus)
  (printf "  ~a two-chunk byte splits compared\n" splits))

;;; A 64 KiB chunk boundary inside a character of each width, after each of its leading
;;; bytes, in each context of multibyte-inputs: a filler comment line puts the character's
;;; first byte K bytes before the boundary.
(define (filler bytes)
  (string-append ";" (make-string (- bytes 2) #\a) "\n"))
(define (utf8-length s) (host-bytevector-length (host-string->utf8 s)))
(let ([cases 0])
  (for-each
    (lambda (c)
      (let ([w (utf8-length (string c))])
        (let loop ([k 1])
          (when (< k w)
            (for-each
              (lambda (context)
                (let* ([before (car context)]
                       [text (string-append (filler (- file-chunk k (utf8-length before)))
                                            before (string c) (cdr context))]
                       [want (whole text)]
                       [src (make-file-source text (lambda (i) file-chunk))])
                  (set! cases (+ cases 1))
                  (check (list 'chunk-boundary-inside c k before) (read-through src) want)
                  (check (list 'chunk-boundary-inside-reads-ok c k before) (car want) 'ok)
                  (check (list 'chunk-boundary-inside-two-reads c k before)
                         (file-source-reads src)
                         2)))
              '(("\"" . "y\"") ("#\\" . " z") ("|" . "y|") ("x" . " z") ("; " . "\n(z)")))
            (loop (+ k 1))))))
    (list #\x3bb #\x20ac #\x1d11e))
  (printf "  ~a chunk boundaries inside a multi-byte character compared\n" cases))

;;; Whole files larger than one chunk, in 64 KiB chunks: the prelude, and a multi-byte text
;;; whose lines put characters of every width across three chunk boundaries.
(let* ([line "(define |\x3bb;\x20ac;\x1d11e;| \"\x3b1;\x3b2; \x2014; \x20ac;uro \x1d11e;\") ; \xfc;ber\n"]
       [multibyte (let loop ([acc '()] [bytes 0])
                    (if (> bytes (* 3 file-chunk))
                        (apply string-append acc)
                        (loop (cons line acc) (+ bytes (utf8-length line)))))])
  (for-each
    (lambda (named)
      (let* ([text (cdr named)]
             [want (whole text)]
             [src (make-file-source text (lambda (i) file-chunk))])
        (check (list 'file-in-chunks (car named)) (read-through src) want)
        (check (list 'file-in-chunks-reads-ok (car named)) (car want) 'ok)
        (check (list 'file-in-chunks-refilled (car named))
               (> (file-source-reads src) 2)
               #t)))
    (list (cons "src/prelude.scm" (file->string "src/prelude.scm"))
          (cons "multibyte" multibyte))))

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

;;; --- the prompt's form reader (mode 31, design D6) -----------------------------------
;;; repl-core.ss is compiler source, not loadable here whole; its port-level reading
;;; procedures need only the reader and the port, so they are read out of it and defined.
;;; The step that renders an error's message raises through the prelude's `guard`, which
;;; cannot catch a host raise, so it is checked natively by test/repl-interactive-tests.sh.
(define mode-31-procedures '(repl-read-form-from repl-after-form repl-after-error repl-past-line))
(define (definitions-from path names)
  (let ([p (host-open-input-file path)])
    (let loop ([acc '()])
      (let ([x (host-read p)])
        (cond
          [(host-eof-object? x) (host-close-port p) (reverse acc)]
          [(and (pair? x) (eq? (car x) 'define) (pair? (cadr x)) (memq (caadr x) names))
            (loop (cons x acc))]
          [else (loop acc)])))))
(let ([found (definitions-from "src/repl-core.ss" mode-31-procedures)])
  (if (= (length found) (length mode-31-procedures))
      (for-each host-eval found)
      (begin (printf "  [FAIL] src/repl-core.ss defines ~a of the ~a mode-31 procedures\n"
                     (length found) (length mode-31-procedures))
             (set! fail (+ fail 1)))))

;;; A port fed LINES one at a time as the reader asks, as %stdin-source feeds the standard
;;; input port.  Answers the port and a thunk counting the lines not yet taken.  Slot 4
;;; holds the pair (refill . buffer-ref) a port with a source has; the buffer reference is
;;; never used here, because no session consumes the 4096 characters compaction needs.
(define (line-port lines)
  (let ([p (%make-port #f #t "" 0 #f #f)] [left lines])
    (%record-set! p 4
      (cons (lambda (n)
              (let loop ()
                (cond
                  [(> (string-length (%record-ref p 2)) n) (%record-ref p 2)]
                  [(null? left) #f]
                  [else (%record-set! p 2 (string-append (%record-ref p 2) (car left)))
                        (set! left (cdr left))
                        (loop)])))
            #f))
    (cons p (lambda () (length left)))))

;;; Each step is `form`, the next mode-31 result, or (read-line), what code run at the
;;; prompt reads next; the session's results are listed in order.  A form's or error's
;;; result also carries how many lines were still untaken once it was read, which is what
;;; shows the prompt did not read past the form.
(define (session lines steps)
  (let* ([pl (line-port lines)] [p (car pl)] [left (cdr pl)])
    (map (lambda (step)
           (if (eq? step 'read-line)
               (list 'read-line (read-line p))
               (if (top-level-bound? 'repl-read-form-from)
                   (let ([r (repl-read-form-from p)])
                     (if (eq? (car r) 'eof) r (list (car r) (cadr r) (cddr r) (left))))
                   'no-mode-31)))
         steps)))
(define-syntax expect
  (syntax-rules ()
    [(_ name lines steps want) (check (list 'mode-31 name) (session lines steps) want)]))

(expect 'list-across-lines '("(display (list 1\n" "2))\n") '(form form)
        '((form "(display (list 1\n2))" #f 0) (eof)))
(expect 'string-across-lines '("(display \"a\n" "b\")\n") '(form form)
        '((form "(display \"a\nb\")" #f 0) (eof)))
(expect 'multibyte-before-form '("; an em dash \x2014; two bytes\n" "(+ 1\n" "2)\n") '(form form)
        '((form "(+ 1\n2)" #f 0) (eof)))
(expect 'two-forms-on-one-line '("(+ 1 2) (+ 3 4)\n" "(+ 5 6)\n") '(form form form form)
        '((form "(+ 1 2)" #f 1) (form "(+ 3 4)" #f 1) (form "(+ 5 6)" #f 0) (eof)))
(expect 'directive-applies-later '("#!fold-case\n" "(define ABC 1)\n" "abc\n") '(form form form)
        '((form "(define ABC 1)" #t 1) (form "abc" #t 0) (eof)))
(expect 'only-comments-is-eof '("  ; nothing\n" "#| still |#\n") '(form) '((eof)))
(expect 'no-input-is-eof '() '(form) '((eof)))
;;; The rest of the form's line: whitespace or a comment goes with the form, anything else
;;; stays for the code.  Either way the next line is not taken until something asks for it.
(expect 'rest-of-line-blank '("(read-line)   \n" "hello world\n" "(+ 1 2)\n")
        '(form read-line form form)
        '((form "(read-line)" #f 2) (read-line "hello world") (form "(+ 1 2)" #f 0) (eof)))
(expect 'rest-of-line-text '("(read-line) tail\n" "(+ 1 2)\n") '(form read-line form)
        '((form "(read-line)" #f 1) (read-line " tail") (form "(+ 1 2)" #f 0)))
(expect 'rest-of-line-comment '("(read-line) ; ask for a name\n" "Ada\n") '(form read-line form)
        '((form "(read-line)" #f 1) (read-line "Ada") (eof)))
(expect 'last-line-without-a-line-feed '("(+ 1 2)") '(form form) '((form "(+ 1 2)" #f 0) (eof)))
;;; Recovery: past the line the reader failed on, without taking the next line first.
(expect 'error-then-next-line '("(list 1 #<bar>)\n" "(+ 1 2)\n") '(form form form)
        '((error "(list 1 #<bar>)\n" #f 1) (form "(+ 1 2)" #f 0) (eof)))
(expect 'stray-close '(")\n" "(+ 3 4)\n") '(form form)
        '((error ")\n" #f 1) (form "(+ 3 4)" #f 0)))
(expect 'error-inside-a-form '("(list 1 #<bar>\n" "  2)\n" "(+ 5 6)\n") '(form form form form form)
        '((error "(list 1 #<bar>\n" #f 2) (form "2" #f 1) (error ")\n" #f 1)
          (form "(+ 5 6)" #f 0) (eof)))
;;; End of input inside a form consumes the rest, so the session ends after the report.
(expect 'eof-inside-a-list '("(+ 1\n" "  2\n") '(form form) '((error "(+ 1\n  2\n" #f 0) (eof)))
(expect 'eof-inside-a-string '("(display \"abc\n") '(form form) '((error "(display \"abc\n" #f 0) (eof)))
(expect 'eof-inside-a-block-comment '("(+ 1 2)\n" "#| open\n" "(+ 3 4)\n") '(form form form)
        '((form "(+ 1 2)" #f 2) (error "#| open\n(+ 3 4)\n" #f 0) (eof)))

(printf "  ~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
