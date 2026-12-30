;;; parse.ss -- read source into the core IL, then alpha-rename.  (Included into
;;; compile.ss; assumes (match) and (util) are imported.)
;;;
;;; Core IL:
;;;   (const d) | x | (if e e e) | (lambda (x ...) e) | (call e e ...)
;;;   (primcall op e ...) | (let ([x e] ...) e) | (letrec ([x e] ...) e)
;;;   (seq e e) | (set! x e)
;;;
;;; Nearly every primitive name is now an ordinary, shadowable binding (an
;;; *integrable*, below); only the raw %-ops and a few host internals are reserved
;;; keywords.  See the `first-class-primitives` change.

;; Reserved primcall heads.  EVERY standard primitive is now *integrable* (below),
;; i.e. an ordinary shadowable binding -- including the variadic folding ops, whose
;; value-position eta is a self-contained rest-param fold over raw primcalls, so no
;; primitive needs a prelude helper or a parse-time special case any more.  The
;; expander still folds n-ary `+`/`=`/`string-append`/... to binary forms (emitting
;; the plain name, which the inliner rewrites to `%+`/`%=`/`%string-append`/...);
;; `> <= >=` remain derived over the integrable `<`/`=`.  Only compiler/host internals
;; stay reserved: the %-ops (hashing, records, error plumbing, the host-flag probes
;; `%no-prelude?`/`%dump-level`, the narration writer `%stderr-write`) and the
;; REPL state ops (`repl-mode`/`repl-input`/`repl-state-ref`/`repl-state-set!`) --
;; never used as values, and the raw %-ops staying internal is a Non-Goal to relax.
(define *prims*
  '(%+ %- %* %/ %= %< %eq? %eqv? %cons %quotient %remainder %modulo %car %cdr %set-car!
    %set-cdr! %null? %pair? %equal? %not %char->integer %integer->char %string-length
    %string-ref %string->symbol %symbol->string %list->string %string-set! %substring
    %string=? %make-string %string-copy %make-string-1 %make-vector-1 %make-bytevector-1
    %string-copy-from %string-append %vector-ref %vector-set! %vector-length %vector?
    %make-vector %bytevector-u8-ref %bytevector-u8-set! %bytevector-length %bytevector?
    %make-bytevector %symbol? %string? %char? %boolean? %integer? %exact? %procedure?
    %flonum? %number? %real? %inexact? %exact->inexact %inexact->exact %string->flonum
    %flonum->string
    ;; change: numeric-conformance -- classification, the flonum arm of
    ;; the rounding family, and the libm ops behind (scheme inexact).
    ;; Permanently internal: the prelude and the library wrap them, so
    ;; none of these enters *integrable* and none is user-visible.
    %finite? %nan? %flo-floor %flo-ceiling %flo-truncate %flo-round %sqrt %exp %log %sin
    %cos %tan %asin %acos %atan %atan2 %pow %read-all-stdin %stdin-refill %stdin-drop
    %stdin-ready? %display %write %write-simple %write-shared %write-char %newline
    ;; change: repl-memory-and-streaming-file-ports -- file sources, read on demand.
    %file-source-open %input-refill %input-drop %input-ready? %input-close
    ;; change: scheme-io-library -- the eof object, the file/handle
    ;; edge primitives the prelude's ports are built over, and the
    ;; port-directed (2-argument) forms of the output procedures.
    %eof-object %eof-object? %read-file %read-file-bytes %write-file-bytes %string->utf8
    %utf8->string %port-open-output-file %port-open-output-string %port-output-storage
    %port-get-output-string %port-flush %port-close %set-current-output! %write-string
    %display-port %write-port %write-simple-port %write-shared-port %newline-port
    %write-char-port %write-string-port %write-string-from %write-string-range
    ;; change: retention-output-and-jit-fixes -- binary output through a file sink.
    %port-write-u8 %port-write-bytes %hash %eq-hash %make-hash-table %hash-table?
    %hash-table-spine %make-record-type %make-record %record-ref %record-set!
    %record-of-type? %record? %list->mv %mv? %mv->list %no-prelude? %dump-level
    %stderr-write %command-line %platform-features %get-environment-variable
    %get-environment-variables %current-jiffy %current-second %process-exit
    %process-emergency-exit repl-mode repl-input repl-state-ref repl-state-set!
    %error-abort %raise %run-guarded %make-error-object %escape-frame %escape-to
    %escape-live? %error-object? %error-object-message %error-object-irritants
    ;; change: catchable-errors-with-kinds -- the error object's kind
    ;; (constructor and private accessor), the one-time installation of
    ;; the Scheme raiser a runtime trap is handed to plus the cell it
    ;; reads the pending object from, and the two file operations that
    ;; are not port constructors.
    %make-error-object/kind %error-object-kind %set-trap-raiser! %trap-object
    %set-record-type-writer! %custom-write-recur %file-exists? %delete-file
    ;; change: add-filesystem-access -- the private raw edge behind
    ;; the ordinary non-standard (emit filesystem) library.
    %filesystem-directory-list %filesystem-directory-status %filesystem-symlink-status
    %filesystem-replace-file
    ;; change: emit-pkg -- directory creation/removal and the spawn/read/wait
    ;; edges behind the ordinary (emit process) library.
    %filesystem-create-directory %filesystem-delete-directory %process-spawn
    %process-read-all %process-wait %random-entropy %load-request %load-invoke
    ;; change: add-static-error-context -- the marker a driver puts before each
    ;; top-level form read from a file, recording which form is running (design D3).
    ;; Never written by a user; the emitter lowers it to a call of rt_set_form.
    %form-location
    ;; change: remove-hot-path-overheads -- the marker a variadic fold eta's body
    ;; begins with, naming its raw op and fold kind (design D6).  Never written by a
    ;; user; the emitter turns it into the eta's two-argument entry and otherwise
    ;; emits nothing.
    %binary-entry
    ;; change: immutable-literals-and-hot-path-sweep -- whether a string, vector, or
    ;; bytevector may be stored into (design D2), and variadic string-append over its
    ;; argument list in one pass (design D6).  Internal: the prelude's bulk mutators and
    ;; string-append's value-position eta are their only users.
    %mutable? %string-append-list))
