;;; prelude.scm -- standard library procedures prepended to every program.
;;;
;;; Pure Scheme over the core primitives + variadic lambda; the driver
;;; (src/compile.ss) prepends these top-level defines to each program, with
;;; user-wins shadowing (a user define of the same name drops the prelude's).
;;; See openspec prelude-mechanism.  memq/assq compare with eq?; member/assoc
;;; are their structural analogues over equal? (see openspec
;;; equality-and-list-library).  not/eq?/eqv?/equal? are primitives (see
;;; prim-table), so they are not defined here.

;;; --- derived syntactic forms (syntax-rules macros) ------------------------
;;; cond/and/or/when/unless/let* are macros expanded by src/passes/expand.ss.
;;; Named `let` is still hand-written there (it overloads the core `let`
;;; keyword).  `t` in `or`/`cond` is a macro-introduced temporary and is renamed
;;; hygienically per expansion, so it cannot capture user identifiers.

(define-syntax and
  (syntax-rules () ((_) #t) ((_ e) e) ((_ e1 e2 ...) (if e1 (and e2 ...) #f))))

(define-syntax or
  (syntax-rules ()
    ((_) #f)
    ((_ e) e)
    ((_ e1 e2 ...) (let ((t e1)) (if t t (or e2 ...))))))

;; when/unless: the UNTAKEN branch is the unspecified value, not #f (change:
;; unspecified-value).  `when` gets it from the two-armed `if` -- the parser supplies the
;; missing alternative -- and `unless`, which needs the else arm for its body, spells it
;; with the `(if #f #f)` idiom.  (R7RS leaves the result unspecified even when the branch
;; IS taken; Emit returns the body value there, as most implementations do.)
;; `unless`'s nested `(if #f #f)` emits a dead branch diamond (+8 IR lines per use), the
;; same cost `case`/`do` already pay for the idiom.  It costs nothing in the binary:
;; `icmp ne i64 1, 1` is constant-folded, and clang -O2 collapses the whole diamond
;; (verified against the emitted IR), so the standalone-executable size goal is unaffected.
(define-syntax when (syntax-rules () ((_ test e ...) (if test (begin e ...)))))

(define-syntax unless
  (syntax-rules () ((_ test e ...) (if test (if #f #f) (begin e ...)))))

(define-syntax let*
  (syntax-rules ()
    ((_ () body ...) (begin body ...))
    ((_ ((x v) rest ...) body ...) (let ((x v)) (let* (rest ...) body ...)))))

;; cond: falling off the end with no clause matched yields the unspecified value, not #f
;; (change: unspecified-value) -- matching `case`'s no-match rule below.
(define-syntax cond
  (syntax-rules (else =>)
    ((_) (if #f #f))
    ((_ (else e ...)) (begin e ...))
    ((_ (test => proc) rest ...) (let ((t test)) (if t (proc t) (cond rest ...))))
    ((_ (test) rest ...) (let ((t test)) (if t t (cond rest ...))))
    ((_ (test e ...) rest ...) (if test (begin e ...) (cond rest ...)))))

;; `case`: evaluate KEY once, then run the first clause whose datum list contains
;; it (eqv?), else the `else` clause.  A parenthesized KEY is bound to a hygienic
;; temp `k` first (so it is not re-evaluated per clause); the recursive calls pass
;; the bound identifier, which no longer matches the compound-KEY rule.  Expands
;; to `cond` over `(memv k '(d ...))`.
;; The `=>` RECEIVER clause form (R7RS 4.2.1) is supported in both an ordinary clause and
;; the `else` clause: the selected clause's expression is applied to THE KEY, so
;; `(case (car '(c d)) ((a) 1) (else => (lambda (x) x)))` answers `c`.  Each receiver rule
;; must come BEFORE the clause form it would otherwise be shadowed by -- rules are tried in
;; order, so `(else e ...)` placed first would swallow `(else => f)` and expand `=>` as an
;; ordinary expression, which is the `unbound variable =>` this fixes (issue #81).
;; `k` is already the hygienic temp the compound-KEY rule bound, so the receiver gets the
;; key without re-evaluating the key expression.
;; NOTE: widening the literals list to `(else =>)` extends issue #92 from `cond` to `case`
;; -- this expander matches a literal by SPELLING, so a shadowed `=>` is still misread here
;; as it is there.  Inherited from how every literal is matched, not introduced here; #92
;; fixes both at once (design D4).
(define-syntax case
  (syntax-rules (else =>)
    ((_ (key ...) clause ...) (let ((k (key ...))) (case k clause ...)))
    ((_ k) (if #f #f))
    ((_ k (else => f)) (f k))
    ((_ k (else e ...)) (begin e ...))
    ((_ k ((d ...) => f) clause ...)
      (if (memv k (quote (d ...))) (f k) (case k clause ...)))
    ((_ k ((d ...) e ...) clause ...)
      (if (memv k (quote (d ...))) (begin e ...) (case k clause ...)))))

;; R7RS `do`: iterate with parallel-updated bindings.  Each binding is
;; (var init step) or (var init) [step defaults to var, i.e. unchanged].  On each
;; pass: if `test` holds, the result exprs run (unspecified value if none);
;; otherwise the commands run and every var is rebound to its step -- all steps
;; are evaluated before any rebind because they are the arguments of the loop
;; call.  %do-step supplies the default step.  (change: inexact-numbers)
(define-syntax %do-step (syntax-rules () ((_ x) x) ((_ x s) s)))
(define-syntax do
  (syntax-rules ()
    ((_ ((var init step ...) ...) (test result ...) command ...)
      (letrec ((loop (lambda (var ...)
                       (if test
                           (begin (if #f #f) result ...)
                           (begin command ... (loop (%do-step var step ...) ...))))))
        (loop init ...)))))

(define (list . xs) xs)

;;; --- compositional car/cdr accessors (cxr combinators) --------------------
;;; All twenty-eight: the four depth-2 forms, which R7RS-small puts in (scheme base),
;;; and the twenty-four depth-3 and depth-4 compositions, which it puts in
;;; (scheme cxr) -- see the partition in src/prelude-surface.scm for which library
;;; exports which.  Each is the named composition of the primitive car/cdr, the
;;; letters read right-to-left = innermost-first, so cXYZ = (cX (cYZ x)).
(define (caar x) (car (car x)))
(define (cadr x) (car (cdr x)))
(define (cdar x) (cdr (car x)))
(define (cddr x) (cdr (cdr x)))
(define (caaar x) (car (caar x)))
(define (caadr x) (car (cadr x)))
(define (cadar x) (car (cdar x)))
(define (caddr x) (car (cddr x)))
(define (cdaar x) (cdr (caar x)))
(define (cdadr x) (cdr (cadr x)))
(define (cddar x) (cdr (cdar x)))
(define (cdddr x) (cdr (cddr x)))
;;; The depth-4 forms.  Fifteen of the sixteen are new (change:
;;; scheme-base-partition, design D9): (scheme cxr) is specified to export
;;; twenty-four procedures, and shipping a library named after the standard in which
;;; (caddar x) is an unbound variable would be a worse conformance state than not
;;; having the library at all.  `cadddr` is the sixteenth and predates them -- the
;;; prelude grew as self-hosting needed names, which is why only it was here.  The
;;; compiler uses none of these, so they are homed in (scheme cxr) alone.
(define (caaaar x) (car (caaar x)))
(define (caaadr x) (car (caadr x)))
(define (caadar x) (car (cadar x)))
(define (caaddr x) (car (caddr x)))
(define (cadaar x) (car (cdaar x)))
(define (cadadr x) (car (cdadr x)))
(define (caddar x) (car (cddar x)))
(define (cdaaar x) (cdr (caaar x)))
(define (cdaadr x) (cdr (caadr x)))
(define (cdadar x) (cdr (cadar x)))
(define (cdaddr x) (cdr (caddr x)))
(define (cddaar x) (cdr (cdaar x)))
(define (cddadr x) (cdr (cdadr x)))
(define (cdddar x) (cdr (cddar x)))
(define (cddddr x) (cdr (cdddr x)))

(define (length xs)
  (let loop ([xs xs] [n 0]) (if (null? xs) n (loop (cdr xs) (+ n 1)))))

(define (reverse xs)
  (let loop ([xs xs] [acc (quote ())])
    (if (null? xs) acc (loop (cdr xs) (cons (car xs) acc)))))

;; append is variadic (R7RS): zero or more lists.  The compiler core uses 3-arg
;; append (e.g. emit-code-def's argdecls), and Chez's append is variadic, so
;; this must be too for the core to self-compile (fix-closure-self-compilation).
;;
;; Both loops run in bounded stack (issue #216): %append2 copies A front to back,
;; consing each copy onto B and linking it to the previous copy with set-cdr!, and
;; append folds its arguments from the right.  The mutated pairs are this call's own
;; fresh copies and none escapes before the result is returned, so the mutation is
;; unobservable; the last argument is still shared, never copied.
(define (%append2 a b)
  (if (null? a)
      b
      (let ([head (cons (car a) b)])
        (let loop ([tail head] [xs (cdr a)])
          (if (null? xs)
              head
              (let ([p (cons (car xs) b)]) (set-cdr! tail p) (loop p (cdr xs))))))))
(define (append . lists)
  (if (null? lists)
      (quote ())
      (let ([rev (reverse lists)])
        (let loop ([acc (car rev)] [more (cdr rev)])
          (if (null? more) acc (loop (%append2 (car more) acc) (cdr more)))))))

;; map/for-each are variadic (R7RS): one or more lists, walked in lockstep,
;; stopping at the shortest.  The single-list case is the fast path; the
;; multi-list case (used pervasively by the compiler core -- e.g. rename's
;; (map cons names new) and emit's (for-each ... slots (iota k))) applies f to
;; the i-th element of every list.  Chez's map/for-each are variadic, so these
;; match and the core self-compiles (fix-closure-self-compilation).
(define (%map1 f xs) (if (null? xs) (quote ()) (cons (f (car xs)) (%map1 f (cdr xs)))))
(define (%any-null? ls)
  (if (null? ls) #f (if (null? (car ls)) #t (%any-null? (cdr ls)))))
(define (%mapn f ls)
  (if (%any-null? ls)
      (quote ())
      (cons (apply f (%map1 car ls)) (%mapn f (%map1 cdr ls)))))
(define (map f xs . more) (if (null? more) (%map1 f xs) (%mapn f (cons xs more))))

(define (memq x xs) (if (null? xs) #f (if (eq? x (car xs)) xs (memq x (cdr xs)))))

;; memv: like memq but compares with eqv? (used by the `case` macro).
(define (memv x xs) (if (null? xs) #f (if (eqv? x (car xs)) xs (memv x (cdr xs)))))

(define (assq k xs)
  (if (null? xs) #f (if (eq? k (car (car xs))) (car xs) (assq k (cdr xs)))))

;;; --- structural list library (equality-and-list-library) ------------------
;;; member/assoc mirror memq/assq but compare with equal? (structural).
;; R7RS 6.4 gives both an optional `compare`, called as (compare key element) -- the key
;; first, which is fixed by the standard and observable.  The two-argument case keeps its
;; own tight loop so the common call does not pay for a procedure indirection.
(define (member x xs . rest)
  (if (null? rest)
      (if (null? xs) #f (if (equal? x (car xs)) xs (member x (cdr xs))))
      (member-by x xs (car rest))))
(define (member-by x xs same?)
  (if (null? xs) #f (if (same? x (car xs)) xs (member-by x (cdr xs) same?))))

(define (assoc k xs . rest)
  (if (null? rest)
      (if (null? xs) #f (if (equal? k (car (car xs))) (car xs) (assoc k (cdr xs))))
      (assoc-by k xs (car rest))))
(define (assoc-by k xs same?)
  (if (null? xs) #f (if (same? k (car (car xs))) (car xs) (assoc-by k (cdr xs) same?))))

(define (filter p xs)
  (if (null? xs)
      (quote ())
      (if (p (car xs)) (cons (car xs) (filter p (cdr xs))) (filter p (cdr xs)))))

;; fold-left: tail-recursive, f receives (acc elem), left-to-right (R6RS order).
(define (fold-left f acc xs)
  (if (null? xs) acc (fold-left f (f acc (car xs)) (cdr xs))))

;; fold-right: non-tail, f receives (elem acc), right-to-left (R6RS order).
(define (fold-right f acc xs)
  (if (null? xs) acc (f (car xs) (fold-right f acc (cdr xs)))))

;;; --- additional list/utility procedures (self-host-gap-sweep G10) ----------
;;; The compiler core assumes these; all are pure Scheme over existing prims.
;;; (predicate-taking procs take the predicate first, per R6RS.)

;; apply a procedure to each element for effect; returns the unspecified value.
(define (%for-each1 f xs)
  (if (null? xs) (if #f #f) (begin (f (car xs)) (%for-each1 f (cdr xs)))))
(define (%for-eachn f ls)
  (if (%any-null? ls)
      (if #f #f)
      (begin (apply f (%map1 car ls)) (%for-eachn f (%map1 cdr ls)))))
(define (for-each f xs . more)
  (if (null? more) (%for-each1 f xs) (%for-eachn f (cons xs more))))

;; #t iff the predicate holds for every element (short-circuits on #f).
(define (andmap p xs) (if (null? xs) #t (if (p (car xs)) (andmap p (cdr xs)) #f)))

;; first tail whose head satisfies the predicate, else #f.
(define (memp p xs) (if (null? xs) #f (if (p (car xs)) xs (memp p (cdr xs)))))

;; fourth-element accessor (extends the cxr set one deeper).
(define (cadddr x) (car (cdddr x)))

;; #t iff a proper list.  The fast cursor advances twice per turn while the
;; slow cursor advances once, so an eq? meeting detects a circular cdr chain
;; without allocating a visited list.  A null fast cursor is proper; any other
;; non-pair tail is dotted and therefore not a list.
(define (list? x)
  (let loop ([slow x] [fast x])
    (cond
      [(null? fast) #t]
      [(not (pair? fast)) #f]
      [else (let ([fast1 (cdr fast)])
              (cond
                [(null? fast1) #t]
                [(not (pair? fast1)) #f]
                [else (let ([slow1 (cdr slow)] [fast2 (cdr fast1)])
                        (if (eq? slow1 fast2) #f (loop slow1 fast2)))]))])))

(define (zero? n) (= n 0))

;; the sublist after n elements, the nth element, and the first n elements.
(define (list-tail xs n) (if (zero? n) xs (list-tail (cdr xs) (- n 1))))
(define (list-ref xs n) (car (list-tail xs n)))
;; R7RS 6.4.  Held back until pairs were mutable (change:
;; checked-primitive-arguments / GitHub issue #82) -- it is list-ref's store, and
;; there was nothing to store with.  `list-tail` does the walking, so a short list
;; reports through `cdr` and a non-pair through `set-car!`.
(define (list-set! xs n obj) (set-car! (list-tail xs n) obj))
(define (list-head xs n)
  (if (zero? n) (quote ()) (cons (car xs) (list-head (cdr xs) (- n 1)))))

;; a list of n copies of x.
;; R7RS 6.4: the fill is optional, and its omission leaves the elements unspecified;
;; 0 is the definite value make-vector's one-argument form also uses (change:
;; r7rs-small-alignment, B4).
(define (make-list n . fill)
  (let ([x (if (pair? fill) (car fill) 0)])
    (let loop ([i n] [acc (quote ())]) (if (zero? i) acc (loop (- i 1) (cons x acc))))))

;; the list (0 1 ... n-1).
(define (iota n)
  (let loop ([i 0] [acc (quote ())])
    (if (= i n) (reverse acc) (loop (+ i 1) (cons i acc)))))

;;; --- max / min (R7RS 6.2.6) -----------------------------------------------
;;; Variadic over one or more numbers (change: numeric-conformance, design D6 /
;;; GitHub issue #26 -- `max` used to be strictly binary and `min` did not exist).
;;;
;;; R7RS requires INEXACTNESS CONTAGION: if any argument is inexact the result is
;;; inexact, even when the argument that WON the comparison is exact.  That second
;;; half is the one a naive implementation gets wrong -- `(max 3.0 4)` is 4.0, not 4
;;; -- so the winner and the exactness are tracked separately: the fold carries a
;;; flag for "some argument was inexact" and the conversion happens once, at the end.
;;; Comparison itself is by numeric value across the exactness boundary, which `<`
;;; already does.
;;; The flag is `inex`, NOT `inexact?`: naming it after the predicate would shadow
;;; the predicate this very fold calls, and the shadowed call would ask a boolean.
(define (%minmax-fold pick xs best inex)
  (if
    (null? xs)
    (if inex (exact->inexact best) best)
    (%minmax-fold pick (cdr xs) (pick best (car xs)) (if inex #t (inexact? (car xs))))))
(define (%minmax pick a rest) (%minmax-fold pick rest a (inexact? a)))
(define (max a . rest) (%minmax (lambda (x y) (if (< x y) y x)) a rest))
(define (min a . rest) (%minmax (lambda (x y) (if (< y x) y x)) a rest))

;;; --- the R7RS 6.2 numeric inventory (change: numeric-conformance) -----------
;;; Emit's tower is two types -- a 61-bit exact integer and a double -- which R7RS
;;; 6.2.3 explicitly permits ("an implementation in which exact numbers are always
;;; integer").  Everything below is Scheme over the existing primitives; only what
;;; genuinely needs C (the flonum arm of the rounding family, classification, libm)
;;; is a `%`-op, which is what kept the staged-bootstrap cost proportional.
;;;
;;; The 6.2.3 exact-for-exact guarantee is honored throughout: abs, ceiling, floor,
;;; gcd, lcm, max, min, round, square, truncate and the division family all return
;;; exact results for exact arguments.  A result that leaves the fixnum range traps
;;; through the existing overflow diagnostic -- (abs FIXNUM_MIN) among them, whose
;;; magnitude is one past the range -- inherited from `+ - *`, not re-implemented.

;;; Type predicates apply to ANY object and answer #f for a non-number (R7RS 6.2.6),
;;; unlike the arithmetic predicates below them, which require a number.
(define (complex? n) (number? n))
(define (exact-integer? n) (if (exact? n) (integer? n) #f))
;;; `rational?` is the finite reals: every exact integer, and a flonum that is
;;; neither an infinity nor a NaN.  %finite? is the runtime's isfinite, so there is
;;; one definition of finiteness shared with (scheme inexact)'s `finite?`.
(define (rational? n) (if (number? n) (%finite? n) #f))

;;; Sign and parity require a number; `<` and `remainder` supply the trap, and
;;; remainder's integrality guard is what makes (odd? 7.5) an error rather than an
;;; answer.
(define (positive? n) (< 0 n))
(define (negative? n) (< n 0))
(define (even? n) (= 0 (remainder n 2)))
(define (odd? n) (if (= 0 (remainder n 2)) #f #t))

(define (abs n) (if (< n 0) (- 0 n) n))
(define (square n) (* n n))

;;; gcd/lcm: variadic, non-negative, exact for exact.  Identities are 0 and 1, so
;;; the no-argument cases fall out of the fold rather than being special-cased.
(define (%gcd2 a b) (if (= b 0) a (%gcd2 b (remainder a b))))
(define (%gcd-fold ns acc)
  (if (null? ns) acc (%gcd-fold (cdr ns) (%gcd2 (abs (car ns)) (abs acc)))))
(define (%lcm-fold ns acc)
  (if (null? ns)
      acc
      (let ([a (abs (car ns))])
        (if (= a 0) 0 (%lcm-fold (cdr ns) (quotient (* acc a) (%gcd2 acc a)))))))
(define (gcd . ns) (%gcd-fold ns 0))
(define (lcm . ns) (%lcm-fold ns 1))

;;; expt.  An exact base with a non-negative exact integer exponent stays EXACT, by
;;; repeated squaring -- so (expt 2 59) is exact and (expt 2 60), one past the
;;; largest fixnum, traps on overflow rather than silently going inexact.  A negative
;;; exponent has no exact value here (no rationals), so it returns the inexact one,
;;; which is the same 6.2.3 licence `/` already uses for a non-integral exact
;;; quotient.  Any inexact operand routes to %pow (libm).  (expt 0 0) is 1, per 6.2.6.
;;;
;;; The base is squared only when the halved exponent is nonzero, so every square is
;;; a factor the result still needs and none can overflow unless the result does
;;; (issue #222: squaring on the last step trapped on (expt 2 32)).
(define (%expt-exact b e acc)
  (if (= e 0)
      acc
      (let ([acc (if (odd? e) (* acc b) acc)] [e (quotient e 2)])
        (if (= e 0) acc (%expt-exact (* b b) e acc)))))
(define (expt b e)
  (if (exact? e)
      (if (< e 0) (%pow b e) (if (exact? b) (%expt-exact b e 1) (%expt-exact b e 1.0)))
      (%pow b e)))

;;; exact-integer-sqrt: Newton's method on exact integers, returning TWO values --
;;; the root and the remainder -- through the same `values` the rest of the library
;;; uses.  Stays exact end to end, which is the point of it existing alongside
;;; (scheme inexact)'s `sqrt`.  The argument is checked first (issue #239): Newton's
;;; loop accepts any number, and on a negative or inexact one it returned values such
;;; as (-1 -2) or (1.0 1.0) that break the s*s + r = k contract.
(define (%isqrt-loop n g)
  (let ([g2 (quotient (+ g (quotient n g)) 2)]) (if (< g2 g) (%isqrt-loop n g2) g)))
(define (%isqrt n) (if (= n 0) 0 (%isqrt-loop n n)))
(define (exact-integer-sqrt n)
  (if (and (exact-integer? n) (>= n 0))
      (let ([s (%isqrt n)]) (values s (- n (* s s))))
      (error "exact-integer-sqrt: not an exact nonnegative integer" n)))

;;; Rounding.  An exact integer is already rounded, so it is returned UNCHANGED --
;;; which is both the R7RS exactness rule and the reason a large-magnitude flonum
;;; never routes through the fixnum range: the inexact arm stays in double.
;;; `round` is round-half-to-EVEN (%flo-round is rint), so 2.5 -> 2.0 and 3.5 -> 4.0.
(define (floor n) (if (exact? n) n (%flo-floor n)))
(define (ceiling n) (if (exact? n) n (%flo-ceiling n)))
(define (truncate n) (if (exact? n) n (%flo-truncate n)))
(define (round n) (if (exact? n) n (%flo-round n)))

;;; The R7RS 6.2.6 division operators, over the truncating and flooring primitives
;;; that already exist -- so all six inherit their argument-domain rules (an
;;; integral flonum is accepted with contagion, anything else non-integer traps)
;;; and their division-by-zero trap, with no second implementation to keep in step.
;;; floor-quotient is derived rather than branched on signs: subtracting the
;;; flooring remainder makes the division exact, so the truncating quotient of the
;;; difference IS the flooring quotient.
(define (truncate-quotient n d) (quotient n d))
(define (truncate-remainder n d) (remainder n d))
(define (floor-remainder n d) (modulo n d))
(define (floor-quotient n d) (quotient (- n (modulo n d)) d))
(define (truncate/ n d) (values (quotient n d) (remainder n d)))
(define (floor/ n d) (values (floor-quotient n d) (modulo n d)))

;;; numerator/denominator, restricted to integer-VALUED arguments: n/1 for an exact
;;; integer and n/1.0 for an integral flonum.  R7RS defines them over rationals,
;;; which Emit does not represent, and 6.2.3 sanctions restricting the domain -- a
;;; best-effort rational reconstruction of a double would be misleading, not useful.
(define (numerator n) (if (integer? n) n (error "numerator: not an integer" n)))
(define (denominator n)
  (if (integer? n) (if (exact? n) 1 1.0) (error "denominator: not an integer" n)))

;;; The R7RS spellings of the exactness conversions.  The R5RS names remain, so
;;; both are available and neither is deprecated here.
(define (inexact n) (exact->inexact n))
(define (exact n) (inexact->exact n))

;; THE unspecified value -- one distinguished immediate, distinct from #f and '() and
;; truthy (change: unspecified-value).  `(if #f #f)` is the two-armed form, so the parser
;; supplies the missing alternative as `(primcall %unspec)`; this needs no special case.
;; The GENERATOR is exposed so a program can declare "no interesting result"; there is
;; deliberately no `unspecified?` predicate to test for it (R7RS-WG1 ballot #49).  What
;; Emit returns here is not a promise -- portable programs must not rely on it.
(define (void) (if #f #f))

;; construct a string from character arguments (via the list->string primitive).
(define (string . cs) (list->string cs))

;;; --- string-append over a list (self-host-gap-sweep G8) --------------------
;;; HISTORICAL: this was the callee of the parser's eta for a bare `string-append`
;;; in value position.  That special case was retired in favour of the
;;; self-contained `str` fold over raw primcalls (see `*integrable*` in
;;; src/parse.ss), so nothing calls this now; it is private (issue #29) and kept
;;; only because it is harmless and the fold's shape is easier to read beside it.
;;; Written in the common subset -- each `(string-append a b)` here is 2-arg, i.e.
;;; native under Chez and the binary primcall under Emit -- so the prelude still
;;; loads and runs under Chez.
(define (%str-concat xs)
  (if (null? xs) "" (string-append (car xs) (%str-concat (cdr xs)))))

;;; --- character / string library (string-char-library) ---------------------
;;; char comparisons are n-ary and chained, reducing through char->integer and
;;; the numeric comparisons.  `op` is a lambda wrapper (primitives are not
;;; first-class, so we cannot pass = / < directly); chr-cmp recurses over the
;;; user-defined comparison chain.
(define (chr-cmp op a b rest)
  (if (op (char->integer a) (char->integer b))
      (if (null? rest) #t (chr-cmp op b (car rest) (cdr rest)))
      #f))
(define (char=? a b . rest) (chr-cmp (lambda (x y) (= x y)) a b rest))
(define (char<? a b . rest) (chr-cmp (lambda (x y) (< x y)) a b rest))
(define (char>? a b . rest) (chr-cmp (lambda (x y) (> x y)) a b rest))
(define (char<=? a b . rest) (chr-cmp (lambda (x y) (<= x y)) a b rest))
(define (char>=? a b . rest) (chr-cmp (lambda (x y) (>= x y)) a b rest))

;; string->list: codepoint-indexed, built from the end so the list is in order.
(define (string->list s . rest)
  (let* ([len (string-length s)] [a (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'string->list a e len)
    (let loop ([i (- e 1)] [acc (quote ())])
      (if (< i a) acc (loop (- i 1) (cons (string-ref s i) acc))))))

;;; --- number->string (base-10 signed integers) -----------------------------
;;; Inverse of the reader's integer parsing (rd-parse-int), so it round-trips.
;;; Digits are peeled from the NON-POSITIVE magnitude of n via quotient/remainder
;;; by 10: for m <= 0, (remainder m 10) is in -9..0 so (- 0 (remainder m 10)) is
;;; the 0..9 digit, and (quotient m 10) truncates toward zero.  Working on the
;;; negative side (never negating the whole value) means the full fixnum range is
;;; handled exactly, INCLUDING the most-negative fixnum -- whose magnitude has no
;;; positive fixnum representation, so a negate-first approach would overflow.
(define (ns-digits m acc) ; m <= 0 -> chars of |m|, prepended to acc
  (ns-digits-radix m 10 acc))
;;; The same peel, in any supported radix (change: numeric-conformance).  Digits
;;; above 9 are lowercase, which is what the reader's rd-hex-digit accepts, so the
;;; radix forms round-trip too.
(define (%ns-digit-char d)
  (if (< d 10) (integer->char (+ 48 d)) (integer->char (+ 87 d)))) ; 87 + 10 = #\a
(define (ns-digits-radix m r acc) ; m <= 0 -> chars of |m| in radix r
  (let ([ch (%ns-digit-char (- 0 (remainder m r)))] [rest (quotient m r)])
    (if (= rest 0) (cons ch acc) (ns-digits-radix rest r (cons ch acc)))))
;;; Flonums route to the runtime formatter (%flonum->string: shortest round-
;;; trippable decimal, always with a '.').  `exact?` gates it -- exact? is true
;;; only for fixnums, so the integer path is unchanged; the flonum branch is
;;; never reached with a fixnum (and so is dead during the bootstrap regen, where
;;; %flonum->string is not yet a known primcall).  (change: inexact-numbers)
;;; The optional radix argument (change: numeric-conformance) takes 2, 8, 10, or 16
;;; for an exact integer.  An inexact number requires radix 10: R7RS 6.2.6 permits
;;; an error for the other radices, which is better than inventing a rendering the
;;; reader could not read back.
(define (%radix-ok? r) (if (= r 10) #t (if (= r 16) #t (if (= r 8) #t (= r 2)))))
(define (number->string n . rest)
  (let ([r (if (null? rest) 10 (car rest))])
    (if (%radix-ok? r)
        (if (exact? n)
            (cond
              [(= n 0) (string-copy "0")]
              [(< n 0) (list->string (cons #\- (ns-digits-radix n r (quote ()))))]
              [else (list->string (ns-digits-radix (- 0 n) r (quote ())))])
            (if (= r 10)
                (%flonum->string n)
                (error "number->string: radix must be 10 for an inexact number" r)))
        (error "number->string: unsupported radix" r))))

;;; string->number: the INVERSE, and deliberately built from the reader's own
;;; classifiers (rd-numeric?/rd-flonum?/rd-parse-int) rather than a second numeric
;;; grammar that could drift from the one the reader accepts.  Returns #f -- not an
;;; error -- for text that is not a number, per R7RS 6.2.6.  When the radix
;;; prefixes (#x/#b/#o/#e/#i) land in the reader, this inherits them for free.
(define (%digit-in-radix c r) ; digit value, or #f if not a digit in r
  (let ([v (let ([k (char->integer c)])
             (cond
               [(and (< 47 k) (< k 58)) (- k 48)]  ; 0-9
               [(and (< 96 k) (< k 123)) (- k 87)] ; a-z
               [(and (< 64 k) (< k 91)) (- k 55)]  ; A-Z
               [else 99]))])
    (if (< v r) v #f)))
(define (%radix-digits s i m r acc) ; accumulate DOWNWARD (see rd-digits-neg)
  (if (< i m)
      (let ([d (%digit-in-radix (string-ref s i) r)])
        (if d (%radix-digits s (+ i 1) m r (- (* acc r) d)) #f))
      acc))
(define (%string->int s r) ; signed integer in radix r, or #f
  (let ([m (string-length s)])
    (if (= m 0)
        #f
        (let ([c0 (char->integer (string-ref s 0))])
          (if (= c0 45) ; leading '-'
              (if (< 1 m) (%radix-digits s 1 m r 0) #f)
              (let ([start (if (= c0 43) 1 0)]) ; optional leading '+'
                (if (< start m)
                    (let ([neg (%radix-digits s start m r 0)]) (if neg (- 0 neg) #f))
                    #f)))))))
;;; `rd-number` IS the reader's number grammar, prefixes and all (change:
;;; reader-lexical-conformance, design D3), so this shares one grammar with the reader
;;; instead of restating it: `#x1f` parses here because it parses there, and a prefix in
;;; the text beats the `radix` argument for the same reason it does in a source file.
;;; The ONE difference is the one R7RS 6.2.6 requires -- where the reader REPORTS a
;;; number it cannot represent (`1/2`, `#x1.8`), string->number answers #f.  rd-number
;;; says so with a symbol, and a number is never a symbol, so that is the whole test.
(define (string->number s . rest)
  (let ([r (if (null? rest) 10 (car rest))])
    (if (%radix-ok? r)
        (let ([v (rd-number s r)]) (if (symbol? v) #f v))
        (error "string->number: unsupported radix" r))))

;;; --- exceptions: error objects, raise, guard (r7rs-exceptions-subset) ------
;;; R7RS `(error message irritant ...)` builds a CATCHABLE error object and raises
;;; it.  As a compatible superset we also accept a leading SYMBOL `who` (the
;;; compiler's internal call style, and how this prelude is written so it stays
;;; valid under the Chez bootstrap too), folding "who: message" into the message.
;;; Uncaught, an error renders and aborts as before (REPL host survives; a
;;; standalone executable exits non-zero).  %error-abort builds the error object
;;; in the runtime (rt_error) and raises it through the guard escape stack.
;;;
;;; The object carries a KIND saying what raised it (change: catchable-errors-with-kinds,
;;; design D1), and %raise-kinded is the one place the message is folded, so `error`, the
;;; reader's report and the file operations cannot disagree about the text.  Only the kind
;;; differs between them; every message is byte-identical to what it was.
(define (%raise-kinded kind a rest)
  (if (string? a)
      (raise (%make-error-object/kind a rest kind)) ; R7RS: (error message irritant ...)
      (raise (%make-error-object/kind
               (string-append (symbol->string a) (string-append ": " (car rest)))
               (cdr rest)
               kind)))) ; superset: (error who message ...)

(define (error a . rest) (%raise-kinded (quote error) a rest))

;;; The two kinded raisers.  A caller uses one of these INSTEAD of `error` exactly when
;;; R7RS says the condition it signals must answer `read-error?` or `file-error?`; they
;;; are otherwise `error` in every respect, including the who-prefix superset.
(define (%read-error a . rest) (%raise-kinded (quote read) a rest))
(define (%file-error a . rest) (%raise-kinded (quote file) a rest))

;;; --- dynamic extent: winds, escape continuations, handlers (dynamic-extent) --
;;; Rung 3 of the call/cc staircase (openspec/explorations/continuations-and-control.md).
;;; THREE structures, each with one job (design D4):
;;;   escape frames  -- in the runtime; setjmp targets, each with a generation id
;;;   *winds*        -- here; active dynamic-wind (before . after) pairs, innermost first
;;;   *handlers*     -- here; the R7RS current-exception-handler chain
;;; `raise` CALLS the current handler (it does not transfer); `guard` is a handler
;;; that escapes.  So there is one transfer mechanism, not two.
(define *winds* (quote ()))

;;; The handler chain -- and, created with it, the runtime's route INTO it (change:
;;; catchable-errors-with-kinds, design D3).  From the moment this initializer runs, a
;;; wrong type, an out-of-range index, an overflow, a division by zero or an improper
;;; `apply` list is RAISED here rather than aborting the process: the runtime builds the
;;; error object and calls this thunk, which is the whole of the hand-off.
;;;
;;; The arming rides *handlers*'s initializer rather than standing as its own definition,
;;; and that is load-bearing twice over.  Semantically the two are one thing -- a raiser
;;; with no handler chain has nowhere to deliver, so it is armed exactly when the chain
;;; it feeds exists.  Mechanically, the AOT tree-shake keeps a library binding only when
;;; something reaches it (compile-library*, src/core.ss), and an arming definition nothing
;;; references would be pruned out of every shipped executable -- silently, with traps
;;; quietly going back to aborting.  A bare top-level command would be kept, but the
;;; partition homes forms by the name they bind, so the prelude has no way to write one.
;;;
;;; Before this runs -- and in a --no-prelude program, which has no handler chain at all
;;; -- a trap takes the runtime's own print-and-abort path.  That is the correct
;;; behaviour there, not a degraded one.
(define *handlers*
  (begin (%set-trap-raiser! (lambda () (raise (%trap-object)))) (quote ())))

;;; Pop entries off the wind list until it is the captured TARGET, running each
;;; `after`.  The entry is popped BEFORE its `after` runs, so a raise or escape from
;;; inside an `after` cannot re-enter it and unwinding cannot loop; the new transfer
;;; then unwinds the rest on its own way out.
(define (%unwind-to target)
  (if (eq? *winds* target)
      #t
      (if (null? *winds*)
          #t ; target is not on this chain
          (let ((entry (car *winds*)))
            (set! *winds* (cdr *winds*))
            ((cdr entry))
            (%unwind-to target)))))

;;; Public extension used by the ordinary (scheme process-context) library.  Keeping
;;; the wind stack in this one owner lets `exit` share exactly the same cleanup order
;;; as continuation and exception transfers without exposing the stack itself.
(define (unwind-all!) (%unwind-to (quote ())))

;;; dynamic-wind: before, body, after -- with `after` on EVERY exit.  The normal
;;; path pops and runs it here; an escape or a raise runs it through %unwind-to.
(define (dynamic-wind before thunk after)
  (before)
  (set! *winds* (cons (cons before after) *winds*))
  (call-with-values
    thunk
    (lambda results (set! *winds* (cdr *winds*)) (after) (apply values results))))

;;; call/cc, restricted to ESCAPE continuations (design D1).  %run-guarded pushes a
;;; runtime escape frame and runs the thunk; %escape-frame reads that frame's id
;;; (innermost = ours, since nothing has been pushed since); %escape-to delivers a
;;; value to it.  %escape-to returns #f ONLY when no live frame carries the id --
;;; the capturing call has returned -- which is a diagnostic, not a jump into a dead
;;; frame.  Re-entrant continuations are rung 4 and are not supported.
(define (call-with-current-continuation f)
  (let ((saved-winds *winds*))
    (cdr
      (%run-guarded
        (lambda ()
          (let ((id (%escape-frame)))
            (f (lambda vs
                 ;; Liveness FIRST.  Unwinding to a dead continuation's depth would
                 ;; run the `after` thunks -- including the one that pops the very
                 ;; handler meant to report this error -- for a transfer that cannot
                 ;; happen.  When live, %escape-to does not return.
                 (if (%escape-live? id)
                     (begin (%unwind-to saved-winds) (%escape-to id (apply values vs)))
                     #f)
                 (error 'call/cc "continuation invoked outside its extent")))))))))

(define (call/cc f) (call-with-current-continuation f))

;;; Install HANDLER for the dynamic extent of THUNK, returning the thunk's value.
;;; The push/pop rides dynamic-wind, so an escape out of the thunk restores the
;;; chain for free.  This IS R7RS 6.11's `with-exception-handler` -- same signature,
;;; same semantics -- and it is spelled that way rather than `%…` because `guard`'s
;;; template calls it in the IMPORTER's scope, so the name is published either way
;;; (change: scheme-base-declared-surface, issue #29); publishing the R7RS spelling
;;; is a conformance gain instead of an internal leak.
(define (with-exception-handler handler thunk)
  (let ((saved *handlers*))
    (dynamic-wind (lambda () (set! *handlers* (cons handler saved)))
                  thunk
                  (lambda () (set! *handlers* saved)))))

;;; raise any object: call the current handler with the chain popped to the outer
;;; one, per R7RS.  A handler for `raise` must not return -- `guard`'s escapes.  When
;;; one does, R7RS 6.11 has "a secondary exception raised in the same dynamic
;;; environment as the handler", so it is raised with the chain still popped, where an
;;; enclosing `guard` or outer handler can catch it (change: r7rs-small-alignment,
;;; design D6).  With no outer handler that raise could only abort, so the original
;;; object is reported instead -- the diagnostic an uncaught raise always gave.  With no
;;; handler at all, %raise renders and aborts exactly as before.
(define (raise obj)
  (if (null? *handlers*)
      (%raise obj)
      (let ((h (car *handlers*)) (saved *handlers*))
        (set! *handlers* (cdr *handlers*))
        (h obj)
        (if (null? *handlers*)
            (begin (set! *handlers* saved) (%raise obj))
            (error "handler returned from non-continuable raise" obj)))))

;;; Continuable delivery uses the same stack as `raise`, but a returning handler
;;; restores the installed handler and supplies every one of its values to the call
;;; site.  dynamic-wind also restores the chain if the handler transfers outward;
;;; during the handler call the saved outer chain is current, as R7RS requires.
(define (raise-continuable obj)
  (if (null? *handlers*)
      (%raise obj)
      (let ((handler (car *handlers*)) (saved *handlers*))
        (dynamic-wind (lambda () (set! *handlers* (cdr saved)))
                      (lambda () (handler obj))
                      (lambda () (set! *handlers* saved))))))

;;; R7RS 6.14 `features`: the feature identifiers `cond-expand` tests, as a fresh list
;;; (change: portable-library-surface, design D10).  `(%advertised-features)` is an
;;; expander intrinsic that becomes the quoted list of the compiler's ONE declaration,
;;; *advertised-features* in src/core.ss, so the procedure and `cond-expand` cannot
;;; disagree.  It is captured when (scheme base) is compiled, which for the baked set is
;;; when the compiler is built -- the same moment its own cond-expands are resolved.
;;; The platform identifiers (`posix`, the OS, the architecture) come from the runtime
;;; this executable runs on (change: r7rs-small-alignment, design D12); the compiler's
;;; cond-expand reads the same primitive at startup (set-platform-features!).
(define (features) (append (%advertised-features) (%platform-features)))

;;; R7RS error-object accessors over the runtime error-object representation.
(define (error-object? x) (%error-object? x))
(define (error-object-message x) (%error-object-message x))
(define (error-object-irritants x) (%error-object-irritants x))

;;; R7RS 6.11's two source predicates, and the WHOLE of the public surface over the
;;; kind -- there is deliberately no `error-object-kind`, which is what keeps the
;;; encoding an internal detail a later change may replace (design D1).  The
;;; %error-object? test comes first because %error-object-kind is a checked accessor:
;;; these must answer #f for a non-error object, not report on one.
(define (read-error? x)
  (and (%error-object? x) (eq? (%error-object-kind x) (quote read))))
(define (file-error? x)
  (and (%error-object? x) (eq? (%error-object-kind x) (quote file))))

;;; guard: evaluate BODY; if it raises, bind the object to VAR and run the clauses
;;; as a `cond` in the guard's continuation.  No matching clause (and no else)
;;; re-raises outward.  This is R7RS's own shape (change: dynamic-extent, design
;;; D4): `guard` is not a mechanism of its own -- it installs a HANDLER that escapes
;;; to the guard's continuation, so the intervening dynamic-wind `after` thunks run
;;; on the ordinary escape path.
;;;
;;; DEVIATION (recorded): R7RS reraises a non-matching guard "within the dynamic
;;; environment of the original call to raise".  That needs re-entering a
;;; continuation whose extent has ended (rung 4); here the reraise happens in the
;;; GUARD's dynamic environment, so `after` thunks between the raise point and the
;;; guard have already run and do not run again.
(define-syntax guard
  (syntax-rules ()
    ((_ (var clause ...) body ...)
      (let ((%gres (call-with-current-continuation
                     (lambda (%gk)
                       (with-exception-handler
                         (lambda (%gobj) (%gk (cons #t %gobj)))
                         (lambda () (cons #f (begin body ...))))))))
        (if (car %gres)
            (let ((var (cdr %gres))) (%guard-clauses var clause ...))
            (cdr %gres))))))

(define-syntax %guard-clauses
  (syntax-rules (else =>)
    ((_ v) (raise v)) ; no clause matched
    ((_ v (else e ...)) (begin e ...))
    ((_ v (test => proc) rest ...)
      (let ((gt test)) (if gt (proc gt) (%guard-clauses v rest ...))))
    ((_ v (test) rest ...) (let ((gt test)) (if gt gt (%guard-clauses v rest ...))))
    ((_ v (test e ...) rest ...) (if test (begin e ...) (%guard-clauses v rest ...)))))

;;; --- parameter objects (change: dynamic-extent, design D3) -----------------
;;; A parameter is a closure over a one-slot cell.  R7RS specifies the object as
;;; callable with ZERO arguments returning its value, which is what makes it
;;; substitutable for a plain accessor procedure at any call site.  The one- and
;;; two-argument forms are internal to `parameterize`: one argument converts and
;;; sets (a new binding), two restore a previously converted value unconverted.
(define (make-parameter init . conv)
  (let ((convert (if (null? conv) (lambda (x) x) (car conv))) (cell (%make-vector 1 0)))
    (%vector-set! cell 0 ((if (null? conv) (lambda (x) x) (car conv)) init))
    (lambda args
      (if (null? args)
          (%vector-ref cell 0)
          (if (null? (cdr args))
              (%vector-set! cell 0 (convert (car args)))
              (%vector-set! cell 0 (car args)))))))

;;; parameterize rides dynamic-wind, so restoration on a normal exit, on an escape,
;;; and on a raise all come from one place (design D3).  Unsigiled and published as an
;;; EXTENSION (R7RS has no name for it): `parameterize`'s template calls it in the
;;; importer's scope, so it is exported either way (change:
;;; scheme-base-declared-surface, issue #29), and an honest 3-line procedure taking
;;; (params vals thunk) is better than a `%`-name that pretends to be private.
(define (with-parameters params vals thunk)
  (let ((olds (map (lambda (p) (p)) params)))
    (dynamic-wind (lambda () (for-each (lambda (p v) (p v)) params vals))
                  thunk
                  (lambda () (for-each (lambda (p v) (p v #f)) params olds)))))

(define-syntax parameterize
  (syntax-rules ()
    ((_ ((p v) ...) body ...)
      (with-parameters (list p ...) (list v ...) (lambda () body ...)))))

;;; --- let-values and let*-values (R7RS 4.2.2; change: r7rs-small-alignment, D5) ----
;;; let-values evaluates every init in the OUTER environment before binding any
;;; formals, so each init's values are first collected into a list held by a
;;; hygienic temporary -- one fresh `tmp` per clause, since each recursion step of
;;; %let-values-tmp introduces its own -- and the formals are then bound by applying
;;; a lambda to it, which also checks the value count against the formals.
;;; let*-values is sequential, so it nests call-with-values directly.
(define-syntax let-values
  (syntax-rules ()
    ((_ () body0 body ...) (let () body0 body ...))
    ((_ (binding ...) body0 body ...)
      (%let-values-tmp (binding ...) () (let () body0 body ...)))))

(define-syntax %let-values-tmp
  (syntax-rules ()
    ((_ () ((formals tmp init) ...) body)
      (let ((tmp (call-with-values (lambda () init) list)) ...)
        (%let-values-apply ((formals tmp) ...) body)))
    ((_ ((formals init) . rest) (acc ...) body)
      (%let-values-tmp rest (acc ... (formals tmp init)) body))))

(define-syntax %let-values-apply
  (syntax-rules ()
    ((_ () body) body)
    ((_ ((formals tmp) . rest) body)
      (apply (lambda formals (%let-values-apply rest body)) tmp))))

(define-syntax let*-values
  (syntax-rules ()
    ((_ () body0 body ...) (let () body0 body ...))
    ((_ ((formals init) . rest) body0 body ...)
      (call-with-values (lambda () init)
                        (lambda formals (let*-values rest body0 body ...))))))

;;; --- vector constructors (vectors change) ---------------------------------
;;; make-vector/vector-ref/vector-set!/vector-length/vector? are primitives;
;;; the variadic constructor and list conversion are prelude Scheme over them.
(define (list->vector xs)
  (let ([v (make-vector (length xs) 0)])
    (let loop ([xs xs] [i 0])
      (if (null? xs) v (begin (vector-set! v i (car xs)) (loop (cdr xs) (+ i 1)))))))
(define (vector . xs) (list->vector xs))

(define (list->bytevector bs)
  (let ([bv (make-bytevector (length bs) 0)])
    (let loop ([bs bs] [i 0])
      (if (null? bs)
          bv
          (begin (bytevector-u8-set! bv i (car bs)) (loop (cdr bs) (+ i 1)))))))
(define (bytevector . bs) (list->bytevector bs))

;;; --- R7RS-small surface completed (change: r7rs-conformance-suite) ------------
;;; The names below were absent from (scheme base) and are ordinary Scheme over the
;;; existing primitives.  Measured against chibi-scheme's R7RS suite; see
;;; openspec/explorations/r7rs-conformance-suite.md.
;;;
;;; Two conventions run through the whole batch:
;;;
;;;   * OPTIONAL RANGES.  R7RS gives most of these an optional [start [end]].  The
;;;     defaults come from rng-start/rng-end and every range is checked by rng-check
;;;     BEFORE any element is touched, so a bad range is a diagnostic rather than a
;;;     partially-mutated object.  That matches the indexed-access rule already in
;;;     force: out of range is a diagnostic, never an unchecked access.
;;;   * NO PRELUDE WRAPPER OVER AN INTEGRABLE.  A top-level define of an integrable
;;;     name SHADOWS the primitive completely -- for every arity, not just the one it
;;;     adds -- so wrapping `make-vector` here to give it an optional fill would cost
;;;     every existing two-argument call site its bare-primcall codegen.  Widening an
;;;     integrable's arity therefore belongs in *integrable* (src/parse.ss), not here.

;; Optional-range plumbing.  `rest` is the tail after the required arguments.
(define (rng-start rest) (if (pair? rest) (car rest) 0))
(define (rng-end rest len)
  (if (and (pair? rest) (pair? (cdr rest))) (car (cdr rest)) len))
(define (rng-check who s e len)
  (if (and (<= 0 s) (<= s e) (<= e len)) #t (error "range out of bounds" who s e len)))
;; A bulk mutator refuses a literal destination before it stores anything (change:
;; immutable-literals-and-hot-path-sweep, design D2), so the error names the procedure the
;; user called and the destination is left whole.  An empty range stores nothing, so it is
;; not an error even on a literal.  WHAT is the full message, "<procedure>: immutable <kind>".
(define (mut-check what dest s e)
  (if (or (= s e) (%mutable? dest)) #t (error what dest)))

;;; --- lists -------------------------------------------------------------------
;; assv completes the assq/assv/assoc family: eqv? rather than eq? or equal?.
(define (assv key al)
  (if (null? al) #f (if (eqv? key (car (car al))) (car al) (assv key (cdr al)))))

;; R7RS 6.4: a non-pair is returned as itself, and an improper tail is preserved --
;; list-copy is defined on "obj", not only on proper lists.  Iterative, like
;; %append2 (issue #216): each copy starts with the original's cdr and is relinked
;; to the next copy with set-cdr!, so the last copy keeps the improper tail.
(define (list-copy obj)
  (if (pair? obj)
      (let ([head (cons (car obj) (cdr obj))])
        (let loop ([tail head] [xs (cdr obj)])
          (if (pair? xs)
              (let ([p (cons (car xs) (cdr xs))]) (set-cdr! tail p) (loop p (cdr xs)))
              head)))
      obj))

;; list-set! is NOT here: it mutates a pair, and Emit has no set-car!/set-cdr!
;; (GitHub issue #82).  It arrives with them, not before -- there is no way to write it
;; over the current primitives.

;;; --- type and equivalence predicates -----------------------------------------
;; procedure? is a primitive (a closure tag test); boolean=?/symbol=? are n-ary over
;; the existing binary equivalences.
(define (boolean=? a b . rest) (eqv-chain? a (cons b rest)))
(define (symbol=? a b . rest) (eqv-chain? a (cons b rest)))
(define (eqv-chain? a rest)
  (if (null? rest) #t (if (eqv? a (car rest)) (eqv-chain? (car rest) (cdr rest)) #f)))

;;; --- string ordering (R7RS 6.7), n-ary and chained ----------------------------
;; Codepoint order, position by position; a proper prefix precedes what extends it.
;; str-cmp returns -1/0/1 so the four relations are one comparison each.
(define (str-cmp a b)
  (let ([la (string-length a)] [lb (string-length b)])
    (let loop ([i 0])
      (cond
        [(and (= i la) (= i lb)) 0]
        [(= i la) -1]
        [(= i lb) 1]
        [else (let ([ca (char->integer (string-ref a i))]
                    [cb (char->integer (string-ref b i))])
                (cond [(< ca cb) -1] [(< cb ca) 1] [else (loop (+ i 1))]))]))))
(define (str-chain? ok? a rest)
  (if (null? rest)
      #t
      (if (ok? a (car rest)) (str-chain? ok? (car rest) (cdr rest)) #f)))
;; The string comparisons take any number of strings.  Zero or one compare true, an
;; extension of R7RS's two-or-more that SRFI 152 relies on and that `=` and `string=?`
;; already follow (change: add-srfi-152-strings).
(define (str-chain-list? ok? ss) (if (null? ss) #t (str-chain? ok? (car ss) (cdr ss))))
(define (string<? . ss) (str-chain-list? (lambda (x y) (< (str-cmp x y) 0)) ss))
(define (string>? . ss) (str-chain-list? (lambda (x y) (< 0 (str-cmp x y))) ss))
(define (string<=? . ss) (str-chain-list? (lambda (x y) (not (< 0 (str-cmp x y)))) ss))
(define (string>=? . ss) (str-chain-list? (lambda (x y) (not (< (str-cmp x y) 0))) ss))

;;; --- vectors -----------------------------------------------------------------
(define (vector->list v . rest)
  (let* ([len (vector-length v)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'vector->list s e len)
    (let loop ([i (- e 1)] [acc (quote ())])
      (if (< i s) acc (loop (- i 1) (cons (vector-ref v i) acc))))))

(define (vector-copy v . rest)
  (let* ([len (vector-length v)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'vector-copy s e len)
    (let ([out (make-vector (- e s) 0)])
      (let loop ([i s])
        (if (= i e)
            out
            (begin (vector-set! out (- i s) (vector-ref v i)) (loop (+ i 1))))))))

(define (vector-append . vs)
  (let ([out (make-vector (vec-total vs) 0)])
    (let loop ([vs vs] [at 0])
      (if (null? vs)
          out
          (let* ([v (car vs)] [n (vector-length v)])
            (let inner ([i 0])
              (if (= i n)
                  (loop (cdr vs) (+ at n))
                  (begin
                    (vector-set! out (+ at i) (vector-ref v i))
                    (inner (+ i 1))))))))))
(define (vec-total vs)
  (if (null? vs) 0 (+ (vector-length (car vs)) (vec-total (cdr vs)))))

(define (vector-fill! v fill . rest)
  (let* ([len (vector-length v)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'vector-fill! s e len)
    (mut-check "vector-fill!: immutable vector" v s e)
    (let loop ([i s])
      (if (= i e) (void) (begin (vector-set! v i fill) (loop (+ i 1)))))))

;; The copy direction is chosen so an OVERLAPPING move within one vector still behaves
;; as if the source range had been read in full before any element was written -- copy
;; downward when the destination starts after the source, upward otherwise.
(define (vector-copy! to at from . rest)
  (let* ([len (vector-length from)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'vector-copy! s e len)
    (rng-check 'vector-copy! at (+ at (- e s)) (vector-length to))
    (mut-check "vector-copy!: immutable vector" to s e)
    (if
      (< s at)
      (let loop ([k (- (- e s) 1)])
        (if (< k 0)
            (void)
            (begin (vector-set! to (+ at k) (vector-ref from (+ s k))) (loop (- k 1)))))
      (let loop ([k 0])
        (if (= k (- e s))
            (void)
            (begin
              (vector-set! to (+ at k) (vector-ref from (+ s k)))
              (loop (+ k 1))))))))

;; map/for-each over one or more vectors, stopping at the shortest (R7RS 6.8).
(define (vector-map f v . vs)
  (if (null? vs)
      (let* ([n (vector-length v)] [out (make-vector n 0)])
        (let loop ([i 0])
          (if (= i n)
              out
              (begin (vector-set! out i (f (vector-ref v i))) (loop (+ i 1))))))
      (let* ([all (cons v vs)] [n (vec-min-len all)] [out (make-vector n 0)])
        (let loop ([i 0])
          (if (= i n)
              out
              (begin (vector-set! out i (apply f (vec-nth all i))) (loop (+ i 1))))))))

(define (vector-for-each f v . vs)
  (if (null? vs)
      (let ([n (vector-length v)])
        (let loop ([i 0])
          (if (= i n) (void) (begin (f (vector-ref v i)) (loop (+ i 1))))))
      (let* ([all (cons v vs)] [n (vec-min-len all)])
        (let loop ([i 0])
          (if (= i n) (void) (begin (apply f (vec-nth all i)) (loop (+ i 1))))))))

(define (vec-min-len vs)
  (if (null? (cdr vs))
      (vector-length (car vs))
      (let ([a (vector-length (car vs))] [b (vec-min-len (cdr vs))]) (if (< a b) a b))))
(define (vec-nth vs i)
  (if (null? vs) (quote ()) (cons (vector-ref (car vs) i) (vec-nth (cdr vs) i))))

;;; --- strings and vectors of characters ---------------------------------------
(define (string->vector s . rest)
  (let* ([len (string-length s)] [a (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'string->vector a e len)
    (let ([out (make-vector (- e a) 0)])
      (let loop ([i a])
        (if (= i e)
            out
            (begin (vector-set! out (- i a) (string-ref s i)) (loop (+ i 1))))))))

(define (vector->string v . rest)
  (let* ([len (vector-length v)] [a (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'vector->string a e len)
    (list->string (vector->list v a e))))

;; string-map accepts a character or a string from F (the SRFI 152 extension of a case
;; R7RS leaves unspecified; change: add-srfi-152-strings, design D4).  While every result
;; is a character it fills a string of the known length in place.  The first string
;; result switches to str-map-rest, which collects the remaining pieces and concatenates
;; them.  Both loops iterate, so a long string needs no stack per character.
(define (string-map f s . ss)
  (let* ([all (cons s ss)] [n (str-min-len all)] [out (make-string n #\space)])
    (let loop ([i 0])
      (if (= i n)
          out
          (let ([r (str-map-call f s ss all i)])
            (if (char? r)
                (begin (string-set! out i r) (loop (+ i 1)))
                (str-map-rest f
                              s
                              ss
                              all
                              n
                              (+ i 1)
                              (list (str-map-piece r) (substring out 0 i)))))))))
(define (str-map-call f s ss all i)
  (if (null? ss) (f (string-ref s i)) (apply f (str-nth all i))))
(define (str-map-piece r)
  (cond
    [(char? r) (string r)]
    [(string? r) r]
    [else (error "string-map: procedure returned a non-character, non-string value"
                 r)]))
;; ACC holds the pieces so far, newest first.
(define (str-map-rest f s ss all n i acc)
  (if (= i n)
      (str-concat-reverse acc)
      (str-map-rest f
                    s
                    ss
                    all
                    n
                    (+ i 1)
                    (cons (str-map-piece (str-map-call f s ss all i)) acc))))
(define (str-concat-reverse pieces)
  (let ([out (make-string (str-total-length pieces 0) #\space)])
    (let fill ([ps pieces] [end (string-length out)])
      (if (null? ps)
          out
          (let* ([p (car ps)] [k (string-length p)] [start (- end k)])
            (let copy ([j 0])
              (if (= j k)
                  (fill (cdr ps) start)
                  (begin
                    (string-set! out (+ start j) (string-ref p j))
                    (copy (+ j 1))))))))))
(define (str-total-length pieces sum)
  (if (null? pieces)
      sum
      (str-total-length (cdr pieces) (+ sum (string-length (car pieces))))))

(define (string-for-each f s . ss)
  (if (null? ss)
      (let ([n (string-length s)])
        (let loop ([i 0])
          (if (= i n) (void) (begin (f (string-ref s i)) (loop (+ i 1))))))
      (let* ([all (cons s ss)] [n (str-min-len all)])
        (let loop ([i 0])
          (if (= i n) (void) (begin (apply f (str-nth all i)) (loop (+ i 1))))))))

(define (str-min-len ss)
  (if (null? (cdr ss))
      (string-length (car ss))
      (let ([a (string-length (car ss))] [b (str-min-len (cdr ss))]) (if (< a b) a b))))
(define (str-nth ss i)
  (if (null? ss) (quote ()) (cons (string-ref (car ss) i) (str-nth (cdr ss) i))))

(define (string-fill! s fill . rest)
  (let* ([len (string-length s)] [a (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'string-fill! a e len)
    (mut-check "string-fill!: immutable string" s a e)
    (let loop ([i a])
      (if (= i e) (void) (begin (string-set! s i fill) (loop (+ i 1)))))))

(define (string-copy! to at from . rest)
  (let* ([len (string-length from)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'string-copy! s e len)
    (rng-check 'string-copy! at (+ at (- e s)) (string-length to))
    (mut-check "string-copy!: immutable string" to s e)
    (if
      (< s at)
      (let loop ([k (- (- e s) 1)])
        (if (< k 0)
            (void)
            (begin (string-set! to (+ at k) (string-ref from (+ s k))) (loop (- k 1)))))
      (let loop ([k 0])
        (if (= k (- e s))
            (void)
            (begin
              (string-set! to (+ at k) (string-ref from (+ s k)))
              (loop (+ k 1))))))))

;;; --- bytevectors -------------------------------------------------------------
(define (bytevector-copy bv . rest)
  (let* ([len (bytevector-length bv)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'bytevector-copy s e len)
    (let ([out (make-bytevector (- e s) 0)])
      (let loop ([i s])
        (if (= i e)
            out
            (begin
              (bytevector-u8-set! out (- i s) (bytevector-u8-ref bv i))
              (loop (+ i 1))))))))

(define (bytevector-copy! to at from . rest)
  (let* ([len (bytevector-length from)] [s (rng-start rest)] [e (rng-end rest len)])
    (rng-check 'bytevector-copy! s e len)
    (rng-check 'bytevector-copy! at (+ at (- e s)) (bytevector-length to))
    (mut-check "bytevector-copy!: immutable bytevector" to s e)
    (if (< s at)
        (let loop ([k (- (- e s) 1)])
          (if (< k 0)
              (void)
              (begin
                (bytevector-u8-set! to (+ at k) (bytevector-u8-ref from (+ s k)))
                (loop (- k 1)))))
        (let loop ([k 0])
          (if (= k (- e s))
              (void)
              (begin
                (bytevector-u8-set! to (+ at k) (bytevector-u8-ref from (+ s k)))
                (loop (+ k 1))))))))

(define (bytevector-append . bvs)
  (let ([out (make-bytevector (bv-total bvs) 0)])
    (let loop ([bvs bvs] [at 0])
      (if (null? bvs)
          out
          (let* ([bv (car bvs)] [n (bytevector-length bv)])
            (let inner ([i 0])
              (if (= i n)
                  (loop (cdr bvs) (+ at n))
                  (begin
                    (bytevector-u8-set! out (+ at i) (bytevector-u8-ref bv i))
                    (inner (+ i 1))))))))))
(define (bv-total bvs)
  (if (null? bvs) 0 (+ (bytevector-length (car bvs)) (bv-total (cdr bvs)))))

;;; --- rationalize (R7RS 6.2.6) ------------------------------------------------
;;; The simplest number within `y` of `x`: smallest denominator, and among those the
;;; smallest numerator.  Emit has no exact rationals (issue #27), which splits this in
;;; two:
;;;
;;;   * INEXACT arguments -- the result is a flonum, so the simplest rational is found
;;;     by searching denominators upward (that IS the definition of simplest) and then
;;;     dividing.  `(rationalize .3 1/10)` -> 1/3 -> 0.3333333333333333, which is the
;;;     standard's own example and what Chez answers.
;;;   * EXACT arguments -- an exact result must be an integer here.  If the interval
;;;     holds one, the one nearest zero is the simplest and is returned exactly:
;;;     `(rationalize 7 3)` is 4, the smallest integer in [4, 10].  If the interval
;;;     holds no integer the true answer is a rational Emit cannot represent, so it
;;;     raises rather than rounding silently to a wrong value.
(define rat-max-denom 1000000)
(define (rationalize x y)
  (let ([lo (- x (abs y))] [hi (+ x (abs y))])
    (if (and (exact? x) (exact? y))
        (rat-exact lo hi)
        (rat-inexact (exact->inexact lo) (exact->inexact hi)))))
(define (rat-exact lo hi)
  (cond
    [(and (<= lo 0) (<= 0 hi)) 0] ; 0 is simplest whenever it is in range
    [(< 0 lo)
      (if (<= (rat-ceil lo) hi)
          (rat-ceil lo)
          (error "rationalize: no exact rational in range (Emit has no exact rationals)"
                 lo
                 hi))]
    [else (if (<= lo (rat-floor hi))
              (rat-floor hi)
              (error
                "rationalize: no exact rational in range (Emit has no exact rationals)"
                lo
                hi))]))
;; lo/hi are exact integers here (an exact non-integer cannot exist), so ceiling and
;; floor are the identity -- kept named so the intent survives if rationals ever land.
(define (rat-ceil x) x)
(define (rat-floor x) x)
(define (rat-inexact lo hi)
  (if (and (<= lo 0.0) (<= 0.0 hi))
      0.0
      (let loop ([d 1])
        (if (< rat-max-denom d)
            (error "rationalize: no rational found within the denominator limit" lo hi)
            (let ([n (rat-num-in (* lo d) (* hi d))])
              (if n (/ (exact->inexact n) (exact->inexact d)) (loop (+ d 1))))))))
;; the integer of smallest magnitude in [a, b], or #f when the interval holds none
(define (rat-num-in a b)
  (let ([c (rat-ceil-flo a)]) (if (<= (exact->inexact c) b) c #f)))
(define (rat-ceil-flo x)
  (let ([f (inexact->exact (floor x))]) (if (< (exact->inexact f) x) (+ f 1) f)))

;; --- multiple values (openspec multiple-values): values / call-with-values ---
;; A distinguished bundle carries 0 or >=2 values; exactly one value is returned
;; as itself (identity), so ordinary single-value code is untouched.  The bundle
;; is a disjoint HDR_MV wrapper (%list->mv) that only call-with-values consumes,
;; spreading it into the consumer via the existing `apply` -- so `(map ...)` and
;; `(apply consumer ...)` both work with no calling-convention change.
(define (values . vs)
  (if (and (pair? vs) (null? (cdr vs)))
      (car vs)         ; exactly one value -> identity
      (%list->mv vs))) ; zero or >=2 values -> a bundle carrying the list
(define (call-with-values producer consumer)
  (let ([r (producer)]) (if (%mv? r) (apply consumer (%mv->list r)) (consumer r))))

;; --- hash tables (openspec eq-keyed-hash-tables): equal? or eq? keyed -------
;; Built on vectors plus %hash/%eq-hash.  A table is an opaque HDR_HASHTABLE
;; wrapper (%make-hash-table) around a mutable spine vector
;; #(count buckets identity?).  `buckets` is a vector of association lists
;; ((key . val) ...).  An existing key is updated by rebuilding its bucket alist
;; (drop the old entry, prepend the new one).  The table grows (rehashes into
;; ~2x buckets) once count/nbuckets exceeds the load factor, keeping lookup
;; amortized O(1).  The mode flag always selects comparison and hashing together:
;; equal?/%hash or eq?/%eq-hash.  Bucket scans are the source of truth, so hash
;; collisions are merely slow, never wrong.
(define %ht-initial-buckets 8)
(define %ht-load-factor 3)

(define (make-hash-table)
  (%make-hash-table (vector 0 (make-vector %ht-initial-buckets (quote ())) #f)))
(define (make-eq-hash-table)
  (%make-hash-table (vector 0 (make-vector %ht-initial-buckets (quote ())) #t)))
(define (hash-table? x) (%hash-table? x))

(define (%ht-count ht) (vector-ref (%hash-table-spine ht) 0))
(define (%ht-buckets ht) (vector-ref (%hash-table-spine ht) 1))
(define (%ht-identity? ht) (vector-ref (%hash-table-spine ht) 2))
(define (%ht-set-count! ht n) (vector-set! (%hash-table-spine ht) 0 n))
(define (%ht-set-buckets! ht b) (vector-set! (%hash-table-spine ht) 1 b))

;; Both hashes are non-negative and nbuckets positive, so remainder == modulo.
(define (%ht-hash ht key) (if (%ht-identity? ht) (%eq-hash key) (%hash key)))
(define (%ht-key=? ht a b) (if (%ht-identity? ht) (eq? a b) (equal? a b)))
(define (%ht-index ht key nbuckets) (remainder (%ht-hash ht key) nbuckets))

;; The (key . val) pair for an equivalent key in an alist, or #f.
(define (%ht-assoc ht key al)
  (if (null? al)
      #f
      (if (%ht-key=? ht key (car (car al))) (car al) (%ht-assoc ht key (cdr al)))))
;; The alist with the first equivalent key removed.
(define (%ht-remove ht key al)
  (if (null? al)
      (quote ())
      (if (%ht-key=? ht key (car (car al)))
          (cdr al)
          (cons (car al) (%ht-remove ht key (cdr al))))))

(define (hash-table-ref/default ht key default)
  (let* ((bs (%ht-buckets ht))
         (p (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs))))))
    (if p (cdr p) default)))

(define (hash-table-contains? ht key)
  (let ((bs (%ht-buckets ht)))
    (if (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs))))
        #t
        #f)))

(define (hash-table-ref ht key)
  (let* ((bs (%ht-buckets ht))
         (p (%ht-assoc ht key (vector-ref bs (%ht-index ht key (vector-length bs))))))
    (if p (cdr p) (error "hash-table-ref: key not found" key))))

(define (hash-table-set! ht key val)
  (let* ((bs (%ht-buckets ht))
         (n (vector-length bs))
         (i (%ht-index ht key n))
         (al (vector-ref bs i))
         (existed (%ht-assoc ht key al)))
    (vector-set! bs i (cons (cons key val) (if existed (%ht-remove ht key al) al)))
    (if existed
        #f
        (begin
          (%ht-set-count! ht (+ (%ht-count ht) 1))
          (if (> (%ht-count ht) (* %ht-load-factor n)) (%ht-grow! ht) #f)))))

(define (hash-table-delete! ht key)
  (let* ((bs (%ht-buckets ht))
         (i (%ht-index ht key (vector-length bs)))
         (al (vector-ref bs i)))
    (if (%ht-assoc ht key al)
        (begin
          (vector-set! bs i (%ht-remove ht key al))
          (%ht-set-count! ht (- (%ht-count ht) 1)))
        #f)))

;; reinsert every entry into a ~2x bucket vector, recomputing each index
(define (%ht-grow! ht)
  (let* ((old (%ht-buckets ht))
         (newn (* 2 (vector-length old)))
         (newb (make-vector newn (quote ()))))
    (let loop ((i 0))
      (if (< i (vector-length old))
          (begin
            (let bloop ((al (vector-ref old i)))
              (if (null? al)
                  #f
                  (let* ((kv (car al)) (j (%ht-index ht (car kv) newn)))
                    (vector-set! newb j (cons kv (vector-ref newb j)))
                    (bloop (cdr al)))))
            (loop (+ i 1)))
          #f))
    (%ht-set-buckets! ht newb)))

(define (hash-table-size ht) (%ht-count ht))

(define (%ht-fold-buckets al acc)
  (if (null? al)
      acc
      (cons (cons (car (car al)) (cdr (car al))) (%ht-fold-buckets (cdr al) acc))))
(define (hash-table->alist ht)
  (let ((bs (%ht-buckets ht)))
    (let loop ((i 0) (acc (quote ())))
      (if (< i (vector-length bs))
          (loop (+ i 1) (%ht-fold-buckets (vector-ref bs i) acc))
          acc))))
(define (hash-table-keys ht) (map car (hash-table->alist ht)))
(define (hash-table-values ht) (map cdr (hash-table->alist ht)))

;;; --- reader (scheme-reader): read-from-string source text -> datum --------
;;; Recursive descent over a string; the scan position is threaded functionally
;;; as (datum . next-index) pairs.  Characters are classified by codepoint
;;; (char->integer) because char literals are not interned (so eq? on them does
;;; not hold).  v1 reads integers, symbols, lists, #t/#f, #\char, "strings"
;;; (no escapes), 'quote and `/,/,@ quasiquote sugar, skipping whitespace and
;;; ; line comments.

;; Space, tab, newline, return, and the page-layout characters form feed (12) and vertical
;; tab (11), which Chez's reader and R6RS also skip.  Page breaks are common in SRFI 13
;; lineage code (issue #226; change: add-srfi-152-strings, design D6).
(define (rd-ws? c)
  (let ([k (char->integer c)])
    (or (= k 32) (or (= k 9) (or (= k 10) (or (= k 13) (or (= k 12) (= k 11))))))))
(define (rd-digit? c) (let ([k (char->integer c)]) (and (< 47 k) (< k 58)))) ; '0'..'9'
(define (rd-delim? c) ; ends a token: ws or ( ) [ ] " ;
  (let ([k (char->integer c)])
    (or (rd-ws? c)
        (or (= k 40)
            (or (= k 41) (or (= k 91) (or (= k 93) (or (= k 34) (= k 59)))))))))

;;; --- how the reader reports (change: reader-lexical-conformance, design D2) --
;;; An rd-* procedure cannot RAISE.  The whole reader is homed in (emit internal),
;;; and design D10 of scheme-base-partition keeps `error`/`raise`/`*handlers*` out of
;;; the substrate -- duplicating the handler chain would split it, so a `guard` around
;;; a reader error would stop catching it.  Every rd-* procedure is therefore total:
;;; it returns an index or a (datum . index) pair, never a condition.
;;;
;;; A construct that cannot be completed or read travels outward as a NEGATIVE index.
;;; No valid position is negative, so the `(< i n)` test that already guards every scan
;;; rejects it, and the ENTRY POINTS -- read-from-string, read-all-from-string, and
;;; (scheme read)'s `read`, which live where `error` does -- turn it into an error.  An
;;; unfinished construct is reported only once the input has ended: the standard input
;;; port is first asked for more, so the REPL, which reads its forms with this reader,
;;; waits for the next line instead (change: reader-input-on-demand, design D1).
;;;
;;; The sentinel CARRIES the position the construct opened at, so the message can name
;;; it (and can re-extract the offending token from the source text): position p encodes
;;; as -3 - p.  -1 and -2 stay unused.
;;; A failing rd-* result is (REASON . sentinel) -- the pair shape every rd-* returns,
;;; with a symbol in place of the datum saying what went wrong.
(define (rd-fail-code p) (- -3 p)) ; opened at p -> the sentinel index
(define (rd-fail? i) (< i 0))
(define (rd-fail-pos i) (- (- 0 i) 3)) ; the sentinel index -> the position
(define (rd-fail why p) (cons why (rd-fail-code p)))

;;; --- the end of the buffer is not the end of the input (change: reader-input-on-demand,
;;; design D1, D2) ------------------------------------------------------------------------
;;; Every rd-* procedure takes the input as a string S of length N, and N is only where the
;;; text read SO FAR ends.  The standard input port delivers its input a line at a time, so
;;; when a scan reaches N it first asks for more, and takes its end-of-input branch only
;;; when there is none.  Files and strings have no more to give, so for them that branch
;;; is taken exactly as before.
;;;
;;; The input only grows at its end during a read, and every string a procedure is handed
;;; is an exact-length VIEW of a prefix of it.  A later view agrees with an earlier one
;;; below the earlier one's length, so a caller holding an older view is still right for
;;; every index below its own N.  A callee that consumed more input returns an index at or
;;; past the caller's N; the caller's own end test then fails, asks for more, and is handed
;;; the view that already exists, without reading.  Positions never shift during a read,
;;; so a failure code means the same position whichever view it was found in.
;;;
;;; `rd-more` is #f, or the source: a procedure taking the caller's N that answers a view
;;; longer than N -- the latest one if it already is, else after reading more -- or #f at
;;; end of input.  It is a global rather than a field of the reader state because a dozen
;;; lexeme procedures have no state argument, and tests and libraries call them directly.
;;; Every ENTRY POINT sets it first -- read-from-string and rd-all to #f, %read-port to its
;;; port's source -- so a raise in the middle of one read cannot leave a source behind for
;;; the next.  The reader calls no Scheme code that could re-enter it while a source runs.
;;; A library cannot assign another library's global, hence the setter.
(define rd-more #f)
(define (rd-set-more! source) (set! rd-more source))
(define (rd-refill n) (if rd-more (rd-more n) #f)) ; a view longer than N, or #f
;;; A view holding index J, or #f when the input ends at or before J.  For a lookahead
;;; past the character a procedure has already tested.
(define (rd-view-past s n j)
  (if (< j n)
      s
      (let ([v (rd-refill n)]) (if v (rd-view-past v (string-length v) j) #f))))
;;; A view at least J characters long, for cutting text out of the input after a scan
;;; that ended at J.  The scan may have refilled, so S may be older than its result.
(define (rd-latest s j) (if (<= j (string-length s)) s (rd-refill (string-length s))))

;;; Reader state has two deliberately different lifetimes.  Slot 0 is a mutable
;;; one-element fold-mode cell shared by every datum from one source/port.  Slots
;;; 1 and 2 are a label environment and its unforgeable placeholder marker,
;;; fresh for each outermost datum (and for a datum discarded by #;).
(define (rd-state ci)
  (list->vector (list (list->vector (list ci)) (quote ()) (list->vector (list #f)))))
(define (rd-state-from-cell cell)
  (list->vector (list cell (quote ()) (list->vector (list #f)))))
(define (rd-state-child st) (rd-state-from-cell (vector-ref st 0)))
(define (rd-fold? st) (vector-ref (vector-ref st 0) 0))
(define (rd-set-fold! st v) (vector-set! (vector-ref st 0) 0 v))

;;; Compares a character at a time and asks for more only to reach the next one, so a
;;; mismatch already in hand is answered without waiting for input.
(define (rd-match-at? s n i text)
  (let ([m (string-length text)])
    (let loop ([s s] [n n] [k 0])
      (cond
        [(= k m) #t]
        [(< (+ i k) n) (and (= (char->integer (string-ref s (+ i k)))
                               (char->integer (string-ref text k)))
                            (loop s n (+ k 1)))]
        [else (let ([v (rd-refill n)]) (and v (loop v (string-length v) k)))]))))
(define (rd-directive-end s n i text)
  (let ([j (+ i (string-length text))])
    (and (rd-match-at? s n i text)
         (let ([v (rd-view-past s n j)]) (or (not v) (rd-delim? (string-ref v j))))
         j)))

(define (rd-skip-line s n i) ; index just past the next newline (or the end)
  (if (< i n)
      (if (= (char->integer (string-ref s i)) 10) (+ i 1) (rd-skip-line s n (+ i 1)))
      (let ([v (rd-refill n)]) (if v (rd-skip-line v (string-length v) i) i))))
;;; #| ... |# NESTS (R7RS 7.1.2): the first |# closes only the innermost open block, so
;;; this counts depth rather than scanning for the first close.  p is where the OUTERMOST
;;; #| opened, and is what an unterminated comment reports.
(define (rd-block-open? s n i) ; "#|" begins at i
  (and (= (char->integer (string-ref s i)) 35)
       (let ([v (rd-view-past s n (+ i 1))])
         (and v (= (char->integer (string-ref v (+ i 1))) 124)))))
(define (rd-skip-block s n i d p) ; inside a block comment at depth d
  (if (< (+ i 1) n)
      (let ([a (char->integer (string-ref s i))]
            [b (char->integer (string-ref s (+ i 1)))])
        (cond
          [(and (= a 124) (= b 35)) ; |#  closes one level
            (if (= d 1) (+ i 2) (rd-skip-block s n (+ i 2) (- d 1) p))]
          [(and (= a 35) (= b 124)) ; #|  opens another
            (rd-skip-block s n (+ i 2) (+ d 1) p)]
          [else (rd-skip-block s n (+ i 1) d p)]))
      (let ([v (rd-refill n)])
        (if v (rd-skip-block v (string-length v) i d p) (rd-fail-code p)))))
;;; A block comment is WHITESPACE (design D1), so it is skipped here rather than
;;; dispatched as a datum -- which makes it work everywhere whitespace already works.
;;; (`#;` cannot live here: discarding a datum needs a full recursive read.)
(define (rd-skip-ws s n i st) ; next non-space token; directives mutate ST
  (if (and (<= 0 i) (< i n))
      (let ([c (string-ref s i)])
        (cond
          [(rd-ws? c) (rd-skip-ws s n (+ i 1) st)]
          [(= (char->integer c) 59) (rd-skip-ws s n (rd-skip-line s n (+ i 1)) st)]
          [(rd-block-open? s n i) (let ([j (rd-skip-block s n (+ i 2) 1 i)])
                                    (if (rd-fail? j) j (rd-skip-ws s n j st)))]
          [(rd-directive-end s n i "#!fold-case")
            =>
            (lambda (j) (rd-set-fold! st #t) (rd-skip-ws s n j st))]
          [(rd-directive-end s n i "#!no-fold-case")
            =>
            (lambda (j) (rd-set-fold! st #f) (rd-skip-ws s n j st))]
          [else i]))
      (if (< i 0)
          i
          (let ([v (rd-refill n)]) (if v (rd-skip-ws v (string-length v) i st) i)))))

(define (rd-token-end s n i) ; first delimiter index >= i (or the end)
  (if (< i n)
      (if (rd-delim? (string-ref s i)) i (rd-token-end s n (+ i 1)))
      (let ([v (rd-refill n)]) (if v (rd-token-end v (string-length v) i) i))))

(define (rd-all-digits? tok a m)
  (if (< a m) (if (rd-digit? (string-ref tok a)) (rd-all-digits? tok (+ a 1) m) #f) #t))
(define (rd-numeric? tok) ; optional +/- then >=1 digits
  (let ([m (string-length tok)])
    (and (< 0 m)
         (let ([c0 (char->integer (string-ref tok 0))])
           (cond
             [(rd-digit? (string-ref tok 0)) (rd-all-digits? tok 0 m)]
             [(or (= c0 45) (= c0 43)) (and (< 1 m) (rd-all-digits? tok 1 m))]
             [else #f])))))
(define (rd-digits tok a m acc)
  (if (< a m)
      (rd-digits tok (+ a 1) m (+ (* acc 10) (- (char->integer (string-ref tok a)) 48)))
      acc))
;;; A negative literal accumulates DOWNWARD rather than being built positive and
;;; negated (change: fixnum-overflow-trap).  The fixnum range is asymmetric --
;;; -2^60 is representable but +2^60 is not -- so the old (- 0 (rd-digits ...))
;;; formed an out-of-range positive for the most negative fixnum and got the right
;;; answer only because it wrapped twice.  Now that overflow traps, that literal
;;; would be unreadable.  Accumulating negatively never leaves the range for any
;;; in-range literal, and an out-of-range one still traps in the same `*`/`-` the
;;; positive side traps in.  `ns-digits` (number->string) and `fixnum-word`
;;; (src/emit.ss) already avoid negating for exactly this reason.
(define (rd-digits-neg tok a m acc)
  (if (< a m)
      (rd-digits-neg tok
                     (+ a 1)
                     m
                     (- (* acc 10) (- (char->integer (string-ref tok a)) 48)))
      acc))
(define (rd-parse-int tok)
  (let ([m (string-length tok)] [c0 (char->integer (string-ref tok 0))])
    (cond
      [(= c0 45) (rd-digits-neg tok 1 m 0)]
      [(= c0 43) (rd-digits tok 1 m 0)]
      [else (rd-digits tok 0 m 0)])))

;;; --- inexact real (flonum) literal recognition (change: inexact-numbers) ----
;;; A flonum token is  [sign] ( digits [. digits] | . digits ) [exp]  with at
;;; least one digit AND at least one of a dot or an exponent (a pure-digit token
;;; is an integer, matched by rd-numeric?).  exp = (e|E) [sign] >=1 digits.  This
;;; only CLASSIFIES the token; the value parse is the runtime strtod (correctly
;;; rounded, so it round-trips with the flonum printer) via %string->flonum.
(define (rd-dotchar? c) (= (char->integer c) 46)) ; the char .
(define (rd-exp-char? c) (let ([k (char->integer c)]) (or (= k 101) (= k 69)))) ; e E
(define (rd-sign-char? c) (let ([k (char->integer c)]) (or (= k 43) (= k 45)))) ; + -
(define (rd-scan-digits tok a m) ; index just past a run of >=0 digits
  (if (and (< a m) (rd-digit? (string-ref tok a))) (rd-scan-digits tok (+ a 1) m) a))
(define (rd-flonum? tok)
  (let ([m (string-length tok)])
    (and
      (< 0 m)
      (let ([i0 (if (rd-sign-char? (string-ref tok 0)) 1 0)])
        (let ([i1 (rd-scan-digits tok i0 m)]) ; past integer digits
          (let ([i2 (if (and (< i1 m) (rd-dotchar? (string-ref tok i1))) (+ i1 1) i1)])
            (let ([had-dot (< i1 i2)])
              (let ([i3 (rd-scan-digits tok i2 m)]) ; past fraction digits
                (and (or (< i0 i1) (< i2 i3))       ; at least one digit
                     (let ([i4 (if (and (< i3 m) (rd-exp-char? (string-ref tok i3)))
                                   (let ([i5 (if (and (< (+ i3 1) m)
                                                      (rd-sign-char?
                                                        (string-ref tok (+ i3 1))))
                                                 (+ i3 2)
                                                 (+ i3 1))])
                                     (let ([i6 (rd-scan-digits tok i5 m)])
                                       (if (< i5 i6) i6 -1))) ; exponent needs >=1 digit
                                   i3)])
                       (and (< -1 i4) ; valid (or no) exponent
                            (= i4 m)  ; consumed the whole token
                            (or had-dot (< i3 i4))))))))))))) ; a dot OR an exponent

;;; The three non-finite tokens (change: numeric-conformance, design D8 / GitHub
;;; issue #25).  The PRINTER has always emitted these -- (/ 1.0 0.0) prints as
;;; +inf.0 -- but rd-flonum? requires at least one digit, so they fell through to
;;; string->symbol and a program could not read back its own output: write/read
;;; silently turned a number into an identifier.  They are exact literal strings, so
;;; recognizing them costs one comparison ahead of the classifier.  %string->flonum
;;; is strtod, which reads "inf"/"nan" (and stops before the ".0"), so the VALUES
;;; come from the same converter as every other inexact literal rather than from
;;; arithmetic like (/ 1.0 0.0) that would depend on the host's division.
;;; Case-insensitive ASCII compare against a LOWERCASE literal, allocating nothing.
;;; rd-nonfinite is the last classifier in the radix-10 chain, so every SYMBOL the reader
;;; produces reaches it -- folding the token into a fresh string there would put an
;;; allocation on the compiler's own hot read path, and `define` and `lambda` are both six
;;; characters, so a length pre-check would not save it.  The length test short-circuits
;;; every other token before a character is looked at.
;;; Compares CODEPOINTS rather than characters: char=? is not a substrate name (the reader
;;; is written in terms of char->integer and = throughout), and this runs below the layer
;;; where the character procedures are in scope.
(define (rd-ci=? tok lower)
  (let ([len (string-length tok)])
    (if (= len (string-length lower))
        (let loop ([i 0])
          (if (< i len)
              (if (= (char->integer (rd-fold-char (string-ref tok i)))
                     (char->integer (string-ref lower i)))
                  (loop (+ i 1))
                  #f)
              #t))
        #f)))

;;; Matched CASE-INSENSITIVELY (change: r7rs-lexical-conformance).  R7RS 7.1.1 makes the
;;; whole numeric syntax case-insensitive -- `#X1F` and `1E2` already read here -- and a
;;; reader that took only the lowercase spelling turned an ordinary capitalization into an
;;; identifier, which is the same round-trip break these three tokens were added to close.
;;; The fold is on the COMPARISON, not the table: the three lowercase literals stay what is
;;; compared against, and the printer keeps emitting them, so no existing output moves.
(define (rd-nonfinite tok) ; the value, or #f if not one of the three
  (cond
    [(rd-ci=? tok "+inf.0") (%string->flonum "inf")]
    [(rd-ci=? tok "-inf.0") (%string->flonum "-inf")]
    [(rd-ci=? tok "+nan.0") (%string->flonum "nan")]
    [else #f]))

;;; --- one numeric grammar, entered from two places (design D3) --------------
;;; R7RS 6.2.5 lets a number literal carry at most one RADIX prefix (#b #o #d #x) and
;;; at most one EXACTNESS prefix (#e #i), in either order and either case.  The scanner
;;; below peels them off and hands the body to the classifiers that already exist --
;;; rd-numeric?/rd-parse-int, rd-nonfinite, rd-flonum?/%string->flonum, %string->int --
;;; so no second numeric grammar appears.  Both entry points feed it: rd-atom/rd-hash
;;; for the reader and `string->number` for the procedure, which is what makes "any
;;; token the reader accepts as a number is accepted there identically" true by
;;; construction rather than by review.
;;;
;;; rd-number answers the VALUE or one of three reason symbols, because the substrate
;;; cannot raise (see rd-fail above) and `string->number` must not raise at all -- R7RS
;;; 6.2.6 has it answer #f exactly where the reader reports:
;;;
;;;   rd-not-a-number  not numeric syntax -- the reader interns it as a symbol
;;;   rd-rational      n/m rational literal syntax, which Emit does not represent (D4)
;;;   rd-bad-number    prefixed, but the body does not fit the prefix (#x1.8, #b2, #foo)
(define (rd-radix-letter c) ; #b #o #d #x -> the radix, else #f
  (let ([k (char->integer c)])
    (cond
      [(or (= k 98) (= k 66)) 2]   ; b B
      [(or (= k 111) (= k 79)) 8]  ; o O
      [(or (= k 100) (= k 68)) 10] ; d D
      [(or (= k 120) (= k 88)) 16] ; x X
      [else #f])))
(define (rd-exactness-letter c) ; #e -> 1 (exact), #i -> 2 (inexact), else #f
  (let ([k (char->integer c)])
    (cond
      [(or (= k 101) (= k 69)) 1] ; e E
      [(or (= k 105) (= k 73)) 2] ; i I
      [else #f])))
;;; -> (RADIX EXACTNESS . BODY-INDEX), with #f for an absent prefix; or #f overall when
;;; a prefix is malformed or repeated (#x#x1, #q1, a token that is only "#").
(define (rd-scan-prefixes t m i r x)
  (if (and (< i m) (= (char->integer (string-ref t i)) 35))
      (if (< (+ i 1) m)
          (let ([nr (rd-radix-letter (string-ref t (+ i 1)))])
            (if nr
                (if r #f (rd-scan-prefixes t m (+ i 2) nr x))
                (let ([nx (rd-exactness-letter (string-ref t (+ i 1)))])
                  (if nx (if x #f (rd-scan-prefixes t m (+ i 2) r nx)) #f))))
          #f)
      (cons r (cons x i))))
(define (rd-radix-scan t m i r) ; index past a run of >=0 radix-r digits
  (if (and (< i m) (%digit-in-radix (string-ref t i) r))
      (rd-radix-scan t m (+ i 1) r)
      i))
;;; Rational literal SYNTAX: [sign] digits / digits, spanning the WHOLE body.  Spanning
;;; the whole body -- and requiring a digit before the slash -- is what leaves ordinary
;;; symbols with slashes in them alone: `call/cc` has no radix-10 digit where it would
;;; need one.  Whether the VALUE is representable is deliberately not asked (design D4).
(define (rd-rational-body? t m i r)
  (let ([i0 (if (and (< i m) (rd-sign-char? (string-ref t i))) (+ i 1) i)])
    (let ([i1 (rd-radix-scan t m i0 r)])
      (and (< i0 i1)
           (< i1 m)
           (= (char->integer (string-ref t i1)) 47) ; /
           (let ([i2 (rd-radix-scan t m (+ i1 1) r)])
             (and (< (+ i1 1) i2) (= i2 m)))))))
;;; #i is total -- every value this reader produces has an inexact image.  #e is not: it
;;; is exact only where the value is integral, so `#e0.5` names an exact number Emit does
;;; not represent and is reported on the same grounds as `1/2` (design D4).
(define (rd-exactness-apply v x) ; x: #f none, 1 exact, 2 inexact
  (cond
    [(not x) v]
    [(= x 2) (exact->inexact v)]
    [(exact? v) v]
    [(= v (%flo-truncate v)) (inexact->exact v)]
    [else (quote rd-rational)]))
(define (rd-body-number body r x)
  (if
    (= r 10)
    ;; radix 10 is the reader's own classifier chain.  The two cheap classifiers run
    ;; first and rd-nonfinite's three string comparisons last, so an ordinary integer
    ;; or decimal pays nothing for them; a non-finite token matches neither classifier
    ;; (rd-flonum? needs a digit), so the order is safe as well as cheaper.
    (cond
      [(rd-numeric? body) (rd-exactness-apply (rd-parse-int body) x)]
      [(rd-flonum? body) (rd-exactness-apply (%string->flonum body) x)]
      [else (let ([nf (rd-nonfinite body)])
              (cond
                [(not nf) (quote rd-not-a-number)]
                ;; #e+inf.0 names no exact number; #i+inf.0 and a bare +inf.0 are fine.
                [(and x (= x 1)) (quote rd-bad-number)]
                [else (rd-exactness-apply nf x)]))])
    ;; every other radix is integers only: a decimal point or an exponent is radix-10
    ;; syntax, so `#x1.8` is invalid number syntax rather than an identifier.
    (let ([v (%string->int body r)])
      (if v (rd-exactness-apply v x) (quote rd-not-a-number)))))
;;; The CLASSIFIERS run first and the rational-syntax scan only on their failure.  A token
;;; any classifier accepts holds no slash, so asking about rational syntax first cannot
;;; change the answer -- it only puts a redundant digit scan in front of every integer the
;;; compiler reads of its own source.  (Measured: the ordering is worth ~10% of reader
;;; time under the Chez-hosted host and is inside the noise on the self-hosted one, where
;;; per-call overhead dominates a short scan -- PERFORMANCE.md P5.  It is kept for the
;;; argument above rather than for the measurement.)
(define (rd-number t r0) ; token text (prefixes included) -> value/reason
  (let ([m (string-length t)])
    (if
      (and (< 0 m) (= (char->integer (string-ref t 0)) 35))
      ;; PREFIXED.  Only this path scans and allocates, and the token dispatch already
      ;; separated it out, so the ordinary token below pays nothing for it.
      (let ([p (rd-scan-prefixes t m 0 #f #f)])
        (if (not p)
            (quote rd-bad-number)
            (let ([r (if (car p) (car p) r0)] [x (cadr p)] [b (cddr p)])
              (let ([v (rd-body-number (substring t b m) r x)])
                (if (eq? v (quote rd-not-a-number))
                    ;; a token that CARRIED a prefix and no classifier took is either
                    ;; rational syntax or simply broken; either way it is reported,
                    ;; never interned.
                    (if (rd-rational-body? t m b r)
                        (quote rd-rational)
                        (quote rd-bad-number))
                    v)))))
      ;; UNPREFIXED.  In radix 10 only a digit, `+`, `-`, or `.` can begin a number, and
      ;; every classifier below, rd-rational-body? included, requires one of them first,
      ;; so any other first character answers at once (change:
      ;; immutable-literals-and-hot-path-sweep, design D9): an ordinary identifier no
      ;; longer runs the whole chain.  string->number takes this path too, so the two
      ;; stay aligned; another radix (string->number "ff" 16) is untouched.
      (if (and (= r0 10) (< 0 m) (not (rd-number-start? (string-ref t 0))))
          (quote rd-not-a-number)
          (let ([v (rd-body-number t r0 #f)])
            (if (eq? v (quote rd-not-a-number))
                (if (rd-rational-body? t m 0 r0) (quote rd-rational) v)
                v))))))
(define (rd-number-start? c)
  (or (rd-digit? c) (let ([k (char->integer c)]) (or (= k 43) (= k 45) (= k 46)))))
(define (rd-number-reason? v)
  (or (eq? v (quote rd-rational)) (eq? v (quote rd-bad-number))))

;;; --- case folding, during tokenization (change: reader-token-path, design D1) ---
;;; `include-ci` folds symbol case.  It used to do that by walking the forms the reader
;;; had already RETURNED (library-include-declarations design D6), which cannot be right:
;;; by then `|MixedCase|` and `MixedCase` are the same interned symbol, so the fold hit
;;; both and R7RS 7.1.1 -- the characters between the bars are the name, literally -- was
;;; violated on every bar-quoted identifier (GitHub issue #61).
;;;
;;; So the fold moved HERE, where the bars are still visible.  The mechanism is entirely
;;; negative space: the CI flag is threaded down the descent to rd-atom and is not passed
;;; to `rd-bar`, so a bar-quoted name has nothing to fold it.  It is applied on rd-atom's
;;; SYMBOL arm only, after the token has been classified, so a fold can never reach the
;;; text a number is parsed from.
;;;
;;; ASCII only: the substrate carries no Unicode case tables (there is no char-downcase
;;; in this file).  The Chez driver path folds with Chez's own `case-sensitive`, which
;;; DOES fold Unicode, so the two hosts agree on ASCII and diverge above it -- a recorded
;;; limit (design D4), pinned by an ASCII fixture rather than by construction.
(define (rd-fold-char c) ; ASCII A-Z -> a-z, everything else unchanged
  (let ([k (char->integer c)]) (if (and (< 64 k) (< k 91)) (integer->char (+ k 32)) c)))
(define (rd-fold-token tok)
  (let ([m (string-length tok)])
    (let loop ([i 0] [acc (quote ())])
      (if (= i m)
          (list->string (reverse acc))
          (loop (+ i 1) (cons (rd-fold-char (string-ref tok i)) acc))))))

(define (rd-atom s n i st) ; token -> number, interned symbol, or a report
  (let ([j (rd-token-end s n i)])
    (if (= i j)
        ;; An EMPTY token: the character here is a delimiter no datum arm claimed.  It
        ;; used to intern the empty symbol and return i unchanged, which spun rd-list
        ;; forever; reporting it is what makes `#;` before a closing paren terminate.
        (rd-fail (quote rd-unexpected) i)
        (let ([tok (substring (rd-latest s j) i j)])
          (let ([v (rd-number tok 10)])
            (cond
              [(eq? v (quote rd-not-a-number))
                (cons (string->symbol (if (rd-fold? st) (rd-fold-token tok) tok)) j)]
              [(rd-number-reason? v) (rd-fail v i)]
              [else (cons v j)]))))))

;;; The token a sentinel position points at, so a report can name what it read.  A report
;;; is made once the read has ended, from the latest view, so this asks for nothing more.
(define (rd-token-at s n p)
  (if (and (<= 0 p) (< p n))
      (let ([j (rd-token-end s n (+ p 1))]) (substring (rd-latest s j) p j))
      ""))

(define (rd-hex-digit c) ; hex char -> value (0 for non-hex)
  (let ([k (char->integer c)])
    (cond
      [(and (< 47 k) (< k 58)) (- k 48)]  ; 0-9
      [(and (< 96 k) (< k 103)) (- k 87)] ; a-f
      [(and (< 64 k) (< k 71)) (- k 55)]  ; A-F
      [else 0])))
;;; Whether C is a hex digit at all.  rd-hex-digit answers 0 for a non-digit, which the
;;; string escape can live with (it stops at the `;`) but #\xHH cannot: there the digits
;;; run to a DELIMITER, so `#\xyz` must be told apart from a codepoint rather than folded
;;; into one silently (change: r7rs-lexical-conformance).
(define (rd-hex-digit? c)
  (let ([k (char->integer c)])
    (cond
      [(and (< 47 k) (< k 58)) #t]  ; 0-9
      [(and (< 96 k) (< k 103)) #t] ; a-f
      [(and (< 64 k) (< k 71)) #t]  ; A-F
      [else #f])))
(define (rd-hex s n i acc) ; \xHH...; -> (codepoint . index-past-;)
  (if (< i n)
      (if (= (char->integer (string-ref s i)) 59) ; ;
          (cons acc (+ i 1))
          (rd-hex s n (+ i 1) (+ (* acc 16) (rd-hex-digit (string-ref s i)))))
      (let ([v (rd-refill n)]) (if v (rd-hex v (string-length v) i acc) (cons acc i)))))
(define (rd-str-esc c) ; escape letter -> the character it denotes
  (let ([k (char->integer c)])
    (cond
      [(= k 97) (integer->char 7)]   ; \a  alarm     (change: r7rs-lexical-conformance)
      [(= k 98) (integer->char 8)]   ; \b  backspace (change: r7rs-lexical-conformance)
      [(= k 110) (integer->char 10)] ; \n
      [(= k 116) (integer->char 9)]  ; \t
      [(= k 114) (integer->char 13)] ; \r
      [else c])))                    ; \\ \" and any other: the char itself
;;; R7RS 6.7 <intraline whitespace>: space or tab, and nothing else -- a newline ENDS a
;;; run of it rather than belonging to one, which is what makes the line continuation
;;; below decomposable into "whitespace, ending, whitespace".
(define (rd-intraline s n i) ; index just past a run of spaces/tabs
  (if (< i n)
      (let ([k (char->integer (string-ref s i))])
        (if (if (= k 32) #t (= k 9)) (rd-intraline s n (+ i 1)) i))
      (let ([v (rd-refill n)]) (if v (rd-intraline v (string-length v) i) i))))

;;; A `\` LINE CONTINUATION (R7RS 6.7): backslash, optional intraline whitespace, a line
;;; ending, optional intraline whitespace -- the whole run contributing NO characters, so a
;;; long literal can be broken across source lines without the break and the next line's
;;; indentation landing in its value.  `j` is the index just past the backslash; the answer
;;; is the index to resume at, or #f when this is an ordinary escape instead.
;;; All three line endings R7RS admits are accepted (LF, CR, CRLF), because a source file
;;; with CRLF endings would otherwise leave a stray return in every continued string.
(define (rd-line-continuation s n j)
  (let* ([w (rd-intraline s n j)] [v (rd-view-past s n w)])
    (if v
        (let ([k (char->integer (string-ref v w))] [m (string-length v)])
          (cond
            [(= k 10) (rd-intraline v m (+ w 1))]
            [(= k 13) (let ([u (rd-view-past v m (+ w 1))])
                        (if (and u (= (char->integer (string-ref u (+ w 1))) 10))
                            (rd-intraline u (string-length u) (+ w 2))
                            (rd-intraline v m (+ w 1))))]
            [else #f]))
        #f)))

;; `open` is the index of the opening " -- carried so the report can name where the string
;; STARTED, which is where the missing delimiter belongs (change: reader-input-termination).
(define (rd-string s n i open) ; i just past opening "; decodes escapes
  (let loop ([s s] [n n] [i i] [acc (quote ())])
    (if
      (< i n)
      (let* ([c (string-ref s i)] [k (char->integer c)])
        (cond
          [(= k 34) (cons (list->string (reverse acc)) (+ i 1))] ; closing "
          [(= k 92)                                              ; backslash escape
            ;; The escaped character must EXIST.  A source ending in a dangling backslash
            ;; used to read s[n] -- past the end of the input, and silently, because
            ;; indexed access is unchecked (issue #70).  A dangling \xHH needs no arm of
            ;; its own: rd-hex stops at the end, so the loop re-enters and ends below.
            (let ([v (rd-view-past s n (+ i 1))])
              (if
                (not v)
                (rd-fail (quote rd-unterminated-string) open)
                (let* ([m (string-length v)]
                       [e (string-ref v (+ i 1))]
                       ;; Tested BEFORE \xHH; and before the escape table: a backslash
                       ;; that begins a continuation is not naming a character at all, so
                       ;; it must not reach rd-str-esc (which would answer the whitespace
                       ;; itself).
                       [cont (rd-line-continuation v m (+ i 1))])
                  (cond
                    [cont (loop v m cont acc)] ; contributes nothing
                    [(= (char->integer e) 120) ; \xHH;
                      (let ([hx (rd-hex v m (+ i 2) 0)])
                        (loop v m (cdr hx) (cons (integer->char (car hx)) acc)))]
                    [else (loop v
                                m
                                (+ i 2)
                                (cons (rd-str-esc e) acc))]))))] ; \a \b \n \t \r \\ \"
          [else (loop s n (+ i 1) (cons c acc))]))
      (let ([v (rd-refill n)])
        (if v
            (loop v (string-length v) i acc)
            ;; NOT end of input: closing the string here fabricates a datum the source
            ;; does not contain, so a truncated file compiled as though complete (#66).
            (rd-fail (quote rd-unterminated-string) open))))))

;;; Datum labels.  Each entry is (number . #(state value)); `state` is pending
;;; while the labelled datum is being parsed and done afterward.  A reference to
;;; a pending entry becomes a private placeholder which the outermost read fixes
;;; through mutable pair/vector edges once the whole graph exists.
(define (rd-label-find st label)
  (let loop ([xs (vector-ref st 1)])
    (if (null? xs) #f (if (= label (car (car xs))) (car xs) (loop (cdr xs))))))
(define (rd-label-add! st label)
  (let ([entry (cons label (list->vector (list (quote pending) #f)))])
    (vector-set! st 1 (cons entry (vector-ref st 1)))
    entry))
(define (rd-placeholder st entry) (list->vector (list (vector-ref st 2) entry)))
(define (rd-placeholder? st x)
  (and (vector? x) (= (vector-length x) 2) (eq? (vector-ref x 0) (vector-ref st 2))))
(define (rd-placeholder-entry x) (vector-ref x 1))
(define (rd-seen? x seen)
  (if (null? seen) #f (if (eq? x (car seen)) #t (rd-seen? x (cdr seen)))))
(define (rd-label-scan s n i)
  (if (< i n)
      (if (rd-digit? (string-ref s i)) (rd-label-scan s n (+ i 1)) i)
      (let ([v (rd-refill n)]) (if v (rd-label-scan v (string-length v) i) i))))

(define (rd-resolve st x seen)
  (cond
    [(rd-placeholder? st x) (let ([cell (cdr (rd-placeholder-entry x))])
                              (rd-resolve st (vector-ref cell 1) seen))]
    [(pair? x) (if (rd-seen? x seen)
                   x
                   (let ([next (cons x seen)])
                     (set-car! x (rd-resolve st (car x) next))
                     (set-cdr! x (rd-resolve st (cdr x) next))
                     x))]
    [(vector? x) (if (rd-seen? x seen)
                     x
                     (let ([next (cons x seen)] [m (vector-length x)])
                       (let loop ([i 0])
                         (if (< i m)
                             (begin
                               (vector-set! x i (rd-resolve st (vector-ref x i) next))
                               (loop (+ i 1)))
                             x))))]
    [else x]))

;; A placeholder exists only for a `#N=` label, so a datum whose read defined none is
;; returned as read.  `rd-resolve` keeps the path from the root in a list, so walking every
;; datum made a deep list quadratic to read (change: immutable-literals-and-hot-path-sweep).
(define (rd-finish st r)
  (if (or (rd-fail? (cdr r)) (null? (vector-ref st 1)))
      r
      (cons (rd-resolve st (car r) (quote ())) (cdr r))))

(define (rd-label s0 n0 i st) ; i at first digit after #
  (let* ([j (rd-label-scan s0 n0 i)] [s (rd-view-past s0 n0 j)])
    (if (not s)
        (rd-fail (quote rd-label) (- i 1))
        (let* ([n (string-length s)]
               [label (rd-digits s i j 0)]
               [kind (char->integer (string-ref s j))]
               [old (rd-label-find st label)])
          (cond
            [(= kind 61) ; #N=
              (if old
                  (rd-fail (quote rd-label-duplicate) (- i 1))
                  (let* ([entry (rd-label-add! st label)]
                         [k (rd-skip-ws s n (+ j 1) st)]
                         [r (rd-datum s n k st)])
                    (if (rd-fail? (cdr r))
                        r
                        (let ([v (car r)] [cell (cdr entry)])
                          (if (and (rd-placeholder? st v)
                                   (eq? (rd-placeholder-entry v) entry))
                              (rd-fail (quote rd-label-self) (- i 1))
                              (begin
                                (vector-set! cell 0 (quote done))
                                (vector-set! cell 1 v)
                                r))))))]
            [(= kind 35) ; #N#
              (if (let ([v (rd-view-past s n (+ j 1))])
                    (and v (not (rd-delim? (string-ref v (+ j 1))))))
                  (rd-fail (quote rd-label) (- i 1))
                  (if old
                      (let ([cell (cdr old)])
                        (if (eq? (vector-ref cell 0) (quote pending))
                            (cons (rd-placeholder st old) (+ j 1))
                            (cons (vector-ref cell 1) (+ j 1))))
                      (rd-fail (quote rd-label-unresolved) (- i 1))))]
            [else (rd-fail (quote rd-label) (- i 1))])))))

(define (rd-hash s n i st) ; i just past #
  (if
    (<= n i)
    (let ([v (rd-refill n)])
      (if v
          (rd-hash v (string-length v) i st)
          (rd-fail (quote rd-eof) (- i 1)))) ; a lone #
    (let ([k (char->integer (string-ref s i))])
      (cond
        ;; #t / #true / #f / #false -- R7RS 7.1.1 gives each boolean two spellings, and the
        ;; whole token has to be consumed.  Dispatching on the single character `t` and
        ;; returning left `rue` behind for the next read, which is how `(list #true #false)`
        ;; came to report `unbound variable rue` (issue #74).  A token that is neither
        ;; spelling (`#tfoo`) is REPORTED rather than read as #t with a tail, because R7RS
        ;; requires a delimiter here and the tail is exactly the silent misread being fixed.
        [(if (= k 116) #t (= k 102))
          (let ([tok (let ([j (rd-token-end s n i)]) (substring (rd-latest s j) i j))])
            (cond
              [(string=? tok "t") (cons #t (+ i 1))]
              [(string=? tok "true") (cons #t (+ i 4))]
              [(string=? tok "f") (cons #f (+ i 1))]
              [(string=? tok "false") (cons #f (+ i 5))]
              [else (rd-fail (quote rd-hash-token) (- i 1))]))]
        [(rd-digit? (string-ref s i)) (rd-label s n i st)] ; #N= / #N#
        [(= k 92) (rd-char s n i st)]                      ; #\<char> or #\<name>
        ;; reader state travels INTO a vector literal: a symbol inside #( ... ) is a symbol the
        ;; read produces, and the old shape-walking fold missed it (design D3).
        ;; `(- i 1)` is the `#`, not the `(`: the construct the author opened is `#(`, so
        ;; that is what the unterminated report has to name.
        [(= k 40) (let ([r (rd-list s n (+ i 1) (quote ()) st (- i 1))]) ; #( -> vector
                    (if (rd-fail? (cdr r)) r (cons (list->vector (car r)) (cdr r))))]
        ;; #; -- DISCARD the next datum and read the one after it (design D1).  It
        ;; cannot be skipped as whitespace: throwing a datum away needs a full
        ;; recursive read, which rd-skip-ws neither does nor is allowed to fail at.
        ;; Stacking (#;#;a b c -> c) falls out of the recursion.
        [(= k 59)
          (let* ([child (rd-state-child st)]
                 [r (rd-finish child
                               (rd-datum s n (rd-skip-ws s n (+ i 1) child) child))])
            (if (rd-fail? (cdr r)) r (rd-datum s n (rd-skip-ws s n (cdr r) st) st)))]
        [(and (= k 117) ; #u8( ... ) -> bytevector
              (let ([v (rd-view-past s n (+ i 2))])
                (and v
                     (= (char->integer (string-ref v (+ i 1))) 56)    ; 8
                     (= (char->integer (string-ref v (+ i 2))) 40)))) ; (
          (let ([r (rd-list s
                            n
                            (+ i 3)
                            (quote ())
                            st
                            (- i 1))]) ; open at the #, as above
            (if (rd-fail? (cdr r)) r (cons (list->bytevector (car r)) (cdr r))))]
        ;; Everything else that begins with # is a PREFIXED NUMBER or nothing at all.
        ;; This arm used to fall through to string->symbol, which is what produced
        ;; `unbound variable x1f` for #x1f and `unbound variable |` for a block
        ;; comment (issues #25, #59); a # token that is not a recognized datum is now
        ;; reported, naming itself.
        [else (let ([j (rd-token-end s n i)])
                (let ([v (rd-number (substring (rd-latest s j) (- i 1) j) 10)])
                  (if (rd-number-reason? v) (rd-fail v (- i 1)) (cons v j))))]))))

;;; A multi-character #\ name -> the character it denotes, or #f when the name is not one
;;; this reader knows.  #f rather than a fallback character: the old `(string-ref tok 0)`
;;; -- "unknown name: first char" -- is what silently turned #\alarm into #\a and made a
;;; missing name indistinguishable from a correct one in the value produced, which is why
;;; thirteen suite forms were wrong with nothing to point at (issue #74, design D1).
;;; The R7RS 6.6 names come first; the four after them are recorded EXTENSIONS, kept because
;;; they already read (and, for `page`, because Chez accepts it in source this repo compiles
;;; -- a name Emit refused would be a two-host divergence, design D8).
(define (rd-char-name tok)
  (cond
    [(string=? tok "alarm") (integer->char 7)]
    [(string=? tok "backspace") (integer->char 8)]
    [(string=? tok "delete") (integer->char 127)]
    [(string=? tok "escape") (integer->char 27)]
    [(string=? tok "newline") (integer->char 10)]
    [(string=? tok "null") (integer->char 0)]
    [(string=? tok "return") (integer->char 13)]
    [(string=? tok "space") (integer->char 32)]
    [(string=? tok "tab") (integer->char 9)]
    [(string=? tok "nul") (integer->char 0)]      ; extension
    [(string=? tok "altmode") (integer->char 27)] ; extension
    [(string=? tok "esc") (integer->char 27)]     ; extension
    [(string=? tok "page") (integer->char 12)]    ; extension
    [else #f]))

;;; #\x<hex digits> (R7RS 6.6) -> the codepoint, or #f when TOK is not that shape and is
;;; therefore a character NAME.  Bare `#\x` never reaches here -- rd-char takes the
;;; single-character path first -- so the letter x keeps its meaning (design D2).
(define (rd-char-hex tok)
  (if (= (char->integer (string-ref tok 0)) 120) ; x
      (let ([len (string-length tok)])
        (let loop ([i 1] [acc 0])
          (if (< i len)
              (let ([c (string-ref tok i)])
                (if (rd-hex-digit? c)
                    (loop (+ i 1) (+ (* acc 16) (rd-hex-digit c)))
                    #f)) ; not hex: a name, not a codepoint
              acc)))
      #f))

(define (rd-char s0 n0 i st) ; i at '\' of #\ ; content at i+1
  (let ([s (rd-view-past s0 n0 (+ i 1))])
    (if
      (not s)
      ;; `#\` with nothing after it.  This used to cut a token past the end of the input,
      ;; which failed in `substring` rather than as a read error.
      (rd-fail (quote rd-eof) (- i 1))
      (let* ([n (string-length s)]
             [cs (+ i 1)]
             [end (rd-token-end s n (+ cs 1))] ; force the first content char in
             [tok (substring (rd-latest s end) cs end)])
        (if (= (string-length tok) 1)
            (cons (string-ref s cs) end) ; single-character literal
            (let* ([name (if (rd-fold? st) (rd-fold-token tok) tok)]
                   [hx (rd-char-hex name)])
              (if hx
                  (cons (integer->char hx) end) ; #\xHH
                  ;; `(- i 1)` is the `#`, so the report names the whole `#\name` token.
                  (let ([c (rd-char-name name)])
                    (if c
                        (cons c end) ; named character
                        (rd-fail (quote rd-char-name) (- i 1)))))))))))

;;; R7RS 7.1.1 bar-quoted identifier: | opens a name that runs to the matching |, with
;;; the \| and \xHH; escapes the standard gives it.  The result is an ORDINARY interned
;;; symbol -- R7RS says there is no distinct type, so (eq? '|foo| 'foo) is #t -- which
;;; makes this a new LEXEME, not a new value.  ( `|` is deliberately NOT added to
;;; rd-delim?: only a LEADING bar opens one, so a symbol like `a|b` still reads whole.)
(define (rd-bar s n i p) ; i just past the opening |, which was at p
  (let loop ([s s] [n n] [i i] [acc (quote ())])
    (if
      (< i n)
      (let ([c (string-ref s i)])
        (let ([k (char->integer c)])
          (cond
            [(= k 124) (cons (string->symbol (list->string (reverse acc))) (+ i 1))]
            [(= k 92) ; backslash escape, when a character follows it
              (let ([v (rd-view-past s n (+ i 1))])
                (if (not v)
                    (loop s n (+ i 1) (cons c acc))
                    (let ([e (string-ref v (+ i 1))] [m (string-length v)])
                      (if (= (char->integer e) 120) ; \xHH;
                          (let ([hx (rd-hex v m (+ i 2) 0)])
                            (loop v m (cdr hx) (cons (integer->char (car hx)) acc)))
                          (loop v m (+ i 2) (cons (rd-str-esc e) acc))))))] ; \| \\ ...
            [else (loop s n (+ i 1) (cons c acc))])))
      (let ([v (rd-refill n)])
        (if v (loop v (string-length v) i acc) (rd-fail (quote rd-bar) p))))))

(define (rd-quote s n i st) ; 'x -> (quote x)
  (let ([r (rd-datum s n (rd-skip-ws s n i st) st)])
    (if (rd-fail? (cdr r)) r (cons (list (quote quote) (car r)) (cdr r)))))

(define (rd-quasi s n i st) ; `x -> (quasiquote x)
  (let ([r (rd-datum s n (rd-skip-ws s n i st) st)])
    (if (rd-fail? (cdr r)) r (cons (list (quote quasiquote) (car r)) (cdr r)))))

(define (rd-unquote s n i st) ; ,x -> (unquote x); ,@x -> (unquote-splicing x)
  (if
    (let ([v (rd-view-past s n i)]) (and v (= (char->integer (string-ref v i)) 64))) ; @
    (let ([r (rd-datum s n (rd-skip-ws s n (+ i 1) st) st)])
      (if (rd-fail? (cdr r)) r (cons (list (quote unquote-splicing) (car r)) (cdr r))))
    (let ([r (rd-datum s n (rd-skip-ws s n i st) st)])
      (if (rd-fail? (cdr r)) r (cons (list (quote unquote) (car r)) (cdr r))))))

(define (rd-dot? s n j) ; a standalone `.` token at j (dotted-pair marker)
  (and (= (char->integer (string-ref s j)) 46) ; .
       (= (rd-token-end s n (+ j 1)) (+ j 1)))) ; next char is a delimiter -> lone .
(define (rd-append-reverse acc tail) ; (reverse acc) terminated by tail (improper list)
  (if (null? acc) tail (rd-append-reverse (cdr acc) (cons (car acc) tail))))
(define (rd-datum-comment? s n i) ; "#;" begins at i
  (and (= (char->integer (string-ref s i)) 35)
       (let ([v (rd-view-past s n (+ i 1))])
         (and v (= (char->integer (string-ref v (+ i 1))) 59)))))
;; `open` is the index of the construct's FIRST character -- the `(` or `[`, and for a vector
;; or bytevector the `#`, so the report can name `#(` / `#u8(` rather than a bare paren.
;;
;; It travels DOWN rather than being attached by the caller on the way out, because rd-list
;; recurses per element: the INNER unterminated construct is the one whose delimiter is
;; missing, and a position attached on the way out would be overwritten by every enclosing
;; list (change: reader-input-termination, design D1).
;;
;; Reaching the end of the text asks for more first (rd-refill), so a list still being typed
;; at the prompt is waited for, and only a list the input ends inside is reported (change:
;; reader-input-on-demand, design D1).
(define (rd-list s n i acc st open) ; i after (; read until ) (supports . tail)
  (let ([j (rd-skip-ws s n i st)])
    (cond
      [(rd-fail? j) (cons (quote rd-block-comment) j)]
      [(< j n)
        (cond
          [(let ([c (char->integer (string-ref s j))]) (or (= c 41) (= c 93)))
            (cons (reverse acc) (+ j 1))] ; ) or ]
          ;; #; between elements -- including immediately before the closing paren,
          ;; where there is no following element for rd-datum's arm to return.
          [(rd-datum-comment? s n j)
            (let* ([child (rd-state-child st)]
                   [r (rd-finish child
                                 (rd-datum s n (rd-skip-ws s n (+ j 2) child) child))])
              (if (rd-fail? (cdr r)) r (rd-list s n (cdr r) acc st open)))]
          ;; . tail.  R7RS 7.1.2 requires at least one datum before the dot and exactly
          ;; one after it; a datum comment is not a datum, so `(#;a . b)` has none before
          ;; it and is a read error, not the symbol b (change: r7rs-small-alignment, B11).
          [(rd-dot? s n j) (if (null? acc)
                               (rd-fail (quote rd-unexpected) j)
                               (let ([r (rd-datum s n (rd-skip-ws s n (+ j 1) st) st)])
                                 (if (rd-fail? (cdr r))
                                     r
                                     (rd-list-close s
                                                    n
                                                    (cdr r)
                                                    st
                                                    open
                                                    (rd-append-reverse acc (car r))))))]
          [else (let ([r (rd-datum s n j st)])
                  (if (rd-fail? (cdr r))
                      r
                      (rd-list s n (cdr r) (cons (car r) acc) st open)))])]
      ;; NOT end of input: closing the list here fabricates a datum the source does not
      ;; contain, so a truncated file compiled as though complete (issue #66).
      [else (let ([v (rd-refill n)])
              (if v
                  (rd-list v (string-length v) j acc st open)
                  (rd-fail (quote rd-unterminated-list) open)))])))

;; After a dotted tail only datum comments may precede the close.  Anything else --
;; `(a . b c)` -- is a second datum after the dot and fails at its position, where the
;; old arm stepped over whatever character stood there as though it were the `)`.
(define (rd-list-close s n i st open result)
  (let ([j (rd-skip-ws s n i st)])
    (cond
      [(rd-fail? j) (cons (quote rd-block-comment) j)]
      [(<= n j) (let ([v (rd-refill n)])
                  (if v
                      (rd-list-close v (string-length v) j st open result)
                      (rd-fail (quote rd-unterminated-list) open)))]
      [(let ([c (char->integer (string-ref s j))]) (or (= c 41) (= c 93)))
        (cons result (+ j 1))]
      [(rd-datum-comment? s n j)
        (let* ([child (rd-state-child st)]
               [r (rd-finish child
                             (rd-datum s n (rd-skip-ws s n (+ j 2) child) child))])
          (if (rd-fail? (cdr r)) r (rd-list-close s n (cdr r) st open result)))]
      [else (rd-fail (quote rd-unexpected) j)])))

(define (rd-datum s n i st) ; i at a non-ws char -> (datum . next)
  (if (and (<= 0 i) (< i n))
      (let ([k (char->integer (string-ref s i))])
        (cond
          [(= k 40) (rd-list s n (+ i 1) (quote ()) st i)] ; (
          [(= k 91) (rd-list s n (+ i 1) (quote ()) st i)] ; [ (brackets = parens)
          [(= k 39) (rd-quote s n (+ i 1) st)]             ; '
          [(= k 96) (rd-quasi s n (+ i 1) st)]             ; `
          [(= k 44) (rd-unquote s n (+ i 1) st)]           ; ,
          [(= k 34) (rd-string s n (+ i 1) i)]             ; "
          [(= k 35) (rd-hash s n (+ i 1) st)]              ; #
          ;; NOT given ci: R7RS 7.1.1 makes the characters between the bars the symbol's
          ;; name literally, so a bar-quoted identifier is never folded (issue #61).
          [(= k 124) (rd-bar s n (+ i 1) i)] ; |bar quoted identifier|
          [(or (= k 41) (= k 93)) (rd-fail (quote rd-unexpected)
                                           i)] ; a close with no open
          ;; a lone `.` is list syntax, never a datum -- reached as `#;.` or `'.`, it
          ;; would otherwise read as a symbol and let `(a #;. b)` succeed (B11)
          [(rd-dot? s n i) (rd-fail (quote rd-unexpected) i)]
          [else (rd-atom s n i st)]))
      ;; A sentinel travelling outward (an unterminated block comment upstream), or a
      ;; datum the input ended before -- `#;` with nothing after it, say.  Neither is
      ;; raised here (design D2); the entry point reports.
      (cond
        [(< i 0) (cons (quote rd-block-comment) i)]
        [(rd-refill n) => (lambda (v) (rd-datum v (string-length v) i st))]
        [else (rd-fail (quote rd-eof) i)])))

;;; --- where the reader's reports become errors (design D2) -------------------
;;; The lexeme layer answers a sentinel because it cannot raise; here `error` is in
;;; scope, so here is where the sentinel is turned into a diagnostic.  The position it
;;; carries is what lets the message name both WHERE and, by re-reading the token at
;;; that position, WHAT.  (`read` in (scheme read) needs this too and cannot import a
;;; private name, so it keeps its own copy -- the arrangement %check-input-port already
;;; has, for the same reason: this is the reader code that raises.)
;;; FILE names the source the text came from, or is #f for text with none (change:
;;; locate-read-errors, design D1).  Each arm states its message STEM once, with either the
;;; index phrase its unlocated form ends in or #f for an arm that names a token instead.
;;; With no file the arms raise exactly what they always did: `read: STEM at index P`, or
;;; `read: STEM` with the token.  With a file the position becomes the location in front,
;;; `FILE:LINE:COL: read: STEM`, the shape a compilation-mode editor parses, and the index
;;; phrase is dropped.  P is the opening of an unterminated construct or the start of the
;;; token, so that is what the location names.  LINE and COL are counted only here, on the
;;; failure path, and COL counts characters because strings are codepoint-indexed.  The
;;; line count is inline for the same reason the delimiter decoding is: a helper would
;;; have to travel to every library this procedure is copied into.
(define (rd-report s n r file)
  (let* ([why (car r)]
         [p (rd-fail-pos (cdr r))]
         [m
           (cond
             [(eq? why (quote rd-block-comment))
               (cons "unterminated block comment #|" " opened at index")]
             [(eq? why (quote rd-bar)) (cons "unterminated |identifier|"
                                             " opened at index")]
             ;; ONE reason covers (, [, #( and #u8(: the source at p still says which
             ;; delimiter it was, so the message names the construct the author actually
             ;; opened without four reasons carrying identical handling.
             [(eq? why (quote rd-unterminated-list))
               (cons (string-append
                       "unterminated "
                       (let ([k (char->integer (string-ref s p))])
                         (cond
                           [(= k 91) "list ["]
                           [(and (= k 35)
                                 (< (+ p 1) n)
                                 (= (char->integer (string-ref s (+ p 1))) 117)) ; #u8(
                             "bytevector #u8("]
                           [(= k 35) "vector #("]
                           [else "list ("])))
                     " opened at index")]
             [(eq? why (quote rd-unterminated-string))
               (cons "unterminated string \"" " opened at index")]
             ;; The name is NAMED.  This arm exists because the alternative -- answering
             ;; the first character of the name -- made #\alarm read as #\a with nothing
             ;; to notice (design D1).
             [(eq? why (quote rd-char-name)) (cons "unknown character name" #f)]
             [(eq? why (quote rd-hash-token))
               (cons "not a boolean; write #t, #true, #f or #false" #f)]
             [(eq? why (quote rd-label-duplicate)) (cons "duplicate datum label" #f)]
             [(eq? why (quote rd-label-unresolved))
               (cons "datum label reference has no earlier definition" #f)]
             [(eq? why (quote rd-label-self))
               (cons "datum label cannot be defined as only its own reference" #f)]
             [(eq? why (quote rd-label)) (cons "malformed datum label" #f)]
             [(eq? why (quote rd-eof)) (cons "end of input where a datum was expected"
                                             ", at index")]
             [(eq? why (quote rd-unexpected)) (cons "no datum here" ", at index")]
             [(eq? why (quote rd-rational))
               (cons (string-append
                       "rational literal syntax is not supported -- Emit has no "
                       "exact rationals; write 0.5, or (/ 1 2)")
                     #f)]
             [else (cons "unrecognized syntax" #f)])]
         [stem (car m)]
         [at (cdr m)])
    (cond
      [file (let ([where (let loop ([i 0] [line 1] [bol 0])
                           (cond
                             [(>= i p) (string-append file
                                                      ":"
                                                      (number->string line)
                                                      ":"
                                                      (number->string (+ (- p bol) 1))
                                                      ": read: ")]
                             [(char=? (string-ref s i) #\newline)
                               (loop (+ i 1) (+ line 1) (+ i 1))]
                             [else (loop (+ i 1) line bol)]))])
              (if at
                  (%read-error (string-append where stem))
                  (%read-error (string-append where stem) (rd-token-at s n p))))]
      [at (%read-error (quote read) (string-append stem at) p)]
      [else (%read-error (quote read) stem (rd-token-at s n p))])))

(define (read-from-string s)
  (rd-set-more! #f)
  (let ([n (string-length s)] [st (rd-state #f)])
    (let ([r (rd-finish st (rd-datum s n (rd-skip-ws s n 0 st) st))])
      (if (rd-fail? (cdr r)) (rd-report s n r #f) (car r)))))

;;; --- whole-program read (stdin-source-reader) -----------------------------
;;; Loop the single-datum reader across the whole source: skip inter-form
;;; whitespace/; comments, read a datum, continue from the next position, and
;;; stop at end of input.  Returns the top-level forms in source order (the empty
;;; list for empty or whitespace/comment-only input).  This is what a self-hosted
;;; core uses to turn its input text into the form list it compiles.
;;; TWO entry points over ONE worker, rather than one entry point with an optional
;;; argument (change: reader-token-path, design D1/D2).  P9 originally made an optional
;;; argument cost every call site its cross-unit direct call; change
;;; cross-unit-variadic-direct-calls removed that call-shape cost, but the variadic
;;; prologue would still build an empty rest list on every ordinary read.  This is the
;;; compiler's own hot path, so making it pay for the rare folding read is backwards.
;;; `-ci` is R7RS's spelling for case-insensitivity (string-ci=?, char-ci=?, and
;;; `include-ci`, which is what this exists for).
;;; The worker's FILE is the source the text came from, for a located read error
;;; (change: locate-read-errors, design D2).  The `-from-string` pair reads text with no
;;; file, and reports by index as it always has.  The `-from-source` pair is told the file
;;; and reports FILE:LINE:COL; #f for FILE reads like the `-from-string` twin.  The
;;; compiler reads every source file through it, and it is an (emit base) export rather
;;; than a call to the worker because the compiler reaches the prelude only through the
;;; libraries' exports -- `rd-all` is private, and stays so.
(define (read-all-from-string s) (rd-all s #f #f))
(define (read-all-from-string-ci s) (rd-all s #t #f))
(define (read-all-from-source s file) (rd-all s #f file))
(define (read-all-from-source-ci s file) (rd-all s #t file))

(define (rd-all s ci file)
  (rd-set-more! #f)
  (let ([n (string-length s)] [base (rd-state ci)])
    (let loop ([i (rd-skip-ws s n 0 base)] [acc (quote ())])
      (cond
        ;; NOT end of input: an unterminated block comment here used to make every form
        ;; after the opening delimiter vanish with no diagnostic (issue #59).
        [(rd-fail? i) (rd-report s n (cons (quote rd-block-comment) i) file)]
        [(< i n)
          (let* ([st (rd-state-child base)] [r (rd-finish st (rd-datum s n i st))])
            (if (rd-fail? (cdr r))
                (rd-report s n r file)
                (loop (rd-skip-ws s n (cdr r) base) (cons (car r) acc))))]
        [else (reverse acc)]))))

;;; --- ports (change: scheme-io-library, design D1/D2) -----------------------
;;; A port is a RECORD over the existing record layer, so `port?` is
;;; `%record-of-type?` and a port is an ordinary first-class value -- no new heap
;;; header code, no printer/GC/equality teaching (design D1).
;;;
;;; FIELD LAYOUT.  Field 0 is a CONTRACT SHARED WITH THE RUNTIME: the
;;; port-directed output primitives (%display-port and friends) are handed the
;;; port record and read slot 0 as their handle, so the two-argument output forms
;;; stay bare primcalls with no Scheme wrapper on the path.  If this layout moves,
;;; `port_arg_stream` in src/runtime/runtime.c moves with it.
;;;
;;;   0 handle    OUTPUT: fixnum handle into the runtime's FILE * table
;;;                       (0 = stdout, 1 = stderr, 2+ = opened by this program)
;;;               INPUT:  #f -- so a port-directed WRITE to an input port finds no
;;;                       fixnum in slot 0 and reports an error instead of writing
;;;   1 input?    #t input, #f output
;;;   2 buf       INPUT: the text the port holds -- the whole source for a string port
;;;               or a file read whole, the latest view of the runtime's input buffer
;;;               for a port with a source (see %port-buf).  OUTPUT STRING port: the
;;;               runtime's storage reference (%port-output-storage), kept here only
;;;               so the collector sees it -- the port's buffer then lives exactly as
;;;               long as this record (change: load-fidelity-and-port-reclamation,
;;;               design D6; issue #262).  Never interpreted in Scheme.  Other
;;;               OUTPUT ports: #f
;;;   3 pos       INPUT: cursor, a character index into buf; OUTPUT: unused
;;;   4 string?   #t for a string port (get-output-string is legal on it).  An input
;;;               port with a source of more input holds the pair (refill . buffer-ref)
;;;               here: the procedure %port-more answers, and the runtime buffer it
;;;               reads, which is #f for the standard input port's static buffer
;;;               (change: repl-memory-and-streaming-file-ports, design D7).
;;;   5 closed?   #t once closed
;;;   6 fold-cell INPUT: mutable one-element vector holding the persistent
;;;                       #!fold-case mode; OUTPUT: unused
;;;   7 binary?   #t for a binary port (change: r7rs-small-alignment, design D7).  A
;;;               binary port keeps slot 0 #f in BOTH directions, so a textual
;;;               port-directed write to one is refused by the runtime; slot 2 is a
;;;               bytevector (input: the bytes; output: a buffer that doubles), slot 3
;;;               the input cursor or the output fill count, and slot 4 is #t for an
;;;               in-memory bytevector port, the runtime handle of a binary output
;;;               file (change: retention-output-and-jit-fixes, design D2), or the
;;;               (refill . buffer-ref) pair of a binary input port with a source
;;;               (design D12).  A binary port's buffer and cursor count bytes; a
;;;               binary output file's bytes go to its handle, not the buffer.
;;; The port type descriptor is made ON FIRST USE, not at load time.  Two reasons,
;;; both load-bearing: this file is also `load`ed into the Chez bootstrap host by
;;; the reader unit tests, where a `%`-primitive is unbound until Emit compiles it
;;; -- so no top-level INITIALIZER here may call one (every other `%`-use in this
;;; file is likewise inside a procedure body) -- and a program that never mentions
;;; a port then runs no port initialization at all.
(define %port-rtd-cell #f)
(define (%port-rtd)
  (if %port-rtd-cell
      %port-rtd-cell
      (begin (set! %port-rtd-cell (%make-record-type "port")) %port-rtd-cell)))

(define (%make-port handle input? buf pos string? closed?)
  (%make-record
    (%port-rtd)
    (list handle input? buf pos string? closed? (list->vector (list #f)) #f)))
(define (%make-binary-port input? buf pos where)
  (%make-record (%port-rtd) (list #f input? buf pos where #f #f #t)))

(define (port? p) (%record-of-type? p (%port-rtd)))
(define (input-port? p) (and (port? p) (%record-ref p 1)))
(define (output-port? p) (and (port? p) (not (%record-ref p 1))))
(define (textual-port? p) (and (port? p) (not (%record-ref p 7))))
(define (binary-port? p) (and (port? p) (%record-ref p 7)))
(define (port-closed? p) (%record-ref p 5))
(define (input-port-open? p) (and (input-port? p) (not (%record-ref p 5))))
(define (output-port-open? p) (and (output-port? p) (not (%record-ref p 5))))

;;; Guard every operation behind "is this the right kind of live port?", so a
;;; wrong-type or use-after-close argument becomes a catchable R7RS error naming
;;; the operation rather than a wrong tag walk (spec: an operation on a closed port
;;; reports an error).
(define (%check-input-port p who)
  (if (not (input-port? p))
      (error who "not an input port" p)
      (if (%record-ref p 5)
          (error who "port is closed" p)
          (if (%record-ref p 7)
              (error who "binary port where a textual port is required" p)
              p))))
;;; The optional trailing port of the textual input procedures (R7RS 6.13.2): an
;;; empty rest list means the current input port, read at the time of the call, so a
;;; rebinding by with-input-from-file or parameterize is followed.  Either way the
;;; port goes through %check-input-port, so a non-port or a closed port reports
;;; exactly as an explicit argument always has.  Each procedure takes its rest list apart
;;; itself -- `(null? port)`, then `(car port)` and `(cdr port)` handed to %input-port-arg1 --
;;; and passes the list to nothing, so the compiler gives it an entry for exactly one more
;;; argument that builds no rest list (change: immutable-literals-and-hot-path-sweep, design
;;; D7): an explicit port costs no pair.  The too-many-arguments irritant is the rest list
;;; rebuilt, so its text is unchanged.  case-lambda is a library macro and is not
;;; available here.
(define (%input-port-arg1 p more who)
  (if (null? more)
      (%check-input-port p who)
      (error who "too many arguments" (cons p more))))
(define (%check-output-port p who)
  (if (not (output-port? p))
      (error who "not an output port" p)
      (if (%record-ref p 5) (error who "port is closed" p) p)))

;;; The text an input port holds so far.  A string port, or a file port whose file was
;;; read whole at open, holds all of its input from the start.  A port with a source starts
;;; with none and holds what its source has delivered: the latest view of its runtime
;;; buffer (change: reader-input-on-demand, design D3, D4; change:
;;; repl-memory-and-streaming-file-ports, design D7).
(define (%port-buf p) (%record-ref p 2))

;;; The port's source of more input, for the reader (rd-more), or #f when the port holds
;;; all of its input already (change: reader-input-on-demand, design D4).  Slot 4 holds
;;; it, as the car of the pair (refill . buffer-ref): an input port's slot 4 is otherwise
;;; only #t for a string port, which no input operation reads (change:
;;; repl-memory-and-streaming-file-ports, design D7).
(define (%port-more p) (let ((m (%record-ref p 4))) (if (pair? m) (car m) #f)))

;;; The standard input port's source.  Given the caller's N, it answers the port's text
;;; once that is longer than N, asking the runtime for a line at a time, or #f at end of
;;; input.  Each line arrives as a new view, which the port keeps in slot 2.
(define (%stdin-source p)
  (lambda (n)
    (let loop ()
      (let ((s (%record-ref p 2)))
        (if (< n (string-length s))
            s
            (let ((v (%stdin-refill p)))
              (if v (begin (%record-set! p 2 v) (loop)) #f)))))))

;;; A file's source, for a port reading the runtime buffer REF (change:
;;; repl-memory-and-streaming-file-ports, design D5, D12).  Like %stdin-source, given the
;;; caller's N it answers the port's buffer once that is longer than N, or #f at end of
;;; input, but it asks the runtime for a chunk at a time.  N and the length count
;;; characters for a textual port and bytes for a binary one.
(define (%file-source p ref)
  (lambda (n)
    (let loop ()
      (let* ((v (%record-ref p 2))
             (len (if (%record-ref p 7) (bytevector-length v) (string-length v))))
        (if (< n len)
            v
            (let ((w (%input-refill ref)))
              (if w (begin (%record-set! p 2 w) (loop)) #f)))))))

;;; Forget the text a port with a source has consumed, so a long session or a long file
;;; does not keep all of its input.  Only BETWEEN operations: positions shift, so no read
;;; may be in progress.  It runs when at least 4096 characters are consumed and the unread
;;; rest, which the drop copies, is at most an eighth of the text.  Operations start ever
;;; nearer the end of the text until one starts that near, so the text stays within about
;;; eight times the longest operation and a refill, and the copying within an eighth of
;;; what is read (change: repl-memory-and-streaming-file-ports, design D7).  The runtime
;;; buffer is the cdr of slot 4's pair.
(define (%port-compact! p)
  (let ((i (%record-ref p 3)) (m (%record-ref p 4)))
    (if (and (pair? m) (<= 4096 i))
        (let ((n (string-length (%record-ref p 2))))
          (if
            (<= (* 8 (- n i)) n)
            (begin (%record-set! p 2 (%input-drop (cdr m) i)) (%record-set! p 3 0)))))))

;;; --- input ports ----------------------------------------------------------
;;; A file port and a string port are the same object: a string plus a cursor, so every
;;; input operation below is pure Scheme over text in hand and `read` is the reader this
;;; file already defines.  open-input-file reads a small regular file whole, and its port
;;; holds no descriptor once the call returns.  Any other file -- a larger one, a pipe, a
;;; device -- keeps its descriptor in a runtime buffer, and the port's source asks for a
;;; chunk at a time as operations need it, as the standard input port asks for a line
;;; (change: repl-memory-and-streaming-file-ports, design D5, D7).  The descriptor closes
;;; at end of input, at close-port, or when the collector finds the port unreachable
;;; (design D8).
(define (open-input-string s) (%make-port #f #t s 0 #t #f))
(define (open-input-file path)
  (let ((s (%file-source-open path #f)))
    (cond
      ((string? s) (%make-port #f #t s 0 #f #f))
      (s (let ((p (%make-port #f #t "" 0 #f #f)))
           (%record-set! p 4 (cons (%file-source p s) s))
           p))
      (else (%file-error 'open-input-file "cannot open file for input" path)))))

;;; Whether the port's text reaches index I, asking its source for more if it has one.
(define (%port-has? p i)
  (or (< i (string-length (%port-buf p)))
      (let ((m (%port-more p))) (if m (if (m i) #t #f) #f))))
;;; At end of input: the cursor is at the end of the text and the source, if any, has no
;;; more.  Every input operation asks this first, before it holds a position, so this is
;;; where a port with a source drops what it has consumed -- wherever the cursor is, not
;;; only at the end of the text: a file's chunks seldom end where an operation does, so a
;;; port that waited for that would keep most of its file (change:
;;; repl-memory-and-streaming-file-ports, design D7).
(define (%port-at-eof? p)
  (%port-compact! p)
  (if (< (%record-ref p 3) (string-length (%port-buf p)))
      #f
      (not (%port-has? p (%record-ref p 3)))))

;;; read-char, peek-char, read-line, read-string and read each take an OPTIONAL
;;; trailing port, defaulting to (current-input-port); see %input-port-arg1.
(define (read-char . port)
  (let ((p (if (null? port)
               (%check-input-port (current-input-port) 'read-char)
               (%input-port-arg1 (car port) (cdr port) 'read-char))))
    (if (%port-at-eof? p)
        (eof-object)
        (let ((i (%record-ref p 3)))
          (%record-set! p 3 (+ i 1))
          (string-ref (%port-buf p) i)))))

(define (peek-char . port)
  (let ((p (if (null? port)
               (%check-input-port (current-input-port) 'peek-char)
               (%input-port-arg1 (car port) (cdr port) 'peek-char))))
    (if (%port-at-eof? p) (eof-object) (string-ref (%port-buf p) (%record-ref p 3)))))

;;; read-line: up to but NOT including the next line feed, which is consumed; a
;;; final line with no terminator is returned as-is.  The standard input port is asked
;;; for more until a line feed arrives, so the line is returned as soon as it is whole.
(define (read-line . port)
  (let ((p (if (null? port)
               (%check-input-port (current-input-port) 'read-line)
               (%input-port-arg1 (car port) (cdr port) 'read-line))))
    (if (%port-at-eof? p)
        (eof-object)
        (let ((start (%record-ref p 3)))
          (let loop ((s (%port-buf p)) (i start))
            (cond
              ((< i (string-length s))
                (if (char=? (string-ref s i) #\newline)
                    (begin
                      (%record-set! p 3 (+ i 1)) ; consume the line feed
                      (substring s start i))
                    (loop s (+ i 1))))
              ((%port-has? p i) (loop (%port-buf p) i))
              (else (%record-set! p 3 i) ; unterminated final line
                    (substring s start i))))))))

;;; read-string: up to k characters, short ONLY at end of input.
(define (read-string k . port)
  (let ((p (if (null? port)
               (%check-input-port (current-input-port) 'read-string)
               (%input-port-arg1 (car port) (cdr port) 'read-string))))
    (if (%port-at-eof? p)
        (eof-object)
        (let ((start (%record-ref p 3)))
          (%port-has? p (- (+ start k) 1)) ; as far as the input reaches
          (let* ((s (%port-buf p))
                 (n (string-length s))
                 (end (if (> (+ start k) n) n (+ start k))))
            (%record-set! p 3 end)
            (substring s start end))))))

;;; read: ONE datum at the cursor, leaving the port positioned after it.  This is
;;; a cursor discipline over the reader that already exists, NOT a second reader --
;;; rd-datum returns (datum . next-index), which is exactly one `read` step, and
;;; rd-skip-ws is what makes leading whitespace and ; comments disappear.  Sharing
;;; one reader means a user-visible `read` and the compiler's own front end accept
;;; the same external representations by construction.
(define (read . port)
  (%read-port (if (null? port)
                  (%check-input-port (current-input-port) 'read)
                  (%input-port-arg1 (car port) (cdr port) 'read))
              #f))

;;; `read` over an input port P, its error located in FILE when there is one (change:
;;; locate-read-errors, design D3).  `load` is the caller that has a file: a port does
;;; not record its path, so `read` itself always passes #f.  This raises, so like
;;; rd-report it is a private copy in each library that reads with it rather than a
;;; substrate name (see *read-port-shared-with-load* in src/prelude-surface.scm).
;;; The read asks the port's source for more at the end of its text (change:
;;; reader-input-on-demand, design D2): only the standard input port has one.  A refill
;;; leaves the port's latest text in slot 2, so the end test, the report and the cursor all
;;; go through %port-buf after the read rather than the text the read started from.  The
;;; source is cleared before the report raises, so it cannot outlive this read.  Like
;;; every other input operation, it first lets the port drop what it has consumed (see
;;; %port-at-eof?); `load` reads a port with no source, so its positions never shift.
(define (%read-port p file)
  (%port-compact! p)
  (rd-set-more! (%port-more p))
  (let* ((st (rd-state-from-cell (%record-ref p 6)))
         (s (%port-buf p))
         (i (rd-skip-ws s (string-length s) (%record-ref p 3) st))
         (r (cond
              ((rd-fail? i) (cons 'rd-block-comment i))
              ((< i (string-length (%port-buf p)))
                (let ((s (%port-buf p)))
                  (rd-finish st (rd-datum s (string-length s) i st))))
              (else #f))))
    (rd-set-more! #f)
    (cond
      ((not r) (%record-set! p 3 i) (eof-object))
      ((rd-fail? (cdr r)) (let ((s (%port-buf p)))
                            (rd-report s (string-length s) r file)))
      (else (%record-set! p 3 (cdr r)) (car r)))))

;;; --- output ports ---------------------------------------------------------
;;; An output port streams through to its runtime handle on every operation (D2);
;;; a string port is a handle too (an in-memory stream in the runtime), so ONE
;;; printer serves both and nothing accumulates in Scheme.
(define (open-output-file path)
  (let ((h (%port-open-output-file path)))
    (if h
        (%make-port h #f #f 0 #f #f)
        (%file-error 'open-output-file "cannot open file for output" path))))

(define (open-output-string)
  (let ((h (%port-open-output-string)))
    (if h
        (%make-port h #f (%port-output-storage h) 0 #t #f)
        (error 'open-output-string "cannot open an output string port"))))

;;; get-output-string does NOT require the port to be open: write-then-close-then-
;;; collect is the natural idiom, and closing a string port finalizes its buffer
;;; rather than discarding it.  This reads accumulated state instead of reading FROM
;;; or writing TO the port, so it is not the "operation on a closed port" the spec
;;; requires to fail.
(define (get-output-string p)
  (if (not (output-port? p))
      (error 'get-output-string "not an output port" p)
      (if (not (%record-ref p 4))
          (error 'get-output-string "not a string port" p)
          (%port-get-output-string (%record-ref p 0)))))

(define (flush-output-port . port)
  (let ((p (%check-output-port (if (null? port) (current-output-port) (car port))
                               'flush-output-port)))
    (if (%record-ref p 7)
        (let ((h (%binary-file-handle p))) (if h (%port-flush h)))
        (%port-flush (%record-ref p 0)))))

;;; close-port: flush, then close, for either direction.  Closing an
;;; already-closed port is permitted and does nothing (R7RS).  The runtime refuses
;;; to close the reserved stdout/stderr handles, so closing (current-output-port)
;;; cannot take the process's stdout with it.  An input port with a source closes its
;;; runtime buffer's descriptor at once; for the standard input port that does nothing,
;;; so descriptor 0 stays open (change: repl-memory-and-streaming-file-ports, design D8).
(define (close-port p)
  (if (not (port? p))
      (error 'close-port "not a port" p)
      (if (%record-ref p 5)
          (if #f #f) ; already closed: no effect
          (begin
            (if (not (%record-ref p 1))
                (if (%record-ref p 7)
                    (let ((h (%binary-file-handle p))) (if h (%port-close h)))
                    (%port-close (%record-ref p 0)))
                (let ((m (%record-ref p 4))) (if (pair? m) (%input-close (cdr m)))))
            (%record-set! p 5 #t)
            (if #f #f)))))
(define (close-input-port p)
  (if (input-port? p) (close-port p) (error 'close-input-port "not an input port" p)))
(define (close-output-port p)
  (if (output-port? p)
      (close-port p)
      (error 'close-output-port "not an output port" p)))

;;; --- readiness (change: r7rs-small-alignment, design D7) --------------------
;;; A string port, or a file port whose file was read whole, holds its whole input, so the
;;; next read never blocks and #t is exact.  A port with a source is ready when it holds an
;;; unread character, or when the runtime says more would arrive without waiting: end of
;;; input was seen, the file is a regular file, or a zero-timeout poll(2) finds the
;;; descriptor readable -- for standard input, also when stdio holds buffered bytes
;;; (change: reader-input-on-demand, design D4; change:
;;; repl-memory-and-streaming-file-ports, design D7).
(define (char-ready? . port)
  (let ((p (if (null? port)
               (%check-input-port (current-input-port) 'char-ready?)
               (%input-port-arg1 (car port) (cdr port) 'char-ready?))))
    (or (< (%record-ref p 3) (string-length (%port-buf p)))
        (not (%port-more p))
        (%input-ready? (cdr (%record-ref p 4))))))
;;; u8-ready? is char-ready?'s rule over bytes (design D12).
(define (u8-ready? . port)
  (let ((p (%binary-input-arg port 'u8-ready?)))
    (or (< (%record-ref p 3) (bytevector-length (%record-ref p 2)))
        (not (pair? (%record-ref p 4)))
        (%input-ready? (cdr (%record-ref p 4))))))

;;; --- binary ports (R7RS 6.13; change: r7rs-small-alignment, design D7) ------
;;; The textual guard's mirror image: the right direction, open, and BINARY.
(define (%check-binary-port p input? who)
  (if (not (if input? (input-port? p) (output-port? p)))
      (error who (if input? "not an input port" "not an output port") p)
      (if (%record-ref p 5)
          (error who "port is closed" p)
          (if (%record-ref p 7)
              p
              (error who "textual port where a binary port is required" p)))))
(define (%binary-input-arg rest who)
  (%check-binary-port (if (null? rest) (current-input-port) (car rest)) #t who))
(define (%binary-output-arg rest who)
  (%check-binary-port (if (null? rest) (current-output-port) (car rest)) #f who))
;;; The optional (start end) after a port argument, defaulted to the whole bytevector
;;; and checked as bytevector-copy checks them.
(define (%byte-range who bv rest)
  (let* ((n (bytevector-length bv))
         (start (if (and (pair? rest) (pair? (cdr rest))) (cadr rest) 0))
         (end (if (and (pair? rest) (pair? (cdr rest)) (pair? (cddr rest)))
                  (caddr rest)
                  n)))
    (if (and (exact-integer? start) (exact-integer? end) (<= 0 start end n))
        (cons start end)
        (error who "range out of bounds" start end n))))

(define (open-input-bytevector bv)
  (if (bytevector? bv)
      (%make-binary-port #t (bytevector-copy bv) 0 #t)
      (error 'open-input-bytevector "not a bytevector" bv)))
(define (open-output-bytevector) (%make-binary-port #f (make-bytevector 16 0) 0 #t))
;;; Like get-output-string, legal after close: it reads accumulated state.
(define (get-output-bytevector p)
  (if (and (output-port? p) (%record-ref p 7) (eq? (%record-ref p 4) #t))
      (bytevector-copy (%record-ref p 2) 0 (%record-ref p 3))
      (error 'get-output-bytevector "not an output bytevector port" p)))

;;; A binary input port with a source reads its file on demand, as a textual one does
;;; (change: repl-memory-and-streaming-file-ports, design D12).  These three are
;;; %port-compact!, %port-has? and %port-at-eof? over bytes: slot 2 is a bytevector view of
;;; the runtime buffer, slot 3 a byte index into it, and slot 4 the (refill . buffer-ref)
;;; pair.  A bytevector port, or a file read whole, has no pair and never refills.
(define (%byte-compact! p)
  (let ((i (%record-ref p 3)) (m (%record-ref p 4)))
    (if (and (pair? m) (<= 4096 i))
        (let ((n (bytevector-length (%record-ref p 2))))
          (if
            (<= (* 8 (- n i)) n)
            (begin (%record-set! p 2 (%input-drop (cdr m) i)) (%record-set! p 3 0)))))))
(define (%byte-has? p i)
  (or (< i (bytevector-length (%record-ref p 2)))
      (let ((m (%record-ref p 4))) (if (pair? m) (if ((car m) i) #t #f) #f))))
;;; Every binary input operation asks this first, before it holds a position, so this is
;;; where a port with a source drops the bytes it has consumed, wherever the cursor is (see
;;; %port-at-eof?).  read-u8 and peek-u8 then read slot 2 afresh: the view may have changed.
(define (%byte-at-eof? p)
  (%byte-compact! p)
  (if (< (%record-ref p 3) (bytevector-length (%record-ref p 2)))
      #f
      (not (%byte-has? p (%record-ref p 3)))))
(define (read-u8 . port)
  (let ((p (%binary-input-arg port 'read-u8)))
    (if (%byte-at-eof? p)
        (eof-object)
        (let ((i (%record-ref p 3)))
          (%record-set! p 3 (+ i 1))
          (bytevector-u8-ref (%record-ref p 2) i)))))
(define (peek-u8 . port)
  (let ((p (%binary-input-arg port 'peek-u8)))
    (if (%byte-at-eof? p)
        (eof-object)
        (bytevector-u8-ref (%record-ref p 2) (%record-ref p 3)))))
;;; read-bytevector: up to k bytes, short ONLY at end of input.  A port with a source
;;; refills until it holds the k bytes or has none left.  The result is a copy, so the
;;; port's view never escapes: the next refill writes past its end (design D12).
(define (read-bytevector k . port)
  (let ((p (%binary-input-arg port 'read-bytevector)))
    (if
      (%byte-at-eof? p)
      (eof-object)
      (let ((start (%record-ref p 3)))
        (%byte-has? p (- (+ start k) 1))
        (let* ((buf (%record-ref p 2)) (end (min (+ start k) (bytevector-length buf))))
          (%record-set! p 3 end)
          (bytevector-copy buf start end))))))
;;; read-bytevector!: fill bv[start, end) from the port; the count read, or eof.  Like
;;; read-bytevector, the count is short only at end of input.
(define (read-bytevector! bv . rest)
  (let* ((p (%binary-input-arg (if (pair? rest) (list (car rest)) '())
                               'read-bytevector!))
         (range (%byte-range 'read-bytevector! bv rest)))
    (if (and (%byte-at-eof? p) (< (car range) (cdr range)))
        (eof-object)
        (let* ((pos (%record-ref p 3))
               (want (- (cdr range) (car range)))
               (buf (begin (%byte-has? p (- (+ pos want) 1)) (%record-ref p 2)))
               (count (min want (- (bytevector-length buf) pos))))
          (bytevector-copy! bv (car range) buf pos (+ pos count))
          (%record-set! p 3 (+ pos count))
          count))))

;;; Make room for N more bytes in an output port's buffer, doubling it.
(define (%byte-reserve! p n)
  (let* ((buf (%record-ref p 2)) (fill (%record-ref p 3)) (need (+ fill n)))
    (if (> need (bytevector-length buf))
        (let ((new (make-bytevector (max need (* 2 (bytevector-length buf))) 0)))
          (bytevector-copy! new 0 buf 0 fill)
          (%record-set! p 2 new)))))
;;; A binary output FILE port holds its runtime handle in slot 4 and writes through it,
;;; as a textual output file port does (change: retention-output-and-jit-fixes, design
;;; D2).  The handle's stdio stream buffers the bytes, so a flush writes only what is new,
;;; and the C library writes whatever is left when the process exits normally.  Slot 4 of
;;; an in-memory bytevector port is #t, so this is #f for it.  A write error raises a file
;;; error through %raise-kinded, because %file-error is homed in (scheme file).
(define (%binary-file-handle p)
  (let ((h (%record-ref p 4))) (if (exact-integer? h) h #f)))
(define (write-u8 b . port)
  (let ((p (%binary-output-arg port 'write-u8)))
    (if (not (and (exact-integer? b) (<= 0 b 255))) (error 'write-u8 "not a byte" b))
    (let ((h (%binary-file-handle p)))
      (if h
          (if (not (%port-write-u8 h b))
              (%raise-kinded 'file 'write-u8 (list "cannot write file" p)))
          (begin
            (%byte-reserve! p 1)
            (bytevector-u8-set! (%record-ref p 2) (%record-ref p 3) b)
            (%record-set! p 3 (+ (%record-ref p 3) 1)))))))
(define (write-bytevector bv . rest)
  (let* ((p (%binary-output-arg (if (pair? rest) (list (car rest)) '())
                                'write-bytevector))
         (range (%byte-range 'write-bytevector bv rest))
         (h (%binary-file-handle p)))
    (if h
        (if (not (%port-write-bytes h bv (car range) (cdr range)))
            (%raise-kinded 'file 'write-bytevector (list "cannot write file" p)))
        (let ((count (- (cdr range) (car range))))
          (%byte-reserve! p count)
          (bytevector-copy! (%record-ref p 2)
                            (%record-ref p 3)
                            bv
                            (car range)
                            (cdr range))
          (%record-set! p 3 (+ (%record-ref p 3) count))))))

;;; --- UTF-8 (R7RS 6.9) --------------------------------------------------------
(define (string->utf8 s . range)
  (%string->utf8
    (if (null? range)
        s
        (substring s
                   (car range)
                   (if (pair? (cdr range)) (cadr range) (string-length s))))))
(define (utf8->string bv . range)
  (%utf8->string (if (null? range) bv (apply bytevector-copy bv range))))

;;; --- binary file ports, homed in (scheme file) --------------------------------
;;; open-binary-input-file is open-input-file over bytes: a small regular file comes back
;;; whole, as a bytevector, and any other file gets a port whose source reads it on demand
;;; (change: repl-memory-and-streaming-file-ports, design D12).
(define (open-binary-input-file path)
  (let ((bv (%file-source-open path #t)))
    (cond
      ((bytevector? bv) (%make-binary-port #t bv 0 #f))
      (bv (let ((p (%make-binary-port #t (make-bytevector 0 0) 0 #f)))
            (%record-set! p 4 (cons (%file-source p bv) bv))
            p))
      (else (%file-error 'open-binary-input-file "cannot open file for input" path)))))
;;; The file is created (truncated) at open, so an unwritable path fails HERE as a file
;;; error rather than at the first write.  The port holds the file open until close-port
;;; or exit, as a textual output file port does (change: retention-output-and-jit-fixes,
;;; design D2); its empty buffer is never used.
(define (open-binary-output-file path)
  (let ((h (%port-open-output-file path)))
    (if h
        (%make-binary-port #f (make-bytevector 0 0) 0 h)
        (%file-error 'open-binary-output-file "cannot open file for output" path))))

;;; --- the current ports, as parameter objects ------------------------------
;;; R7RS makes these PARAMETER objects so that with-output-to-file can rebind them
;;; for a dynamic extent.  That became possible when `dynamic-extent` shipped
;;; make-parameter / parameterize / dynamic-wind, which is why this change was
;;; sequenced after it (design D4, superseded).  A parameter is callable with zero
;;; arguments, so `(current-output-port)` reads identically to the plain accessor
;;; the earlier design would have shipped.
;;;
;;; The two reserved handles (0 stdout, 1 stderr) need no runtime table slot, so
;;; these three cost one record each and no file descriptor.  The stdin port's text
;;; arrives as operations ask for it, never here (see %stdin-source).
;;; These three are hand-written rather than `make-parameter` calls for two
;;; reasons.  First, their initial port must be built LAZILY (see %port-rtd above),
;;; so there is no value to hand `make-parameter` at load time.  Second,
;;; current-output-port has to reach the RUNTIME as well as Scheme: `(display x)`
;;; with no port compiles to a bare primcall whose destination is a runtime cell
;;; (rt_current_out in src/runtime/runtime.c), which is how a port-less display
;;; follows `with-output-to-file` while its emitted code stays byte-identical.
;;; Every set must push the new port's handle into that cell -- INCLUDING the
;;; restore leg, which arrives as the two-argument form `(p v #f)` that a
;;; make-parameter converter would never see.
;;;
;;; The protocol is make-parameter's exactly -- zero arguments reads, one or two
;;; set -- so `parameterize` drives these, and a call site cannot tell them from
;;; plain accessor procedures.
(define %stdout-port #f)
(define %stderr-port #f)
(define %stdin-port #f)

(define (current-output-port . args)
  (if (null? args)
      (begin
        (if (not %stdout-port)
            (begin
              (set! %stdout-port (%make-port 0 #f #f 0 #f #f))
              (%set-current-output! 0)))
        %stdout-port)
      (let ((p (car args)))
        (set! %stdout-port p)
        (%set-current-output! (%record-ref p 0))
        (if #f #f))))

(define (current-error-port . args)
  (if (null? args)
      (begin
        (if (not %stderr-port) (set! %stderr-port (%make-port 1 #f #f 0 #f #f)))
        %stderr-port)
      (begin (set! %stderr-port (car args)) (if #f #f))))

;;; The stdin port starts with no text and reads a line at a time as operations need it
;;; (see %stdin-source), so a program that never reads stdin never waits on it, and one
;;; that reads part of it leaves the rest unread (change: reader-input-on-demand).  Its
;;; buffer is the runtime's static one, named by #f in slot 4's pair (design D7 of
;;; repl-memory-and-streaming-file-ports).
(define (current-input-port . args)
  (if (null? args)
      (begin
        (if (not %stdin-port)
            (let ((p (%make-port #f #t "" 0 #f #f)))
              (%record-set! p 4 (cons (%stdin-source p) #f))
              (set! %stdin-port p)))
        %stdin-port)
      (begin (set! %stdin-port (car args)) (if #f #f))))

;;; call-with-port: hand the port to PROC and close it on EVERY exit -- a normal
;;; return, an escape via a continuation, or a raise.  dynamic-wind is what makes
;;; the escaping cases work; a version that just closed after the call would leak
;;; the port exactly when it matters most.
(define (call-with-port p proc)
  (dynamic-wind (lambda () (if #f #f)) (lambda () (proc p)) (lambda () (close-port p))))

;;; with-output-to-file / with-input-from-file: rebind the corresponding parameter
;;; for the dynamic extent of THUNK, then close the port and restore the parameter.
;;; Both ride dynamic-wind for the same reason call-with-port does.
(define (with-output-to-file path thunk)
  (let ((p (open-output-file path)) (saved (current-output-port)))
    (dynamic-wind (lambda () (current-output-port p))
                  thunk
                  (lambda () (current-output-port saved #f) (close-port p)))))

(define (with-input-from-file path thunk)
  (let ((p (open-input-file path)) (saved (current-input-port)))
    (dynamic-wind (lambda () (current-input-port p))
                  thunk
                  (lambda () (current-input-port saved #f) (close-port p)))))

(define (call-with-output-file path proc) (call-with-port (open-output-file path) proc))
(define (call-with-input-file path proc) (call-with-port (open-input-file path) proc))

;;; --- the file operations that are not port constructors (change:
;;; catchable-errors-with-kinds, design D8).  R7RS puts both in (scheme file), and they
;;; ship together because delete-file's only interesting failure is the one
;;; file-exists? answers.
;;;
;;; file-exists? NEVER raises: the absence of the file IS its answer, so a missing path
;;; is #f and not a condition.  delete-file is the other way round -- it raises a FILE
;;; error when it cannot remove the path, which is what lets a program tell it from an
;;; unrelated failure caught by the same `guard`.
(define (file-exists? path) (%file-exists? path))
(define (delete-file path)
  (if (%delete-file path)
      (if #f #f)
      (%file-error 'delete-file "cannot delete file" path)))

;;; Source loading is a Scheme loop over a dedicated port.  The host callback
;;; only compiles/adopts code; every user entry is invoked AFTER it returns, in
;;; rt_load_invoke's C frame.  This lets dynamic-wind close the port and restore
;;; source contexts even when loaded code escapes to its caller via call/cc.
(define %load-path "")

(define (%load-resolve filename)
  (if (or (string=? filename "") (char=? (string-ref filename 0) #\/))
      filename
      (let loop ((i (- (string-length %load-path) 1)))
        (cond
          ((< i 0) filename)
          ((char=? (string-ref %load-path i) #\/)
            (string-append (substring %load-path 0 (+ i 1)) filename))
          (else (loop (- i 1)))))))

;;; A host failure is raised with the host's message ALONE -- no `load` who-prefix and
;;; no path.  The guard in `load` hands every condition to %load-reraise, which is the
;;; one place that adds "load: PATH: ".  Adding it here too printed it twice (issue
;;; #244: "load: f.scm: load: f.scm: expand: ...").  PATH is kept in the signature so
;;; every call site still names the file it is checking.
(define (%load-check result path)
  (if (eq? (car result) 'error) (error (cdr result)) (cdr result)))

(define (%load-render form)
  (let ((out (open-output-string)))
    (call-with-port out (lambda (p) (write form p) (get-output-string p)))))

(define (%load-result result text path)
  (let ((status (car result)))
    (cond
      ((eq? status 'ok) (%load-invoke (cdr result)) (if #f #f))
      ((eq? status 'syntax) (if #f #f))
      ((eq? status 'import)
        (for-each
          (lambda (entry)
            ;; Record an initialization attempt before entering its body, matching
            ;; the host's existing at-most-once policy even after partial effects.
            (%load-check (%load-request 3 (car entry) path) path)
            (%load-invoke (cdr entry)))
          (cdr result))
        (%load-check (%load-request 2 text path) path)
        (if #f #f))
      ((eq? status 'splice) (let drain ()
                              (let ((next (%load-request 4 "" path)))
                                (if (eq? (car next) 'done)
                                    (if #f #f)
                                    (begin
                                      (if (eq? (car next) 'text)
                                          (%load-evaluate (cdr next) path)
                                          (%load-result next "" path))
                                      (drain))))))
      (else (%load-check result path) (if #f #f)))))

(define (%load-evaluate text path) (%load-result (%load-request 1 text path) text path))

;;; Where each loaded form begins (change: add-static-error-context, design D5).  `load`
;;; hands the compiler a re-rendered form, which has lost its position, so the position
;;; is taken from the port: the index the next `read` will start at, past the atmosphere
;;; between forms.  A throwaway reader state keeps a directive seen here from changing the
;;; port's own case folding twice.  #f at end of input or an unterminated comment, which
;;; `read` itself is about to report.
(define (%load-form-start port)
  (rd-set-more! #f)
  (let* ((s (%port-buf port))
         (n (string-length s))
         (i (rd-skip-ws s n (%record-ref port 3) (rd-state #f))))
    (and (not (rd-fail? i)) (< i n) i)))

(define (%load-count-lines s from to line) ; LINE plus the newlines in s[from, to)
  (if (>= from to)
      line
      (%load-count-lines s
                         (+ from 1)
                         to
                         (if (char=? (string-ref s from) #\newline) (+ line 1) line))))

;;; The form as the host compiles it, led by the marker that records which top-level form
;;; is running.  `begin` keeps it ONE form: the session splices a top-level begin and runs
;;; its pieces in order.  Declarations, which do not run, get no marker.
(define (%load-render-located form path line)
  (%load-render
    (if (or (not line) (and (pair? form) (memq (car form) '(import define-library))))
        form
        (list 'begin (list '%form-location path line) form))))

(define (%load-reraise path obj)
  ;; The ONLY place load context is added to a message (issue #244): %load-check
  ;; raises the host's text bare, so each load a failure crosses contributes exactly
  ;; one "load: PATH: ", outermost first -- a nested failure reads
  ;; "load: outer.scm: load: inner.scm: MSG".
  ;;
  ;; Error kinds survive file context, while arbitrary raised Scheme values keep
  ;; their identity.  A caller may deliberately use a symbol or heap object as an
  ;; exception protocol rather than an error object.
  (raise (if (error-object? obj)
             (%make-error-object/kind
               (string-append "load: "
                              (%load-file-prefix path (error-object-message obj))
                              (error-object-message obj))
               (error-object-irritants obj)
               (%error-object-kind obj))
             obj)))

;;; "PATH: ", unless MESSAGE already begins with "PATH:" -- a read error from this file,
;;; which %read-port located as PATH:LINE:COL (change: locate-read-errors, design D3).
;;; The test is against the very string load handed %read-port, so the two cannot drift.
(define (%load-file-prefix path message)
  (let ([k (+ (string-length path) 1)])
    (if (and (>= (string-length message) k)
             (string=? (substring message 0 k) (string-append path ":")))
        ""
        (string-append path ": "))))

;;; Consecutive definitions load as ONE unit (issue #243, change:
;;; load-fidelity-and-port-reclamation, design D1).  The REPL compiles each submission
;;; on its own and rejects a reference to a name no earlier submission defined, so a
;;; file whose procedures call each other -- legal as an `emit run` program -- failed
;;; to load one form at a time.  A top-level `begin` is already one unit whose
;;; definitions see each other, so `load` sends each maximal run of definitions as
;;; one: `(begin MARKER FORM MARKER FORM ...)`, every form still led by its own
;;; location marker.  Anything else ends the run and goes alone, in file order, so a
;;; `(load "helpers.scm")` or an `import` has taken effect before the next form is
;;; compiled.  The test is by head symbol only: the loader cannot see session
;;; bindings, and a misjudged boundary only ever costs the old form-at-a-time result.
(define (%load-definition? form)
  (and (pair? form)
       (memq (car form) '(define define-values define-record-type define-syntax))
       #t))

;;; RUN extended by FORM and the marker that locates it (newest first).
(define (%load-run-add run form path line)
  (if line (cons form (cons (list '%form-location path line) run)) (cons form run)))

;;; Compile and run the pending definitions, if any, as one unit.
(define (%load-flush-run run path)
  (if (pair? run) (%load-evaluate (%load-render (cons 'begin (reverse run))) path)))

;;; Read the next form.  A read error first runs the definitions read before it, so
;;; their effects happen before the error is raised -- forms before malformed source
;;; run, as they did when every form was evaluated as soon as it was read.
(define (%load-read-after-run port path run)
  (if (null? run)
      (%read-port port path)
      (guard (e (#t (%load-flush-run run path) (%form-location "" 0) (raise e)))
        (%read-port port path))))

;;; load opens its file whole, not through open-input-file, which reads a large file on
;;; demand: the line counting and the locations of read errors below work on the file's
;;; whole text (change: repl-memory-and-streaming-file-ports, design D9).  A file that
;;; cannot be read goes to open-input-file, so its error is the one that names the file.
(define (%open-input-file-whole path)
  (let ((s (%read-file path)))
    (if s (%make-port #f #t s 0 #f #f) (open-input-file path))))

(define (load . args)
  (if (not (= (length args) 1))
      (error 'load "expected one filename; environment argument unsupported")
      (if
        (not (string? (car args)))
        (error 'load "filename must be a string" (car args))
        (let ((path (%load-resolve (car args))) (saved-path %load-path) (port #f))
          (guard (obj (else (%load-reraise path obj)))
            (dynamic-wind
              (lambda ()
                (%load-check (%load-request 0 "" path) path)
                (set! %load-path path))
              (lambda ()
                (set! port (%open-input-file-whole path))
                ;; AT/LINE: how far the newline count has got, so each form's line
                ;; costs only the text since the previous one.  RUN: the definitions
                ;; read ahead and not yet compiled, newest first, each led by its
                ;; marker (design D1, change: load-fidelity-and-port-reclamation).
                ;;
                ;; The marker with no file clears the running form before each read
                ;; (change: locate-read-errors, design D4).  Reading is not evaluating,
                ;; so a read error must not report the form that ran last, and a load
                ;; that ends -- on its EOF read -- must not leave its last form behind
                ;; for whatever runs next.  Each form's own marker sets the real
                ;; location again before it runs.  A run flushed by an EOF or by a
                ;; read error ran AFTER that clearing, so the clearing is repeated.
                (let loop ((at 0) (line 1) (run '()))
                  (%form-location "" 0)
                  (let* ((start (%load-form-start port))
                         (line (if start
                                   (%load-count-lines (%port-buf port) at start line)
                                   line))
                         (form (%load-read-after-run port path run)))
                    (cond
                      ((eof-object? form) (%load-flush-run run path)
                                          (%form-location "" 0)
                                          (if #f #f))
                      ((%load-definition? form)
                        (loop (or start at)
                              line
                              (%load-run-add run form path (and start line))))
                      (else (%load-flush-run run path)
                            (%load-evaluate
                              (%load-render-located form path (and start line))
                              path)
                            (loop (or start at) line '()))))))
              (lambda ()
                (if port (close-input-port port))
                (set! %load-path saved-path)
                (%load-check (%load-request 5 "" path) path))))))))
