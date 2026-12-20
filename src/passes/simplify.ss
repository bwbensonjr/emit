;;; simplify.ss (change: simplify-known-calls) -- the ladder's first OPTIMIZING
;;; pass.  Every other pass is a translation: it changes representation and hands
;;; on the same amount of work.  This one removes work, by three rules:
;;;
;;;   1. inline a known, singly-referenced lambda binding into its one call site
;;;   2. propagate immediate constants and fold primcalls over constants
;;;   3. drop bindings left with no references
;;;
;;; Applied to `(letrec ([square (lambda (n) (primcall %* n n))]) (call square (const 34)))`
;;; the three collapse the whole program to `(const 1156)` -- no closure record,
;;; no indirect call, no multiply.
;;;
;;; PLACEMENT: after `convert-assignments`, before `convert-closures`.  That is the
;;; one point in the ladder where `set!` is already gone (assigned variables have
;;; been boxed into box/unbox/set-box! primcalls) but lambdas are still lambdas.
;;; Because every variable the pass can see is therefore IMMUTABLE, both
;;; substitution rules are valid with no assignment analysis of their own.  A `set!`
;;; node reaching this pass would break that reasoning, so there is deliberately no
;;; `set!` clause below: it fails loudly rather than silently miscompiling.
;;;
;;; PRECONDITION: the alpha-renamed IL produced by `rename-program` (every binder
;;; distinct).  The traversals below are shadow-aware anyway -- a binder that
;;; rebinds the name under study hides it -- but inlining moves a lambda body
;;; INWARD, and only alpha-renaming guarantees no intervening binder captures one
;;; of its free variables.

;; ---- the foldable window -----------------------------------------------
;; A fold must never produce a value the runtime could not have produced, and the
;; compiler is SELF-HOSTED: when emit compiles emit, this arithmetic runs on
;; emit's own fixnums, which wrap silently (rt_add/rt_sub/rt_mul: no overflow
;; check, no bignums).  So the pass may not compute a result and range-check it
;; afterwards -- it would be checking an already-wrapped value.
;;
;; Rather than pre-checking each operation against the fixnum boundary, fold only
;; operands small enough that NO operation can leave the range.  TWO ceilings
;; apply, and the lower one wins:
;;
;;   arithmetic -- fixnums are a 61-bit signed payload (3 tag bits;
;;     src/runtime/runtime.c), so operands within +/-(2^30 - 1) give a largest
;;     product of (2^30-1)^2 = 2^60 - 2^31 + 1, just under the 2^60 - 1 maximum.
;;
;;   encoding -- a folded result must also survive being EMITTED.  This ceiling
;;     used to be the lower of the two and briefly clamped the window to
;;     +/-(2^28 - 1): `encode-const` built the tagged word as `(* d 8)` in the
;;     compiler's own arithmetic, which overflowed for |d| >= 2^57 (GitHub issue
;;     #7).  That is fixed -- encode-const now multiplies in decimal -- so the
;;     encodable range is the full fixnum range and the arithmetic ceiling binds
;;     again.  The unit tests still pin the encoding property explicitly, so if
;;     that ever regresses the window fails loudly instead of miscompiling.
;;
;; This is deliberately a SUFFICIENT condition, not an exact one: a fold whose
;; result would fit but whose operands are larger is simply left for the runtime.
;; The failure mode is "folds less", never "folds wrong" -- and unlike an exact
;; boundary test, it needs no fixnum-boundary literal anywhere in this file.  That
;; independence is worth keeping even now that issue #7 is fixed: it is what let
;; this pass stay correct while the emitter could not represent its own bounds.
(define sfy-fold-limit 1073741823) ; 2^30 - 1

(define (sfy-foldable? d)
  (and (integer? d) (exact? d) (<= d sfy-fold-limit) (>= d (- 0 sfy-fold-limit))))

