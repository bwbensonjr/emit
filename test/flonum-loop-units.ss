;;; Run from the repo root: chez --libdirs src --script test/flonum-loop-units.ss
(import (chezscheme))
(include "src/chez-host.ss")
(include "src/match.scm")
(include "src/util.scm")
(include "src/parse.ss")
(include "src/passes/expand.ss")
(include "src/passes/recognize-let.ss")
(include "src/passes/convert-assignments.ss")
(include "src/passes/simplify.ss")
(include "src/passes/convert-closures.ss")
(include "src/passes/lower.ss")
(include "src/emit.ss")
(include "src/prelude-surface.scm")
(include "src/core.ss")

(define (selected forms)
  (let ([found '()])
    (compile-forms forms
      (lambda (stage datum)
        (when (string=? stage "lower")
          (match datum
            [(program ,defs ,entry)
              (for-each
                (lambda (def)
                  (match def
                    [(code ,label ,self ,fixed ,rest ,body . ,info)
                      (let ([index (and (not rest)
                                        (flonum-loop-index fixed body label
                                          (collect-self-app-args body label)))])
                        (when index (set! found (cons index found))))]))
                defs)]))))
    (reverse found)))

(define (check name form expected)
  (let ([actual (selected (list form))])
    (unless (equal? actual expected)
      (error 'flonum-loop name actual expected))
    (printf "  [OK  ] ~a\n" name)))

(check "direct self binding"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s (loop (- n 1) (+ s 0.5))))
  '(1))

(check "both branches keep a flonum accumulator"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s
         (if (< n 3) (loop (- n 1) (* 2.0 s))
             (loop (- n 1) (+ s 0.5)))))
  '(1))

(check "an exact update makes the accumulator ineligible"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s
         (if (< n 3) (loop (- n 1) 7)
             (loop (- n 1) (+ s 0.5)))))
  '())

(check "wrong recursive arity remains on the generic path"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) (loop 1) (loop (- n 1) (+ s 0.5))))
  '())

(check "a non-tail self call rejects the loop"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s
         (begin (display (loop 0 0.0)) (loop (- n 1) (+ s 0.5)))))
  '())

(check "mutated accumulator is boxed by assignment conversion"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s
         (begin (set! s 1.0) (loop (- n 1) (+ s 0.5)))))
  '())

(check "an escaping closure captures the accumulator"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) (lambda () s) (loop (- n 1) (+ s 0.5))))
  '())

(check "a shadowed operator is not the self binding"
  '(let ((other (lambda (n s) s)))
     (let loop ((n 8) (s 0.0))
       (if (= n 0) s
           (let ((loop other)) (loop (- n 1) (+ s 0.5))))))
  '())

(check "a shadowed accumulator does not prove an update"
  '(let loop ((n 8) (s 0.0))
     (if (= n 0) s
         (let ((s 7)) (loop (- n 1) (+ s 1)))))
  '())