(define (prim? op) (and (memq op *prims*) #t))

;; ---- primitives as first-class values ----
;; A bare primitive reference in value position (e.g. `(map car xs)`, `(apply + ns)`)
;; must become a genuine procedure.  This is no longer a parse-time special-case for
;; ANY primitive: every one is *integrable* (below), so the shadow-aware
;; inline-primitives pass (run after rename) supplies BOTH its direct-call inlining
;; and its value-position eta.  Fixed-arity ops eta to `(lambda (p ..) (primcall %op
;; p ..))`; the variadic folding ops (`+ - * = < string-append`) eta to a
;; self-contained rest-param fold over raw primcalls (fold-eta).  The old
;; `prim-as-value`/`*prim-eta-arity*`/`nsyms` machinery is fully retired (task 4.1).
;; The eta must not live in the prelude: a prelude `(define (car x) (car x))` would be
;; a primcall under Emit but infinite self-recursion under the bootstrap host.

;; ---- integrable primitives (change: first-class-primitives) ----
;; Plain names that are ORDINARY, shadowable, first-class -- NOT reserved keywords.
;; Each maps to its raw %-primcall and fixed arity.  After rename, an UNSHADOWED
;; integrable survives as its bare symbol (a lexical/user shadow was alpha-renamed
;; unique), so `inline-primitives` can tell them apart with no scope tracking:
;;   direct call  (cons a b)  -> (primcall %cons a b)          [bare op]
;;   value use     cons       -> (lambda (p ..) (primcall %cons p ..))   [eta]
;;   shadowed (renamed symbol) -> untouched (ordinary binding wins)
;; Universal by construction: the names are compiler-intrinsic (added to
;; compute-known), so programs, user libraries, and --no-prelude all get them.
(define *integrable*
  '((cons %cons 2)
    ;; Batch B: arithmetic / comparison / equality.  The expander (expand-arith,
    ;; expand-compare) reduces every n-ary OPERATOR-position call to a BINARY form, so
    ;; the arity-2 entry drives direct-call inlining.  The optional 4th field is a
    ;; fold-kind for the VALUE-position eta: `+ - * = <` are variadic as values
    ;; (`(apply + ns)`), so their eta is a self-contained rest-param fold over raw
    ;; primcalls (see fold-eta) -- no prelude dependency, works under --no-prelude.
    ;; `eq?`/`eqv?` are binary in R7RS, so they keep the plain binary eta.
    (+ %+ 2 sum) (- %- 2 diff) (* %* 2 product) (/ %/ 2 quot) (= %= 2 cmp) (< %< 2 cmp)
    ;; `> <= >=` are VALUE-POSITION ONLY (change: numeric-conformance, design D2 /
    ;; GitHub issue #26).  In operator position they stay frontend rewrites over
    ;; `<`/`=` (expand-compare), so they own no raw primcall and take arity #f: no
    ;; direct-call lowering exists to pick the wrong one.  Being listed here is what
    ;; BINDS them -- `(map car *integrable*)` feeds compute-known and *repl-known* --
    ;; so `(map > ...)` and `(apply >= ...)` resolve instead of reporting an unbound
    ;; variable.  The fold kind carries the operand order and the inclusivity.
    (> %< #f cmp-rev) (<= %< #f cmp-le) (>= %< #f cmp-ge) (eq? %eq? 2) (eqv? %eqv? 2)
    (quotient %quotient 2) (remainder %remainder 2) (modulo %modulo 2) (car %car 1)
    (cdr %cdr 1) (null? %null? 1) (pair? %pair? 1)
    ;; R7RS 6.4 pair mutation (change: checked-primitive-arguments / issue #82).
    ;; Integrable like every other accessor, so a direct call inlines to a bare
    ;; primcall and a value reference (`(apply set-car! ...)`) etas.
    (set-car! %set-car! 2) (set-cdr! %set-cdr! 2) (equal? %equal? 2) (not %not 1)
    ;; inexact numbers (change: inexact-numbers): flonum predicates/conversions and
    ;; write-char.  integer?/exact? are unchanged here (only their runtime semantics
    ;; refine to distinguish flonums).
    (flonum? %flonum? 1) (number? %number? 1) (real? %real? 1) (inexact? %inexact? 1)
    (exact->inexact %exact->inexact 1) (inexact->exact %inexact->exact 1)
    (write-char %write-char 1) (char->integer %char->integer 1)
    (integer->char %integer->char 1) (string-length %string-length 1)
    (string-ref %string-ref 2) (string->symbol %string->symbol 1)
    (symbol->string %symbol->string 1) (list->string %list->string 1)
    (string-set! %string-set! 3) (vector-ref %vector-ref 2) (vector-set! %vector-set! 3)
    (vector-length %vector-length 1) (vector? %vector? 1)
    (bytevector-u8-ref %bytevector-u8-ref 2) (bytevector-u8-set! %bytevector-u8-set! 3)
    (bytevector-length %bytevector-length 1) (bytevector? %bytevector? 1)
    (symbol? %symbol? 1) (string? %string? 1) (char? %char? 1)
    (procedure? %procedure? 1) (boolean? %boolean? 1) (integer? %integer? 1)
    (exact? %exact? 1)
    ;; Batch B increment 2: remaining string/vector/bytevector construction+access
    ;; and I/O prims.  All fixed-arity in Emit (the runtime rt_* have fixed C
    ;; signatures -- e.g. make-vector REQUIRES the fill, substring is exactly 3).
    ;; `string=?` is n-ary as a value too, and with zero or one argument it answers #t,
    ;; as `=` does (the cmp chain), so SRFI 152's (f) and (f "foo") hold (change:
    ;; add-srfi-152-strings).
    (substring %substring 3) (string=? %string=? 2 cmp) (make-string %make-string 2)
    (string-copy %string-copy 1) (make-vector %make-vector 2)
    (make-bytevector %make-bytevector 2)
    ;; The OPTIONAL-argument forms R7RS gives these three (6.7, 6.8).  They come AFTER
    ;; the base entries deliberately: value position etas the FIRST entry for a name, so
    ;; listing an added arity first would silently change what `(map make-string ks)`
    ;; means.  A 3-argument string-copy IS substring, so it reuses that primitive rather
    ;; than adding another.
    ;;
    ;; LIMIT worth knowing: the value-position eta covers ONE arity per name, so the
    ;; optional form is available to a direct call but not through a value reference --
    ;; `(make-string 3)` works, `(map make-string ks)` still passes 2 arguments and
    ;; reports an arity error.  Base-arity-first is what keeps that from being a silent
    ;; behaviour CHANGE for code that already passes these as values.
    (make-string %make-string-1 1) (make-vector %make-vector-1 1)
    (make-bytevector %make-bytevector-1 1) (string-copy %string-copy-from 2)
    (string-copy %substring 3) (read-all-stdin %read-all-stdin 0)
    ;; The four output procedures plus write-string carry an OPTIONAL port (change:
    ;; scheme-io-library).  An integrable may have MORE THAN ONE entry, one per
    ;; accepted arity, and a direct call selects by argument count -- so
    ;; `(display x)` still inlines to the bare `%display` it always did (the emitted
    ;; IR for a port-free program is byte-identical), while `(display x p)` inlines
    ;; to the bare `%display-port`.  Neither form costs a closure call.
    ;;
    ;; The BASE arity must come first: value position (`(map display xs)`) etas the
    ;; FIRST entry for a name, so `display` as a value stays the 1-argument
    ;; procedure.  A port-directed call therefore has to be a direct call, which is
    ;; how every existing fixed-arity primitive already behaves in Emit (cf.
    ;; substring, exactly 3 here where R7RS allows 2).
    (display %display 1) (display %display-port 2) (write %write 1)
    (write %write-port 2) (newline %newline 0) (newline %newline-port 1)
    (write-char %write-char-port 2) ; arity 1 entry is above, with the flonum ops
    (write-string %write-string 1) (write-string %write-string-port 2)
    ;; R7RS's optional start and end (change: r7rs-small-alignment, B5), range-checked
    ;; in the runtime and written without an intermediate substring.
    (write-string %write-string-from 3) (write-string %write-string-range 4)
    (eof-object %eof-object 0) (eof-object? %eof-object? 1)
    ;; string-append: expander folds n-ary operator calls to binary %string-append
    ;; (arity 2 for direct inlining); as a VALUE it is variadic, so its eta is the
    ;; self-contained `str` fold -- retiring the prelude `%str-concat` special case.
    (string-append %string-append 2 str)
    ;; R7RS 6.10 `apply` is a procedure (change: r7rs-small-alignment, design D3).
    ;; VALUE-POSITION ONLY (arity #f): a direct call of the base binding is the core
    ;; `apply` node the expander builds, so there is no raw op to select.  The eta
    ;; spreads its trailing list argument (eta-integrable's `apply` clause).
    (apply #f #f)))
;; The BASE entry for a name (lowest arity, since entries are ordered): what a
;; value-position reference etas to, and what `integrable?` answers about.
(define (integrable-lookup name) (assq name *integrable*))
(define (integrable? name) (and (integrable-lookup name) #t))

;; The entry for a name AT a given argument count, or #f (change:
;; scheme-io-library).  A name may have several entries -- one per accepted arity --
;; so a DIRECT call can pick the right raw op: `(display x)` -> %display,
;; `(display x p)` -> %display-port.  Names with a single entry (nearly all of them)
;; behave exactly as before: match on that one arity, otherwise #f.
;; Select the entry for a DIRECT call of `name` with n arguments.  An entry whose
;; arity is #f is VALUE-POSITION ONLY (change: numeric-conformance, design D2) and
;; never matches here: it has no raw primcall of its own, so there is no direct-call
;; lowering to select.  `>`, `<=`, `>=` are the cases -- their etas are built over
;; `%<`/`%=`, and substituting the raw op for the name would silently REVERSE `>`'s
;; operands.  A direct call of one of them therefore falls through to the eta, which
;; is correct at any arity.
(define (integrable-lookup/arity name n)
  (let loop ([es *integrable*])
    (cond
      [(null? es) #f]
      [(and (eq? (caar es) name) (caddr (car es)) (= (caddr (car es)) n)) (car es)]
      [else (loop (cdr es))])))

(define (fresh-syms n) ; n globally-unique param names for an eta lambda
  (let loop ([i n] [acc '()])
    (if (= i 0) acc (loop (- i 1) (cons (fresh-name 'p) acc)))))

;; Value-position eta for an integrable.  Fixed-arity ops get a plain
;; `(lambda (p ..) (primcall raw p ..))`; a variadic folding op (4th field = fold
;; kind) gets a self-contained rest-param fold built from raw primcalls -- so it
;; needs no prelude helper and works identically under --no-prelude.  A rest-param
;; lambda `(lambda gs ...)` collects all call args into the list `gs`, which serves
;; BOTH `(map + xs ys)` (args passed individually) and `(apply + ns)` (a list).
(define (eta-integrable entry) ; (name raw arity [fold-kind]) -> value-position lambda
  (cond
    ;; `(apply f a1 ... aN lst)` as a value: spread a1 ... aN onto lst, then the core
    ;; `apply` node.  With no operand after f, the spread takes `car` of the empty
    ;; list, which traps catchably like any wrong-typed argument.
    [(eq? (car entry) 'apply)
      (let* ([f (fresh-name 'f)]
             [args (fresh-name 'args)]
             [spread (fresh-name 'spread)]
             [xs (fresh-name 'xs)])
        `(lambda (,f . ,args)
           (letrec ([,spread (lambda (,xs)
                               (if (primcall %null? (primcall %cdr ,xs))
                                   (primcall %car ,xs)
                                   (primcall %cons
                                             (primcall %car ,xs)
                                             (call ,spread (primcall %cdr ,xs)))))])
             (apply ,f (call ,spread ,args)))))]
    ;; The standard write library re-exports these same integrated bindings.
    ;; Preserve its optional-port procedure behavior in value position too.
    [(memq (car entry) '(display write))
      (let* ([obj (fresh-name 'obj)]
             [ports (fresh-name 'ports)]
             [port-op (if (eq? (car entry) 'display) '%display-port '%write-port)])
        `(lambda (,obj . ,ports)
           (if (primcall %null? ,ports)
               (primcall ,(cadr entry) ,obj)
               (primcall ,port-op ,obj (primcall %car ,ports)))))]
    [else (if (and (pair? (cdddr entry)) (cadddr entry))
              (fold-eta (cadr entry) (cadddr entry))
              (let ([ps (fresh-syms (caddr entry))])
                `(lambda ,ps (primcall ,(cadr entry) ,@ps))))]))

;; a left-fold `(lambda gs (loop IDENT gs))` where loop threads ACC over gs with
;; `(primcall RAW acc (car rest))`.  Used for `+`(0) and `*`(1).
(define (left-fold-eta raw ident)
  ;; let* (not let): four counter-bumping inits, so a parallel `let` would number
  ;; them in host order (issue #11) and the eta expansion's names would differ
  ;; between the Chez driver and the shipped paths.
  (let* ([gs (fresh-name 'gs)]
         [loop (fresh-name 'loop)]
         [acc (fresh-name 'acc)]
         [rest (fresh-name 'rest)])
    `(lambda ,gs
       (letrec ([,loop (lambda (,acc ,rest)
                         (if (primcall %null? ,rest)
                             ,acc
                             (call ,loop
                                   (primcall ,raw ,acc (primcall %car ,rest))
                                   (primcall %cdr ,rest))))])
         (call ,loop ,ident ,gs)))))

;; `-` as a value: `(- a)` negates, `(- a b ...)` subtracts left-to-right, `(- )`
;; is degenerate (0).  Distinct from the identity folds above.
(define (diff-eta raw)
  ;; let* (not let): four counter-bumping inits, so a parallel `let` would number
  ;; them in host order (issue #11) and the eta expansion's names would differ
  ;; between the Chez driver and the shipped paths.
  (let* ([gs (fresh-name 'gs)]
         [loop (fresh-name 'loop)]
         [acc (fresh-name 'acc)]
         [rest (fresh-name 'rest)])
    `(lambda ,gs
       (if (primcall %null? ,gs)
           (const 0)
           (if (primcall %null? (primcall %cdr ,gs))
               (primcall ,raw (const 0) (primcall %car ,gs)) ; (- a) -> 0 - a
               (letrec ([,loop (lambda (,acc ,rest)
                                 (if (primcall %null? ,rest)
                                     ,acc
                                     (call ,loop
                                           (primcall ,raw ,acc (primcall %car ,rest))
                                           (primcall %cdr ,rest))))])
                 (call ,loop (primcall %car ,gs) (primcall %cdr ,gs))))))))

;; `/` as a value: `(/ a)` -> `(/ 1 a)` (reciprocal), `(/ a b ...)` divides
;; left-to-right, `(/)` is degenerate (1).  Mirrors diff-eta with a 1 identity.
(define (div-eta raw)
  ;; let* (not let): four counter-bumping inits, so a parallel `let` would number
  ;; them in host order (issue #11) and the eta expansion's names would differ
  ;; between the Chez driver and the shipped paths.
  (let* ([gs (fresh-name 'gs)]
         [loop (fresh-name 'loop)]
         [acc (fresh-name 'acc)]
         [rest (fresh-name 'rest)])
    `(lambda ,gs
       (if (primcall %null? ,gs)
           (const 1)
           (if (primcall %null? (primcall %cdr ,gs))
               (primcall ,raw (const 1) (primcall %car ,gs)) ; (/ a) -> 1 / a
               (letrec ([,loop (lambda (,acc ,rest)
                                 (if (primcall %null? ,rest)
                                     ,acc
                                     (call ,loop
                                           (primcall ,raw ,acc (primcall %car ,rest))
                                           (primcall %cdr ,rest))))])
                 (call ,loop (primcall %car ,gs) (primcall %cdr ,gs))))))))

;; THE pairwise comparison rule, in IL (change: numeric-conformance, design D2).
;;
;; This is one half of a two-representation pair, and the halves must agree:
;;   * OPERATOR position is expanded before parsing, so `cmp-pair` in
;;     src/passes/expand.ss states the rule in SURFACE syntax -- `(> x y)` becomes
;;     `(< y x)`, `(<= x y)` becomes `(if (< x y) #t (= x y))`;
;;   * VALUE position is built after parsing, so the rule is stated HERE in IL, for
;;     the chain the eta folds.
;; Same five clauses, same operand order, same inclusivity -- keep them in step.
;; Getting this wrong is not a compile error but a WRONG ANSWER (`>` silently
;; comparing in the other direction), which is why the two sites cross-reference.
(define (cmp-pair-il kind raw x y)
  (case kind
    [(cmp) `(primcall ,raw ,x ,y)]     ; `=` and `<`: the raw op
    [(cmp-rev) `(primcall ,raw ,y ,x)] ; `>`: `<` with the operands swapped
    [(cmp-le) `(if (primcall ,raw ,x ,y) (const #t) (primcall %= ,x ,y))]
    [(cmp-ge) `(if (primcall ,raw ,y ,x) (const #t) (primcall %= ,x ,y))]
    [else (error 'parse "unknown comparison kind" kind)]))

;; A comparison as a VALUE: a short-circuit pairwise chain; 0 or 1 operand -> #t.
;; Serves all five of `= < > <= >=`; the kind decides the pairwise test.
(define (cmp-chain-eta raw kind)
  ;; let* (not let): five counter-bumping inits, so a parallel `let` would number
  ;; them in host order (issue #11) and the eta expansion's names would differ
  ;; between the Chez driver and the shipped paths.
  (let* ([gs (fresh-name 'gs)]
         [loop (fresh-name 'loop)]
         [prev (fresh-name 'prev)]
         [rest (fresh-name 'rest)]
         [cur (fresh-name 'cur)])
    `(lambda ,gs
       (if (primcall %null? ,gs)
           (const #t)
           (if (primcall %null? (primcall %cdr ,gs))
               (const #t)
               (letrec ([,loop (lambda (,prev ,rest)
                                 (if (primcall %null? ,rest)
                                     (const #t)
                                     ;; `cur` is let-bound: the inclusive kinds name
                                     ;; the operand twice, and one %car beats three.
                                     (let ([,cur (primcall %car ,rest)])
                                       (if ,(cmp-pair-il kind raw prev cur)
                                           (call ,loop ,cur (primcall %cdr ,rest))
                                           (const #f)))))])
                 (call ,loop (primcall %car ,gs) (primcall %cdr ,gs))))))))

(define (fold-eta raw kind)
  (binary-entry-eta
    raw
    kind
    (case kind
      [(sum) (left-fold-eta raw '(const 0))]
      [(product) (left-fold-eta raw '(const 1))]
      ;; One runtime walk over the argument list, so `apply` over many strings copies each
      ;; once (change: immutable-literals-and-hot-path-sweep, design D6; issue #254).  The
      ;; result is always fresh, which the literal "" a fold started from no longer is.
      [(str) (let ([gs (fresh-name 'gs)])
               `(lambda ,gs (primcall %string-append-list ,gs)))]
      [(diff) (diff-eta raw)]
      [(quot) (div-eta raw)]
      ;; the four comparison kinds share one chain; the kind picks the pairwise test
      [(cmp cmp-rev cmp-le cmp-ge) (cmp-chain-eta raw kind)]
      [else (error 'parse "unknown integrable fold kind" kind)])))

;; Mark a fold eta `(lambda gs BODY)` so that a call with exactly two arguments runs the
;; bare binary operation before any rest list exists (change: remove-hot-path-overheads,
;; design D6; docs/PERFORMANCE.md P32).  Almost every higher-order use -- `(fold + 0 l)`,
;; `(sort l <)` -- passes two.  The marker names the raw op and the kind; the emitter
;; builds the two-argument result from them with the same lowering a direct `(op a b)`
;; call gets, so results and errors match the direct call.  Every other argument count
;; falls through to BODY, and anywhere else the marker emits nothing, so correctness
;; never depends on it surviving to the eta's own entry.  The marker is a primcall, and
;; no pass drops a primcall in effect position.
(define (binary-entry-eta raw kind lam) ; lam: (lambda gs BODY)
  `(lambda ,(cadr lam)
     (seq (primcall %binary-entry (const ,raw) (const ,kind)) ,(caddr lam))))

;; inline-primitives: a universal pass run AFTER rename/resolve in every compile
;; path (compile-forms, compile-program-with-imports, repl-lower-form).
(define (inline-primitives e)
  (define (I e)
    (match e
      [(const ,d) e]
      [(global-ref ,s) e]
      [(global-set! ,s ,rhs) `(global-set! ,s ,(I rhs))]
      [,x (guard (symbol? x))
          (let ([p (integrable-lookup x)]) (if p (eta-integrable p) x))]
      [(if ,a ,b ,c) `(if ,(I a) ,(I b) ,(I c))]
      [(seq ,a ,b) `(seq ,(I a) ,(I b))]
      [(set! ,x ,rhs) `(set! ,x ,(I rhs))]
      [(primcall ,op . ,args) `(primcall ,op ,@(map I args))]
      [(apply ,f . ,args) `(apply ,(I f) ,@(map I args))]
      [(call ,f . ,args)
        ;; Select the entry by ARGUMENT COUNT, not by name alone: a name with several
        ;; entries (the optional-port output procedures) inlines to the raw op for the
        ;; arity actually called.  A single-entry name is unaffected -- the lookup
        ;; matches its one arity or returns #f exactly as the old `=` test did.
        (let ([p (and (symbol? f) (integrable-lookup/arity f (length args)))])
          (if p
              `(primcall ,(cadr p) ,@(map I args)) ; direct unshadowed call -> bare op
              `(call ,(I f)
                     ,@(map I args))))] ; value/wrong-arity -> eta (via symbol case)
      [(lambda ,params ,body) `(lambda ,params ,(I body))]
      [(let ,binds ,body) `(let ,(map (lambda (b) (list (car b) (I (cadr b)))) binds)
                                ,(I body))]
      [(letrec ,binds ,body)
        `(letrec ,(map (lambda (b) (list (car b) (I (cadr b)))) binds) ,(I body))]))
  (I e))

;; ---- variadic parameter lists ----
;; A lambda's param field may be a proper list (fixed arity), an improper list
;; (dotted rest `(a b . r)`), or a bare symbol (all-args rest).  These helpers
;; decompose and rebuild that shape; every pass that touches params uses them so
;; the three cases are handled uniformly.
(define (param-fixed p) ; proper list of the fixed param names
  (cond
    [(symbol? p) '()]
    [(pair? p) (cons (car p) (param-fixed (cdr p)))]
    [else '()])) ; null
(define (param-rest p) ; the rest name, or #f if fixed arity
  (cond [(symbol? p) p] [(pair? p) (param-rest (cdr p))] [else #f])) ; null
(define (param-names p) ; all bound names: fixed ++ (rest if any)
  (let ([r (param-rest p)]) (if r (append (param-fixed p) (list r)) (param-fixed p))))
(define (rebuild-params fixed rest) ; proper `fixed` + (sym|#f) -> param field
  (if rest
      (let loop ([f fixed]) (if (null? f) rest (cons (car f) (loop (cdr f)))))
      fixed))

;; ---- parse: s-expr -> core IL ----
(define (parse-program sexp) (parse-expr sexp))

(define (parse-expr e)
  (cond
    [(and (integer? e) (exact? e)) `(const ,e)]
    [(boolean? e) `(const ,e)]
    [(string? e) `(const ,e)] ; string literals are self-evaluating
    [(char? e) `(const ,e)]   ; char literals are self-evaluating
    ;; Vector and bytevector literals are self-evaluating too (R7RS 4.1.2: "vector
    ;; constants are self-evaluating, so they do not need to be quoted"; 4.1.1 says the
    ;; same for bytevectors).  GitHub issue #76: requiring the quote rejected 44 forms of
    ;; the R7RS suite and left its Vectors and Bytevectors sections barely able to run.
    ;;
    ;; The payload is the datum itself, exactly as the `(quote ,d)` arm below produces, so
    ;; `#(1 2 3)` and `'#(1 2 3)` are the same constant and encode-const already handles
    ;; both -- which is why this is an arm here and no emitter change.  The contents stay
    ;; DATA, not subexpressions: `#(a b c)` is a vector of three symbols, never three
    ;; variable references.
    [(vector? e) `(const ,e)]
    [(bytevector? e) `(const ,e)]
    [(null? e) `(const ())]
    ;; a bare symbol is a variable ref; an integrable's value-use eta is synthesized
    ;; post-rename by inline-primitives (self-contained, so even variadic ops like
    ;; `+`/`string-append` need no parse-time special case anymore).
    [(symbol? e) e]
    [(pair? e)
      (match e
        [(quote ,d) `(const ,d)]
        [(if ,a ,b ,c) `(if ,(parse-expr a) ,(parse-expr b) ,(parse-expr c))]
        ;; two-armed `(if test then)`: a missing alternative is THE unspecified value
        ;; (change: unspecified-value), synthesized as the reserved zero-arg primcall
        ;; `%unspec`.  Not `(const ...)`: a const payload would have to be a host datum,
        ;; and the host's own unspecified object prints differently under Chez than under
        ;; a self-hosted Emit, which would break dump parity (test/dump-parity-tests.sh).
        ;; A symbolic primcall head prints identically in both hosts.  `%unspec` is
        ;; deliberately absent from *prims*, so source cannot call it -- the value is
        ;; reachable only by evaluating a form that yields it.  Every pass matches
        ;; `(primcall op . args)` generically, so a zero-arg op needs no pass changes;
        ;; emit.ss lowers it to the bare immediate.  `when`/`unless` and the `case`
        ;; no-match default all route here via `(if #f #f)`.  Distinct arities, so this
        ;; never overlaps the three-armed clause above.
        [(if ,a ,b) `(if ,(parse-expr a) ,(parse-expr b) (primcall %unspec))]
        [(lambda ,params . ,body) `(lambda ,params ,(parse-body body))]
        [(let ,binds . ,body) `(let ,(map parse-bind binds) ,(parse-body body))]
        [(letrec ,binds . ,body) `(letrec ,(map parse-bind binds) ,(parse-body body))]
        ;; `letrec*` collapses onto the same IL node.  The two differ only in
        ;; initialization order -- letrec* is left to right, letrec leaves it
        ;; unspecified -- and this compiler already gives the letrec* order:
        ;; convert-assignments boxes every non-lambda binding and fills them in
        ;; binding order (issue #9), while the lambdas that stay in the closure
        ;; block are pure to create.  A left-to-right implementation satisfies
        ;; `letrec` too, since any order does.
        [(letrec* ,binds . ,body) `(letrec ,(map parse-bind binds) ,(parse-body body))]
        [(begin . ,body) (parse-body body)]
        [(define . ,rest) (error 'parse "'define' is only allowed at the top level" e)]
        [(set! ,x ,rhs) `(set! ,x ,(parse-expr rhs))]
        ;; (apply f a1 ... aN lst): N leading args then a list to spread.  The
        ;; last operand is the list; there must be at least one operand.
        [(apply ,f ,a . ,rest)
          `(apply ,(parse-expr f) ,@(map parse-expr (cons a rest)))]
        [(,op . ,args) (guard (prim? op)) `(primcall ,op ,@(map parse-expr args))]
        [(,f . ,args) `(call ,(parse-expr f) ,@(map parse-expr args))])]
    ;; inexact real (flonum) literal (change: inexact-numbers).  Placed after the
    ;; atom/pair clauses so `real?` is only evaluated for a genuine flonum datum --
    ;; the compiler/prelude sources carry no flonum literals, so this never runs
    ;; during the bootstrap regen (where the seed lacks `real?`).  An integral
    ;; flonum (3.0) fails clause 1's `(exact? e)` and lands here too.
    [(and (real? e) (not (exact? e))) `(const ,e)]
    [else (error 'parse "bad expression" e)]))

(define (parse-bind b)
  (unless (and (list? b) (= (length b) 2) (symbol? (car b)))
    (error 'parse "binding: expected an identifier and initializer" b))
  (list (car b) (parse-expr (cadr b))))

(define (parse-body body) ; non-empty list of source forms -> one core expr
  ;; A body may open with define-record-type as well as define (R7RS 5.5; change:
  ;; r7rs-small-alignment, B7): build-body already lowers both, but only a leading
  ;; `define` used to route a body there, so a local record type was parsed as a call.
  (if (and (pair? body) (or (define-form? (car body)) (record-type-form? (car body))))
      (parse-expr (build-body body)) ; leading internal defines -> letrec/let+set!
      (let loop ([es (map parse-expr body)])
        (cond
          [(null? es) `(const ())]
          [(null? (cdr es)) (car es)]
          [else `(seq ,(car es) ,(loop (cdr es)))]))))

;; ---- collect-toplevel: a program's top-level forms -> one source expr ----
;; A program is a sequence of top-level forms: any number of (define ...) and
;; expressions, ending in an expression whose value is the program's value.
;; This is a source->source pass (its output goes through parse-expr like any
;; form) and the only place top-level `define` is understood.
;;
;; Definitions desugar to bindings over the trailing expression.  The backend's
;; `letrec` is letrec-*of-lambdas* (convert-closures turns every binding into a
;; closure), so:
;;   - all-lambda defines  -> (letrec (...) body)      -- efficient, unchanged
;;   - value/mixed defines -> (let (placeholders) (set! ...) ... body)
;;     the classic letrec*->let+set! transform; boxing is handled downstream by
;;     convert-assignments, so this stays frontend-only.
(define (define-form? f) (and (pair? f) (eq? (car f) 'define)))
(define (lambda-init? init) (and (pair? init) (eq? (car init) 'lambda)))

(define (normalize-define f) ; (define ...) -> (name init-sexpr)
  (let ([sig (cadr f)] [rest (cddr f)])
    (cond
      [(pair? sig) ; (define (f arg ...) body ...)
        (list (car sig) `(lambda ,(cdr sig) ,@rest))]
      [(symbol? sig) ; (define x e)
        (unless (and (pair? rest) (null? (cdr rest)))
          (error 'collect-toplevel "malformed (define x e)" f))
        (list sig (car rest))]
      [else (error 'collect-toplevel "malformed define" f)])))

;; ---- define-record-type (openspec records) ------------------------------
;; A built-in definition form, recognized here alongside `define` (collect-toplevel
;; runs before `expand`, so a form that introduces bindings must be lowered where
;; top-level defines are understood -- not in the syntax-rules expander, which sees
;; the program already folded into one letrec body).  It lowers to a list of
;; (name init) binding pairs over the record primitives:
;;   (define-record-type NAME (CTOR cf ...) PRED (fld ACC [MUT]) ...)
;; ->
;;   (<rtd> (%make-record-type "NAME"))                 ; fresh descriptor, once
;;   (CTOR  (lambda (cf ...) (%make-record <rtd> (list <field0|()> ...))))
;;   (PRED  (lambda (o) (%record-of-type? o <rtd>)))
;;   (ACC   (lambda (o) (%record-ref o i)))             ; per field, i = body index
;;   (MUT   (lambda (o v) (%record-set! o i v)))        ; per field with a mutator
;; Field indices follow the body field-tag order; a constructor field not listed
;; in the body order is left unspecified (R7RS allows a subset constructor).
(define (record-type-form? f) (and (pair? f) (eq? (car f) 'define-record-type)))

;; ---- define-record-type shape validation -------------------------------------
;; record-type-bindings destructures the form with raw car/cdr, so a malformed
;; form would otherwise read past the end of short lists and drive the compiler
;; into undefined behavior (change: validate-record-type-syntax).  Validate the
;; whole shape here FIRST and raise a recoverable (error 'collect-toplevel ...)
;; -- the same channel the REPL catches, prints as an `error:` line, and returns
;; to the prompt from (mirroring normalize-define's existing validation).
(define (rt-proper-list? x) ; a proper (nil-terminated) list
  (cond [(null? x) #t] [(pair? x) (rt-proper-list? (cdr x))] [else #f]))
(define (rt-symbols? x) ; a proper list whose every element is a symbol
  (cond
    [(null? x) #t]
    [(and (pair? x) (symbol? (car x))) (rt-symbols? (cdr x))]
    [else #f]))
(define (rt-field-spec? spec) ; (fld ACC) or (fld ACC MUT), all symbols
  (and (rt-proper-list? spec)
       (rt-symbols? spec)
       (let ([n (length spec)]) (or (= n 2) (= n 3)))))

(define (check-record-type-form f)
  ;; f = (define-record-type NAME (CTOR cf ...) PRED (fld ACC [MUT]) ...)
  (unless (and (rt-proper-list? f) (>= (length f) 4))
    (error
      'collect-toplevel
      "malformed define-record-type: expected (define-record-type NAME (CTOR field ...) PRED (field accessor [mutator]) ...)"
      f))
  (let ([tyname (cadr f)]
        [ctor-spec (caddr f)]
        [pred (cadddr f)]
        [field-specs (cdr (cdddr f))]) ; cddddr, spelled without cddddr (not exported)
    (unless (symbol? tyname)
      (error 'collect-toplevel "define-record-type: type name must be a symbol" f))
    (unless (and (pair? ctor-spec) (rt-proper-list? ctor-spec) (rt-symbols? ctor-spec))
      (error
        'collect-toplevel
        "define-record-type: constructor spec must be (constructor field ...) of symbols"
        f))
    (unless (symbol? pred)
      (error 'collect-toplevel "define-record-type: predicate must be a symbol" f))
    (for-each
      (lambda (spec)
        (unless (rt-field-spec? spec)
          (error
            'collect-toplevel
            "define-record-type: field spec must be (field accessor [mutator]) of symbols"
            f)))
      field-specs)
    ;; every constructor field tag must name a declared field
    (let ([field-names (map car field-specs)])
      (for-each
        (lambda (cf)
          (unless (memq cf field-names)
            (error 'collect-toplevel
                   "define-record-type: constructor field is not a declared field"
                   f)))
        (cdr ctor-spec)))))

(define (record-field-bindings specs i) ; ((fld ACC [MUT]) ...) -> (name init) pairs
  (if (null? specs)
      '()
      (let* ([spec (car specs)]
             [acc (cadr spec)]
             [has-mut (pair? (cddr spec))] ; a third element => mutator name
             [o (fresh-name 'r)]
             [v (fresh-name 'v)]
             [getter (list acc `(lambda (,o) (%record-ref ,o ,i)))]
             [rest (record-field-bindings (cdr specs) (+ i 1))])
        (if has-mut
            (cons getter
                  (cons (list (caddr spec) `(lambda (,o ,v) (%record-set! ,o ,i ,v)))
                        rest))
            (cons getter rest)))))

;; The names a `define-record-type` binds, WITHOUT building its bindings (change:
;; binding-aware-expander, issue #79): the constructor, the predicate, and each field's
;; accessor and modifier.
;;
;; A separate function rather than `(map car (record-type-bindings f))` because
;; `record-type-bindings` calls `fresh-name` -- twice itself, twice per field -- so mapping
;; over it to answer a question about NAMES would bump the global counter and shift every
;; later generated name in the program, churning emitted IR for nothing.  This allocates
;; no name and can therefore be called from anywhere, including the paths that lower the
;; form separately afterwards (design D4).
;;
;; The type descriptor is deliberately absent: it is a fresh name, so no source -- and no
;; macro template -- can reference it.
;;
;; Its job is to feed the hygiene known-set: a `syntax-rules` template that mentions a
;; record's constructor is referencing a real binding, and an identifier missing from that
;; set is renamed per expansion and then unbound (`unbound variable mk.4`).
(define (record-type-binding-names f)
  (check-record-type-form f) ; same validation, same diagnostics
  (let* ([rest1 (cddr f)]
         [ctor-spec (car rest1)] ; (CTOR cf ...)
         [rest2 (cdr rest1)]
         [pred (car rest2)]
         [field-specs (cdr rest2)]) ; ((fld ACC [MUT]) ...)
    (cons (car ctor-spec)
          (cons pred
                (let loop ([specs field-specs])
                  (if (null? specs)
                      '()
                      (let ([spec (car specs)] [rest (loop (cdr specs))])
                        (if (pair? (cddr spec)) ; a third element => mutator name
                            (cons (cadr spec) (cons (caddr spec) rest))
                            (cons (cadr spec) rest)))))))))

(define (record-type-bindings f)
  (check-record-type-form f) ; reject malformed shapes before destructuring
  (let* ([tyname (cadr f)]
         [rest1 (cddr f)]
         [ctor-spec (car rest1)] ; (CTOR cf ...)
         [rest2 (cdr rest1)]
         [pred (car rest2)]
         [field-specs (cdr rest2)] ; ((fld ACC [MUT]) ...)
         [ctor (car ctor-spec)]
         [ctor-fields (cdr ctor-spec)]
         [field-names (map car field-specs)]
         ;; Generated record storage must not depend on the public `list` binding:
         ;; it may be hidden by an import set or shadowed by user source.
         [field-values
           (fold-right (lambda (fn tail)
                         (list '%cons (if (memq fn ctor-fields) fn '(quote ())) tail))
                       '(quote ())
                       field-names)]
         [rtd (fresh-name 'rtd)]
         [o (fresh-name 'r)])
    (cons (list rtd `(%make-record-type ,(symbol->string tyname)))
          (cons (list ctor `(lambda ,ctor-fields (%make-record ,rtd ,field-values)))
                (cons (list pred `(lambda (,o) (%record-of-type? ,o ,rtd)))
                      (record-field-bindings field-specs 0))))))

(define (seq-forms pre value) ; non-final exprs + final -> one form
  (if (null? pre) value `(begin ,@pre ,value)))

;; Does a name occur as the binder of more than one of `binds`?  One pass with a set:
;; counting each binder's occurrences across the whole group was quadratic in the number
;; of top-level definitions (issue #255; change: ci-time-and-large-body-compile).
(define (duplicate-name? binds)
  (let ([seen (make-eq-hash-table)])
    (let loop ([bs binds])
      (cond
        [(null? bs) #f]
        [(hash-table-ref/default seen (caar bs) #f) #t]
        [else (hash-table-set! seen (caar bs) #t) (loop (cdr bs))]))))

;; Top-level defines -> one binding form with letrec* semantics.
;;
;; The group becomes a single `letrec`, mixed initializers and all.  That is
;; enough on its own: the letrec lowering accepts a non-lambda initializer and
;; fills such bindings in binding order (issue #9), which IS letrec*.  Deciding
;; which of them actually need a mutable location is deliberately NOT done here --
;; `convert-assignments` does it on the alpha-renamed IL, where it can tell a
;; `set!` the program wrote from one a desugaring invented (P7).
;;
;; Emitting `let` + `set!` here, as this used to, decided it in the wrong place:
;; every define was assigned by construction, so every define was boxed, and a box
;; is opaque to `simplify` -- `(define n 1)` cost a heap allocation and an `unbox`
;; per read for a value that never changes.
;;
;; The exception is a name defined more than once.  The renamer resolves a
;; duplicated letrec binder to the FIRST binding, whereas top-level redefinition
;; is last-wins, so such a group keeps the sequential `let` + `set!` shape.
(define (build-program binds pre value)
  (cond
    [(null? binds) (seq-forms pre value)]
    [(duplicate-name? binds) `(let ,(map (lambda (b) (list (car b) '(quote ()))) binds)
                                   ,@(map (lambda (b) `(set! ,(car b) ,(cadr b))) binds)
                                   ,@pre
                                   ,value)]
    [else `(letrec ,binds ,(seq-forms pre value))]))

;; internal defines: a body whose leading forms are (define ...) desugars via the
;; SAME builder as the top level, but with R7RS body rules -- the defines must
;; form a prefix (no define after a body expression) and letrec* bindings are
;; visible across the whole run.  Returns a source form (re-parsed by parse-expr).
(define (any-define? fs)
  (and
    (pair? fs)
    (or (define-form? (car fs)) (record-type-form? (car fs)) (any-define? (cdr fs)))))
(define (build-body forms)
  (let loop ([fs forms] [binds '()])
    (cond
      [(and (pair? fs) (define-form? (car fs)))
        (loop (cdr fs) (cons (normalize-define (car fs)) binds))]
      [(and (pair? fs) (record-type-form? (car fs)))
        (loop (cdr fs) (append (reverse (record-type-bindings (car fs))) binds))]
      [(null? fs)
        (error 'parse "internal defines with no following body expression" forms)]
      [(any-define? fs)
        (error 'parse "internal 'define' must precede all body expressions" forms)]
      [else (let ([rev (reverse fs)])
              (build-program (reverse binds) (reverse (cdr rev)) (car rev)))])))

;; Generated effect bindings must not capture a source spelling, even when the
;; program deliberately uses a name from the deterministic fresh-name sequence.
;; `toplevel-names-used` collects every symbol of the program once, as an eq set;
;; `fresh-toplevel-effect` draws fresh names until one is not in it.  Testing each
;; candidate by walking the whole program again made `collect-toplevel` quadratic in
;; the number of top-level forms (issue #255; change: ci-time-and-large-body-compile).
;; The set holds exactly the symbols that walk would find, so the names are unchanged.
(define (toplevel-names-used forms)
  (let ([used (make-eq-hash-table)])
    (let walk ([datum forms])
      (cond
        [(symbol? datum) (hash-table-set! used datum #t)]
        ;; Quoted data has no lexical references and may contain cyclic pairs.
        [(and (pair? datum) (eq? (car datum) 'quote)) #f]
        [(pair? datum) (walk (car datum)) (walk (cdr datum))]
        [else #f]))
    used))

(define (fresh-toplevel-effect used)
  (let loop ([name (fresh-name 'toplevel-effect)])
    (if (hash-table-ref/default used name #f)
        (loop (fresh-name 'toplevel-effect))
        name)))

(define (collect-toplevel forms)
  (when (null? forms) (error 'collect-toplevel "empty program: no top-level forms"))
  (let loop ([fs forms] [binds '()] [used #f])
    (cond
      ;; R7RS 5.1: a program may end in a definition.  With no final expression the
      ;; program's value is the unspecified value, which the final-value printer
      ;; prints as nothing (change: r7rs-small-alignment, design D2).
      [(null? fs) (build-program (reverse binds) '() '(if #f #f))]
      [(define-form? (car fs))
        (loop (cdr fs) (cons (normalize-define (car fs)) binds) used)]
      [(record-type-form? (car fs))
        (loop (cdr fs) (append (reverse (record-type-bindings (car fs))) binds) used)]
      [(null? (cdr fs)) ; final form = the program's value
        (build-program (reverse binds) '() (car fs))]
      [else ; a non-final top-level expression
        ;; Binding initializers lower in order, including the duplicate-name path.
        ;; The symbol set is built at the first one, so a program without one never
        ;; walks its forms.
        (let ([used (or used (toplevel-names-used forms))])
          (loop (cdr fs)
                (cons (list (fresh-toplevel-effect used) (car fs)) binds)
                used))])))

;; ---- REPL top-level model: persistent global definitions -----------------
;; Batch `collect-toplevel` folds a whole program into one letrec.  The REPL
;; instead compiles each entered form on its own, and top-level `define`s become
;; *persistent globals* that survive across forms.  A definition introduces two
;; new core-IL nodes that thread through the remaining passes:
;;
;;   (global-ref  sym)      -- load the current value of a persistent global
;;   (global-set! sym e)    -- store e into a persistent global slot (its value)
;;
;; `sym` is a *generation-mangled* symbol (e.g. x.g0, x.g1).  The environment maps
;; user names -> current mangled symbol.  Redefining a name that is already a
;; session global stores into its existing generation, as a `set!` would, so every
;; form -- including one compiled earlier -- sees the new value (change:
;; repl-redefinition-in-place, issue #306).  Only a name that is not yet a session
;; global (new, imported, primitive, or a macro) allocates a fresh generation.

;; #(name->sym alist, generation, first-entry index of the alist).  The index rides in the
;; vector so that it lasts as long as the environment does: across a REPL session's host
;; calls, which re-create every other compiler global (issue #270; change:
;; repl-incremental-session-index, design D2).
(define (make-repl-env) (vector '() 0 (make-list-index 'first)))

;; An environment whose alist starts as ALIST, such as a unit's import environment.
(define (make-repl-env-from alist)
  (let ([env (make-repl-env)]) (vector-set! env 0 alist) env))

;; Each key of the environment mapped to its first -- current -- entry, as `assq` finds it.
(define (repl-env-first env) (list-index-table (vector-ref env 2) (vector-ref env 0)))

(define (repl-env-lookup env name) ; -> mangled sym, or #f
  (let ([p (hash-table-ref/default (repl-env-first env) name #f)]) (and p (cdr p))))

(define (repl-env-define! env name) ; allocate a fresh generation
  (let* ([g (vector-ref env 1)]
         [sym (string->symbol
                (string-append (symbol->string name) ".g" (number->string g)))])
    (vector-set! env 1 (+ g 1))
    (vector-set! env 0 (cons (cons name sym) (vector-ref env 0)))
    sym))

;; ---- library (unit) environment (change: module-artifacts-vertical-slice) ---
;; A compilation unit binds each top-level define to its PLAIN name (no
;; generation suffix); the emit unit qualifies it to @"L:x" at emission.  It
;; reuses the REPL env vector shape so the same repl-lower-form* group-load path
;; (register? #f) drives a library body, but with stable, readable symbols.
(define (unit-env-define! env name)
  (vector-set! env 0 (cons (cons name name) (vector-ref env 0)))
  name)
(define (unit-register-define! env form)
  (unit-env-define! env (car (normalize-define form))))

;; ---- typed binding resolution (change: module-resolution-scaffold) ----------
;; Free-identifier resolution classifies each resolved binding by KIND rather
;; than returning a bare target.  A binding is (binding <kind> <symbol>):
;;   local     -- the current unit's own top-level definition; emitted as a
;;                (global-ref sym) into that unit's slot (today's flat case).
;;   imported  -- another unit's export (Stage 1); also emitted as a
;;                (global-ref sym), which is referenced-but-not-defined in this
;;                unit and so flows through the existing REPL external-global hook
;;                (emit.ss `emit-repl-module`) as `external global i64`.  NOT
;;                produced by the resolver in this change -- structured and
;;                consumable, ready for Stage 1 to populate from imports.
;;   primitive -- a reserved primcall head (a raw %-op) OR an integrable left as its
;;                bare symbol by `scope-resolve`.  The resolver leaves the symbol in
;;                place; the post-rename `inline-primitives` pass then either inlines a
;;                direct integrable call to a bare primcall or eta-expands a value-use.
;;                (A shadowed integrable was alpha-renamed unique and resolves as a
;;                normal binding, so it never lands here.)
(define (make-binding kind sym) (list 'binding kind sym))
(define (binding-kind b) (cadr b))
(define (binding-sym b) (caddr b))

;; Classify a free identifier against the unit's scope, resolving the unit's own
;; top-level definitions (the REPL env) first, then imported bindings (none in
;; this change), then primitives; #f if unbound.  With no imports the results for
;; any library-free program are identical to the prior flat name->sym lookup.
(define (scope-resolve env name)
  (let ([s (repl-env-lookup env name)])
    (cond
      ;; An imported name resolves to the EXPORTER's already-qualified symbol
      ;; (`scheme.base:car`), which is what tells it apart from one of this unit's
      ;; own bindings.  The `imported` kind was structured for this from the start
      ;; and left unpopulated ("ready for Stage 1"); populating it is what lets a
      ;; `set!` refuse to store into another unit's slot (issue #5).  Reads are
      ;; unaffected -- resolve-globals emits `(global-ref sym)` for local and
      ;; imported alike, exactly as before.
      [(and s (unit-qualified? s)) (make-binding 'imported s)]
      [s (make-binding 'local s)]
      [(prim? name) (make-binding 'primitive name)]
      [(integrable? name)
        (make-binding 'primitive name)] ; leave symbol; inline-primitives rewrites it
      [else #f])))

;; `(set! x e)` whose target is NOT lexically bound assigns a TOP-LEVEL binding
;; (issue #5).  Before, the set! arm assumed every target was a renamed local and
;; left the bare symbol in place, so a later pass died with "unbound variable" --
;; even though reading the same name worked.  Resolve it the way a read is
;; resolved, and admit the two cases where the slot being written belongs to the
;; unit doing the writing:
;;
;;   REPL session global (`n.gN`)  -> (global-set! n.gN e).  The slot belongs to
;;     this session and nothing else can be holding its code, so assigning it is
;;     ordinary mutation.
;;   this unit's own top level (the symbol IS the name) -> (global-set! name e),
;;     which R7RS 5.3.1 requires: a definition introduces a MUTABLE location
;;     (change: library-toplevel-set, issue #14).  The name is recorded as assigned,
;;     which withholds its direct-call row from the unit's export table -- an
;;     importer learns a label only from that table, so a label is published only for
;;     a binding whose closure cannot move after __init.  That is the invariant
;;     cross-unit direct calls rest on; it used to be spelled as a blanket
;;     prohibition here (design D4 of cross-unit-direct-calls, amended).
;;   another unit's export (`lib:x`) -> ERROR.  A unit's globals are written only by
;;     its own code; the exporter's table has already been published, so a foreign
;;     store could invalidate a label this unit never saw.
;;   a primitive -> ERROR; there is no slot to store into.
;;
;; The three cases are told apart by the symbol's shape, which the three binders
;; (repl-env-define! / unit-env-define! / the import seeding) make unambiguous.
(define (assign-global name rhs env)
  (let ([b (scope-resolve env name)])
    (cond
      [(not b) (error 'repl "unbound variable" name)]
      [(eq? (binding-kind b) 'imported)
        (error 'repl "cannot assign to an imported binding" name)]
      [(eq? (binding-kind b) 'primitive)
        (error 'repl "cannot assign to a primitive" name)]
      ;; a session global is `n.gN` and is never advertised in an export table, so
      ;; it needs no record.
      [(session-global-sym b name) => (lambda (sym) `(global-set! ,sym ,rhs))]
      [else
        ;; a unit's own top-level binding is spelled by its plain name.
        (add-unit-assigned! name)
        `(global-set! ,name ,rhs)])))

;; The session global a binding B of NAME denotes, or #f: a binding of this unit's
;; own whose symbol is not the name itself, which only `repl-env-define!` produces.
;; It is the case `assign-global` admits as ordinary mutation, and the one test a
;; redefinition at the prompt uses to decide whether it may store into the existing
;; slot (change: repl-redefinition-in-place, design D2).  An imported binding is
;; never one, so no redefinition writes another unit's slot -- the invariant
;; cross-unit direct calls rest on.
(define (session-global-sym b name)
  (and (eq? (binding-kind b) 'local) (not (eq? (binding-sym b) name)) (binding-sym b)))

;; The slot a top-level `define` of NAME at the prompt stores into: the name's
;; existing session global when it has one (design D1), otherwise a fresh
;; generation.
(define (repl-define-slot! env name)
  (let ([b (scope-resolve env name)])
    (or (and b (session-global-sym b name)) (repl-env-define! env name))))

;; Post-rename resolution: a bare symbol that is not bound by an enclosing
;; lambda/let/letrec is a top-level reference.  Map each through the typed scope
;; to a (global-ref sym) via the REPL env, or raise an unbound-variable error --
;; a form may reference globals from earlier forms but never a later (undefined)
;; one, which is exactly normal REPL scoping.  Resolution tracks the bound locals
;; as it descends so renamed params (e.g. n.0) are left alone.
(define (resolve-globals e env)
  (define (R e bound)
    (define (Rb e) (R e bound))
    (match e
      [(const ,d) e]
      [(global-ref ,s) e]
      [(global-set! ,s ,rhs) `(global-set! ,s ,(Rb rhs))]
      [,x (guard (symbol? x))
          (if (memq x bound)
              x ; a lexical local
              (let ([b (scope-resolve env x)])
                (cond
                  ;; A derived form that reached the resolver was never expanded, which
                  ;; means its transformer was not in this unit's macro-env -- not that
                  ;; nothing defines the name (change: library-body-macro-scope, issue
                  ;; #55).  Saying "unbound variable when" sent library authors looking
                  ;; for an import they had already written, because (scheme base)'s
                  ;; PROCEDURES did resolve and only its compile-time half was missing.
                  [(and (not b) (memq x *derived-form-macros*))
                    (error 'repl "macro not in scope -- add (import (scheme base))" x)]
                  [(not b) (error 'repl "unbound variable" x)]
                  ;; local and imported both target a global slot; imported's slot
                  ;; is defined by another unit and resolves via external global.
                  [(eq? (binding-kind b) 'local) `(global-ref ,(binding-sym b))]
                  [(eq? (binding-kind b) 'imported) `(global-ref ,(binding-sym b))]
                  ;; primitive: a raw %-op or an unshadowed integrable -- leave the
                  ;; symbol for inline-primitives to rewrite post-rename.
                  [else x])))]
      [(if ,a ,b ,c) `(if ,(Rb a) ,(Rb b) ,(Rb c))]
      [(seq ,a ,b) `(seq ,(Rb a) ,(Rb b))]
      [(set! ,x ,rhs) ; a renamed local, else a global
        (if (memq x bound) `(set! ,x ,(Rb rhs)) (assign-global x (Rb rhs) env))]
      [(primcall ,op . ,args) `(primcall ,op ,@(map Rb args))]
      [(apply ,f . ,args) `(apply ,(Rb f) ,@(map Rb args))]
      [(call ,f . ,args) `(call ,(Rb f) ,@(map Rb args))]
      [(lambda ,params ,body)
        `(lambda ,params ,(R body (append (param-names params) bound)))]
      [(let ,binds ,body) ; rhs in the outer scope
        (let ([bound2 (append (map car binds) bound)])
          `(let ,(map (lambda (b) (list (car b) (Rb (cadr b)))) binds)
                ,(R body bound2)))]
      [(letrec ,binds ,body) ; rhs in the new (recursive) scope
        (let ([bound2 (append (map car binds) bound)])
          `(letrec ,(map (lambda (b) (list (car b) (R (cadr b) bound2))) binds)
                   ,(R body bound2)))]))
  (R e '()))

;; Lower one entered top-level form (an s-expr) against the REPL env, returning
;; core IL for that form.  A `(define name init)` becomes a (global-set! sym ..),
;; whose value is the UNSPECIFIED value (change: unspecified-value) -- so a define
;; echoes nothing at the REPL; any other form is just its own expression.
;;
;; Generation timing mirrors batch `build-program`'s letrec-vs-let split: a
;; lambda definition registers its symbol BEFORE its init is resolved, so a
;; self-reference recurses into the new binding; a value definition registers
;; AFTER, so its init sees the previous binding (e.g. (define x (+ x 1))).
;; register? #t (interactive): a define takes its slot from `repl-define-slot!` --
;; the name's existing session global, or a fresh generation -- and a value init
;; is resolved BEFORE the slot is registered (so it reads the previous binding;
;; for an existing session global the slot is the same one, read before the store).
;; register? #f (group load, e.g. the prelude): the name was already
;; pre-registered by `repl-register-define!`, so its current symbol is reused and
;; all sibling names in the group are visible to every body -- letrec* semantics.
(define (repl-lower-form* env form register?)
  (define (prep sexp)
    (inline-primitives (resolve-globals (rename-program (parse-program sexp)) env)))
  (cond
    [(define-form? form)
      (let* ([nd (normalize-define form)] [name (car nd)] [init (cadr nd)])
        (cond
          [(not register?) `(global-set! ,(repl-env-lookup env name) ,(prep init))]
          [(lambda-init? init) (let ([sym (repl-define-slot! env name)])
                                 `(global-set! ,sym ,(prep init)))]
          [else (let ([init-il (prep init)])
                  `(global-set! ,(repl-define-slot! env name) ,init-il))]))]
    [(record-type-form? form)
      ;; a define-record-type introduces several mutually-visible persistent
      ;; globals (descriptor, constructor, predicate, accessors/mutators): register
      ;; every name first (letrec* group), then emit a core-IL `seq` chain of
      ;; group-load stores so the constructor lambda's descriptor reference resolves.
      ;; (A raw `begin` would bypass parse-body's begin->seq desugaring, so build the
      ;; seq chain directly over the already-prepped global-set! nodes.)
      (let ([binds (record-type-bindings form)])
        (for-each (lambda (b) (repl-define-slot! env (car b))) binds)
        (let loop ([bs binds])
          (let ([node `(global-set! ,(repl-env-lookup env (car (car bs)))
                                    ,(prep (cadr (car bs))))])
            (if (null? (cdr bs)) node `(seq ,node ,(loop (cdr bs)))))))]
    [else (prep form)]))

(define (repl-lower-form env form) (repl-lower-form* env form #t))

;; Pre-register a define's name without lowering it (group-load phase 1), so a
;; group of mutually recursive top-level defines can all see one another.  A name
;; that is already a session global keeps its slot, as at the prompt.
(define (repl-register-define! env form)
  (repl-define-slot! env (car (normalize-define form))))

;; ---- alpha-rename: make every bound variable globally unique ----
(define (rename-program e) (rename e '()))

(define (rename e env) ; env: alist old -> new
  (define (look x) (let ([p (assq x env)]) (if p (cdr p) x)))
  (define (R e) (rename e env))
  (match e
    [(const ,d) e]
    [,x (guard (symbol? x)) (look x)]
    [(if ,a ,b ,c) `(if ,(R a) ,(R b) ,(R c))]
    [(seq ,a ,b) `(seq ,(R a) ,(R b))]
    [(set! ,x ,rhs) `(set! ,(look x) ,(R rhs))]
    [(primcall ,op . ,args) `(primcall ,op ,@(map-lr R args))]
    [(apply ,f . ,args) `(apply ,(R f) ,@(map-lr R args))]
    [(call ,f . ,args) `(call ,(R f) ,@(map-lr R args))]
    [(lambda ,params ,body) ; params may be variadic
      (let* ([names (param-names params)]
             [new (map-lr fresh-name names)]
             [amap (map cons names new)]
             [env2 (append amap env)]
             [nfixed (map (lambda (x) (cdr (assq x amap))) (param-fixed params))]
             [nrest (let ([r (param-rest params)]) (and r (cdr (assq r amap))))])
        `(lambda ,(rebuild-params nfixed nrest) ,(rename body env2)))]
    [(let ,binds ,body)
      (let* ([xs (map car binds)]
             [es (map-lr (lambda (b) (R (cadr b))) binds)] ; rhs in outer env
             [new (map-lr fresh-name xs)]
             [env2 (append (map cons xs new) env)])
        `(let ,(map list new es) ,(rename body env2)))]
    [(letrec ,binds ,body)
      (let* ([xs (map car binds)]
             [new (map-lr fresh-name xs)]
             [env2 (append (map cons xs new) env)]
             [es (map-lr (lambda (b) (rename (cadr b) env2)) binds)]) ; rhs in new env
        `(letrec ,(map list new es) ,(rename body env2)))]))
