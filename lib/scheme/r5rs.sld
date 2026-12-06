;;; r5rs.sld -- R7RS-small (scheme r5rs) (change: r7rs-small-alignment, design D10).
;;;
;;; A re-export aggregate: every name is the binding of the R7RS library that homes it,
;;; so importing this alongside (scheme base) causes no conflict.  Only the two R5RS
;;; environment procedures are defined here, over (scheme eval)'s `environment`; they are
;;; eval-family bindings, so `emit build` refuses a program that references them.
;;;
;;; Not exported: the six complex-number procedures (angle, imag-part, magnitude,
;;; make-polar, make-rectangular, real-part).  Emit is real-only, which R7RS 6.2.3
;;; permits (issue #27, test/r7rs/surface-deviations.tsv).
(define-library (scheme r5rs)
  (export
    * + - / < <= = > >= abs acos and append apply asin assoc assq assv atan begin
    boolean? caaaar caaadr caaar caadar caaddr caadr caar cadaar cadadr cadar caddar
    cadddr caddr cadr call-with-current-continuation call-with-input-file
    call-with-output-file call-with-values car case cdaaar cdaadr cdaar cdadar cdaddr
    cdadr cdar cddaar cddadr cddar cdddar cddddr cdddr cddr cdr ceiling char->integer
    char-alphabetic? char-ci<=? char-ci<? char-ci=? char-ci>=? char-ci>? char-downcase
    char-lower-case? char-numeric? char-ready? char-upcase char-upper-case?
    char-whitespace? char<=? char<? char=? char>=? char>? char? close-input-port
    close-output-port complex? cond cons cos current-input-port current-output-port
    define define-syntax delay denominator display do dynamic-wind eof-object? eq?
    equal? eqv? eval even? exact->inexact exact? exp expt floor for-each force gcd if
    inexact->exact inexact? input-port? integer->char integer? interaction-environment
    lambda lcm length let let* let-syntax letrec letrec-syntax list list->string
    list->vector list-ref list-tail list? load log make-string make-vector map max
    member memq memv min modulo negative? newline not null-environment null?
    number->string number? numerator odd? open-input-file open-output-file or
    output-port? pair? peek-char positive? procedure? quasiquote quote quotient
    rational? rationalize read read-char real? remainder reverse round
    scheme-report-environment set! set-car! set-cdr! sin sqrt string string->list
    string->number string->symbol string-append string-ci<=? string-ci<? string-ci=?
    string-ci>=? string-ci>? string-copy string-fill! string-length string-ref
    string-set! string<=? string<? string=? string>=? string>? string? substring
    symbol->string symbol? syntax-rules tan truncate values vector vector->list
    vector-fill! vector-length vector-ref vector-set! vector? with-input-from-file
    with-output-to-file write write-char zero?)
  (import
    (scheme base)
    (only (emit base) exact->inexact inexact->exact)
    (scheme char)
    (scheme cxr)
    (scheme eval)
    (scheme file)
    (scheme inexact)
    (scheme lazy)
    (scheme load)
    (scheme read)
    (scheme repl)
    (scheme write))
  (begin
    ;; R5RS 6.5: the only version an implementation must accept is 5.
    (define (%r5rs-version who version)
      (if (not (eqv? version 5)) (error who "unsupported report version" version)))

    (define (scheme-report-environment version)
      (%r5rs-version 'scheme-report-environment version)
      (environment '(scheme r5rs)))

    (define (null-environment version)
      (%r5rs-version 'null-environment version)
      (environment
        '(only (scheme base) quote quasiquote lambda if set! cond case and or let let*
          letrec begin do define define-syntax let-syntax letrec-syntax syntax-rules)
        '(only (scheme lazy) delay)))))
