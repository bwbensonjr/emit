;;; (emit trace): report each call of a chosen procedure with its arguments and each
;;; return with its values (change: add-execution-tracing).
;;;
;;; Everything reduces to one wrapper, `trace-procedure`, as in Chez Scheme's
;;; s/trace.ss: the traced binding forms are macros over it, and `trace`/`untrace`
;;; store a wrapper into an owned top-level binding with an ordinary `set!`.  Trace
;;; lines go to standard error unless `trace-output-port` says otherwise, in Chez's
;;; call-tree layout:
;;;
;;;   |(fact 2)
;;;   | (fact 1)
;;;   | |(fact 0)
;;;   | |1
;;;   | 1
;;;   |2
;;;
;;; Differences from Chez, all deliberate: a traced call is not a proper tail call
;;; (escape-only continuations give no identity with which to detect tail position);
;;; values are rendered on one line by `write`; `trace` names only bindings this
;;; program, library, or session owns; and beyond depth ten the bracket shows the
;;; actual depth.
(define-library (emit trace)
  (import (scheme base) (scheme write) (scheme case-lambda))
  (export
    trace-lambda trace-case-lambda trace-define trace-let trace untrace trace-procedure
    trace-output-port trace-print)
  (begin
    ;; #f means "the current error port at the time each line is written", so
    ;; parameterizing current-error-port also redirects tracing.
    (define trace-output-port
      (make-parameter
        #f
        (lambda (x)
          (if (or (not x) (and (output-port? x) (textual-port? x)))
              x
              (error "trace-output-port: expected a textual output port or #f" x)))))

    (define trace-print
      (make-parameter
        write
        (lambda (x)
          (if (procedure? x) x (error "trace-print: expected a procedure" x)))))

    ;; Nesting depth among traced calls.  Emit is single-threaded, so a plain
    ;; variable restored by dynamic-wind gives the semantics of Chez's fluid-let.
    (define %trace-depth 0)

    ;; Depth d <= 10: the first d characters of "| | | | | ".  Beyond ten: the first
    ;; 9 - k of them, k being the digit count of d, then "[d]".
    (define (%write-bars n port)
      (let loop ([i 0])
        (when (< i n) (write-char (if (even? i) #\| #\space) port) (loop (+ i 1)))))

    (define (%write-prefix d port)
      (if (<= d 10)
          (%write-bars d port)
          (let ([s (number->string d)])
            (%write-bars (- 9 (string-length s)) port)
            (write-char #\[ port)
            (write-string s port)
            (write-char #\] port))))

    ;; Render a whole line into a string first, so a raising trace-print never
    ;; leaves half a line behind, then write, end, and flush it.
    (define (%trace-line d render)
      (let ([sp (open-output-string)])
        (%write-prefix d sp)
        (render sp)
        (let ([port (or (trace-output-port) (current-error-port))])
          (write-string (get-output-string sp) port)
          (newline port)
          (flush-output-port port))))

    (define (%print-spaced xs port)
      (let ([print (trace-print)])
        (let loop ([xs xs] [first? #t])
          (unless (null? xs)
            (unless first? (write-char #\space port))
            (print (car xs) port)
            (loop (cdr xs) #f)))))

    (define (trace-procedure name proc)
      (unless (procedure? proc) (error "trace-procedure: not a procedure" name proc))
      (lambda args
        (let* ([saved %trace-depth] [d (+ saved 1)])
          (dynamic-wind (lambda () (set! %trace-depth d))
                        (lambda ()
                          (%trace-line d
                                       (lambda (p)
                                         (write-char #\( p)
                                         (write name p)
                                         (unless (null? args) (write-char #\space p))
                                         (%print-spaced args p)
                                         (write-char #\) p)))
                          (call-with-values
                            (lambda () (apply proc args))
                            (lambda vals
                              (%trace-line d
                                           (lambda (p)
                                             (if (null? vals)
                                                 (write-string "*** no values ***" p)
                                                 (%print-spaced vals p))))
                              (apply values vals))))
                        (lambda () (set! %trace-depth saved))))))

    (define-syntax trace-lambda
      (syntax-rules ()
        [(_ name formals body1 body2 ...)
          (trace-procedure 'name (lambda formals body1 body2 ...))]))

    (define-syntax trace-case-lambda
      (syntax-rules ()
        [(_ name clause ...) (trace-procedure 'name (case-lambda clause ...))]))

    ;; The inner letrec binds the name to the wrapper, so the procedure's own
    ;; recursion is traced even in a REPL session, where a non-lambda define
    ;; cannot see its own new binding.
    (define-syntax trace-define
      (syntax-rules ()
        [(_ (name . formals) body1 body2 ...)
          (define name
            (letrec ([name (trace-lambda name formals body1 body2 ...)]) name))]
        [(_ name expr) (define name (trace-procedure 'name expr))]))

    (define-syntax trace-let
      (syntax-rules ()
        [(_ name ((var init) ...) body1 body2 ...)
          ((letrec ([name (trace-lambda name (var ...) body1 body2 ...)]) name) init
                                                                                ...)]))

    ;; ---- trace / untrace: the registry ----------------------------------------
    ;; One entry per (trace name): #(name getter setter original wrapper).  The
    ;; getter and setter are closures compiled at the use site, so the registry
    ;; reads and assigns the binding without any reflection on the top level.  An
    ;; entry is live while its binding still holds its wrapper.
    (define %traced '())

    (define (%entry-name e) (vector-ref e 0))
    (define (%entry-live? e) (eq? ((vector-ref e 1)) (vector-ref e 4)))

    (define (%prune!)
      (set! %traced
        (let loop ([es %traced])
          (cond
            [(null? es) '()]
            [(%entry-live? (car es)) (cons (car es) (loop (cdr es)))]
            [else (loop (cdr es))]))))

    (define (%add-name name names)
      (if (memq name names) names (append names (list name))))

    (define (%traced-names)
      (%prune!)
      (let loop ([es %traced] [names '()])
        (if (null? es) names (loop (cdr es) (%add-name (%entry-name (car es)) names)))))

    (define (%trace! name getter setter)
      (%prune!)
      (let ([value (getter)])
        (unless (let loop ([es %traced])
                  (and (pair? es)
                       (or (and (eq? (%entry-name (car es)) name)
                                (eq? (vector-ref (car es) 4) value))
                           (loop (cdr es)))))
          (unless (procedure? value)
            (error (string-append "trace: the value of "
                                  (symbol->string name)
                                  " is not a procedure")
                   value))
          (let ([wrapper (trace-procedure name value)])
            (setter wrapper)
            (set! %traced
              (append %traced (list (vector name getter setter value wrapper))))))
        name))

    ;; names = #f restores every traced binding.
    (define (%untrace! names)
      (%prune!)
      (let loop ([es %traced] [keep '()] [gone '()])
        (cond
          [(null? es) (set! %traced (reverse keep)) gone]
          [(or (not names) (memq (%entry-name (car es)) names))
            ((vector-ref (car es) 2) (vector-ref (car es) 3))
            (loop (cdr es) keep (%add-name (%entry-name (car es)) gone))]
          [else (loop (cdr es) (cons (car es) keep) gone)])))

    (define-syntax trace
      (syntax-rules ()
        [(_) (%traced-names)]
        [(_ name ...) (list (%trace! 'name (lambda () name) (lambda (v) (set! name v)))
                            ...)]))

    (define-syntax untrace
      (syntax-rules () [(_) (%untrace! #f)] [(_ name ...) (%untrace! '(name ...))]))))
