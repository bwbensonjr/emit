;;; Unit tests for per-global rooting (change: retention-output-and-jit-fixes, design D1,
;;; task 4.2; issue #291), against current source under Chez, so they hold before
;;; `make regen`.  A persistent global's store -- a REPL form's here; a library's lowers
;;; through the same `global-set!` arm -- calls rt_root_slot with the global's own slot,
;;; never rt_root, and the store into that slot follows the call.
;;; Run from the repo root: chez --libdirs src --script test/global-roots-units.ss
(import (chezscheme))
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
(include "src/match.scm") (include "src/util.scm") (include "src/parse.ss")
(include "src/passes/recognize-let.ss") (include "src/passes/convert-assignments.ss")
(include "src/passes/simplify.ss") (include "src/passes/convert-closures.ss")
(include "src/passes/lower.ss") (include "src/emit.ss")

(define pass 0)
(define fail 0)
(define (check name ok)
  (if ok
      (begin (set! pass (+ pass 1)) (printf "  [OK  ] ~a\n" name))
      (begin (set! fail (+ fail 1)) (printf "  [FAIL] ~a\n" name))))

(define (lines s)
  (let loop ([i 0] [start 0] [acc '()])
    (cond
      [(= i (string-length s)) (reverse (if (< start i) (cons (substring s start i) acc) acc))]
      [(char=? (string-ref s i) #\newline) (loop (+ i 1) (+ i 1) (cons (substring s start i) acc))]
      [else (loop (+ i 1) start acc)])))
(define (index-of s sub)
  (let ([n (string-length s)] [m (string-length sub)])
    (let loop ([i 0])
      (cond [(> (+ i m) n) #f] [(string=? (substring s i (+ i m)) sub) i] [else (loop (+ i 1))]))))
(define (contains? s sub) (and (index-of s sub) #t))

(define (form->lcode env form)
  (lower-program
    (convert-closures (simplify (convert-assignments (recognize-let (repl-lower-form env form)))))))

;; The #291 shape: a global and a setter that assigns it, then a store through the setter.
(reset-counter!)
(define env (make-repl-env))
(define irs
  (let loop ([forms '((define g #f) (define (set-g! v) (set! g v)) (set-g! 1))] [n 1] [out '()])
    (if (null? forms)
        (reverse out)
        (loop (cdr forms) (+ n 1) (cons (car (emit-repl-module (form->lcode env (car forms)) n)) out)))))
(define ir (apply string-append irs))
(define ir-lines (lines ir))
(define call-marker "call i64 @rt_root_slot(ptr ")

;; The slot a call names: the text after "(ptr " up to the comma.
(define (slot-of line)
  (let* ([start (+ (index-of line call-marker) (string-length call-marker))]
         [rest (substring line start (string-length line))])
    (substring rest 0 (index-of rest ","))))

(printf "global stores\n")
(define calls (filter (lambda (l) (contains? l call-marker)) ir-lines))
(define g-slot "@\"g.g0\"")
(check "the define of g and the setter's set! of g both call rt_root_slot on g's slot"
  (= (length (filter (lambda (l) (string=? (slot-of l) g-slot)) calls)) 2))
(check "defining set-g! stores through its own slot"
  (= (length (filter (lambda (l) (string=? (slot-of l) "@\"set-g!.g1\"")) calls)) 1))
(check "no store calls rt_root" (not (contains? ir "@rt_root(")))
(check "rt_root_slot is declared as (ptr, i64)" (contains? ir "declare i64 @rt_root_slot(ptr, i64)"))
(check "each call is followed by the store of its result into the same slot"
  (let loop ([ls ir-lines])
    (cond
      [(or (null? ls) (null? (cdr ls))) #t]
      [(contains? (car ls) call-marker)
        (let ([temp (substring (car ls) (index-of (car ls) "%") (index-of (car ls) " ="))])
          (and (contains? (cadr ls) (string-append "store i64 " temp ", ptr " (slot-of (car ls))))
               (loop (cdr ls))))]
      [else (loop (cdr ls))])))

(printf "global roots units: ~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
