;;; Execution-tracing contract (change add-execution-tracing): every trace line this
;;; program writes is compared byte for byte against core.err.expected, and the
;;; emit run, emit build, and emit repl executions must agree.
(import (scheme base) (scheme write) (emit trace))
(define (show x) (write x) (newline))

;; A single call and return; written, not displayed.
(define half (trace-lambda half (x) (quotient x 2)))
(show (half 5))
(show ((trace-lambda greet (s) 'ok) "hi"))
(show ((trace-lambda chars (l) (length l)) (list "a" #\b)))

;; trace-define: recursion indents.
(trace-define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))
(show (fact 2))
(trace-define inc (lambda (n) (+ n 1)))
(show (inc 1))

;; trace-case-lambda dispatches on arity.
(define area (trace-case-lambda area ((r) (* 3 r r)) ((w h) (* w h))))
(show (area 2 5))

;; Multiple and zero values.
(define split (trace-lambda split () (values 1 2)))
(show (call-with-values split list))
(show (call-with-values (trace-lambda nothing () (values)) list))

;; Untraced calls do not count toward depth.
(define c-proc (trace-lambda c-proc (x) x))
(define (b-proc x) (c-proc x))
(define a-proc (trace-lambda a-proc (x) (b-proc x)))
(show (a-proc 7))

;; A traced loop nests: traced calls are not tail calls.
(show (trace-let loop ((i 0)) (if (< i 2) (loop (+ i 1)) 'done)))

;; An untraced tail-recursive helper keeps its tail calls.
(define (spin n) (if (= n 0) 'spun (spin (- n 1))))
(show ((trace-lambda driver () (spin 10000000))))

;; trace over an owned binding traces its recursion and earlier callers.
(define (down n) (if (= n 0) 'bottom (down (- n 1))))
(define (call-down n) (down n))
(show (trace down))
(show (trace down))
(show (call-down 1))

;; Deep nesting shows the depth as a number.
(show (down 12))
(show (trace))
(show (untrace down))
(show (down 1))

;; A non-procedure is refused.
(define n 5)
(show (guard (e ((error-object? e) (error-object-message e))) (trace n)))
(show n)

;; untrace with no names; reassignment; captured values stay traced.
(define (f x) x)
(define (g x) x)
(show (trace f g))
(show (untrace))
(show (trace))
(show (f 1))
(define (h) 1)
(trace h)
(define cap h)
(untrace h)
(show (cap))
(trace h)
(set! h (lambda () 3))
(show (trace))
(show (untrace h))
(show (h))

;; Escapes and raises restore the depth.
(define inner (trace-lambda inner (k) (k 'escaped)))
(define outer (trace-lambda outer (k) (inner k) 'not-reached))
(show (call/cc (lambda (k) (outer k))))
(show ((trace-lambda after-escape () 'fine)))
(define boom (trace-lambda boom (x) (raise 'bad)))
(show (guard (e (#t 'caught)) (boom 1)))
(show ((trace-lambda after-raise () 'fine)))

;; An arity error still shows the call.
(define one-arg (trace-lambda one-arg (x) x))
(show (guard (e (#t 'arity-error)) (one-arg)))
;; ...and it is the untraced procedure's own error, which names it (change:
;; add-static-error-context).
(define (named-one x) x)
(show (guard (e (#t (error-object-message e))) (apply named-one '())))
(trace named-one)
(show (guard (e (#t (error-object-message e))) (apply named-one '())))

;; trace-print selects how data are rendered.
(show (parameterize ((trace-print (lambda (x p) (display "#" p)))) (area 1 2)))

;; Cyclic data do not hang the tracer.
(define cyc (list 1 2))
(set-cdr! (cdr cyc) cyc)
(show ((trace-lambda cyclic (x) 'ok) cyc))

;; trace-procedure wraps any procedure value, including an imported one.
(define my-tail (trace-procedure 'list-tail list-tail))
(show (my-tail '(a b c) 1))
(display "core-complete")
(newline)