;; ---- which constants may be duplicated ---------------------------------
;; Propagating a constant copies it to every use site, so it is restricted to the
;; IMMEDIATES -- the data `encode-const` turns into an inline operand with no
;; emission.  A string or pair constant materializes at run time (rt_make_string /
;; rt_cons), so duplicating it would allocate a second object: extra code, and for a
;; string it would break `eq?` between two references that used to name one object.
;; A flonum is a constant object (emit.ss, flonum-literal-global) and is not
;; duplicated either: each use site is still two instructions, not an operand.  Symbols are eq?-safe (rt_intern) but
;; still cost a call per site, so they are excluded too.  Note this is a different
;; question from the folding window above: a propagated constant is COPIED, never
;; computed, so any exact integer the program already contains is fine here.
(define (sfy-immediate? d)
  (or (and (integer? d) (exact? d)) (boolean? d) (char? d) (null? d)))

(define (sfy-const-foldable? e) ; an IL node holding a foldable int
  (and (pair? e) (eq? (car e) 'const) (sfy-foldable? (cadr e))))

;; ---- constant folding --------------------------------------------------
;; Only the binary integer primitives whose runtime behavior is exactly defined
;; (src/runtime/runtime.c) are folded, and only when both operands are constants
;; inside the foldable window above.  `/`, `quotient`, `modulo` and the flonum
;; paths are left alone: they trap or contaminate, and the runtime stays the
;; single definition of numeric semantics.
(define (sfy-fold op args)
  (let ([node `(primcall ,op ,@args)])
    (if (and (pair? args)
             (pair? (cdr args))
             (null? (cddr args))
             (sfy-const-foldable? (car args))
             (sfy-const-foldable? (cadr args)))
        (let ([a (cadr (car args))] [b (cadr (cadr args))])
          (cond
            [(eq? op '%+) `(const ,(+ a b))]
            [(eq? op '%-) `(const ,(- a b))]
            [(eq? op '%*) `(const ,(* a b))]
            [(eq? op '%=) `(const ,(= a b))]
            [(eq? op '%<) `(const ,(< a b))]
            [else node]))
        node)))

;; ---- occurrence summaries --------------------------------------------
;; The rules need, for one binding, how many times its name occurs in the scope where it is
;; visible and, when it occurs once, how: as a plain reference or as the operator of an
;; N-argument call.  Walking that scope once per binding is quadratic, because every
;; top-level form of a program is a single-binding `let` nested in the previous one, and a
;; program's definitions are one `letrec` (issue #255).  So `sfy` returns, with each
;; simplified node, an OCCURRENCE SUMMARY of the names free in it, built bottom-up, and the
;; rules read counts from summaries (change: ci-time-and-large-body-compile, design D4).
;;
;; A summary maps a name to its KINDS: an alist from the symbol `ref` or an argument count
;; to a positive count.  It is '(), an alist of (name . kinds), or once it holds more than
;; `sfy-occ-table-threshold` names, an eq hash table; most are small.  A binder removes its
;; names from its body's summary, which is how shadowing is respected.  Alists are never
;; mutated.  A table is owned by exactly one summary value: `occ-union` may update either
;; argument in place, so both must be owned, while `occ-merge-into` and `occ-subtract`
;; update only their first.  Summaries decide nothing by themselves; they replace the
;; survey that produced the same counts.
(define sfy-occ-table-threshold 8)

(define (occ-kinds-add ks kind n)
  (cond
    [(null? ks) (if (> n 0) (list (cons kind n)) '())]
    [(eqv? (caar ks) kind) (let ([m (+ (cdar ks) n)])
                             (if (> m 0) (cons (cons kind m) (cdr ks)) (cdr ks)))]
    [else (cons (car ks) (occ-kinds-add (cdr ks) kind n))]))

(define (occ-kinds-merge a b)
  (fold-left (lambda (acc p) (occ-kinds-add acc (car p) (cdr p))) a b))

(define (occ-kinds-sub a b)
  (fold-left (lambda (acc p) (occ-kinds-add acc (car p) (- 0 (cdr p)))) a b))

(define (occ-kinds-count ks) (fold-left (lambda (n p) (+ n (cdr p))) 0 ks))

(define (occ-small? s) (or (null? s) (pair? s)))

(define (occ-ref s name) ; name's kinds in s, '() when absent
  (if (occ-small? s)
      (let ([p (assq name s)]) (if p (cdr p) '()))
      (hash-table-ref/default s name '())))

(define (occ-entries s) (if (occ-small? s) s (hash-table->alist s)))

(define (occ-size s) (if (occ-small? s) (length s) (hash-table-size s)))

(define (occ-count s name) (occ-kinds-count (occ-ref s name)))

(define (occ-has? s name) (pair? (occ-ref s name)))

(define (occ-alist-remove name s)
  (cond
    [(null? s) '()]
    [(eq? (caar s) name) (cdr s)]
    [else (cons (car s) (occ-alist-remove name (cdr s)))]))

;; s with name mapped to kinds; empty kinds remove the name.
(define (occ-put s name ks)
  (if
    (occ-small? s)
    (let ([rest (occ-alist-remove name s)])
      (cond
        [(null? ks) rest]
        [(< (length rest) sfy-occ-table-threshold) (cons (cons name ks) rest)]
        [else (let ([t (make-eq-hash-table)])
                (for-each (lambda (p) (hash-table-set! t (car p) (cdr p))) rest)
                (hash-table-set! t name ks)
                t)]))
    (begin (if (null? ks) (hash-table-delete! s name) (hash-table-set! s name ks)) s)))

(define (occ-merge-into acc s) ; acc + s, never updating s
  (fold-left
    (lambda (a p) (occ-put a (car p) (occ-kinds-merge (occ-ref a (car p)) (cdr p))))
    acc
    (occ-entries s)))

(define (occ-subtract acc s) ; acc - s, never updating s
  (fold-left
    (lambda (a p) (occ-put a (car p) (occ-kinds-sub (occ-ref a (car p)) (cdr p))))
    acc
    (occ-entries s)))

(define (occ-union a b) ; both owned: fold the smaller into the larger
  (if (< (occ-size a) (occ-size b)) (occ-merge-into b a) (occ-merge-into a b)))

(define (occ-union* ss) (fold-left occ-union '() ss))

(define (occ-hide s names) (fold-left (lambda (a n) (occ-put a n '())) s names))

(define (occ-one name kind) (list (cons name (list (cons kind 1)))))

;; ---- rewriting one name ------------------------------------------------
;; Rewrite every VISIBLE occurrence of `x` in `e`.  `on-ref` returns the
;; replacement for a bare reference; `on-app` receives the already-rewritten
;; argument list and returns the replacement for a `(call x arg ...)` node, or #f
;; to leave the call shape alone (its operator is then rewritten through
;; `on-ref`).  Shadow-aware, exactly like the occurrence summaries.
(define (sfy-rewrite x on-ref on-app e)
  (define (r e) (sfy-rewrite x on-ref on-app e))
  (define (r-binds bs) (map (lambda (b) (list (car b) (r (cadr b)))) bs))
  (define (hides? xs) (mem? x xs))
  (match e
    [(const ,d) e]
    [,y (guard (symbol? y)) (if (eq? y x) (on-ref) y)]
    [(global-ref ,s) e]
    [(global-set! ,s ,rhs) `(global-set! ,s ,(r rhs))]
    [(if ,a ,b ,c) `(if ,(r a) ,(r b) ,(r c))]
    [(seq ,a ,b) `(seq ,(r a) ,(r b))]
    [(primcall ,op . ,args) `(primcall ,op ,@(map r args))]
    [(lambda ,params ,body)
      (if (hides? (param-names params)) e `(lambda ,params ,(r body)))]
    [(let ,binds ,body)
      `(let ,(r-binds binds) ,(if (hides? (map car binds)) body (r body)))]
    [(letrec ,binds ,body)
      (if (hides? (map car binds)) e `(letrec ,(r-binds binds) ,(r body)))]
    [(apply ,f . ,args) `(apply ,(r f) ,@(map r args))]
    [(call ,f . ,args)
      (let ([as (map r args)])
        (if (eq? f x)
            (let ([rep (on-app as)]) (if rep rep `(call ,(on-ref) ,@as)))
            `(call ,(r f) ,@as)))]))

;; ---- binding groups ----------------------------------------------------
(define (sfy-let kind binds body) ; a group with no bindings is its body
  (if (null? binds) body (list kind binds body)))

(define (sfy-effect-free? rhs) ; safe to drop unreferenced
  (and (pair? rhs) (or (eq? (car rhs) 'lambda) (eq? (car rhs) 'const))))

(define (sfy-fixed-params? params) ; proper list => fixed arity
  (and (list? params) (not (param-rest params))))

;; Rules 1-3 over one `let`/`letrec` group, whose parts have already been
;; simplified.  The two kinds differ in exactly one way that matters here: a
;; let's right-hand sides are evaluated in the OUTER scope, so the bound names
;; are not visible in them; a letrec's are visible throughout the group.
;;
;; Each part arrives with its occurrence summary: an ENTRY is (name rhs summary), and the
;; body comes as (body . summary).  For a letrec, `total` is the sum of the summaries of
;; every right-hand side still in the group and the body, so a name's uses outside its own
;; right-hand side are its total less its own-rhs count.  For a let, a name's uses are its
;; body count.  Every rule keeps the summaries and `total` exact as it changes the group,
;; and rewrites only the parts in which the name occurs: rewriting a part in which it does
;; not occur would return an equal tree.  The decisions, and so the output, are those of
;; walking the group once per binding.
(define (sfy-bind kind entries body-pair)
  (let ([rec? (eq? kind 'letrec)] [names (map car entries)])
    (let loop ([todo entries]
               [kept '()]
               [body (car body-pair)]
               [bsum (cdr body-pair)]
               [total (if (eq? kind 'letrec)
                          (fold-left (lambda (acc en) (occ-merge-into acc (caddr en)))
                                     (occ-merge-into '() (cdr body-pair))
                                     entries)
                          '())])
      (if
        (null? todo)
        (cons (sfy-let kind
                       (reverse (map (lambda (en) (list (car en) (cadr en))) kept))
                       body)
              (if rec?
                  (occ-hide (occ-union* (cons bsum (map caddr kept))) names)
                  (occ-union* (cons (occ-hide bsum names) (map caddr kept)))))
        (let* ([b (car todo)]
               [x (car b)]
               [rhs (cadr b)]
               [own (caddr b)]
               [rest (cdr todo)]
               ;; where x is visible, EXCLUDING its own right-hand side: a
               ;; letrec binding referenced only from inside itself is dead.
               [scope (if rec? total bsum)]
               [self (if rec? (occ-count own x) 0)]
               [nuses (- (occ-count scope x) self)]
               ;; the one use's kind, meaningful when nuses is 1 and self is 0
               [kind1 (let ([ks (occ-ref scope x)]) (if (pair? ks) (caar ks) #f))]
               ;; rewrite x in every part where it occurs, updating each part's summary
               [rewrite
                 (lambda (sub update)
                   (let ([part (lambda (en)
                                 (if (occ-has? (caddr en) x)
                                     (list (car en) (sub (cadr en)) (update (caddr en)))
                                     en))])
                     (list (if rec? (map part rest) rest)
                           (if rec? (map part kept) kept)
                           (if (occ-has? bsum x) (sub body) body)
                           (if (occ-has? bsum x) (update bsum) bsum))))]
               [continue
                 (lambda (parts total)
                   (loop (car parts) (cadr parts) (caddr parts) (cadddr parts) total))])
          (cond
            ;; RULE 1 -- inline a known, singly-referenced lambda.  The single
            ;; occurrence must be an operator of matching fixed arity, and there
            ;; must be no self-reference (which is what excludes every recursive
            ;; function, with no separate recursion test).  Single-use means the
            ;; body MOVES rather than being copied, so this can never duplicate
            ;; code or grow the output.  The part receiving the body gains its
            ;; summary and loses the one use of x; `total` loses only that use.
            [(and (pair? rhs)
                  (eq? (car rhs) 'lambda)
                  (sfy-fixed-params? (cadr rhs))
                  (= self 0)
                  (= nuses 1)
                  (equal? kind1 (length (cadr rhs))))
              (let* ([params (cadr rhs)]
                     [lbody (caddr rhs)]
                     [on-ref (lambda () x)] ; unreachable: the one use is the call
                     [on-app (lambda (as) (sfy-let 'let (map list params as) lbody))]
                     [sub (lambda (n) (sfy-rewrite x on-ref on-app n))])
                (continue
                  (rewrite sub (lambda (s) (occ-put (occ-merge-into s own) x '())))
                  (if rec? (occ-put total x '()) total)))]
            ;; RULE 2a -- propagate an immediate constant to its use sites.
            [(and (pair? rhs) (eq? (car rhs) 'const) (sfy-immediate? (cadr rhs)))
              (let* ([on-ref (lambda () rhs)]
                     [on-app (lambda (as) #f)] ; keep the (erroneous) call shape
                     [sub (lambda (n) (sfy-rewrite x on-ref on-app n))])
                (continue (rewrite sub (lambda (s) (occ-put s x '())))
                          (if rec? (occ-put total x '()) total)))]
            ;; RULE 3 -- drop an unreferenced binding whose right-hand side is
            ;; syntactically effect-free.  This is what removes the closure
            ;; allocation, not merely the work the closure guarded.
            [(and (= nuses 0) (sfy-effect-free? rhs))
              (loop rest kept body bsum (if rec? (occ-subtract total own) total))]
            [else (loop rest (cons b kept) body bsum total)]))))))

;; ---- the pass ----------------------------------------------------------
;; One bottom-up rewrite: simplify the children, then apply the rules at this
;; node.  `set!` has no clause on purpose (see the header).  `sfy*` returns the
;; simplified node and its occurrence summary as a pair.
(define (sfy-entry b) ; (name rhs) -> (name rhs' summary)
  (let ([r (sfy* (cadr b))]) (list (car b) (car r) (cdr r))))

(define (sfy* e)
  (match e
    [(const ,d) (cons e '())]
    [,x (guard (symbol? x)) (cons x (occ-one x 'ref))]
    [(global-ref ,s) (cons e '())]
    [(global-set! ,s ,rhs)
      (let ([r (sfy* rhs)]) (cons `(global-set! ,s ,(car r)) (cdr r)))]
    [(if ,a ,b ,c) (let ([ra (sfy* a)] [rb (sfy* b)] [rc (sfy* c)])
                     (cons `(if ,(car ra) ,(car rb) ,(car rc))
                           (occ-union* (list (cdr ra) (cdr rb) (cdr rc)))))]
    [(seq ,a ,b) (let ([ra (sfy* a)] [rb (sfy* b)])
                   (cons `(seq ,(car ra) ,(car rb)) (occ-union (cdr ra) (cdr rb))))]
    ;; a fold happens only over constant arguments, whose summaries are empty
    [(primcall ,op . ,args) (let ([rs (map sfy* args)])
                              (cons (sfy-fold op (map car rs))
                                    (occ-union* (map cdr rs))))]
    [(lambda ,params ,body) (let ([rb (sfy* body)])
                              (cons `(lambda ,params ,(car rb))
                                    (occ-hide (cdr rb) (param-names params))))]
    [(let ,binds ,body) (sfy-bind 'let (map sfy-entry binds) (sfy* body))]
    [(letrec ,binds ,body) (sfy-bind 'letrec (map sfy-entry binds) (sfy* body))]
    [(apply ,f . ,args) (let ([rs (map sfy* (cons f args))])
                          (cons `(apply ,@(map car rs)) (occ-union* (map cdr rs))))]
    ;; a name in operator position occurs as a call with that many arguments
    [(call ,f . ,args)
      (let ([rf (if (symbol? f) (cons f (occ-one f (length args))) (sfy* f))]
            [rs (map sfy* args)])
        (cons `(call ,(car rf) ,@(map car rs))
              (occ-union* (cons (cdr rf) (map cdr rs)))))]))

(define (sfy e) (car (sfy* e)))

;; Each rule can expose work for the others -- inlining creates a `let` of
;; constants, folding empties a binding, dropping it can strand the next one --
;; and a chain of calls needs one round per link.  Rather than ordering the rules
;; cleverly in a single traversal, run the whole rewrite to a fixed point.  The
;; cap is a runaway guard, not a tuning knob: the pass is a pure function of the
;; term, so the same input reaches the same fixed point in the same number of
;; rounds on every host and every compilation path (the cross-path byte-identity guarantee).
(define sfy-max-rounds 10)

(define (simplify e)
  (let loop ([e e] [n 0])
    (let ([e2 (sfy e)])
      (cond [(equal? e2 e) e2] [(>= n sfy-max-rounds) e2] [else (loop e2 (+ n 1))]))))
