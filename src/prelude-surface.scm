;;; prelude-surface.scm -- the DECLARED public surface of (scheme base)
;;; (change: scheme-base-declared-surface, GitHub issue #29).
;;;
;;; src/prelude.scm is the source of truth for what (scheme base) CONTAINS.  This
;;; file is the source of truth for what it EXPORTS. One portable generator reads
;;; this declaration and writes the partition members. Compiler hosts consume those
;;; generated forms from committed files or their embedded baked-library collection.
;;;
;;; The export list is the prelude's top-level defines in SOURCE ORDER minus
;;; *scheme-base-private*.  Order therefore comes from the prelude, not from here:
;;; the arrangement of the lists below is free and can be regrouped or re-commented
;;; without moving a byte of emitted IR.  Do not "tidy" them into sorted order and
;;; assume the freedom holds for a list of EXPORTS -- it holds because this is a set
;;; to SUBTRACT.
;;;
;;; A private name stays in the library BODY (the exported procedures call it) and
;;; only leaves the `export` list, so it is not in scope in every user program and is
;;; not an API commitment.  Emitting the library is export-agnostic, so curating this
;;; list leaves scheme.base.ll byte-identical; only importing PROGRAM modules change,
;;; each losing one `external global` declaration per dropped export.
;;;
;;; This file rides the flat compiler core (CORE_FLAT in tools/regen.sh, the include
;;; block in src/compile.ss), so its cost is interned symbols in the three COMPILER
;;; binaries -- never in scheme.base.ll, and never in a user binary.  That is why the
;;; declaration lives here rather than as a quoted list inside the prelude itself.
;;;
;;; The exported surface has three tiers, documented in docs/MODULES.md:
;;;
;;;   R7RS       names R7RS-small defines.  (Some of them R7RS places in a library
;;;              other than (scheme base) -- the depth-3+ cxr forms are (scheme cxr),
;;;              `read` is (scheme read), the file procedures are (scheme file).
;;;              Recorded conformance debt; not re-litigated by this change.)
;;;   extension  Emit additions with no R7RS home: fold-left, andmap, memp, list-head,
;;;              void, list->bytevector, port-closed?,
;;;              read-from-string, read-all-from-string, with-parameters and the
;;;              hash-table-* family and the make-eq-hash-table constructor.
;;;              Published deliberately, with Emit's established hyphenated spelling.
;;;   unstable   *scheme-base-unstable* below: exported ONLY because something
;;;              outside the library must resolve the name.  No stability guarantee,
;;;              not documented as API, may change or disappear.
;;;
;;; Adding a prelude definition forces a visibility decision: one that is neither
;;; listed private here nor present in the committed export list fails
;;; test/scheme-base-surface-check.sh (Chez-free, in run-all-tests.sh).
;;;
;;; --- the PARTITION (change: scheme-base-partition, issue #33) ------------------
;;;
;;; This file no longer declares only what is HIDDEN; it declares WHERE EACH NAME
;;; GOES.  The prelude is one source compiled into a SET of libraries, and the map
;;; below says which of them exports each definition.
;;;
;;; The partition is TOTAL, written as a default plus exceptions so that adding an
;;; ordinary prelude procedure still requires no edit here:
;;;
;;;   in *prelude-assignments*      -> the homes listed there
;;;   else in *scheme-base-private* -> defined by (scheme base), exported by nothing
;;;   else                          -> defined AND exported by (scheme base)
;;;
;;; So *scheme-base-private* is not a second mechanism: it is shorthand for the single
;;; home `((scheme base) private)`, which is why one lookup answers both questions.
;;;
;;; A name MAY be assigned to two libraries, which emits an independent definition
;;; into each.  That is not duplication for its own sake: it is how a definition can
;;; serve an internal consumer and a standard library at once, given that a library
;;; can only export a name it DEFINES (compile-library*, src/core.ss) -- there is no
;;; re-export.
;;;
;;; HOME and VISIBILITY are separate axes, decided per library: `(LIBRARY private)`
;;; puts the definition in that library's body while leaving it out of that library's
;;; export list.  *scheme-base-private* is the "hidden everywhere" default; the marker
;;; is the per-library exception to it, and exists because a member sometimes needs a
;;; name that another member is the one to publish.  See home-library / home-exports?
;;; below for the full rule.
;;;
;;; ORDERING: the arrangement of the lists below is still free, because order comes
;;; from the prelude's own definition order, not from here.  But the OLD reason for
;;; that freedom ("it holds because this is a set to SUBTRACT") no longer applies --
;;; *prelude-assignments* is a set to LOOK UP, and a name listed twice in it would be
;;; a rotted declaration, caught by the generator's checks rather than silently
;;; winning.  Do not rely on the subtraction argument when editing.

;;; --- the `unstable` export tier is GONE (change: scheme-base-partition, closes #32) --
;;;
;;; It held exactly two names, `rd-skip-ws` and `rd-token-end`, exported from
;;; (scheme base) "ONLY because something outside the library must resolve the name".
;;; That something was never a macro template -- it was src/repl-core.ss, whose
;;; input-completeness probe reused the reader's own lexeme helpers so the two could not
;;; drift, and which is COMPILER source compiled as a program.  (The prompt now reads
;;; with the reader itself, mode 31; change: reader-input-on-demand.)  So the two were
;;; the same category as the compiler's `caddr` calls: names on a public export list
;;; only because the compiler had no other way to reach them.
;;;
;;; It has one now.  The compiler imports (emit internal) directly, so both names moved
;;; into the substrate with the rest of the reader and left (scheme base)'s export list
;;; -- which empties the tier rather than shrinking it.  The rule the tier existed to
;;; encode survives as a plain fact about the partition: a name reaches a public export
;;; list because R7RS puts it there or because Emit publishes it deliberately, never
;;; because an internal consumer needs it.
;;;
;;; The other two names that once lived here were the helpers `guard` and `parameterize`
;;; expand to.  They were renamed to honest public spellings: `%with-handler` became
;;; `with-exception-handler` (R7RS 6.11), and `%with-parameters` became `with-parameters`
;;; (an extension).  Contextual transformer interfaces now retain definition-site
;;; bindings for prelude macros too: a template dependency no longer forces a public
;;; spelling, and hiding or renaming an export cannot capture that dependency.

;;; NOT exported.  In the library body -- the exported procedures call them -- but out
;;; of the export list, so they are not in scope in every user program and are not an
;;; API commitment.  Adding a prelude define without listing it here (or publishing it
;;; deliberately) fails test/scheme-base-surface-check.sh.
(define *scheme-base-private*
  '(;; list/utility helpers
    %append2 %map1 %any-null? %mapn %for-each1 %for-eachn
    ;; numeric folds and kernels (R7RS 6.2)
    %minmax-fold %minmax %gcd2 %gcd-fold %lcm-fold %expt-exact %isqrt-loop %isqrt
    ;; string helper -- dead in-tree; the comments at src/parse.ss:151 and
    ;; src/passes/expand.ss:338 that claim otherwise are stale
    %str-concat
    ;; character comparison kernel (unsigiled by history, not by intent)
    chr-cmp
    ;; range plumbing and kernels for the R7RS surface completed by change
    ;; r7rs-conformance-suite.  Unsigiled deliberately: a %-name is a RESERVED raw
    ;; primitive (src/parse.ss *prims*), so a helper must not carry that prefix.
    rng-start rng-end rng-check mut-check eqv-chain? str-cmp str-chain? str-chain-list?
    vec-total vec-min-len vec-nth str-map-call str-map-piece str-map-rest
    str-concat-reverse str-total-length str-min-len str-nth bv-total member-by assoc-by
    rat-max-denom rat-exact rat-inexact rat-ceil rat-floor rat-num-in rat-ceil-flo
    ;; number->string / string->number internals (ns-digits* likewise unsigiled).
    ;; The last three are now the READER's too and are re-homed in the substrate with
    ;; it (change: reader-lexical-conformance) -- they stay here because this list says
    ;; "(scheme base) does not export these", which is still exactly right.
    ns-digits ns-digits-radix %ns-digit-char %radix-ok? %digit-in-radix %radix-digits
    %string->int
    ;; dynamic-extent state and unwinding
    *winds* *handlers* %unwind-to
    ;; the error-object KIND (change: catchable-errors-with-kinds).  %raise-kinded is the
    ;; shared message fold; %read-error / %file-error are the two kinded raisers over it.
    ;; There is deliberately no public accessor for the kind -- `read-error?` and
    ;; `file-error?` are the whole of the surface, which is what keeps the encoding
    ;; replaceable (design D1).  The trap raiser needs no name: it is armed by
    ;; *handlers*'s own initializer, for the reasons recorded there.
    %raise-kinded %read-error %file-error
    ;; hash-table representation
    %ht-initial-buckets %ht-load-factor %ht-count %ht-buckets %ht-identity?
    %ht-set-count! %ht-set-buckets! %ht-hash %ht-key=? %ht-index %ht-assoc %ht-remove
    %ht-grow! %ht-fold-buckets
    ;; the in-language reader (issue #25 will change these; they are not API).
    ;; ALL of them now, including rd-skip-ws / rd-token-end, which used to be the two
    ;; `unstable` exceptions and are ordinary internals again -- their outside
    ;; consumer, the REPL's form reader (mode 31), imports (emit internal) instead.
    ;; Note what this list means once the reader is re-homed by *prelude-assignments*
    ;; below: it says "(scheme base) does not export these", which is still exactly
    ;; right, and is what keeps them out of test/scheme-base-surface-check.sh's expected
    ;; surface.  Where they are DEFINED is the assignment's business, not this list's.
    rd-ws? rd-digit? rd-delim? rd-state rd-state-from-cell rd-state-child rd-fold?
    rd-set-fold! rd-match-at? rd-directive-end rd-skip-line rd-skip-ws rd-token-end
    rd-all-digits? rd-numeric? rd-digits rd-digits-neg rd-parse-int rd-dotchar?
    rd-exp-char? rd-sign-char? rd-scan-digits rd-flonum? rd-nonfinite rd-atom
    rd-hex-digit rd-hex rd-str-esc rd-string rd-label-find rd-label-add! rd-placeholder
    rd-placeholder? rd-placeholder-entry rd-seen? rd-label-scan rd-resolve rd-finish
    rd-label rd-hash rd-char-name rd-char rd-quote rd-quasi rd-unquote rd-dot?
    rd-append-reverse rd-list rd-list-close rd-datum
    ;; ... and the lexical conformance additions (change: reader-lexical-conformance):
    ;; the sentinel convention, nested block comments, datum comments, the prefixed
    ;; number grammar, and bar-quoted identifiers.  `rd-report` is the one that RAISES,
    ;; so it is homed differently -- see *reader-report-shared-with-read* below.
    rd-fail-code rd-fail? rd-fail-pos rd-fail rd-block-open? rd-skip-block
    rd-radix-letter rd-exactness-letter rd-scan-prefixes rd-radix-scan rd-rational-body?
    rd-exactness-apply rd-body-number rd-number rd-number-start? rd-number-reason?
    rd-token-at rd-bar rd-datum-comment? rd-report
    ;; ... and the read-time case folding (change: reader-token-path).  rd-all is the
    ;; worker both whole-source entry points wrap; the CI one is homed in the substrate
    ;; (see *substrate-rehomed*), the plain one stays a published (scheme base) name.
    rd-fold-char rd-fold-token rd-all
    ;; ... and the R7RS lexical additions (change: r7rs-lexical-conformance): the two
    ;; halves of the `\`-newline line continuation, the hex-digit predicate #\xHH needs
    ;; (rd-hex-digit answers 0 for a non-digit, which a delimiter-terminated literal
    ;; cannot tell from the digit zero), the #\xHH decoder itself, and the allocation-free
    ;; case-insensitive compare the non-finite tokens are matched with.
    rd-intraline rd-line-continuation rd-hex-digit? rd-char-hex rd-ci=?
    ;; ... and the source of more input, which every end-of-input test asks before taking
    ;; its end branch (change: reader-input-on-demand, design D1, D2)
    rd-more rd-set-more! rd-refill rd-view-past rd-latest
    ;; port representation
    %port-rtd-cell %port-rtd %make-port %check-input-port %input-port-arg1
    %check-output-port %port-buf %port-more %port-at-eof? %stdout-port %stderr-port
    %stdin-port
    ;; the standard input port's on-demand text (change: reader-input-on-demand)
    %stdin-source %port-has? %port-compact!
    ;; a file's on-demand text and bytes (change: repl-memory-and-streaming-file-ports)
    %file-source %byte-compact! %byte-has?
    ;; binary ports (change: r7rs-small-alignment, design D7)
    %make-binary-port %check-binary-port %binary-input-arg %binary-output-arg
    %byte-range %byte-at-eof? %byte-reserve! %binary-file-handle
    ;; The two private TRANSFORMERS `guard` and `do` are written on top of (change:
    ;; library-body-macro-scope).  Macros can be exported now, so a transformer's
    ;; visibility is an ordinary question and this is where the answer goes -- the same
    ;; list, for the same reason, as any other name (scheme base) does not publish.
    ;; Neither needs exporting to be usable: a template that mentions one carries it
    ;; along in the compile-time interface under a unit-qualified keyword (change:
    ;; library-macro-export, design D3).
    %guard-clauses %do-step %let-values-tmp %let-values-apply))

;;; Builtin bindings visible through `(scheme base)`. These are separate from the
;;; prelude's runtime definitions: primitive bindings lower to integrated operations,
;;; while core and auxiliary syntax names are resolved by binding identity. Keep this
;;; declaration explicit so `(only ...)` and the source/baked library interfaces agree.
(define *base-primitive-names*
  '(cons + - * / = < > <= >= eq? eqv? quotient remainder modulo car cdr null? pair?
    set-car! set-cdr! equal? not number? real? inexact? write-char char->integer
    integer->char string-length string-ref string->symbol symbol->string list->string
    string-set! vector-ref vector-set! vector-length vector? bytevector-u8-ref
    bytevector-u8-set! bytevector-length bytevector? symbol? string? char? procedure?
    boolean? integer? exact? substring string=? make-string string-copy make-vector
    make-bytevector display write newline write-string eof-object eof-object?
    string-append apply))

;;; `(scheme write)` also exposes these same primitive bindings. Its other exports are
;;; runtime procedures defined by lib/scheme/write.sld.
(define *write-primitive-names* '(display write))

;;; The integrated primitives that are Emit extensions rather than R7RS names.  They
;;; are exported by (emit base), not (scheme base) (change: r7rs-small-alignment,
;;; design D11); the baked bodies of both members still see them as builtins.
(define *emit-base-primitive-names*
  '(flonum? exact->inexact inexact->exact read-all-stdin))

(define *base-core-names*
  '(quote if lambda let letrec letrec* begin set! define define-syntax syntax-rules
    quasiquote unquote unquote-splicing let-syntax letrec-syntax define-record-type
    define-values syntax-error include include-ci cond-expand))

(define *base-auxiliary-names* '(else => ... _))

(define (library-builtin-surface library)
  (cond
    [(equal? library '(scheme base))
      (append
        (map (lambda (name) (list name 'primitive (list 'builtin 'primitive name) name))
             *base-primitive-names*)
        (map (lambda (name) (list name 'core (list 'builtin 'core name) name))
             *base-core-names*)
        (map (lambda (name) (list name 'auxiliary (list 'builtin 'auxiliary name) name))
             *base-auxiliary-names*))]
    [(equal? library '(scheme write))
      (map (lambda (name) (list name 'primitive (list 'builtin 'primitive name) name))
           *write-primitive-names*)]
    [(equal? library '(emit base))
      (map (lambda (name) (list name 'primitive (list 'builtin 'primitive name) name))
           *emit-base-primitive-names*)]
    [else '()]))

;;; The libraries this prelude is partitioned into, in DEPENDENCY ORDER -- a member is
;;; emitted, linked and initialized after everything it imports.  Each entry:
;;;
;;;   (LIBRARY-NAME BAKED? (IMPORTED-LIBRARY ...) OUTPUT-PATH)
;;;
;;; BAKED? #t means the member is compiled into the compiler binaries from the baked-in
;;; prelude source and needs NO manifest, which is what lets a program that imports only
;;; (scheme base) -- or nothing -- run in a directory with no emit-libs.scm.  Anything
;;; (scheme base) imports inherits that requirement and must also be baked.
;;; OUTPUT-PATH is where tools/gen-scheme-base.ss writes the member's .sld.
;;;
;;; (emit internal) is the SUBSTRATE (design D1/D2): the shared private machinery that
;;; (scheme base) and the relocated standard libraries both stand on.  It is named
;;; outside the (scheme ...) namespace R7RS reserves for the standard, is NOT
;;; auto-imported -- which is what keeps it out of scope in an ordinary program, and so
;;; what preserves issue #29's privacy guarantee -- and carries no stability guarantee.
;;; It is baked because (scheme base) imports it and (scheme base) must resolve with no
;;; manifest; it is ALSO written to disk and listed in emit-libs.scm because the REPL
;;; resolves (scheme base) from the manifest (src/emit.cpp, mode 5 -> mode 4), so
;;; base.sld's import of it has to resolve there too.
;;;
;;; (emit list) is NOT baked: it is an ordinary hybrid-resolved library that re-exports
;;; `filter`, `fold-right`, and `iota` from the substrate, keeping Emit's list helpers
;;; out of the standard (scheme base) surface.
;;;
;;; The standard-library partition members below are NOT baked: they are ordinary
;;; hybrid-resolved libraries, like
;;; (scheme inexact), reached only through an explicit import (change:
;;; scheme-base-partition, issue #33).  They hold the sixteen names R7RS-small places
;;; outside (scheme base), and they IMPORT the baked members -- (scheme base) for the
;;; ordinary procedures they stand on (`error`, `dynamic-wind`, `current-output-port`,
;;; the depth-2 accessors) and (emit internal) for the private machinery.
;;;
;;; Importing (scheme base) is not avoidable and not incidental: `error` reaches `raise`
;;; reaches *handlers*, which cannot be duplicated into a library without splitting the
;;; handler chain (design D10).  So these three get it the honest way, by importing the
;;; library that owns it.
(define *prelude-libraries*
  '(((emit internal) #t () "lib/emit/internal.sld")
    ((emit list) #f ((emit internal)) "lib/emit/list.sld")
    ((scheme base) #t ((emit internal)) "lib/scheme/base.sld")
    ((emit base) #t ((emit internal) (scheme base)) "lib/emit/base.sld")
    ((scheme cxr) #f ((scheme base)) "lib/scheme/cxr.sld")
    ((scheme read) #f ((scheme base) (emit internal)) "lib/scheme/read.sld")
    ((scheme file) #f ((scheme base) (emit internal)) "lib/scheme/file.sld")
    ((scheme load) #f ((scheme base) (scheme read) (scheme file) (emit internal))
     "lib/scheme/load.sld")))

;;; Assignment EXCEPTIONS to the default of (scheme base); see the partition notes in
;;; the header.  Each entry is (NAME HOME ...), one HOME per library whose BODY defines
;;; the name; two homes means the definition is emitted independently into both.
;;;
;;; A HOME is one of:
;;;
;;;   LIBRARY            the library defines it AND exports it
;;;   (LIBRARY private)  the library's body defines it, its export list omits it
;;;
;;; The two are told apart by shape: a library name is a list of SYMBOLS, so its car is
;;; a symbol, while a (LIBRARY private) home's car is the library name -- a pair.
;;;
;;; The per-home `private` marker exists because a member may need a name that ANOTHER
;;; member exports.  (emit internal) defines `length` and `reverse` for its own body,
;;; but (scheme base) exports them, and (scheme read) / (scheme file) / the compiler's
;;; own source import BOTH libraries -- one name offered by two imports resolves to
;;; whichever import-tables->env-alist happens to list first (src/core.ss), silently,
;;; rather than being reported.  So the borrower defines without exporting.
;;;
;;; An assignment OVERRIDES *scheme-base-private*, so a name may appear in both: the
;;; reader helpers stay on that list, which is what keeps them out of (scheme base)'s
;;; export list and out of test/scheme-base-surface-check.sh's expected surface, while
;;; their assignment re-homes them in the substrate, which does export them.  The
;;; substrate is kept non-API by NOT being auto-imported (design D1), not by hiding
;;; names from itself -- a name it holds but does not export would be unreachable.

;;; Give every NAME the same HOMES.  The three groups below differ only in their homes,
;;; and the reason for each group is the interesting part, so they are written as three
;;; declarations rather than as fifty-four hand-repeated entries.
(define (prelude-assign* names homes) (map (lambda (n) (cons n homes)) names))

;;; The SUBSTRATE's own contents, in three groups.
;;;
;;; 1. Re-homed in (emit internal) and exported by it; (scheme base) imports what it used
;;;    to define.  This is the reader and the port REPRESENTATION -- the machinery
;;;    (scheme read) and (scheme file) will need once they exist, which is the whole
;;;    reason the substrate exists.
;;;
;;;    %port-rtd-cell and %port-rtd must stay TOGETHER and in exactly ONE library.  A
;;;    record type descriptor is compared by object identity (rt_make_record_type,
;;;    src/runtime/runtime.c), so a second cell would mint a second, DISJOINT port type
;;;    and a port from (scheme file) would fail (scheme base)'s `port?`.  And the cell is
;;;    written only by %port-rtd, which therefore has to sit beside it: a unit's globals
;;;    are written only by its own __init, so assigning an imported binding is refused
;;;    (assign-global, src/parse.ss).
;;;
;;;    NOT here, deliberately (design D10): %check-input-port / %check-output-port.  They
;;;    are the only names in this group that RAISE, and `error` reaches `raise` reaches
;;;    *handlers* -- which can neither come down here (base's `with-exception-handler`
;;;    assigns it, and see above) nor be duplicated (that would split the handler chain,
;;;    so a `guard` around a port error would stop catching it).  They are stateless, so
;;;    the library that needs one defines its own: (scheme base) today, (scheme read) too
;;;    once `read` moves.  %port-at-eof? and the three std-port cells stay for the simpler
;;;    reason that nothing down here needs them.
(define *substrate-rehomed*
  '(;; the in-language reader, entry point last
    rd-ws? rd-digit? rd-delim? rd-state rd-state-from-cell rd-state-child rd-fold?
    rd-set-fold! rd-match-at? rd-directive-end rd-skip-line rd-skip-ws rd-token-end
    rd-all-digits? rd-numeric? rd-digits rd-digits-neg rd-parse-int rd-dotchar?
    rd-exp-char? rd-sign-char? rd-scan-digits rd-flonum? rd-nonfinite rd-atom
    rd-hex-digit rd-hex rd-str-esc rd-string rd-label-find rd-label-add! rd-placeholder
    rd-placeholder? rd-placeholder-entry rd-seen? rd-label-scan rd-resolve rd-finish
    rd-label rd-hash rd-char-name rd-char rd-quote rd-quasi rd-unquote rd-dot?
    rd-append-reverse rd-list rd-list-close rd-datum
    ;; the lexical conformance additions (change: reader-lexical-conformance).  NOT
    ;; rd-report: it is the reader's only name that raises, so it cannot come down here
    ;; (design D10) -- it is homed like %check-input-port, below.
    rd-fail-code rd-fail? rd-fail-pos rd-fail rd-block-open? rd-skip-block
    rd-radix-letter rd-exactness-letter rd-scan-prefixes rd-radix-scan rd-rational-body?
    rd-exactness-apply rd-body-number rd-number rd-number-start? rd-number-reason?
    rd-token-at rd-bar rd-datum-comment?
    ;; the R7RS lexical additions (change: r7rs-lexical-conformance).  All five answer a
    ;; value or #f and none of them raises, so the substrate is where they belong: the
    ;; unknown-character-name REPORT is rd-char's rd-fail sentinel, decoded up in
    ;; rd-report, which keeps design D10 intact.
    rd-intraline rd-line-continuation rd-hex-digit? rd-char-hex rd-ci=?
    ;; the numeric kernels the reader now shares with string->number, which is what
    ;; keeps ONE numeric grammar across the two entry points (design D3)
    %digit-in-radix %radix-digits %string->int
    ;; --- read-time case folding (change: reader-token-path, issue #61) ----------
    ;; The fold itself is down here because rd-atom is: it applies on rd-atom's SYMBOL
    ;; arm, so a fold can never reach the text a number is parsed from.  Neither helper
    ;; raises, which is what lets them live in the substrate at all.
    ;;
    ;; The whole-source ENTRY POINTS are not here, and cannot be -- see the note on
    ;; *reader-report-shared-with-read* below.  They report, and reporting is what D10
    ;; keeps out of the substrate.
    rd-fold-char rd-fold-token
    ;; --- the source of more input (change: reader-input-on-demand, design D2) ----
    ;; rd-more is the global every end test consults; a library cannot assign another
    ;; library's global, so (scheme read) and (scheme load) set it through rd-set-more!.
    ;; None of them raises.
    rd-more rd-set-more! rd-refill rd-view-past rd-latest
    ;; the port representation, and the port's source of more input for rd-more.
    ;; %port-compact! is here so the REPL can drop the input it has read between forms.
    ;; %file-source is here so (scheme file) can give a port its source (change:
    ;; repl-memory-and-streaming-file-ports, design D10).
    %port-rtd-cell %port-rtd %make-port %make-binary-port %port-buf %port-more
    %port-compact! %file-source))

;;; 2. Defined in BOTH the substrate and (scheme cxr), exported by both, and NOT by
;;;    (scheme base) -- the depth-3 compositional accessors plus `cadddr`.  R7RS-small puts
;;;    them in (scheme cxr); the substrate carries a second copy for the COMPILER, whose
;;;    passes call caddr/cadddr/cdddr at 48 sites across nine CORE_FLAT files and which
;;;    would otherwise need 48 edits under the self-hosting fixed point (design D6).  Nine
;;;    one-line wrappers over car/cdr, in a library most programs never link.
(define *substrate-cxr* '(caaar caadr cadar caddr cdaar cdadr cddar cdddr cadddr))

;;; The other fifteen of R7RS's twenty-four: the depth-4 forms.  (scheme cxr) ONLY -- the
;;; compiler uses none of them, so they do not go to the substrate (design D9).
(define *cxr-depth4*
  '(caaaar caaadr caadar caaddr cadaar cadadr caddar cdaaar cdaadr cdadar cdaddr cddaar
    cddadr cdddar cddddr))

;;; 3. Defined in the substrate but NOT exported by it, and exported by (scheme base) as
;;;    always -- the base-exported names the substrate's own body reaches.  The substrate
;;;    is the LOWER layer, so it cannot import (scheme base) back; anything its body calls
;;;    has to be defined in it.  This is that debt, in full: %make-port needs `list`,
;;;    rd-string/rd-list need `reverse`, rd-hash needs `list->vector`/`list->bytevector`,
;;;    those need `length`, and group 2's wrappers are built on the depth-2 four.
;;;    Nine definitions, every one a short loop or a one-liner -- categorically unlike
;;;    duplicating the reader, which is what design D1 refused.
;;;    They are `private` HERE and only here: (scheme base) is the library that publishes
;;;    these names, and anything importing both members must not be offered two.
(define *substrate-borrowed*
  '(caar cadr cdar cddr length list reverse list->vector values call-with-values))

;;; Emit-specific list helpers: the compiler needs these in the baked substrate, while
;;; users opt in through (emit list), which re-exports the substrate's single definitions.
(define *emit-list-procs* '(filter fold-right iota))

;;; --- the RELOCATED sixteen (change: scheme-base-partition, issue #33) --------------
;;;
;;; `read` and the six file procedures leave (scheme base) for the libraries R7RS-small
;;; assigns them to.  Unlike the cxr nine they are NOT dual-assigned: nothing inside the
;;; compiler calls them, so there is no consumer to keep them in scope for.
;;; ... eight now: `delete-file` and `file-exists?` join them (change:
;;; catchable-errors-with-kinds, design D8).  Unlike the six they are ADDITIONS -- new
;;; names (scheme base) never exported -- so they widen (scheme file) rather than
;;; relocating anything out of (scheme base).
;;; Source loading has its own opt-in R7RS library.  Its state and orchestration
;;; helpers are private to that library, including the active nested source path.
(define *scheme-load-private*
  '(%load-path %load-resolve %load-check %load-render %load-result %load-evaluate
    %load-reraise %load-form-start %load-count-lines %load-render-located
    %load-file-prefix
    ;; change: load-fidelity-and-port-reclamation -- definition runs (design D1)
    %load-definition? %load-run-add %load-flush-run %load-read-after-run
    ;; change: repl-memory-and-streaming-file-ports -- load reads whole (design D9)
    %open-input-file-whole))

(define *scheme-read-procs* '(read))
(define *scheme-file-procs*
  '(open-input-file open-output-file with-input-from-file with-output-to-file
    call-with-input-file call-with-output-file file-exists? delete-file
    open-binary-input-file open-binary-output-file))

;;; `read` calls %check-input-port, the wrong-type/closed-port guard, which is PRIVATE.
;;; It does not live in the substrate and must not (design D10): it is the only reader/port
;;; name that raises, and `error` reaches `raise` reaches *handlers*, which cannot go below
;;; (scheme base).  It is stateless, so the library that needs one defines its own -- here,
;;; a second private copy in (scheme read), resolving `error` and `input-port?` through its
;;; (scheme base) import.  (scheme file) needs no copy: it reaches %make-port in the
;;; substrate and everything else in (scheme base).  %input-port-arg1, the explicit-port
;;; resolver every textual input procedure shares, raises for the same reason and is
;;; copied for the same reason.
(define *port-guards-shared-with-read* '(%check-input-port %input-port-arg1))

;;; `rd-report` is the same story one layer up (change: reader-lexical-conformance).
;;; The reader's lexeme layer answers a sentinel because it cannot raise; rd-report is
;;; where that sentinel BECOMES an error, so it is the one reader name that calls
;;; `error` and therefore the one that cannot live in the substrate.  Both entry-point
;;; libraries need it -- (scheme base) for read-from-string/read-all-from-string,
;;; (scheme read) for `read` -- so both define a private copy, exactly as they already
;;; do for %check-input-port.  It is stateless, so two copies cannot disagree.
;;; rd-report is also what decides where the WHOLE-SOURCE entry points can live (change:
;;; reader-token-path).  `read-all-from-string-ci` was first homed in the substrate beside
;;; the rd-* layer, on the reasoning that nothing outside the compiler wants it -- and the
;;; regen refused it: its worker `rd-all` calls rd-report, and rd-report is not in (emit
;;; internal) and cannot be.  Anything that REPORTS lives where `error` does.  So `rd-all`
;;; is an ordinary (scheme base) private (see *scheme-base-private*) and
;;; `read-all-from-string-ci` is an ordinary (scheme base) export, beside the
;;; `read-all-from-string` it wraps.  Publishing it is the cost of the D10 line, and a
;;; small one: (scheme base) already publishes the non-folding twin as an extension.
(define *reader-report-shared-with-read* '(rd-report))

;;; `%read-port` is `read` over a port, with the file its error is located in (change:
;;; locate-read-errors, design D3).  (scheme read)'s `read` passes #f; (scheme load)'s
;;; `load` passes the file it is loading, which is why load now reports with its own copy
;;; of rd-report, and so of the two kinded raisers below it.  It raises, so it is copied
;;; rather than placed in the substrate, on exactly rd-report's terms.
(define *read-port-shared-with-load* '(%read-port))

;;; The KINDED raisers are the same story again (change: catchable-errors-with-kinds).
;;; They raise, so design D10 keeps them out of the substrate, and each has to be a
;;; private copy in every member that reports with it:
;;;
;;;   %raise-kinded  -- (scheme base) for `error`, (scheme read) and (scheme load) for
;;;                     their rd-report copies, (scheme file) for %file-error's copy.
;;;                     Every fold must produce the same message text, and being one
;;;                     definition emitted into each is what guarantees that (it is
;;;                     stateless, so the copies cannot disagree -- the argument
;;;                     %check-input-port already rests on).
;;;   %read-error    -- follows rd-report exactly: base, read, and load.
;;;   %file-error    -- (scheme file) only; the file entry points all live over there
;;;                     since the partition relocated them.  (scheme base)'s write-u8
;;;                     and write-bytevector raise a FILE error on a failed write to a
;;;                     binary file port by calling %raise-kinded with kind `file`
;;;                     themselves, which is all %file-error does (change:
;;;                     retention-output-and-jit-fixes).
(define *kinded-raise-fold* '(%raise-kinded))
(define *read-error-shared-with-read* '(%read-error))
(define *file-error-raiser* '(%file-error))

;;; --- the DERIVED-FORM MACROS (change: library-body-macro-scope, issue #55) ---------
;;;
;;; Until this change the prelude's transformers had no home at all: `define-name`
;;; returns #f for a `define-syntax`, so the partition could not name one, and
;;; `library-body-forms` copied EVERY transformer into EVERY member's body to compensate.
;;; That copy was the compiler's private workaround for the gap this change closes -- a
;;; user library, which cannot inject anything into anyone, had no equivalent and so could
;;; not use `cond` in its own body.
;;;
;;; The homing is SPLIT, and the split is forced rather than chosen.  A template's free
;;; identifiers are resolved in the library that defines it, and an identifier that
;;; library cannot resolve is left as written and then hygiene-renamed per expansion.  So
;;; a transformer may only be homed where every procedure its template calls is in scope:
;;;
;;;   - (emit internal) imports NOTHING, so only a template that calls no procedure at
;;;     all can live there.  Exactly six qualify -- their templates mention core keywords
;;;     and their own keyword and nothing else.
;;;   - the rest call prelude procedures (`case`->memv, `guard`->call/cc +
;;;     with-exception-handler, `%guard-clauses`->raise, `parameterize`->with-parameters)
;;;     and so must live in (scheme base), where those are defined.
;;;
;;; The two sets do not overlap with what the partition NEEDS, which is what makes the
;;; split work: measured across all five members, the only derived forms any member's body
;;; uses are `cond`, `and`, `or` and `let*` -- all four in the substrate group.  No member
;;; uses `case`, `guard`, `parameterize`, `do`, `when` or `unless`.
;;;
;;; (scheme base) re-exports the substrate's six, so an importer sees all twelve under one
;;; import and cannot tell where each is homed.
(define *substrate-macros* '(and or let* cond when unless))

;;; Homed in (scheme base) because their templates call its procedures.  Exported.
(define *base-macros* '(case guard parameterize do let-values let*-values))

;;; Every derived form (scheme base) publishes, wherever it is homed.  Used by the
;;; resolver to tell "you used a macro you did not import" from "you used a name nothing
;;; defines" -- the two are indistinguishable to a name-set resolver, and reporting the
;;; second for the first is what sent library authors hunting for an import they had
;;; already written (issue #55).
(define *derived-form-macros* (append *substrate-macros* *base-macros*))

;;; --- (emit base): the Emit extensions (change: r7rs-small-alignment, design D11) ----
;;;
;;; (scheme base) exports exactly its R7RS-small names; the twenty-eight extensions it used
;;; to publish are exported by (emit base) instead, which the implicit default view adds
;;; beside it.  Each is homed by one rule, so no stateful definition is duplicated:
;;;
;;;   - Reached from a (scheme base) definition: defined in the substrate, which base
;;;     imports, and re-exported by (emit base).  `void` (the copy and fill procedures
;;;     return it) and `list->bytevector` (`bytevector` is built on it).
;;;   - The wind stack: `*winds*`, `%unwind-to`, `dynamic-wind`, and `unwind-all!` move
;;;     down to the substrate together, so the stack has exactly one owner while (scheme
;;;     base) re-exports `dynamic-wind`, its call/cc reads the stack through the import,
;;;     and (emit base) re-exports `unwind-all!` for (scheme process-context)'s `exit`.
;;;     None of them raises, which is what lets them live down there (design D10).
;;;   - `with-parameters`, which `parameterize`'s template calls: stateless, so (scheme
;;;     base) keeps a private copy for the template and (emit base) defines the public one.
;;;   - Everything else: defined in (emit base) only, with private copies of the stateless
;;;     reporting helpers the reader entry points need, as (scheme read) already has.
(define *wind-substrate* '(*winds* %unwind-to))
(define *emit-base-from-substrate* '(void list->bytevector unwind-all!))
(define *emit-base-procs*
  '(fold-left andmap memp list-head port-closed? make-hash-table make-eq-hash-table
    hash-table? hash-table-ref/default hash-table-contains? hash-table-ref
    hash-table-set! hash-table-delete! hash-table-size hash-table->alist hash-table-keys
    hash-table-values read-from-string read-all-from-string read-all-from-string-ci
    ;; NEW (change: locate-read-errors): the whole-source read told which file it is.
    read-all-from-source read-all-from-source-ci))
(define *emit-base-private*
  '(%ht-initial-buckets %ht-load-factor %ht-count %ht-buckets %ht-identity?
    %ht-set-count! %ht-set-buckets! %ht-hash %ht-key=? %ht-index %ht-assoc %ht-remove
    %ht-grow! %ht-fold-buckets rd-all))

(define *prelude-assignments*
  (append
    (prelude-assign* *substrate-macros* '((emit internal) ((scheme base) reexport)))
    (prelude-assign* *base-macros* '((scheme base)))
    (prelude-assign* *substrate-rehomed* '((emit internal)))
    (prelude-assign* *emit-list-procs* '((emit internal) ((emit list) reexport)))
    (prelude-assign* *substrate-cxr* '((emit internal) (scheme cxr)))
    (prelude-assign* *cxr-depth4* '((scheme cxr)))
    (prelude-assign* *substrate-borrowed* '(((emit internal) private) (scheme base)))
    (prelude-assign* *wind-substrate* '((emit internal)))
    (prelude-assign* '(dynamic-wind) '((emit internal) ((scheme base) reexport)))
    (prelude-assign* *emit-base-from-substrate*
                     '((emit internal) ((emit base) reexport)))
    (prelude-assign* '(with-parameters) '(((scheme base) private) (emit base)))
    (prelude-assign* *emit-base-procs* '((emit base)))
    (prelude-assign* *emit-base-private* '(((emit base) private)))
    (prelude-assign* *scheme-read-procs* '((scheme read)))
    (prelude-assign* *scheme-file-procs* '((scheme file)))
    (prelude-assign* '(load) '((scheme load)))
    (prelude-assign* *scheme-load-private* '(((scheme load) private)))
    (prelude-assign* *port-guards-shared-with-read*
                     '(((scheme base) private) ((scheme read) private)))
    (prelude-assign* *reader-report-shared-with-read*
                     '(((scheme base) private) ((scheme read) private)
                       ((emit base) private) ((scheme load) private)))
    (prelude-assign* *read-port-shared-with-load*
                     '(((scheme read) private) ((scheme load) private)))
    (prelude-assign* *kinded-raise-fold*
                     '(((scheme base) private) ((scheme read) private)
                       ((scheme file) private) ((emit base) private)
                       ((scheme load) private)))
    (prelude-assign* *read-error-shared-with-read*
                     '(((scheme base) private) ((scheme read) private)
                       ((emit base) private) ((scheme load) private)))
    (prelude-assign* *file-error-raiser* '(((scheme file) private)))))

;;; Prelude definitions that (scheme base) does NOT export because ANOTHER member of the
;;; partition does -- as opposed to *scheme-base-private*, which is "exported by nothing".
;;; Written flat so it is greppable, and so the CHEZ-FREE surface guard
;;; (test/scheme-base-surface-check.sh) can subtract it with text tools instead of parsing
;;; home specs.
;;;
;;; DERIVED, not authoritative: *prelude-assignments* above decides.  tools/gen-scheme-base.ss
;;; recomputes this exact set from the assignments and fails on any disagreement, so it
;;; cannot rot into a second source of truth.
;;;
;;; Two groups, and the distinction matters for the release notes: the first sixteen are a
;;; BREAKING relocation -- (scheme base) exported them before this change and no longer
;;; does.  The fifteen depth-4 accessors are additions, new names that were never in
;;; (scheme base) to lose.
(define *scheme-base-elsewhere*
  '(;; RELOCATED -> (scheme cxr): the depth-3 forms and cadddr.  The depth-2 four
    ;; (caar cadr cdar cddr) STAY, which is where R7RS-small puts them.
    caaar caadr cadar caddr cdaar cdadr cddar cdddr cadddr
    ;; RELOCATED -> (scheme read)
    read
    ;; RELOCATED -> (scheme file)
    open-input-file open-output-file with-input-from-file with-output-to-file
    call-with-input-file call-with-output-file
    ;; NEW in (scheme file) (change: r7rs-small-alignment, design D7)
    open-binary-input-file open-binary-output-file
    ;; NEW in (scheme cxr) (design D9): the depth-4 forms, added so the library ships
    ;; complete.  Never exported by (scheme base), so not a break.
    caaaar caaadr caadar caaddr cadaar cadadr caddar cdaaar cdaadr cdadar cdaddr cddaar
    cddadr cdddar cddddr
    ;; NEW in (scheme file) (change: catchable-errors-with-kinds, design D8).  Also
    ;; additions, for the same reason: (scheme base) never had them to lose.
    file-exists? delete-file
    ;; Source-loading procedure and its library-private implementation.
    load %load-path %load-resolve %load-check %load-render %load-result %load-evaluate
    %load-reraise %load-form-start %load-count-lines %load-render-located
    %load-file-prefix %load-definition? %load-run-add %load-flush-run
    %load-read-after-run %open-input-file-whole
    ;; `read` over a port with a file to locate its errors in, private to (scheme read)
    ;; and (scheme load) (change: locate-read-errors).
    %read-port
    ;; Emit-specific list helpers live in (emit internal) for compiler use and are
    ;; re-exported by the opt-in (emit list), not by (scheme base).
    filter fold-right iota
    ;; RELOCATED -> (emit base) (change: r7rs-small-alignment, design D11): the Emit
    ;; extensions (scheme base) published before 0.18.0.  The four primitive extensions
    ;; (flonum?, exact->inexact, inexact->exact, read-all-stdin) are not prelude
    ;; definitions, so they move through *emit-base-primitive-names* instead.
    void list->bytevector unwind-all! with-parameters fold-left andmap memp list-head
    port-closed? make-hash-table make-eq-hash-table hash-table? hash-table-ref/default
    hash-table-contains? hash-table-ref hash-table-set! hash-table-delete!
    hash-table-size hash-table->alist hash-table-keys hash-table-values read-from-string
    read-all-from-string read-all-from-string-ci
    ;; NEW in (emit base) (change: locate-read-errors), never in (scheme base).
    read-all-from-source read-all-from-source-ci))

;;; The library a HOME names, its marker (if any), and the two independent questions a
;;; home answers: does that library's BODY define the name, and does its EXPORT list
;;; publish it.  A bare library name answers yes to both.
;;;
;;; `reexport` is the third marker (change: library-body-macro-scope): the library
;;; publishes a name it does NOT define, having imported it from a library that does.
;;; It is what lets the derived-form macros be homed in the substrate -- which is the only
;;; member that imports nothing, and so the only one whose body can hold a transformer
;;; every other member needs -- while user code still reaches them the ordinary way, by
;;; importing (scheme base).  Before this change a home could only ever narrow visibility
;;; (`private`); `reexport` is the first that widens it past the defining library.
(define (home-library h) (if (pair? (car h)) (car h) h))
(define (home-marker h) (if (pair? (car h)) (cadr h) #f))
(define (home-exports? h) (not (eq? (home-marker h) 'private)))
(define (home-defines? h) (not (eq? (home-marker h) 'reexport)))

;;; NAME's homes, as HOME specs -- the one lookup the whole partition rests on.  Every
;;; prelude definition has at least one home, including a private one: a private helper
;;; still has to live in the body of the library whose exported procedures call it.
(define (prelude-home-specs name)
  (let ((e (assq name *prelude-assignments*)))
    (cond
      (e (cdr e))
      ((memq name *scheme-base-private*) '(((scheme base) private)))
      (else '((scheme base))))))

;;; The libraries whose body DEFINES name.  Home and visibility are separate axes, which
;;; is what lets a name move to another library (a new home) while staying hidden, or be
;;; defined in two libraries and exported by only one of them -- and, since `reexport`,
;;; be exported by a library whose body does not define it at all.
(define (prelude-homes-of name)
  (map home-library (filter home-defines? (prelude-home-specs name))))

;;; Does LIB export NAME?  LIB must be one of the name's homes -- a library can only
;;; export what it defines (compile-library*, src/core.ss) -- and that home must not
;;; carry the `private` marker.  Used by BOTH derivations, the portable one in
;;; src/core.ss and the Chez generator, so they cannot disagree about where a name lives.
(define (prelude-exports? lib name)
  (let loop ((hs (prelude-home-specs name)))
    (cond
      ((null? hs) #f)
      ((equal? (home-library (car hs)) lib) (home-exports? (car hs)))
      (else (loop (cdr hs))))))

;;; Does LIB's body define NAME?
(define (prelude-defines? lib name) (if (member lib (prelude-homes-of name)) #t #f))
