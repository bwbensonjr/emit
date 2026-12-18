;;; Unit tests for static error context (change: add-static-error-context).
;;;
;;; Exercises the compiler-side pieces under Chez, against current source, so they can be
;;; checked before `make regen`: the top-level form line scanner (design D3), and the
;;; procedure-name and location bookkeeping that lowering attaches to code definitions
;;; (designs D1, D2).
;;; Run from the repo root: chez --libdirs src --script test/static-error-context-tests.ss
(import (chezscheme))
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
(include "src/match.scm") (include "src/util.scm") (include "src/parse.ss")
(include "src/passes/expand.ss") (include "src/passes/recognize-let.ss")
(include "src/passes/convert-assignments.ss") (include "src/passes/simplify.ss")
(include "src/passes/convert-closures.ss") (include "src/passes/lower.ss")
(include "src/emit.ss") (include "src/prelude-surface.scm") (include "src/core.ss")

(define pass 0)
(define fail 0)
(define (check name got want)
  (if (equal? got want)
      (begin (set! pass (+ pass 1)) (printf "  [OK  ] ~a\n" name))
      (begin (set! fail (+ fail 1))
             (printf "  [FAIL] ~a\n  got: ~s\n  expected: ~s\n" name got want))))

(define (lines-of . text-lines)
  (toplevel-form-lines
    (apply string-append (map (lambda (l) (string-append l "\n")) text-lines))))

(printf "toplevel-form-lines\n")
(check "one form per line" (lines-of "(a)" "(b)" "c") '(1 2 3))
(check "blank lines and line comments"
  (lines-of "; header" "" "(define x 1) ; trailing" "" "  (display x)")
  '(3 5))
(check "a form spanning several lines reports its first line"
  (lines-of "(define (f x)" "  (+ x" "     1))" "(f 2)")
  '(1 4))
(check "nested block comment"
  (lines-of "#| outer #| inner |# still ( comment |#" "(a)" "#|" "(b)" "|#" "(c)")
  '(2 6))
(check "datum comment at top level skips one datum"
  (lines-of "#;(ignored" "  form)" "(kept)" "#; skipped (also-kept)")
  '(3 4))
(check "directives are atmosphere" (lines-of "#!fold-case" "(A)" "#!no-fold-case" "b") '(2 4))
(check "brackets inside strings, symbols, and characters"
  (lines-of "(display \"(((\")" "(define |a ( b| 1)" "(list #\\( #\\) #\\[)" "(x)")
  '(1 2 3 4))
(check "escaped quote inside a string" (lines-of "(s \"a\\\"(\")" "(t)") '(1 2))
(check "square brackets, vectors, bytevectors, quotes"
  (lines-of "[let ([x 1]) x]" "#(1 (2) 3)" "#u8(1 2)" "'(a)" "`(b ,c ,@d)" "'sym")
  '(1 2 3 4 5 6))
(check "datum labels"
  (lines-of "'#0=(a . #0#)" "(next)")
  '(1 2))
(check "a kept newline from a stripped shebang line keeps numbering"
  (lines-of "" "(display 1)")
  '(2))
(check "empty and comment-only sources" (list (toplevel-form-lines "") (lines-of "; only"))
  '(() ()))
(check "forms-with-lines pairs lines with forms"
  (forms-with-lines "(a)\n\n(b)\n" '((a) (b)))
  '((1 a) (3 b)))
(check "forms-with-lines refuses a count mismatch"
  (forms-with-lines "(a)\n(b)\n" '((a)))
  #f)

;; Agreement with a real reader over every demo.  Chez's reader stands in for Emit's; a
;; demo it cannot read is skipped rather than counted.
(define (chez-read-all path)
  (guard (e (#t #f))
    (call-with-input-file path
      (lambda (p)
        (let loop ([acc '()])
          (let ([x (read p)]) (if (eof-object? x) (reverse acc) (loop (cons x acc)))))))))
(define (file->string path)
  (call-with-input-file path (lambda (p) (get-string-all p))))
(let ([demos (filter (lambda (f) (let ([n (string-length f)])
                                   (and (> n 4) (string=? (substring f (- n 4) n) ".scm"))))
                     (directory-list "demos"))])
  (let loop ([ds demos] [agreed 0] [skipped 0] [bad '()])
    (if (null? ds)
        (begin
          (printf "  demos: ~a agreed, ~a unreadable by Chez\n" agreed skipped)
          (check "scanner count matches the reader on every readable demo" bad '()))
        (let* ([path (string-append "demos/" (car ds))] [forms (chez-read-all path)])
          (if (not forms)
              (loop (cdr ds) agreed (+ skipped 1) bad)
              (let ([text (file->string path)])
                ;; a shebang line is stripped by every host before reading
                (let ([text (if (and (> (string-length text) 2)
                                     (char=? (string-ref text 0) #\#)
                                     (char=? (string-ref text 1) #\!))
                                (let find ([i 0])
                                  (if (or (= i (string-length text))
                                          (char=? (string-ref text i) #\newline))
                                      (substring text i (string-length text))
                                      (find (+ i 1))))
                                text)])
                  (if (forms-with-lines text forms)
                      (loop (cdr ds) (+ agreed 1) skipped bad)
                      (loop (cdr ds) agreed skipped (cons (car ds) bad))))))))))

(printf "source-name\n")
(check "alpha-renamed local" (source-name 'f.12 #t) "f")
(check "REPL generation" (source-name 'f.g0 #t) "f")
(check "expander target carries the name" (source-name '%binding.3.step.17 #t) "step")
(check "expander target with no name" (source-name '%binding.3.17 #t) #f)
(check "a user dot survives" (source-name 'foo.min #t) "foo.min")
(check "exactly one suffix is removed" (source-name 'v.2.15 #t) "v.2")
(check "a library global is not renamed" (source-name 'list-set! #f) "list-set!")

;; A whole program through the shared program pipeline, as both drivers compile it:
;; markers inserted from the text, then the emitted IR inspected for the descriptors.
(define (contains? hay needle)
  (let ([n (string-length hay)] [m (string-length needle)])
    (let loop ([i 0])
      (and (<= (+ i m) n)
           (or (string=? (substring hay i (+ i m)) needle) (loop (+ i 1)))))))
(define (count-of hay needle)
  (let ([n (string-length hay)] [m (string-length needle)])
    (let loop ([i 0] [k 0])
      (cond
        [(> (+ i m) n) k]
        [(string=? (substring hay i (+ i m)) needle) (loop (+ i m) (+ k 1))]
        [else (loop (+ i 1) k)]))))
(define (program-ir text)
  (set-source-home-reader! (lambda () "prog.scm"))
  (let* ([forms (let ([p (open-input-string text)])
                  (let loop ([acc '()])
                    (let ([x (read p)]) (if (eof-object? x) (reverse acc) (loop (cons x acc))))))]
         [ir (compile-program-with-imports '() (locate-program-forms text forms) '() '() no-dump)])
    (set-source-home-reader! no-source-home)
    ir))

(printf "program descriptors\n")
(let ([ir (program-ir (string-append
                        "(define (f a b c) (+ a b c))\n"
                        "(define (g x)\n"
                        "  (define (step y z) (+ y z))\n"
                        "  (let loop ((i 0)) (if (< i 1) (loop (+ i 1)) (apply step (cons x (quote ()))))))\n"
                        "\n"
                        "(g (apply f (cons 1 (cons 2 (cons 3 (quote ()))))))\n"))])
  (check "a top-level procedure is named and located at its form"
    (and (contains? ir "c\"f\\00\"") (contains? ir "i64 1 }")) #t)
  (check "an internal define is named" (contains? ir "c\"step\\00\"") #t)
  (check "a named let is named" (contains? ir "c\"loop\\00\"") #t)
  (check "inner procedures report their enclosing top-level form (line 2)"
    (contains? ir "i64 2 }") #t)
  (check "the file is recorded once" (contains? ir "c\"prog.scm\\00\"") #t)
  (check "one marker per top-level form"
    (map (lambda (line)
           (contains? ir (string-append ", i64 " (number->string line) ")\n")))
         '(1 2 6))
    '(#t #t #t))
  (check "the arity check passes the descriptor"
    (contains? ir "@rt_arity_error(i64 3, i64 %argc, ptr @.proc.") #t))

(printf "assigned procedures\n")
;; A procedure binding that is also assigned (as `(trace f)` does) is boxed, and its
;; lambda is stored with set-box!; both it and the replacement keep the name, and a
;; sibling it calls is still in scope for its body.
(let ([ir (program-ir (string-append
                        "(define (run k)\n"
                        "  (define (ev n) (if (= n 0) k (od (- n 1))))\n"
                        "  (define (od n) (if (= n 0) 0 (ev (- n 1))))\n"
                        "  (let ((first (od 3)))\n"
                        "    (set! od (lambda (n) (ev n)))\n"
                        "    (cons first (od 3))))\n"
                        "(run 1)\n"))])
  (check "an assigned procedure is named" (contains? ir "c\"od\\00\"") #t)
  (check "an assigned procedure reports its enclosing top-level form (line 1)"
    (contains? ir "i64 1 }") #t)
  ;; the replacement is named too, and like any procedure bound to a name it reports
  ;; where that name is defined
  (check "the replacement lambda is named for the variable it is stored in"
    (count-of ir "c\"od\\00\"") 2))

(printf "no file, no locations\n")
(let* ([text "(define (f a) a)\n(f 1)\n"]
       [forms (list '(define (f a) a) '(f 1))])
  (check "a source with no home gets no markers" (locate-program-forms text forms) forms))

(printf "library body markers\n")
(let* ([text (string-append "(define-library (aoc grid)\n"
                            "  (export cell)\n"
                            "  (begin\n"
                            "    (define n 3)\n"
                            "\n"
                            "    (define (cell g i) (vector-ref g i))))\n")]
       [form (read (open-input-string text))])
  (check "each begin form gets a marker naming the conventional path"
    (locate-library-form text form)
    '(define-library (aoc grid)
       (export cell)
       (begin (%form-location "aoc/grid.sld" 4) (define n 3)
              (%form-location "aoc/grid.sld" 6) (define (cell g i) (vector-ref g i)))))
  (check "a standard-library member gets none"
    (let ([f (read (open-input-string "(define-library (scheme cxr) (begin (define x 1)))"))])
      (equal? (locate-library-form "(define-library (scheme cxr) (begin (define x 1)))" f) f))
    #t))

(printf "~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
