;;; core.ss -- the pure compiler core: source forms (or text) -> LLVM IR text.
;;;
;;; This is the self-hosting target: text in -> IR text out.  It performs NO
;;; file, subprocess, or external-port I/O.  Everything effectful -- reading the
;;; source file, reading the prelude, supplying the host target-triple header,
;;; writing the .ll, and invoking the C toolchain / JIT -- lives in the driver
;;; (compile.ss).  Keeping that surface out of the core means self-hosting never
;;; has to bring the filesystem or subprocess API into the language.
;;;
;;; FLAT SOURCE (change: self-hosting-completion): this file is concatenation-
;;; ready.  The passes are NOT `(include ...)`d here -- they are separate flat
;;; files concatenated ahead of this one by the ordered-`cat` assembly (see the
;;; Makefile `regen` recipe / `src/README.md`).  The reader is the in-language
;;; `read-all-from-string` (defined in the prelude), so the core needs no ports.
;;; The Chez-hosted driver/tests include the same flat files (no separate library
;;; tree), so there is one live source.

;; --- reader (self-hostable; no ports) ------------------------------------
;; `read-all-from-string` is provided by the prelude (which is prepended to every
;; program the compiler compiles, including the compiler's own source).
(define (read-forms-from-string str) (read-all-from-string str))

;; The forms of a USER SOURCE's text, a read error in it located in the file the host says
;; the text came from (change: locate-read-errors, design D2).  `read-all-from-source` is
;; (emit base)'s located whole-source read; its second argument is that file, or #f.  The
;; compiler cannot call the private worker under it, `rd-all`: it reaches the prelude only
;; through the libraries' exports.  A unit with no source home -- the compiler's own
;; self-compile, standard input to the batch entries, a baked library -- reads exactly as
;; `read-all-from-string` does.  Use this only for text that IS a source file: a form
;; typed at the REPL prompt, a manifest, or cached-artifact metadata must keep
;; `read-all-from-string`, because the host leaves the source home at "" for the prompt and
;; `source-location-file` reports that as <stdin>.
(define (read-source-forms str) (read-all-from-source str (source-location-file)))

;; --- top-level form lines (change: add-static-error-context, design D3) -------
;; The 1-based line on which each top-level datum of STR begins, in source order.  This
;; is a SCANNER, not a reader: it finds datum boundaries -- brackets, strings, |...|
;; symbols, character literals, datum labels, and the four kinds of atmosphere (white
;; space, `;` and `#|...|#` comments, `#;` datum comments, `#!` directives) -- and
;; builds nothing.  It lives here rather than beside `rd-all` because the compiler may
;; only call a prelude name the previous bootstrap already exports; a new reader entry
;; point would need a staged two-pass regen.
;;
;; It is used only BESIDE the real reader: `forms-with-lines` trusts its answer only when
;; it found exactly as many data as `read-all-from-string` returned, and otherwise
;; records no locations at all.  So a construct this scanner misjudges costs a missing
;; context line, never a wrong one.
(define (tfl-ws? k) (or (= k 32) (= k 9) (= k 10) (= k 13) (= k 12) (= k 11)))
(define (tfl-delim? k) ; ws ( ) [ ] " ;
  (or (tfl-ws? k) (= k 40) (= k 41) (= k 91) (= k 93) (= k 34) (= k 59)))
(define (tfl-code s i) (char->integer (string-ref s i)))
(define (tfl-at? s n i k) (and (< i n) (= (tfl-code s i) k)))

;; index just past the end of the `#|` comment whose body starts at I (depth 1)
(define (tfl-skip-block s n i depth)
  (cond
    [(>= i n) n]
    [(and (tfl-at? s n i 124) (tfl-at? s n (+ i 1) 35))
      (if (= depth 1) (+ i 2) (tfl-skip-block s n (+ i 2) (- depth 1)))]
    [(and (tfl-at? s n i 35) (tfl-at? s n (+ i 1) 124))
      (tfl-skip-block s n (+ i 2) (+ depth 1))]
    [else (tfl-skip-block s n (+ i 1) depth)]))

;; index just past a delimited token body: a string ("...") or |symbol| closed by
;; CLOSE, honoring backslash escapes
(define (tfl-skip-quoted s n i close)
  (cond
    [(>= i n) n]
    [(= (tfl-code s i) 92) (tfl-skip-quoted s n (+ i 2) close)]
    [(= (tfl-code s i) close) (+ i 1)]
    [else (tfl-skip-quoted s n (+ i 1) close)]))

;; index of the first character at or after I that ends an atom
(define (tfl-skip-atom s n i)
  (if (or (>= i n) (tfl-delim? (tfl-code s i))) i (tfl-skip-atom s n (+ i 1))))

;; index of the next datum's first character at or after I, or N
(define (tfl-skip-atmosphere s n i)
  (if
    (>= i n)
    n
    (let ([k (tfl-code s i)])
      (cond
        [(tfl-ws? k) (tfl-skip-atmosphere s n (+ i 1))]
        [(= k 59) (let line ([j i])
                    (if (or (>= j n) (= (tfl-code s j) 10))
                        (tfl-skip-atmosphere s n j)
                        (line (+ j 1))))]
        [(and (= k 35) (tfl-at? s n (+ i 1) 124))
          (tfl-skip-atmosphere s n (tfl-skip-block s n (+ i 2) 1))]
        [(and (= k 35) (tfl-at? s n (+ i 1) 59)) ; #; comments out the next datum
          (tfl-skip-atmosphere s
                               n
                               (tfl-skip-datum s n (tfl-skip-atmosphere s n (+ i 2))))]
        [(and (= k 35) (tfl-at? s n (+ i 1) 33)) ; #!fold-case and friends
          (tfl-skip-atmosphere s n (tfl-skip-atom s n (+ i 2)))]
        [else i]))))

;; index just past the elements of a list whose opening bracket preceded I
(define (tfl-skip-elements s n i)
  (let ([j (tfl-skip-atmosphere s n i)])
    (cond
      [(>= j n) n]
      [(or (= (tfl-code s j) 41) (= (tfl-code s j) 93)) (+ j 1)]
      [else (tfl-skip-elements s n (tfl-skip-datum s n j))])))

;; index just past the datum beginning at I (I is at a non-atmosphere character)
(define (tfl-skip-datum s n i)
  (if
    (>= i n)
    n
    (let ([k (tfl-code s i)])
      (cond
        [(or (= k 40) (= k 91)) (tfl-skip-elements s n (+ i 1))]
        [(= k 34) (tfl-skip-quoted s n (+ i 1) 34)]
        [(= k 124) (tfl-skip-atom s n (tfl-skip-quoted s n (+ i 1) 124))]
        [(or (= k 39) (= k 96)) (tfl-skip-datum s n (tfl-skip-atmosphere s n (+ i 1)))]
        [(= k 44) (let ([j (if (tfl-at? s n (+ i 1) 64) (+ i 2) (+ i 1))]) ; , or ,@
                    (tfl-skip-datum s n (tfl-skip-atmosphere s n j)))]
        [(= k 35) (tfl-skip-hash s n i)]
        [else (tfl-skip-atom s n i)]))))

;; a datum beginning with # at I: vector, bytevector, character, datum label, or atom
(define (tfl-skip-hash s n i)
  (cond
    [(tfl-at? s n (+ i 1) 40) (tfl-skip-elements s n (+ i 2))] ; #(
    [(tfl-at? s n (+ i 1) 92)
      (tfl-skip-atom s n (min n (+ i 3)))] ; #\x -- one char, then more
    [(and (tfl-at? s n (+ i 1) 117) (tfl-at? s n (+ i 2) 56) (tfl-at? s n (+ i 3) 40))
      (tfl-skip-elements s n (+ i 4))] ; #u8(
    [else (let digits ([j (+ i 1)])
            (cond
              [(and (< j n) (let ([d (tfl-code s j)]) (and (> d 47) (< d 58))))
                (digits (+ j 1))]
              [(and (> j (+ i 1)) (tfl-at? s n j 61)) ; #N= labels the next datum
                (tfl-skip-datum s n (tfl-skip-atmosphere s n (+ j 1)))]
              [else (tfl-skip-atom s n (+ i 1))]))]))

;; -> the index of every top-level datum's first character in S
(define (toplevel-form-starts s)
  (let ([n (string-length s)])
    (let scan ([i (tfl-skip-atmosphere s n 0)] [acc '()])
      (if (>= i n)
          (reverse acc)
          (scan (tfl-skip-atmosphere s n (tfl-skip-datum s n i)) (cons i acc))))))

;; -> the index of each element's first character in the list whose opening bracket is
;; at I, or #f when I is not at a list
(define (list-element-starts s i)
  (let ([n (string-length s)])
    (and (< i n)
         (or (= (tfl-code s i) 40) (= (tfl-code s i) 91))
         (let scan ([j (tfl-skip-atmosphere s n (+ i 1))] [acc '()])
           (cond
             [(>= j n) (reverse acc)]
             [(or (= (tfl-code s j) 41) (= (tfl-code s j) 93)) (reverse acc)]
             [else (scan (tfl-skip-atmosphere s n (tfl-skip-datum s n j))
                         (cons j acc))])))))

;; -> the 1-based line of each index in IDXS, which must be in ascending order
(define (index-lines s idxs)
  (let loop ([idxs idxs] [j 0] [line 1] [acc '()])
    (cond
      [(null? idxs) (reverse acc)]
      [(< j (car idxs))
        (loop idxs (+ j 1) (if (= (tfl-code s j) 10) (+ line 1) line) acc)]
      [else (loop (cdr idxs) j line (cons line acc))])))

;; -> the starting line of every top-level datum in S
(define (toplevel-form-lines s) (index-lines s (toplevel-form-starts s)))

;; FORMS read from S, paired with their starting lines: a list of (line . form), or #f
;; when the scanner and the reader disagree on how many forms there are.
(define (forms-with-lines s forms)
  (let ([lines (toplevel-form-lines s)])
    (and (= (length lines) (length forms)) (map cons lines forms))))

;; The file a unit's own source came from, as a diagnostic should name it: the host's
;; source home, `<stdin>` for source read from standard input, or #f when the host
;; installed none (the compiler's own self-compile, the baked libraries).
(define (source-location-file)
  (let ([home (*source-home-reader*)])
    (cond [(not home) #f] [(string=? home "") "<stdin>"] [else home])))

;; The marker that records which top-level form is running (design D3).
(define (form-location-marker file line) (list (quote %form-location) file line))
(define (form-location-marker? f) (and (pair? f) (eq? (car f) (quote %form-location))))
(define (unlocated-form? f) ; declarations, not code that runs
  (and (pair? f) (memq (car f) (quote (import define-library))) #t))

;; FORMS, read from TEXT, with a marker before each top-level form that runs.  Unchanged
;; when the source has no file or the scanner disagrees with the reader.
(define (locate-program-forms text forms)
  (let* ([file (source-location-file)]
         [located (and file (forms-with-lines text forms))])
    (if (not located)
        forms
        (let loop ([ps located] [acc (quote ())])
          (if (null? ps)
              (reverse acc)
              (loop (cdr ps)
                    (if (unlocated-form? (cdar ps))
                        (cons (cdar ps) acc)
                        (cons (cdar ps)
                              (cons (form-location-marker file (caar ps)) acc)))))))))

;; A lone `define-library` FORM read from TEXT, with a marker before each form of each of
;; its `(begin ...)` declarations, so a library's procedures know their lines and its
;; initializing forms record themselves as they run (design D3).  Declarations are
;; matched to their source positions one for one; any disagreement -- a reader directive
;; the scanner reads differently, more than one datum in TEXT -- leaves FORM unchanged.
;;
;; The file is named from the LIBRARY NAME, `(aoc grid)` -> "aoc/grid.sld": the source's
;; path relative to a conventional library root (design D4).  The path the host resolved
;; is not used, because it depends on how the root was spelled -- and on which host --
;; while this name is the same on both compilers, on every machine, and in every cached
;; artifact.  The standard library's partition members record nothing: they are generated
;; from the prelude, whose positions they do not keep.
(define (library-location-file name)
  (let loop ([parts (cdr name)] [acc (library-name-component->string (car name))])
    (if (null? parts)
        (string-append acc ".sld")
        (loop (cdr parts)
              (string-append acc "/" (library-name-component->string (car parts)))))))

(define (locate-library-form text form)
  (let ([file (and (pair? form)
                   (eq? (car form) (quote define-library))
                   (pair? (cdr form))
                   (library-name-datum? (cadr form))
                   (not (assoc (cadr form) *prelude-libraries*)) ; the standard library
                   (library-location-file (cadr form)))]
        [starts (toplevel-form-starts text)])
    (if (not (and file (pair? starts) (null? (cdr starts))))
        form
        (let ([decl-starts (list-element-starts text (car starts))])
          (if
            (not (and decl-starts (list? form) (= (length decl-starts) (length form))))
            form
            (map (lambda (decl at) (locate-library-begin text file decl at))
                 form
                 decl-starts))))))

(define (locate-library-begin text file decl at)
  (if (not (and (pair? decl) (eq? (car decl) (quote begin)) (list? decl)))
      decl
      (let ([elts (list-element-starts text at)])
        (if
          (not (and elts (= (length elts) (length decl))))
          decl
          (cons
            (quote begin)
            (let loop ([fs (cdr decl)] [lines (index-lines text (cdr elts))] [acc '()])
              (if (null? fs)
                  (reverse acc)
                  (loop (cdr fs)
                        (cdr lines)
                        (cons (car fs)
                              (cons (form-location-marker file (car lines))
                                    acc))))))))))

;; name -> (file line) for the procedures in already-expanded FORMS, taking each one's
;; location from the marker before its top-level form.  A batch program is lowered as one
;; letrec, and simplify may inline a procedure into another, so by the time lowering runs
;; neither the form a procedure came from nor the procedure that enclosed it is visible;
;; this table, built before renaming, is how lowering still knows (design D3).  Two kinds
;; of key:
;;   - a top-level definition's SOURCE name, e.g. "g";
;;   - a local procedure's expander target, e.g. "%binding.1.step", which is unique to its
;;     binder, so an inner `step` gets its own enclosing top-level form even after the
;;     procedure around it was inlined away.
(define (toplevel-form-locations forms)
  (let loop ([fs forms] [loc #f] [acc (quote ())])
    (cond
      [(null? fs) acc]
      [(form-location-marker? (car fs))
        (loop (cdr fs) (list (cadr (car fs)) (caddr (car fs))) acc)]
      [(not loc) (loop (cdr fs) loc acc)]
      [else (let* ([f (car fs)]
                   [name (define-name f)]
                   [source (and name (source-name name #f))]
                   [acc (if source (cons (cons source loc) acc) acc)])
              (loop (cdr fs) loc (local-procedure-locations f loc acc)))])))

;; Add every `%binding.` target bound to a lambda anywhere inside X: a `(TARGET (lambda
;; ...))` binding pair or a `(define TARGET (lambda ...))`.
(define (local-procedure-locations x loc acc)
  (cond
    [(not (pair? x)) acc]
    [(eq? (car x) (quote quote)) acc]
    [else (let ([acc (let ([target (lambda-binding-target x)])
                       (if target (cons (cons (symbol->string target) loc) acc) acc))])
            (let walk ([p x] [acc acc])
              (if (pair? p)
                  (walk (cdr p) (local-procedure-locations (car p) loc acc))
                  acc)))]))

(define (lambda-binding-target x)
  (let ([named (lambda (sym rhs)
                 (and (symbol? sym)
                      (pair? rhs)
                      (eq? (car rhs) (quote lambda))
                      (let ([s (symbol->string sym)])
                        (and (> (string-length s) 9)
                             (string=? (substring s 0 9) "%binding.")))
                      sym))])
    (cond
      [(and (eq? (car x) (quote define)) (pair? (cdr x)) (pair? (cddr x)))
        (named (cadr x) (caddr x))]
      [(and (pair? (cdr x)) (null? (cddr x))) (named (car x) (cadr x))]
      [else #f])))

;; --- prelude assembly (pure list ops over already-read forms) ------------

;; name defined by a top-level (define ...) form, or #f for a non-define form
(define (define-name f)
  (and (pair? f)
       (eq? (car f) 'define)
       (let ([sig (cadr f)]) (if (pair? sig) (car sig) sig))))

;; keyword bound by a top-level (define-syntax NAME ...), or #f.  The partition needs
;; this because a transformer is a homed, exportable prelude binding like any other since
;; `library-body-macro-scope` -- `define-name` answering #f for one is exactly why the
;; surface declaration could not name a macro before.
(define (define-syntax-name f) (and (pair? f) (eq? (car f) 'define-syntax) (cadr f)))

;; the name a top-level prelude form binds, by either form of definition
(define (toplevel-binding-name f) (or (define-name f) (define-syntax-name f)))


;; prepend prelude forms to the user's, dropping any prelude define whose name
;; the user also defines (user-wins shadowing, so the prelude never clobbers).
(define (with-prelude prelude-forms user-forms)
  (let ([user-names (filter (lambda (x) x) (map define-name user-forms))])
    (append
      (filter (lambda (f) (let ([n (define-name f)]) (not (and n (memq n user-names)))))
              prelude-forms)
      user-forms)))

;; names bound at the top level (prelude + program), used both as the hygiene
;; "known bindings" set and, with the fixed keyword/primitive sets, to decide
;; which template identifiers a macro is allowed to introduce.
;;
;; A `define-record-type`'s bindings count too (change: binding-aware-expander, issue #79).
;; `define-name` answers #f for that form, so a template mentioning a record's constructor
;; used to be treated as INTRODUCING the name: hygiene renamed it per expansion and the
;; renamed spelling was unbound (`unbound variable mk.4`).  The library path already got
;; this right by accident of ordering -- it splices record types before calling this -- so
;; the same source compiled as a library and failed as a program.  Computing it here fixes
;; all three compilation paths at once, and `record-type-binding-names` allocates no fresh name, so a
;; path that lowers the form afterwards is unaffected (design D4).
(define (compute-known macro-env runtime-forms)
  (union*
    (list *core-keywords*
          *prims*
          *extra-op-keywords*
          (map car *integrable*) ; intrinsic integrable prims are universally known
          (map car macro-env)
          (toplevel-define-names runtime-forms))))

;; every name the top-level DEFINITIONS in FORMS bind, by either definition form.  Also
;; what a keyword must be pruned against: a name defined here is a variable, so a
;; transformer of the same spelling is displaced (change: binding-aware-expander).
(define (toplevel-define-names forms)
  (append (filter (lambda (x) x) (map define-name forms)) (record-type-names-in forms)))

;; every name the record-type forms in FORMS bind, flattened
(define (record-type-names-in forms)
  (let loop ([fs forms] [acc '()])
    (cond
      [(null? fs) acc]
      [(record-type-form? (car fs))
        (loop (cdr fs) (append (record-type-binding-names (car fs)) acc))]
      [else (loop (cdr fs) acc)])))

;; --- the pipeline: forms -> IR text (no target header) -------------------
;; `dump` is an injected side-channel: the driver passes an effectful stderr
;; dumper under --dump; every other caller passes `no-dump` so the core stays
;; pure.  The core never touches a port itself.
(define (no-dump stage form) (if #f #f))

(define (compile-forms forms dump)
  ;; This and compile-program-with-imports are the TWO pipelines a program reaches, on
  ;; every compilation path, so a misplaced define-library is caught for all of them in exactly two
  ;; places rather than at each entry point (change: module-frontend-diagnostics).
  (check-library-position forms)
  (reset-counter!)
  (set-import-calls! '()) ; no imports on this path (change: cross-unit-direct-calls)
  (note-unit-include-origins! forms)
  (let* ([front (frontend-expand-forms (splice-toplevel-forms forms #f '())
                                       '()
                                       '()
                                       (compiler-builtin-bindings)
                                       program-unit)]
         [runtime-forms (car front)]
         ;; a top-level define displaces a keyword of the same name (change:
         ;; binding-aware-expander, issue #103).  On THIS path `collect-toplevel` folds the
         ;; top level into a letrec first, so `exp` would shadow the keyword anyway; the
         ;; prune is here so all three compilation paths state the rule the same way rather than one of
         ;; them relying on a downstream form.  `known` is computed from the pruned env, so
         ;; a displaced keyword is not also announced as a macro to hygiene.
         [macro-env (prune-shadowed-macros (cadr front)
                                           (toplevel-define-names runtime-forms))])
    (let* ([known (compute-known macro-env runtime-forms)]
           [top (collect-toplevel runtime-forms)]
           [expd top]
           [core (inline-primitives (rename-program (parse-program expd)))]
           [a (recognize-let core)]
           [b (convert-assignments a)]
           [s (simplify b)]
           [c (convert-closures s)]
           [d (lower-program c program-unit)])
      (dump "collect-toplevel" top)
      (dump "expand" expd)
      (dump "parse+rename" core)
      (dump "recognize-let" a)
      (dump "convert-assignments" b)
      (dump "simplify" s)
      (dump "convert-closures" c)
      (dump "lower" d)
      (emit-program d))))

;; a source whose only top-level form is a (define-library ...) is a library unit
;; (change: module-artifacts-vertical-slice); it compiles to a unit module, not a
;; program, through the SAME embedded --emit path programs use -- so a unit's bytes
;; are identical whether emitted for the AOT path or loaded into the REPL.
(define (single-define-library forms)
  (and (pair? forms)
       (null? (cdr forms))
       (define-library-form? (car forms))
       (car forms)))
;; Compile a lone define-library to its unit.  `tables` is optional and holds the export
;; tables of the libraries this one imports; it defaults to '() so that a caller with
;; nothing resolved is unchanged.
;;
;; It did NOT used to be a parameter, and hardcoding '() was the bug: EVERY lone-library
;; path resolved no imports, so a library declaring `(import (scheme base))` failed with
;; `unbound variable map` on emit lib AND on `emit run --emit < lib.sld` -- while the
;; same library compiled fine as a dependency of a program, which is the path that
;; supplies tables (change: baked-set-on-every-door).  Who can resolve what differs by
;; caller, which is why this takes them rather than resolving them itself:
;;   compile-source-rehomed  the baked set, compiled in-core (no I/O available)
;;   modes 7 and 11          the session -- baked members plus the manifest's preloaded
;;                           libraries -- which is the only path that can resolve an
;;                           import of another MANIFEST library, since the core reads no files
(define (compile-library-form form dump . opt)
  (let ([dl (parse-define-library form)] [tables (if (pair? opt) (car opt) '())])
    (car (compile-library (car dl)
                          (dl-import-specs dl)
                          (caddr dl)
                          (cadddr dl)
                          tables
                          dump))))

;; convenience: source text -> IR text (no prelude, no header).  This is the
;; core's self-hosting-facing contract; the driver adds prelude/header/toolchain.
;; `dump` is optional (change: emit-dump-stages): the Chez-free entries pass the dumper
;; they build from the host-forwarded level, and every other caller -- including the
;; Chez driver, which never links dump.ss at all -- gets `no-dump` as before.
(define (compile-source-string str . opt)
  (let ([forms (read-source-forms str)] [dump (if (pair? opt) (car opt) no-dump)])
    (cond
      [(single-define-library forms) => (lambda (lib) (compile-library-form lib dump))]
      [else (compile-forms forms dump)])))

;; source text + prelude text -> IR text (no header).  The prelude-aware sibling
;; of compile-source-string: it applies the same user-wins shadowing the batch
;; driver does (with-prelude), but takes the prelude as *text* rather than
;; reading a file, so it stays free of filesystem/subprocess I/O.
;;
;; NOTE, and the reason this is not the shape the paths use: it folds the prelude's
;; PROCEDURES into the program's form list, so the two share one top level.  A program
;; that defines `when` as a variable therefore displaces the keyword for the prelude's
;; bodies too (change: binding-aware-expander, design D3) -- where the live path
;; (compile-program-with-imports) prepends only the prelude's transformers and compiles
;; its procedures as their own unit, so the same shadow is confined to the program.  Left
;; as-is deliberately: nothing outside historical/genesis calls this.  Used by the
;; embedded compiler (change: path-a-embedding), whose entry bakes the prelude
;; source in as a string constant and passes the user program on stdin.  A lone
;; define-library is compiled as a unit (prelude-free in Stage 1).
(define (compile-source-with-prelude prelude-str user-str)
  (let ([forms (read-source-forms user-str)])
    (cond
      [(single-define-library forms) =>
                                     (lambda (lib) (compile-library-form lib no-dump))]
      [else (compile-forms (with-prelude (read-forms-from-string prelude-str) forms)
                           no-dump)])))

;; --- prelude re-homed as (scheme base) for the embedded runner (change:
;; embedded-runner-rehome) ---------------------------------------------------
;; The Chez-free runner (emit run / emit build) re-homes the prelude the way
;; the Chez driver does, but with no manifest and no filesystem: it builds the
;; (scheme base) library from the BAKED-IN prelude source, compiles it to a unit,
;; and compiles the user program auto-importing it.  A program and a library each
;; emit a fixed @__apply0 and string globals from a reset counter, which would
;; collide in a single LLVM module, so the two modules are returned SEPARATELY,
;; joined by a boundary marker the host splits on -- mirroring the driver's
;; separate-unit linking, so the emitted program module is byte-identical to the
;; driver's prog.ll.

;; A line that cannot occur in emitted core IR (the core emits no `;` comments),
;; so the host splits the two modules unambiguously.
(define *emit-unit-boundary* "; ==EMIT-UNIT-BOUNDARY==\n")

;; Generated library forms are shared with the Chez driver. The embedded source
;; contains one define-library per baked member, already partitioned by the generator.
;; No export list or body is reconstructed here.
(define (baked-library-form name forms)
  (let ([found (filter
                 (lambda (f) (and (define-library-form? f) (equal? (cadr f) name)))
                 forms)])
    (if (= (length found) 1)
        (car found)
        (error 'compile "missing or duplicate baked library" name))))

(define (read-baked-library-forms source)
  (let* ([forms (read-forms-from-string source)] [entries (baked-library-entries)])
    (unless (and (andmap define-library-form? forms)
                 (equal? (map cadr forms) (map car entries)))
      (error 'compile "generated baked library set differs from declaration"))
    (for-each
      (lambda (entry)
        (let ([dl (parse-define-library (baked-library-form (car entry) forms))])
          (unless (equal? (cadr dl) (caddr entry))
            (error 'compile
                   "generated baked library imports differ from declaration"
                   (car entry)))))
      entries)
    forms))

;; The baked members, in dependency order: the libraries compiled into the compiler
;; binaries from the generated baked library forms, which therefore need no manifest.
(define (baked-library-entries) (filter (lambda (e) (cadr e)) *prelude-libraries*))

;; Is LIB a member of the baked set -- reachable with no manifest and no files?
(define (baked-member? lib)
  (let ([e (assoc lib *prelude-libraries*)]) (if (and e (cadr e)) #t #f)))

;; The libraries LIB imports, as declared by the partition ('() for an unknown name).
(define (baked-entry-imports lib)
  (let ([e (assoc lib *prelude-libraries*)]) (if e (caddr e) '())))

;; Every baked member's name in dependency order -- the init order a program's
;; @scheme_entry drives.  Each __init is one-shot guarded and every baked module is
;; linked regardless, so naming them all is correct rather than merely safe: a member the
;; program does not reach initializes to no observable effect (change:
;; scheme-base-partition).
(define (baked-init-order) (map car (baked-library-entries)))

;; A program's OWN imports that name a baked member, other than the auto-imported
;; (scheme base).  This is how the compiler's flat source reaches (emit internal): the
;; substrate holds the compositional accessors its passes call and the lexeme helpers the
;; REPL's input-completeness probe reuses, and one `import` beats editing 48 call sites
;; under the self-hosting fixed point (design D6).
;; A named library that is NOT a baked member cannot be resolved on this path -- it has no
;; manifest and no filesystem -- so it is dropped here and its names fail as unbound
;; variables, which is what this path did with every import before.
;; The baked imports above, plus (emit base) when the program takes the implicit view.
(define (with-implicit-extensions user-forms baked)
  (if (or (member '(scheme base) (car (collect-imports user-forms)))
          (member '(emit base) baked))
      baked
      (cons '(emit base) baked)))

(define (baked-imports-of user-forms)
  (filter (lambda (l)
            (let ([e (assoc l *prelude-libraries*)])
              (and e (cadr e) (not (equal? l '(scheme base))))))
          (car (collect-imports user-forms))))

;; Generated library source + program source -> one module per baked member followed
;; by the program module, separated by the unit boundary. Program references target
;; the imported libraries' globals.  The re-homed sibling of
;; compile-source-with-prelude: instead of prepending the prelude's definitions it
;; compiles (scheme base) from the generated baked library forms and compiles the program
;; importing it via compile-program-with-imports -- the SAME core path the Chez
;; driver drives, so the program module is byte-identical to the driver's.  A lone
;; define-library is still compiled as one unit (a library does not auto-import the
;; prelude), returning a single module with no marker.
;; `dump` and `base-dump` are optional (change: emit-dump-stages): the program is the
;; unit under inspection, while the auto-imported (scheme base) it compiles on the way
;; is incidental, so the two get SEPARATE dumpers -- the caller decides whether the
;; standard library's stages appear at all (design D7).
(define (compile-source-rehomed library-source user-str . opt)
  (let ([user-forms (read-source-forms user-str)]
        [dump (if (pair? opt) (car opt) no-dump)]
        [base-dump (if (and (pair? opt) (pair? (cdr opt))) (cadr opt) no-dump)])
    (cond
      ;; A lone define-library: emit ONLY its own module, but resolve its imports against
      ;; the baked set first, so a library declaring `(import (scheme base))` compiles here
      ;; the way it does as a program's dependency (change: baked-set-on-every-door).  The
      ;; unit RESOLVES against (scheme base) without EMITTING it -- that is what "a lone
      ;; define-library compiles to a single unit with no baked base" has always meant.
      ;; An import this path cannot resolve (a manifest library) is filtered out below and
      ;; its names then fail as unbound, exactly as they do for a program on this path.  The
      ;; host-driven modes 7/11 resolve against the session instead and REPORT such an
      ;; import, which is the path emit lib and emit run actually take.
      [(single-define-library user-forms)
        =>
        (lambda (lib)
          ;; Its DECLARED imports, from the parsed define-library -- not collect-imports,
          ;; which scans top-level forms and would not see a declaration nested inside
          ;; define-library; and not baked-imports-of, which drops (scheme base) because a
          ;; PROGRAM auto-imports it while a library must name it.
          (let ([imports (filter baked-member? (cadr (parse-define-library lib)))])
            (if
              (null? imports)
              (compile-library-form lib dump) ; nothing to resolve: as before
              (let ([baked (compile-baked-set (read-baked-library-forms library-source)
                                              base-dump)])
                (compile-library-form lib
                                      dump
                                      (map (lambda (l) (baked-table l baked))
                                           imports))))))]
      [else
        (let* ([library-forms (read-baked-library-forms library-source)]
               ;; Compile the baked set in dependency order, threading each member's
               ;; export table forward so a later member can import an earlier one
               ;; (change: scheme-base-partition).
               [baked (compile-baked-set library-forms base-dump)]
               ;; What is in SCOPE for the program: the auto-imported (scheme base), plus
               ;; whichever other baked members the program names itself.
               [direct (cons '(scheme base)
                             (with-implicit-extensions user-forms
                                                       (baked-imports-of user-forms)))]
               [prog-ir (compile-program-with-imports
                          '()
                          user-forms
                          (map (lambda (l) (baked-table l baked)) direct)
                          (baked-init-order)
                          dump)])
          (string-append (car baked) *emit-unit-boundary* prog-ir))])))

;; Compile every baked partition member in dependency order.  Returns
;; (IR-TEXT (LIBRARY-NAME . EXPORT-TABLE) ...), where IR-TEXT is the members' modules
;; joined by the unit boundary -- the program's own module is appended by the caller.
;; A member is compiled against the export tables of the members it imports, which are
;; already built because *prelude-libraries* is in dependency order.
(define (compile-baked-set library-forms base-dump)
  (let loop ([entries (baked-library-entries)] [ir ""] [tables '()] [first? #t])
    (if
      (null? entries)
      (cons ir (reverse tables))
      (let* ([entry (car entries)]
             [dl (parse-define-library (baked-library-form (car entry) library-forms))]
             [imports (map (lambda (l) (table-of l tables)) (cadr dl))]
             [res (compile-library (car dl)
                                   (dl-import-specs dl)
                                   (caddr dl)
                                   (cadddr dl)
                                   imports
                                   base-dump)])
        (loop (cdr entries)
              (if first? (car res) (string-append ir *emit-unit-boundary* (car res)))
              (cons (cons (car entry) (cadr res)) tables)
              #f)))))

;; The export table a member published, looked up in an alist of (NAME . TABLE).  A
;; miss means *prelude-libraries* is not in dependency order -- a member was compiled
;; before something it imports.
(define (table-of lib tables)
  (let ([e (assoc lib tables)])
    (if e (cdr e) (error 'compile "baked library not compiled before use" lib))))

;; The export table a compiled baked member published, by library name.
(define (baked-table lib baked) (table-of lib (cdr baked)))

;; shared back half of the pipeline for one core-IL expression.  The REPL feeds
;; forms through this incrementally (against a persistent env); batch compilation
;; runs the same passes over a whole program in `compile-forms`.
;;
;; The mid-pipeline passes run HERE on the per-form paths, which is why they were
;; invisible to `--dump` before: the whole-program `compile-forms` dumps them, but the
;; REPL and library paths reach them through this back half.  `dump` is the same
;; injected side-channel `compile-forms` takes -- optional, so a caller with nothing to
;; narrate (and the Chez driver, which never dumps per form) is unchanged
;; (change: emit-dump-stages).
;; The REPL always passes #t for `definition?`: the stable-label path it selects is
;; inert in the program unit (`*unit*` is the empty prefix), so a session form gets the
;; same lowering either way (change: library-body-declarations).
(define (repl-lcode il . opt)
  (lcode-passes il program-unit (if (pair? opt) (car opt) no-dump) #t))

;; ============================================================================
;; Module artifacts: define-library / import / export (change:
;; module-artifacts-vertical-slice).  The pure core turns forms + an in-memory
;; import environment into IR text + an export table; the driver/host owns all
;; file/manifest/link effects.
;; ============================================================================

(define (define-library-form? f) (and (pair? f) (eq? (car f) 'define-library)))
(define (import-form? f) (and (pair? f) (eq? (car f) 'import)))

;; --- naming the offending form in a diagnostic (change: module-frontend-diagnostics) ---
;; Render a datum to a readable string: symbols by name, strings quoted (nothing here
;; needs escaping -- mangled targets are plain identifiers and a source path carries no
;; quotes), proper lists as (a b c), dotted pairs as (a . b).  Enough for an export
;; table and for naming a form the front end rejects; anything else renders "?".
;;
;; It lives HERE, ahead of both consumers, because a diagnostic must name the form on
;; every compilation path: an error's irritants reach the Chez-free paths through
;; repl-error->string, which renders a LIST irritant as "?", so a form the user wrote
;; has to be rendered INTO the message rather than passed beside it.
;; A SYMBOL renders as its bare name, deliberately, even though `write` now bar-quotes a
;; name that would not read back (change: reader-lexical-conformance, design D7).  Every
;; name this renderer writes is a mangled identifier or an IL keyword, none of which needs
;; bars -- but the coupling is real: a symbol that DID need them would produce an artifact
;; neither host's reader reads back, so the printer's "needs bars?" predicate
;; (sym_needs_bars, src/runtime/runtime.c) is the natural thing for this to grow if that
;; ever becomes possible.
;; TWO ENTRY POINTS OVER ONE WORKER (change: reader-datum-parity, design D4), the
;; arrangement `read-all-from-string` / `-ci` uses over `rd-all`.  This originally
;; avoided P9's loss of cross-unit direct calls on an optional argument.  Change
;; cross-unit-variadic-direct-calls removed that call-shape cost, but a variadic
;; callee would still build an empty rest list on every hot call; the two names also
;; keep strict artifact rendering separate from total diagnostic rendering.
;;
;; They differ in ONE place, and the difference is which failure is worse:
;;
;;   render-datum        STRICT -- the artifact path.  A datum with no external
;;                       representation RAISES, because a table that misrepresents a
;;                       macro template is a miscompile (see render-char).
;;   render-datum-loose  TOTAL -- the diagnostic path.  It must never raise: raising
;;                       while formatting an error message replaces the diagnostic with
;;                       a secondary failure.  Its output is only ever read by a human,
;;                       never re-read by either reader, so it carries no round-trip
;;                       obligation and may spell what strict mode refuses.
(define *render-graph* (quote ()))
(define *render-next-label* 0)

(define (render-labelable? x)
  (or (pair? x) (or (vector? x) (or (string? x) (bytevector? x)))))
(define (render-entry x) (assq x *render-graph*))
(define (render-scan! x)
  (if (render-labelable? x)
      (let ([old (render-entry x)])
        (if old
            (vector-set! (cdr old) 0 (+ 1 (vector-ref (cdr old) 0)))
            (begin
              ;; #(count label printed?) -- label is assigned on first output so
              ;; numbering follows the written order rather than the scan order.
              (set! *render-graph* (cons (cons x (vector 1 -1 #f)) *render-graph*))
              (cond
                [(pair? x) (render-scan! (car x)) (render-scan! (cdr x))]
                [(vector? x)
                  (let ([n (vector-length x)])
                    (let loop ([i 0])
                      (if (< i n)
                          (begin (render-scan! (vector-ref x i)) (loop (+ i 1)))
                          #f)))]
                [else #f]))))
      #f))
(define (render-shared? x)
  (let ([e (and (render-labelable? x) (render-entry x))])
    (and e (> (vector-ref (cdr e) 0) 1))))

(define (render-datum x) (render-datum* x #f))
(define (render-datum-loose x) (render-datum* x #t))

(define (render-datum* x loose)
  (set! *render-graph* (quote ()))
  (set! *render-next-label* 0)
  (render-scan! x)
  (render-node* x loose))

(define (render-node* x loose)
  (let ([e (and (render-labelable? x) (render-entry x))])
    (if (and e (> (vector-ref (cdr e) 0) 1))
        (let ([cell (cdr e)])
          (if (vector-ref cell 2)
              (string-append "#" (number->string (vector-ref cell 1)) "#")
              (let ([label *render-next-label*])
                (set! *render-next-label* (+ label 1))
                (vector-set! cell 1 label)
                (vector-set! cell 2 #t)
                (string-append "#" (number->string label) "=" (render-body* x loose)))))
        (render-body* x loose))))

(define (render-body* x loose)
  (cond
    [(string? x) (render-string x)]
    [(symbol? x) (symbol->string x)]
    [(null? x) "()"]
    [(pair? x) (string-append "(" (render-list-body* x loose) ")")]
    ;; call rows carry exact/minimum arities (changes: cross-unit-direct-calls,
    ;; cross-unit-variadic-direct-calls)
    [(number? x) (number->string x)]
    ;; A macro template may hold a boolean or a character (change: library-macro-export).
    ;; This renderer WRITES the export artifact on every compilation path now, not just diagnostics,
    ;; so a datum it renders as "?" would corrupt a table rather than merely read poorly
    ;; in a message -- hence render-char errors instead of guessing a spelling.
    [(boolean? x) (if x "#t" "#f")]
    [(char? x) (render-char* x loose)]
    ;; The reader READS #(...) and #u8(...) and core-language requires that it SHALL, so
    ;; every datum it can produce has to render here too (change: reader-datum-parity;
    ;; issue #64).  Without these arms a vector in a macro template became `?` in the
    ;; export table and emit lib still exited 0 -- a silent miscompile, masked only
    ;; because encode-const refused the same literal first.  The spellings are the ones
    ;; core-language already requires BOTH readers to accept, so a table holding one
    ;; still round-trips through Chez's `read` and Emit's own reader.
    [(vector? x)
      (string-append "#(" (render-seq* x 0 (vector-length x) vector-ref loose) ")")]
    ;; A BYTEVECTOR renders only in loose mode.  R7RS spells it `#u8(...)` and Emit's
    ;; reader reads that, but CHEZ's `read` rejects `#u8(` -- it spells bytevectors
    ;; `#vu8(` -- and the Chez driver reads export tables back with `read` on its
    ;; artifact-reuse path (src/compile.ss, `read-program expf`).  So `#u8(...)` in a
    ;; TABLE is exactly what render-char's rule forbids: "a rendering the other path
    ;; cannot read back".  Writing `#vu8(` instead only moves the failure to Emit's own
    ;; reader, so strict mode refuses and says why.
    ;;
    ;; This costs nothing for a bytevector CONSTANT -- `'#u8(1 2)` in a program or a
    ;; library body compiles and runs (that is encode-const, not this) -- only for one
    ;; inside an EXPORTED MACRO TEMPLATE, which is where the table is the artifact.
    ;; A loud error there beats the silent `?` it used to write.
    [(bytevector? x)
      (if loose
          (string-append "#u8("
                         (render-seq* x 0 (bytevector-length x) bytevector-u8-ref loose)
                         ")")
          (error
            'render-datum
            (string-append
              "bytevector literal has no external representation both readers accept"
              " -- R7RS #u8(...) is rejected by Chez's read, which the driver uses to"
              " reuse an export table; move it out of the macro template")))]
    [else "?"]))

;; String literals use the common reader syntax, including a semicolon after
;; hexadecimal escapes so a following hex digit cannot become part of the code.
;; Accumulate pieces before joining, rather than repeatedly copying a prefix.
;; Graph labels still belong to render-node*, including shared string objects.
(define (render-string text)
  (let ([n (string-length text)])
    (let loop ([i 0] [pieces (list "\"")])
      (if (= i n)
          (apply string-append (reverse (cons "\"" pieces)))
          (let* ([c (string-ref text i)]
                 [code (char->integer c)]
                 [piece (cond
                          [(= code 34) "\\\""]
                          [(= code 92) "\\\\"]
                          [(= code 10) "\\n"]
                          [(= code 13) "\\r"]
                          [(= code 9) "\\t"]
                          [(or (< code 32) (= code 127))
                            (let ([digits "0123456789abcdef"])
                              (string-append
                                "\\x"
                                (if (< code 16)
                                    (string (string-ref digits code))
                                    (string (string-ref digits (quotient code 16))
                                            (string-ref digits (modulo code 16))))
                                ";"))]
                          [else (string c)])])
            (loop (+ i 1) (cons piece pieces)))))))

;; Elements of a vector/bytevector, space separated.  One walker over an accessor rather
;; than one per type: the two differ only in their ref and length procedures.
(define (render-seq* v i n ref loose)
  (if (>= i n)
      ""
      (string-append (render-node* (ref v i) loose)
                     (if (< (+ i 1) n) " " "")
                     (render-seq* v (+ i 1) n ref loose))))
;; A character as BOTH readers accept it: Chez's `read` (the driver's artifact-reuse
;; path) and Emit's in-language reader (`rd-char`, lib/emit/internal.sld).  Printable
;; ASCII goes literally; the five names both spell identically are named; anything else
;; is an error rather than a rendering the other path cannot read back.
(define (render-char c) (render-char* c #f))

;; The ONE place the two modes diverge (design D4).  Strict mode raises, as it always
;; has, so an unrepresentable character cannot reach an artifact.  Loose mode spells it
;; `#\xHH` -- R7RS's own hex notation, chosen because a human reading a diagnostic will
;; recognize it, NOT because anything reads it back.
(define (render-char* c loose)
  (let ([k (char->integer c)])
    (cond
      [(= k 32) "#\\space"]
      [(= k 10) "#\\newline"]
      [(= k 9) "#\\tab"]
      [(= k 13) "#\\return"]
      [(= k 127) "#\\delete"]
      [(and (> k 32) (< k 127)) (string-append "#\\" (list->string (list c)))]
      [loose (string-append "#\\x" (number->string k 16))]
      [else (error 'render-datum
                   "character has no portable external representation for an artifact"
                   k)])))
(define (render-list-body p) (render-list-body* p #f))
(define (render-list-body* p loose)
  (let ([a (render-node* (car p) loose)] [d (cdr p)])
    (cond
      [(null? d) a]
      [(pair? d) (if (render-shared? d)
                     (string-append a " . " (render-node* d loose))
                     (string-append a " " (render-list-body* d loose)))]
      [else (string-append a " . " (render-node* d loose))])))

;; A short, BOUNDED name for a form in a diagnostic: its head keyword when it has one,
;; else the whole form rendered.  Bounded on purpose -- a rejected declaration may carry
;; the library's entire body (a `cond-expand` wrapping everything), and a diagnostic
;; that reprints it is unreadable.  Import specs are named in full instead (see
;; malformed-import-set): they are small by construction and the transform is the point.
(define (form-label f)
  (if (and (pair? f) (symbol? (car f))) (symbol->string (car f)) (render-datum f)))

;; --- rejecting what the module front end does not implement ------------------
;; (change: module-frontend-diagnostics; issues #45, #18 item 3, #48, #49.)
;; Modules v0 drew its boundaries in the spec but built nothing that says no, so an
;; unsupported form was not rejected -- it was reclassified, and whatever the
;; reclassification broke second is what got reported: an import set became a library
;; NAME (reported as a missing manifest entry, or as an unresolved/cyclic import), an
;; unrecognized declaration became a body form (reported as an unbound variable), and a
;; misplaced define-library became an application over internal defines (reported as a
;; malformed body).  Each guard below sits exactly where the wrong assumption is made
;; (design D1) and raises the ordinary recoverable compile-time error the REPL already
;; catches, reports, and returns to the prompt from (design D6).

;; --- import sets (change: portable-library-surface, design D1/D2) -------------
;; The import-set transforms R7RS defines.  `rename` is an import set only HERE, in import
;; position, because `(rename internal external)` is an export specification in an
;; `export` declaration (module-frontend-diagnostics, design D4).
;;
;; These used to be rejected by name, so that a set was never misread as a library name.
;; They are now parsed instead -- by ONE parser, reached from both paths that turn an
;; import spec into a library name, the program path (collect-imports) and the library
;; path (parse-define-library), so a given form gets one meaning and one message
;; wherever it was written.
(define *import-set-keywords* (quote (only except prefix rename)))

(define (import-set-spec? spec)
  (and (pair? spec) (symbol? (car spec)) (memq (car spec) *import-set-keywords*) #t))

;; Does any element of XS satisfy P?  (The prelude has `andmap` but no `ormap`.)
(define (any-of? p xs) (and (pair? xs) (or (and (p (car xs)) #t) (any-of? p (cdr xs)))))

;; A malformed set is named whole: it is what the user typed and it is short.
(define (malformed-import-set spec)
  (error 'import (string-append "malformed import set: " (render-datum spec))))

;; Validate SPEC's shape and return the library it imports from.  A shape error is raised
;; HERE, before anything reads the spec as a library name -- which is the failure
;; module-frontend-diagnostics existed to prevent (a set reported as a missing manifest
;; entry).
(define (import-spec-library spec)
  (cond
    [(not (import-set-spec? spec)) spec]
    [(not (pair? (cdr spec))) (malformed-import-set spec)]
    [else
      (let ([inner (cadr spec)] [args (cddr spec)])
        (case (car spec)
          [(only except) (unless (and (list? args) (andmap symbol? args))
                           (malformed-import-set spec))]
          [(prefix) (unless (and (pair? args) (null? (cdr args)) (symbol? (car args)))
                      (malformed-import-set spec))]
          [else (unless (and (list? args)
                             (andmap (lambda (p)
                                       (and (list? p)
                                            (= (length p) 2)
                                            (symbol? (car p))
                                            (symbol? (cadr p))))
                                     args))
                  (malformed-import-set spec))])
        (import-spec-library inner))]))

;; The library names a list of import specs reaches, in first-occurrence order with no
;; repeats -- what every host resolves, registers, and initializes.  One library imported
;; through two sets is still ONE dependency.
(define (import-specs->libraries specs)
  (fold-left
    (lambda (acc s)
      (let ([l (import-spec-library s)]) (if (member l acc) acc (append acc (list l)))))
    '()
    specs))

;; The names an import set makes visible, as an alist (VISIBLE . ORIGINAL) over the names
;; NAMES the library publishes.  Pure: it never consults a table, so each transform is a
;; rewrite of the alist its inner set produced.  A name `only`, `except`, or `rename`
;; mentions that the inner set does not make visible is an error naming the whole set,
;; since a silent no-op there is almost always a typo.
(define (import-set-visible spec lib names)
  (define (absent n)
    (error 'import
           (string-append (symbol->string n)
                          " is not exported by "
                          (render-datum lib)
                          " in "
                          (render-datum spec))))
  (if (not (import-set-spec? spec))
      (map (lambda (n) (cons n n)) names)
      (let ([inner (import-set-visible (cadr spec) lib names)] [args (cddr spec)])
        (case (car spec)
          [(only) (for-each (lambda (n) (unless (assq n inner) (absent n))) args)
                  (filter (lambda (p) (memq (car p) args)) inner)]
          [(except) (for-each (lambda (n) (unless (assq n inner) (absent n))) args)
                    (filter (lambda (p) (not (memq (car p) args))) inner)]
          [(prefix)
            (let ([pre (symbol->string (car args))])
              (map (lambda (p)
                     (cons (string->symbol (string-append pre (symbol->string (car p))))
                           (cdr p)))
                   inner))]
          [else
            (for-each (lambda (r) (unless (assq (car r) inner) (absent (car r)))) args)
            (map (lambda (p)
                   (let ([r (assq (car p) args)]) (if r (cons (cadr r) (cdr p)) p)))
                 inner)]))))

;; Public builtin bindings come from the same declaration as generated sources.
(define (builtin-library-bindings lib) (library-builtin-surface lib))

;; The prelude-free compiler environment is deliberate. Ordinary import views
;; never consult this fallback, so hiding a public builtin remains effective.
(define (compiler-builtin-bindings)
  (append (builtin-library-bindings '(scheme base))
          (builtin-library-bindings '(emit base))
          (list (list '%advertised-features
                      'core
                      '(builtin core %advertised-features)
                      '%advertised-features))
          (map (lambda (n) (list n 'primitive (list 'builtin 'primitive n) n))
               *prims*)))

(define (library-body-bindings name tables)
  (append (import-tables->bindings tables)
          ;; Baked implementation units define the builtins rather than importing
          ;; themselves. Other libraries receive only public imports and raw backend
          ;; operators, which are never added to their public interface.
          (if (member name '((scheme base) (emit internal) (emit base)))
              (compiler-builtin-bindings)
              (map (lambda (n) (list n 'primitive (list 'builtin 'primitive n) n))
                   *prims*))))

;; The export TABLE an import set sees (design D2): the library's own table with every
;; public name filtered and renamed.  Downstream -- the environment, the macro
;; environment, the direct-call alist -- consumes it exactly as it consumes a real table,
;; so a set adds no code and changes no artifact.
;;   runtime rows   renamed; the mangled target is untouched, so a call still reaches the
;;                  same external global and the shake still keys on mangled names
;;   call rows      renamed in lockstep, because a call row is found by external name
;;   macro entries  the PUBLIC keyword is renamed or dropped.  An entry under a
;;                  registry-only keyword is a private macro a template reaches, and it
;;                  is kept whatever the set says: `resolve-exported-macros` already
;;                  rewrote every sibling a template mentions to such a keyword, so a kept
;;                  macro written on top of a hidden one still expands.
(define (import-set-table spec table)
  (let* ([lib (car table)]
         [rows (cadr table)]
         [h (table-ct-half table)]
         [public-macros (ct-public-macros h)]
         [published
           (append (map car rows) (map car public-macros) (map car (ct-bindings h)))]
         [visible (import-set-visible spec lib published)])
    (define (renamed original)
      (filter (lambda (x) x)
              (map (lambda (p) (and (eq? (cdr p) original) (car p))) visible)))
    (define (rename-rows rs)
      (apply append
             (map (lambda (r) (map (lambda (n) (cons n (cdr r))) (renamed (car r))))
                  rs)))
    (define transformed-public (rename-rows public-macros))
    (define reserved
      (append (map car transformed-public) (map car (ct-private-macros h))))
    (define hidden
      (map-lr (lambda (m)
                (let ([key (if (memq (car m) (map car transformed-public))
                               (private-macro-key (car m) reserved)
                               (car m))])
                  (set! reserved (cons key reserved))
                  (cons key (cdr m))))
              (ct-private-macros h)))
    (export-table-datum lib
                        (rename-rows rows)
                        (rename-rows (caddr table))
                        (make-ct-half (append transformed-public hidden)
                                      (ct-own-refs h)
                                      (ct-foreign-refs h)
                                      (rename-rows (ct-bindings h))
                                      (map car transformed-public)))))

;; The tables a unit compiles against, given its import SPECS and the tables its host
;; resolved, one per library.  A unit whose imports are all bare names gets TABLES back
;; untouched, so everything that compiled before emits the same bytes.  Otherwise each
;; table is replaced, in place, by one derived table per spec naming its library -- so a
;; library imported through two sets contributes both views, and a table no spec names
;; (a program's implicit (scheme base)) is kept whole.  Order is the hosts' order, which
;; is what overlapping imports' first-import-wins precedence reads (design D5).
(define (apply-import-specs specs tables)
  (if
    (not (any-of? import-set-spec? specs))
    tables
    (apply
      append
      (map
        (lambda (t)
          (let ([mine (filter (lambda (s) (equal? (import-spec-library s) (car t)))
                              specs)])
            (if (null? mine) (list t) (map (lambda (s) (import-set-table s t)) mine))))
        tables))))

;; Does SPECS import (scheme base) through a set?  Then that set is the program's whole
;; view of it and the implicit import contributes no bindings (design D3).
(define (scheme-base-import-set? specs)
  (any-of?
    (lambda (s)
      (and (import-set-spec? s) (equal? (import-spec-library s) (quote (scheme base)))))
    specs))

;; The `[else]` arm of parse-define-library's declaration `cond`.  It used to cons the
;; declaration onto the body, which is how `(cond-expand (else (begin (define (f x) x))))`
;; came to report "export of a name the library does not define f".
;;
;; There is no longer a second arm for "recognized but unsupported" (change:
;; library-include-declarations, issue #18): all seven R7RS declarations are implemented,
;; so anything else is a mistake in the source rather than a feature being waited on.  The
;; wording that arm carried moved to the one R7RS form still refused by name -- a
;; `(library ...)` feature requirement (design D8).
(define (reject-library-declaration d)
  (error 'define-library
         (string-append (form-label d)
                        " is not a library declaration -- a declaration is"
                        " (export ...), (import ...), (begin ...), (include ...),"
                        " (include-ci ...), (include-library-declarations ...)"
                        " or (cond-expand ...)")))

;; --- the four SPLICING library declarations (change: library-include-declarations,
;; issue #18) -----------------------------------------------------------------
;; `include`, `include-ci`, `include-library-declarations`, and `cond-expand` each produce
;; MORE declarations or MORE body forms before any other machinery runs, so they are
;; expanded away in one recursive pre-pass (design D1) and the parse loop below still sees
;; exactly three declaration kinds.  Running before that loop is what makes an `import`
;; arriving through a `cond-expand` clause reach the same import-set parser as one
;; written in place.

;; The feature identifiers this implementation advertises (design D7).  R7RS forbids
;; advertising a feature that is not provided, so this list is short and each absence is
;; deliberate:
;;   exact-closed   -- NO: fixnum overflow TRAPS rather than promoting to a bignum
;;                    (change: fixnum-overflow-trap), so `*` on exact inputs may produce no
;;                    value at all, which is not what the identifier promises.
;;   full-unicode   -- NO: strings are codepoint-indexed, but the character predicates are
;;                    ASCII-only.
;;   ratios, exact-complex -- NO: no such numbers.
;;   posix/darwin/x86-64/lp64/little-endian... -- NOT YET: these describe the TARGET, and
;;                    resolving them against the host would be a lie the moment cross
;;                    compilation exists.  They want deriving from the target header.
;;   emit-<version> -- NOT YET: there is no version to name until the first tag.
;;
;; The SRFIs below are provided natively, and each was added only after a test showed the
;; SRFI's specified behavior (change: portable-library-surface, design D11; the cases are
;; `srfi-*` in test/import-set-tests.sh).  An identifier says the FEATURE is present; it
;; does not promise a `(srfi N)` library, which is what `(library (srfi N))` asks:
;;   srfi-0   cond-expand, in every R7RS position
;;   srfi-6   string ports: open-input-string, open-output-string, get-output-string
;;   srfi-9   define-record-type
;;   srfi-16  case-lambda, from (scheme case-lambda)
;;   srfi-23  error
;;   srfi-30  nested #| ... |# block comments
;;   srfi-39  make-parameter and parameterize, converter included
;;   srfi-62  #; datum comments
;;   srfi-87  => in case clauses
;; And deliberately absent:
;;   srfi-2 (and-let*), srfi-8 (receive) -- NO: not provided; a portable package's own
;;                    fallback must be selected for them.
;; One declaration, consulted by every compilation path and by `features`, so a feature
;; requirement cannot answer differently depending on who is compiling.
(define *advertised-features*
  (quote (r7rs emit
               ieee-float
               full-unicode
               srfi-0
               srfi-6
               srfi-9
               srfi-16
               srfi-23
               srfi-30
               srfi-39
               srfi-62
               srfi-87)))

;; The R7RS Appendix B platform identifiers -- `posix`, the operating system, and the
;; architecture (change: r7rs-small-alignment, design D12).  They describe the machine,
;; so the core cannot know them: each host sets them once at startup, the native
;; entries from the runtime (`%platform-features`) and the Chez driver from Chez's
;; `machine-type`.  A standalone executable's `features` asks its own runtime the same
;; question, and Emit has no cross-compilation, so the two answers agree.
(define *platform-features* '())
(define (set-platform-features! names) (set! *platform-features* names))

;; --- (library NAME) requirements (change: portable-library-surface, design D6) ------
;; `(library NAME)` holds exactly when importing NAME in this compilation would resolve
;; it.  The core does no resolution -- the hosts own the manifests and library roots -- so
;; the answer comes from the host, by one of two routes:
;;
;;   a PREDICATE  a host whose resolver is Scheme in the same process installs one
;;                (set-library-predicate!) and is asked directly: the Chez driver.
;;   an ANSWER    a host whose resolver is on the other side of the mode protocol (the
;;   TABLE        binary's C++) cannot be called back mid-compile.  A requirement it has not
;;                answered yet is recorded as PENDING and taken as false for now; the host
;;                collects the pending names after an imports query (mode 23), resolves
;;                them with the resolver `import` uses, submits the answers (mode 24), and
;;                asks again until nothing is pending.  Compilation runs only after that,
;;                so it always reads a real answer -- see library-available?.
;;
;; A baked member is available without asking: it IS the implementation, and the baked
;; set itself is compiled with no host at all (library-include-declarations, design D12).
(define (no-library-predicate name) (quote unknown))
(define *library-predicate* no-library-predicate)
(define (set-library-predicate! p) (set! *library-predicate* p))

;; ((NAME . #t-or-#f) ...), submitted by the host.  Rides the REPL session state.
(define *library-answers* (quote ()))
;; NAMEs asked about and not answered, newest first.
(define *library-pending* (quote ()))
;; Only an imports query may leave a requirement pending; anywhere else a missing answer
;; means a host skipped the settle step, which must not quietly pick the other clause.
(define *library-questions-open?* #f)
;; Every (NAME . answer) consulted since the last reset: what the artifact cache records
;; beside a unit's included files (design D7).
(define *library-answers-used* (quote ()))
(define (reset-library-answers-used!) (set! *library-answers-used* (quote ())))
(define (library-answers-used) (reverse *library-answers-used*))

(define (add-library-answers! answers)
  (for-each (lambda (a)
              (set! *library-answers* (cons a *library-answers*))
              (set! *library-pending*
                (filter (lambda (n) (not (equal? n (car a)))) *library-pending*)))
            answers))

;; A library name is a non-empty proper list of symbols and exact nonnegative integers.
(define (library-name-datum? x)
  (and (pair? x)
       (list? x)
       (andmap (lambda (c) (or (symbol? c) (and (integer? c) (exact? c) (>= c 0)))) x)))

(define (library-available? name)
  (let ([answer
          (if (baked-member? name)
              #t
              (let ([p (*library-predicate* name)])
                (if (not (eq? p (quote unknown)))
                    p
                    (let ([a (assoc name *library-answers*)])
                      (cond
                        [a (cdr a)]
                        [*library-questions-open?*
                          (unless (member name *library-pending*)
                            (set! *library-pending* (cons name *library-pending*)))
                          #f]
                        [else (error 'cond-expand
                                     (string-append
                                       (render-datum (list (quote library) name))
                                       " was not answered before compilation -- this "
                                       "compiler host must settle library requirements "
                                       "first"))])))))])
    (unless (assoc name *library-answers-used*)
      (set! *library-answers-used* (cons (cons name answer) *library-answers-used*)))
    answer))

;; Is a cond-expand feature requirement satisfied?  Identifiers, `and`, `or`, `not`, and
;; `(library NAME)`, answered by the host's resolver (above).  It used to be REFUSED
;; (library-include-declarations, design D8), because a wrong answer silently selects
;; the other clause; the answer now comes from the resolver `import` itself uses.
(define (feature-requirement-met? req)
  (cond
    [(symbol? req) (or (mem? req *advertised-features*) (mem? req *platform-features*))]
    [(and (pair? req) (eq? (car req) 'and)) (features-all-met? (cdr req))]
    [(and (pair? req) (eq? (car req) 'or)) (features-any-met? (cdr req))]
    [(and (pair? req) (eq? (car req) 'not))
      (if (and (pair? (cdr req)) (null? (cddr req)))
          (not (feature-requirement-met? (cadr req)))
          (error 'cond-expand
                 (string-append "(not ...) takes exactly one feature requirement: "
                                (render-datum req))))]
    [(and (pair? req) (eq? (car req) 'library))
      (if (and (pair? (cdr req)) (null? (cddr req)) (library-name-datum? (cadr req)))
          (library-available? (cadr req))
          (error 'cond-expand
                 (string-append "(library ...) takes exactly one library name: "
                                (render-datum req))))]
    [else (error 'cond-expand
                 (string-append "not a feature requirement: " (render-datum req)))]))

(define (features-all-met? reqs)
  (or (null? reqs)
      (and (feature-requirement-met? (car reqs)) (features-all-met? (cdr reqs)))))

(define (features-any-met? reqs)
  (and (pair? reqs)
       (or (feature-requirement-met? (car reqs)) (features-any-met? (cdr reqs)))))

;; The declarations a `cond-expand` contributes: those of the FIRST clause whose
;; requirement holds, or of a trailing `else`.  No clause and no `else` contributes
;; nothing, which is R7RS's answer and not an error.
(define (cond-expand-declarations clauses)
  (cond
    [(null? clauses) (quote ())]
    [(not (pair? (car clauses)))
      (error 'cond-expand
             (string-append
               "not a clause: "
               (render-datum (car clauses))
               " -- a clause is (<feature requirement> <declaration> ...)"))]
    [(eq? (car (car clauses)) 'else)
      (if (null? (cdr clauses))
          (cdr (car clauses))
          (error 'cond-expand "an else clause must be the last clause"))]
    [(feature-requirement-met? (car (car clauses))) (cdr (car clauses))]
    [else (cond-expand-declarations (cdr clauses))]))

;; --- the injected source reader (design D2, D3) ------------------------------
;; The core performs NO I/O.  A host installs a reader and the core splices what it is
;; handed -- the same shape the `dump` side-channel uses, and the only shape that keeps
;; the Chez driver, which cannot EVALUATE the `%`-ops a file read needs (see src/dump.ss
;; for the same argument about the stage dumper).
;;
;; The protocol is  (reader WHO FILENAME BASE) -> (TOKEN . FORMS):
;;   WHO       the declaration that named the file, for the host's diagnostic
;;   FILENAME  the string as written in the source; the core never joins, splits, or
;;             normalizes it -- resolution belongs to the path (design D3)
;;   BASE      the TOKEN of the file the declaration appeared in, or #f for the source the
;;             host itself submitted; this is what makes a nested include resolve beside
;;             ITS OWN file (design D5)
;;   TOKEN     the path's opaque identity for the file it read (its resolved path).  The
;;             core only passes it back as a BASE and compares it for the cycle check
;;             below -- it is never interpreted here.
(define (no-include-reader who filename base)
  (error who
         (string-append "this compiler host installed no source reader, so "
                        (render-datum filename)
                        " cannot be included")))

(define *include-reader* no-include-reader)
(define (set-include-reader! r) (set! *include-reader* r))

;; Read one file named by an include-family declaration.  STACK is the tokens of the files
;; currently being expanded: meeting one again is a cycle, which is named rather than
;; followed (design D9).  It is the STACK, not every file ever read, so including the same
;; file from two different places stays legal.
(define (read-included who filename base stack)
  (if (string? filename)
      (let ([res (*include-reader* who filename base)])
        (if (mem-token? (car res) stack)
            (error who
                   (string-append "include cycle: "
                                  (render-datum (car res))
                                  " includes itself, through "
                                  (render-token-chain stack)))
            ;; Every include written anywhere in this file resolves beside it, however
            ;; deep in a body the expander later finds it (design D9).
            (begin (note-include-origins! (cdr res) (cons (car res) stack)) res)))
      (error who
             (string-append "a filename must be a string: " (render-datum filename)))))

(define (mem-token? tok stack)
  (and (pair? stack) (or (string=? tok (car stack)) (mem-token? tok (cdr stack)))))

(define (render-token-chain stack)
  (if (null? stack)
      "the library source"
      (if (null? (cdr stack))
          (render-datum (car stack))
          (string-append (render-datum (car stack))
                         " <- "
                         (render-token-chain (cdr stack))))))

;; --- include-ci: case folding is the READER's, not the core's -----------------
;; It used to be here: `fold-datum-case` walked the forms the reader had returned, so that
;; Chez's `read` and Emit's reader could not fold differently (library-include-declarations
;; design D6).  That single implementation was guaranteeing the WRONG answer.  R7RS 7.1.1
;; makes the characters between vertical bars the symbol's name literally, and after
;; reading, `|MixedCase|` and `MixedCase` are one interned symbol -- so a fold placed here
;; hit both, and no walk over returned forms can be made right (GitHub issue #61).
;;
;; Folding therefore moved into tokenization, where the bars are still visible, and each
;; host asks for it with what it already has (change: reader-token-path, design D3): the
;; core hands the include reader the declaration that asked, so `include-ci` is
;; distinguishable at the host with no protocol change.  src/include-reader.ss calls
;; `read-all-from-string-ci`; src/compile.ss reads under Chez's `case-sensitive`.
;;
;; What replaces D6's by-construction guarantee is a fixture, which is the regime path
;; resolution and cycle detection in this same file already live under.  The fold also
;; reaches further than it used to: `fold-datum-case` had arms for symbols and pairs and
;; returned everything else unchanged, so a symbol inside a `#(...)` vector literal was
;; never folded at all.
;;
;; --- the pre-pass itself (design D1) -----------------------------------------
;; DS -> a list of declarations that are only (export ...), (import ...), (begin ...).
;; BASE is the token of the file DS was read from (#f for the path's own source), STACK the
;; tokens of the files currently being expanded.
(define (expand-library-declarations ds base stack)
  (if (null? ds)
      (quote ())
      (append (expand-library-declaration (car ds) base stack)
              (expand-library-declarations (cdr ds) base stack))))

(define (expand-library-declaration d base stack)
  (cond
    [(not (and (pair? d) (symbol? (car d)))) (reject-library-declaration d)]
    [(memq (car d) (quote (export import))) (list d)]
    ;; A body's own top-level include and cond-expand forms splice too (change:
    ;; portable-library-surface), with this declaration's file as their base.
    [(eq? (car d) 'begin)
      (list (cons 'begin (splice-toplevel-forms (cdr d) base stack)))]
    [(eq? (car d) 'cond-expand)
      (expand-library-declarations (cond-expand-declarations (cdr d)) base stack)]
    ;; Declarations, so the splice is re-expanded -- an included file may itself include,
    ;; cond-expand, export, or import.  This is the only arm that recurses through a file,
    ;; and so the only one that can build a cycle.
    [(eq? (car d) 'include-library-declarations)
      (expand-included-declarations (cdr d) base stack)]
    ;; Body forms, spliced as if written in a `begin` here.  An `include` or `cond-expand`
    ;; at the top of an included body file is spliced in turn (included-body-forms), and
    ;; one deeper in a body is left for the expander (change: portable-library-surface).
    [(eq? (car d) 'include)
      (list (cons 'begin (included-body-forms 'include (cdr d) base stack)))]
    ;; No fold flag: `who` travels to the path, which reads case-insensitively itself.
    [(eq? (car d) 'include-ci)
      (list (cons 'begin (included-body-forms 'include-ci (cdr d) base stack)))]
    [else (reject-library-declaration d)]))

(define (expand-included-declarations filenames base stack)
  (if (null? filenames)
      (quote ())
      (let ([res
              (read-included 'include-library-declarations (car filenames) base stack)])
        (append (expand-library-declarations (cdr res) (car res) (cons (car res) stack))
                (expand-included-declarations (cdr filenames) base stack)))))

;; The forms of each named file, in the order the filenames appear, with every top-level
;; include and cond-expand among them spliced too (change: portable-library-surface).
;; WHO reaches the path through read-included, and the path is what folds for include-ci.
(define (included-body-forms who filenames base stack)
  (if (null? filenames)
      (quote ())
      (let* ([res (read-included who (car filenames) base stack)] [tok (car res)])
        (append (splice-toplevel-forms (cdr res) tok (cons tok stack))
                (included-body-forms who (cdr filenames) base stack)))))

;; --- include and cond-expand outside declarations (change: portable-library-surface) --
;; R7RS 4.1.7 and 4.2.1 make `include`, `include-ci`, and `cond-expand` forms usable
;; anywhere a definition or expression may appear, not only as library declarations.

;; `splicing-form?` is the expander's (src/passes/expand.ss), which needs it on its own.

;; FORMS with every TOP-LEVEL splicing form replaced by what it contributes, recursively
;; (design D8).  This is the splice a program's top level, a REPL input, a library
;; `begin`, and an included body file all get: an included file's forms are spliced
;; with its own token as their base, so a nested include resolves beside that file.
(define (splice-toplevel-forms forms base stack)
  (if (null? forms)
      (quote ())
      (append (splice-toplevel-form (car forms) base stack)
              (splice-toplevel-forms (cdr forms) base stack))))

(define (splice-toplevel-form f base stack)
  (cond
    [(not (splicing-form? f)) (list f)]
    [(eq? (car f) 'cond-expand)
      (splice-toplevel-forms (cond-expand-declarations (cdr f)) base stack)]
    [else (included-body-forms (car f) (cdr f) base stack)]))

;; --- where an include deeper inside a form was written (design D9) ------------
;; An `include` in a lambda body is reached by the EXPANDER, long after the file it was
;; written in was read -- and by then forms carry no record of where they came from.  So
;; whenever forms are read, each include-headed subform is noted here against the stack
;; of files it was read from (innermost first), keyed by the pair's identity.  The
;; expander looks a form up and resolves beside the file at the top of its stack; a form
;; rebuilt by a macro template is not found and resolves against the source home.
;;
;; Entries are never removed.  They are keyed by identity, so a stale entry cannot
;; answer for a different form, and there is one per include-headed subform of a file
;; actually read -- a handful per unit.  Clearing them per unit would be wrong, besides:
;; the Chez driver parses every library in a closure before it compiles any of them.
(define *include-origins* (quote ()))

(define (note-include-origins! x stack)
  (when (pair? x)
    (cond
      [(memq (car x) (quote (quote quasiquote))) (if #f #f)]
      [else (when (memq (car x) (quote (include include-ci)))
              (set! *include-origins* (cons (cons x stack) *include-origins*)))
            (let loop ([p x])
              (when (pair? p) (note-include-origins! (car p) stack) (loop (cdr p))))])))

(define (include-origin form)
  (let ([e (assq form *include-origins*)]) (if e (cdr e) (quote ()))))

;; The source a unit's OWN forms came from, as an include token.  The core is handed text,
;; not a path, so the host says where that text lives -- the same source home the include
;; reader resolves a #f base against.  Asked when the unit is PARSED, because a host may
;; parse several units before compiling any (the Chez driver does), and the home has
;; moved on by the time a body is expanded.  A host that installs nothing gets #f, and
;; its includes resolve against whatever home is current.
(define (no-source-home) #f)
(define *source-home-reader* no-source-home)
(define (set-source-home-reader! r) (set! *source-home-reader* r))

;; Note the include-headed subforms of a unit's own FORMS against its source home.
(define (note-unit-include-origins! forms)
  (let ([home (*source-home-reader*)])
    (when (and home (any-include-subform? forms))
      (note-include-origins! forms (list home)))))

;; A cheap pre-check so a unit with no include anywhere -- nearly all of them, the
;; compiler's own source included -- is walked once without allocating.
(define (any-include-subform? x)
  (and (pair? x)
       (not (memq (car x) (quote (quote quasiquote))))
       (or (and (memq (car x) (quote (include include-ci))) #t)
           (let loop ([p x])
             (and (pair? p) (or (any-include-subform? (car p)) (loop (cdr p))))))))

;; Splice the include and cond-expand forms of a BODY (design D9): a lambda, let-family,
;; or define body, as the expander reaches it.  BOUND is the expander's set of lexically
;; bound names -- a local binding of the keyword shadows it -- and MACRO? says whether a
;; head names a macro in scope, which shadows it too.  Each include resolves beside the
;; file it was written in (include-origin); spliced forms are spliced again, so an
;; included file's own body-level includes and cond-expands are honored.
(define (splice-body-forms forms bound macro?)
  (if (null? forms)
      (quote ())
      (let ([f (car forms)])
        (append
          (if (and (splicing-form? f) (not (memq (car f) bound)) (not (macro? (car f))))
              (splice-body-forms (body-splice-contribution f) bound macro?)
              (list f))
          (splice-body-forms (cdr forms) bound macro?)))))

(define (body-splice-contribution f)
  (if (eq? (car f) 'cond-expand)
      (cond-expand-declarations (cdr f))
      (let* ([stack (include-origin f)] [base (and (pair? stack) (car stack))])
        (let loop ([names (cdr f)])
          (if (null? names)
              (quote ())
              (let ([res (read-included (car f) (car names) base stack)])
                (append (cdr res) (loop (cdr names)))))))))

;; Does any of FORMS declare a library?  Used only to tell a MISPLACED define-library
;; from a source that has none.
(define (any-define-library-form? forms)
  (cond
    [(null? forms) #f]
    [(define-library-form? (car forms)) #t]
    [else (any-define-library-form? (cdr forms))]))

;; A define-library is compiled as a library unit only where a library unit is what the
;; path produces: as the sole top-level form of a source (single-define-library).  Where
;; that does not hold, say so -- ordinary expression parsing knows no `define-library`
;; form, so it reads one as an application whose operands are internal defines and
;; reports `internal defines with no following body expression ?`, a message about an
;; artifact of the misparse (issue #49).
(define (check-library-position forms)
  (when (and (not (single-define-library forms)) (any-define-library-form? forms))
    (error 'define-library
           (string-append "a define-library must be the only form in its source: "
                          (render-datum (library-form-name forms))))))

;; The name of the first define-library among FORMS (for the diagnostic above).
(define (library-form-name forms)
  (cond
    [(null? forms) (quote ())]
    [(define-library-form? (car forms)) (cadr (car forms))]
    [else (library-form-name (cdr forms))]))

;; An export spec is either a bare name `n` or a rename `(rename internal external)`
;; (change: module-generalize).  Normalize each to a pair (external . internal): the
;; external name is what importers see (the export-table key); the internal name is
;; what the library defines and what the emitted symbol is based on.  A bare name is
;; (n . n).  The symbol is ALWAYS the internal name, so rename is pure table
;; indirection with no new emission logic.
(define (normalize-export spec)
  (if (pair? spec)                    ; (rename internal external)
      (cons (caddr spec) (cadr spec)) ; (external . internal)
      (cons spec spec)))              ; bare: external == internal

;; (define-library (name ...) decl ...)
;;   -> (list name imported-libraries exports body-forms import-specs).
;; decls: (export spec ...) | (import set ...) | (begin form ...).  Anything else is
;; REJECTED by name (reject-library-declaration) rather than absorbed into the body --
;; the `[else]` arm used to cons it on, which is what made an unsupported declaration
;; surface as somebody else's error (change: module-frontend-diagnostics, #18 item 3).
;; Each export is normalized to an (external . internal) pair (see normalize-export).
;; Each import spec is parsed here (import-specs->libraries), so EVERY caller of this
;; parser -- the batch paths, the REPL's library loader, the driver -- reads an import set
;; identically.  The second element is the LIBRARIES the specs reach, which is what every
;; host resolves; the fifth is the specs themselves, which only the compile consults
;; (apply-import-specs, change: portable-library-surface).  Hosts pass the fifth as
;; compile-library's IMPORTS argument (dl-import-specs).
;;
;; The four SPLICING declarations are expanded away first (change:
;; library-include-declarations, design D1), so the loop below still handles exactly three
;; kinds and an import that arrived through an `include-library-declarations` file or a
;; `cond-expand` clause is parsed by the same code as one written in place.
(define (parse-define-library form)
  (note-unit-include-origins! form)
  (let ([name (cadr form)])
    (let loop ([ds (expand-library-declarations (cddr form) #f (quote ()))]
               [imps '()]
               [exps '()]
               [body '()])
      (if (null? ds)
          (let ([specs (reverse imps)])
            (list name
                  (import-specs->libraries specs)
                  (reverse exps)
                  (reverse body)
                  specs))
          (let ([d (car ds)])
            (cond
              [(and (pair? d) (eq? (car d) 'export))
                (loop (cdr ds)
                      imps
                      (append (reverse (map normalize-export (cdr d))) exps)
                      body)]
              [(and (pair? d) (eq? (car d) 'import))
                (loop (cdr ds) (append (reverse (cdr d)) imps) exps body)]
              [(and (pair? d) (eq? (car d) 'begin))
                (loop (cdr ds) imps exps (append (reverse (cdr d)) body))]
              [else (reject-library-declaration d)]))))))

;; The import specs of a parsed define-library, as written (see parse-define-library).
(define (dl-import-specs dl) (cadr (cdddr dl)))

;; Split a program's top-level forms into (list imported-libs runtime-forms import-specs);
;; each imported-lib is a library name like (mylib), reached from the specs by the same
;; parser the library path uses, so one form gets one meaning and one message on both.
;;
;; A program's top-level include and cond-expand forms are spliced FIRST (change:
;; portable-library-surface, design D8), so an `import` one contributes is an ordinary
;; import -- on every path, since every path that asks a program for its imports asks here.
(define (collect-imports forms0)
  (note-unit-include-origins! forms0)
  (let loop ([fs (splice-toplevel-forms forms0 #f (quote ()))] [imps '()] [rt '()])
    (cond
      [(null? fs) (let ([specs (reverse imps)])
                    (list (import-specs->libraries specs) (reverse rt) specs))]
      [(import-form? (car fs))
        (loop (cdr fs) (append (reverse (cdr (car fs))) imps) rt)]
      [else (loop (cdr fs) imps (cons (car fs) rt))])))

;; Normalize a library body: replace each `(define-record-type ...)` with the
;; (define <name> <init>) forms its group lowers to, spliced in place (change:
;; library-body-declarations, issue #16, design D2).  This calls the SAME
;; `record-type-bindings` that `collect-toplevel` splices for a program
;; (src/parse.ss), so a library handles the form the way a program already does
;; rather than a second way -- and no record form reaches `repl-lower-form*`'s
;; generation-mangling arm, which would give a unit's record bindings `pt-x.g0`
;; instead of the plain name the export table mangles.
;;
;; The descriptor's name is a gensym, so it must be identical in the whole and the
;; pruned compile: this runs after `reset-counter!` over the same body list in both,
;; so the counter is in the same state when it is reached.
;;
;; Everything downstream therefore sees only defines and commands.
(define (splice-record-types forms)
  (let loop ([fs forms] [acc (quote ())])
    (cond
      [(null? fs) (reverse acc)]
      [(record-type-form? (car fs))
        (loop (cdr fs)
              (fold-left (lambda (a b) (cons (list 'define (car b) (cadr b)) a))
                         acc
                         (record-type-bindings (car fs))))]
      [else (loop (cdr fs) (cons (car fs) acc))])))

;; A body form's defined name, or #f when it defines none -- a COMMAND (change:
;; library-body-declarations).  After splice-record-types those are the only two cases.
(define (body-form-name f) (and (define-form? f) (car (normalize-define f))))

;; The dump tag for one body form: its name, or a positional tag for a command, which
;; has none.  `i` is the form's position in the unit's body, so a command's tag reads
;; the same in the whole and the pruned compile (a command is never pruned).
(define (body-form-tag nm i)
  (if nm (symbol->string nm) (string-append "command " (number->string i))))

;; Expand + lower ONE of a library's top-level body forms, with every stage of its own
;; lowering observable and tagged (change: emit-dump-stages -- `compile-library` took a
;; `dump` but never used it, so libraries dumped nothing on any host).  Order of effects
;; is unchanged: expand, then lower, then narrate.
(define (unit-def-lcode env f macro-env known unit dump i)
  (unit-lcode-tagged env
                     (expand-unit-form f macro-env known)
                     unit
                     dump
                     (body-form-tag (body-form-name f) i)
                     (and (define-form? f) #t)))

;; The shared tail: lower one already-expanded unit form, narrating its parse+rename
;; result and each mid-pipeline stage under a `define <name>` tag.
(define (unit-lcode-tagged env form unit dump name definition?)
  (let* ([d (dump-tagged dump (string-append (if definition? "define " "") name))]
         [il (repl-lower-form* env form #f)])
    (d "parse+rename" il)
    (unit-lcode il unit d definition?)))

;; expand one top-level form (define init, or a bare expression) against macro-env
(define (expand-unit-form f macro-env known)
  (if (and (pair? f) (eq? (car f) 'define))
      (let ([nd (normalize-define f)])
        `(define ,(car nd) ,(expand (cadr nd) macro-env known)))
      (expand f macro-env known)))

;; lower one core-IL expression for a unit named `unit` (code labels get @"L:..").
;; `definition?` (second optional, default #t) distinguishes a top-level DEFINITION
;; from a COMMAND; only the former's `global-set!` is an initializer entitled to the
;; stable, name-derived code label (change: library-body-declarations).
(define (unit-lcode il unit . opt)
  (lcode-passes il
                unit
                (if (pair? opt) (car opt) no-dump)
                (or (null? opt) (null? (cdr opt)) (cadr opt))))

;; A per-form view of a dumper (design D8): tag every stage NAME this dumper is given,
;; so the stages of a pass that runs once per top-level form can be told apart --
;; `;; ==== after convert-closures [define fact] ====`.  Carrying the tag in the stage
;; string keeps the dump protocol at (stage form), so it works with ANY dumper: the
;; in-language one, and the Chez driver's two-argument `dump` unchanged.  Pure Scheme
;; with no %-ops, so this stays host-agnostic (change: emit-dump-stages).
(define (dump-tagged dump tag)
  (if (eq? dump no-dump)
      no-dump ; nothing to narrate: no allocation
      (lambda (stage form) (dump (string-append stage " [" tag "]") form))))

;; The mid-pipeline pass sequence shared by both per-form back halves, with each stage
;; observable (change: emit-dump-stages).  Named stages match `compile-forms`, so one
;; splitter reads a dump from any path; `dump` is `no-dump` in every caller that is not
;; narrating, which makes this exactly the old one-liner.
(define (lcode-passes il unit dump definition?)
  (let* ([a (recognize-let il)]
         [b (convert-assignments a)]
         [s (simplify b)]
         [c (convert-closures s)]
         [d (lower-program c unit definition?)])
    (dump "recognize-let" a)
    (dump "convert-assignments" b)
    (dump "simplify" s)
    (dump "convert-closures" c)
    (dump "lower" d)
    d))

;; An import environment is an alist external-name -> mangled-symbol, built from a
;; list of imported libraries' export tables (each `(name ((ext . mangled) ...) calls)`,
;; as returned by compile-library).  The mangled string is interned to a symbol so
;; resolution can emit it as a (global-ref sym); because that symbol is already
;; unit-qualified (`b:add1`), emit does not re-mangle it and it becomes an external
;; global.  Shared by compile-library (transitive lib->lib imports) and
;; compile-program-with-imports (change: module-generalize).
(define (import-tables->env-alist import-tables)
  (append
    (map (lambda (p) (cons (car p) (string->symbol (cdr p))))
         (apply append (map cadr import-tables)))
    ;; Contextual expansion has already selected the owner's identity. Keep
    ;; those targets addressable as well as each public import spelling.
    (map (lambda (p) (let ([target (string->symbol (cdr p))]) (cons target target)))
         (apply append (map cadr import-tables)))
    ;; ...plus the bindings an imported macro's template reaches (change:
    ;; library-macro-export, design D7).  These are keyed by the ALREADY-MANGLED symbol
    ;; the exporting library resolved the template to, mapping to itself, so a template's
    ;; reference lowers as (global-ref mylib:helper) and -- being unit-qualified -- emits
    ;; as an `external global`, exactly as an ordinary imported name does.  They are not
    ;; public API: the key is a spelling no user writes, so nothing new is in scope under
    ;; a name the importer could have meant.
    (map (lambda (s) (cons s s)) (import-tables->macro-refs import-tables))))

;; --- a library's compile-time interface (change: library-macro-export, design D1) ---
;; An export table is `(NAME <runtime-rows> <call-rows> [<compile-time-half>])` and the
;; fourth field, when present, is
;;
;;     ((<entry> ...) (<own-internal-name> ...) ("<foreign-mangled>" ...))
;;
;; Current interfaces append `(binding-context-v2 builtin-bindings public-macro-names)`
;; to this half. Entries retain contextual transformer origins and finite binding
;; contexts; public keyword spelling is independent of private registry keys.
;; <own-refs> are THIS unit's internal names the
;; templates reach (the tree-shake wants internal names, design D6); <foreign-refs> are
;; other units' mangled symbols, as strings, matching the runtime rows' convention.
;;
;; The field is OPTIONAL in both directions.  A table written before this change has three
;; fields and remains readable when runtime-only. Insufficient legacy macro context
;; requires rebuilding. A builtin-only interface may retain its two-field extension.
(define (make-ct-half macros own-refs foreign-refs . opt)
  (let ([bindings (if (pair? opt) (car opt) '())]
        [public
          (if (and (pair? opt) (pair? (cdr opt)))
              (cadr opt)
              (map car (filter (lambda (m) (not (unit-qualified? (car m)))) macros)))])
    (if
      (and (null? bindings) (null? macros) (null? public))
      (list macros own-refs foreign-refs)
      (list macros own-refs foreign-refs (list 'binding-context-v2 bindings public)))))
(define (ct-half-empty? h)
  (and (null? (ct-macros h))
       (null? (ct-own-refs h))
       (null? (ct-foreign-refs h))
       (null? (ct-bindings h))))

;; An export table, with the compile-time interface appended only when there is one.  A
;; library that exports no macro therefore writes the three-field datum it always wrote,
;; so every `.exports` in an existing build tree is byte-identical after this change and
;; the format's two shapes are the same tolerance the stale-artifact case needs anyway.
(define (export-table-datum name rows calls ct-half)
  (if (ct-half-empty? ct-half) (list name rows calls) (list name rows calls ct-half)))
(define (table-ct-half t) (if (null? (cdddr t)) (make-ct-half '() '() '()) (cadddr t)))
(define (ct-macros h) (car h))
(define (ct-own-refs h) (cadr h))
(define (ct-foreign-refs h) (caddr h))

;; Artifact restoration preserves the saved graph, whereas fresh import views
;; can allocate equal binding rows independently. Neither allocation history is
;; part of a binding's identity (#136). Canonicalize only schema-owned metadata
;; before rendering, not the arbitrary datum graph handled by render-datum.
;; Rebuild metadata spines without incidental tail sharing and intern complete
;; binding rows (including spelling and lexical key, not just their origin).
;; Transformer aliases use one payload per origin. User syntax is copied by
;; identity, retaining explicit sharing/cycles without merging equal datums.
(define (canonical-export-table table)
  (let ([bindings '()] [payloads '()] [syntax-seen '()])
    (define (metadata x)
      (cond
        [(pair? x) (cons (metadata (car x)) (metadata (cdr x)))]
        [(string? x) (string-copy x)]
        [else x]))
    (define (binding row)
      (let ([old (assoc row bindings)])
        (if
          old
          (cdr old)
          (let ([out (cons (car row) '())])
            (set! bindings (cons (cons row out) bindings))
            (set-cdr! out
                      (cons (cadr row)
                            (cons (metadata (caddr row))
                                  (cons (if (and (eq? (cadr row) 'macro)
                                                 (contextual-transformer? (cadddr row)))
                                            (transformer (cadddr row))
                                            (metadata (cadddr row)))
                                        (metadata (cdr (cdddr row)))))))
            out))))
    (define (reader-vector payload)
      (let ([old (assq payload syntax-seen)])
        (if old
            (cdr old)
            (let ([out (make-vector (vector-length payload))])
              (set! syntax-seen (cons (cons payload out) syntax-seen))
              (let loop ([i 0])
                (unless (= i (vector-length payload))
                  (vector-set! out i (syntax (vector-ref payload i)))
                  (loop (+ i 1))))
              out))))
    (define (syntax x)
      (let ([old (and (render-labelable? x) (assq x syntax-seen))])
        (cond
          [old (cdr old)]
          [(pair? x) (let ([out (cons #f #f)])
                       (set! syntax-seen (cons (cons x out) syntax-seen))
                       (set-car! out (syntax (car x)))
                       (set-cdr! out (syntax (cdr x)))
                       out)]
          [(vector? x)
            (let ([out (make-vector (vector-length x))])
              (set! syntax-seen (cons (cons x out) syntax-seen))
              ;; Reader vectors are wrapped, so user data cannot forge this
              ;; compiler-owned identifier tag. Its key/fallback are metadata.
              (cond
                [(syntax-reader-vector? x)
                  (vector-set! out 0 (vector-ref x 0))
                  (vector-set! out 1 (reader-vector (vector-ref x 1)))]
                [(syntax-id? x)
                  (vector-set! out 0 (vector-ref x 0))
                  (vector-set! out 1 (vector-ref x 1))
                  (vector-set! out 2 (metadata (vector-ref x 2)))
                  (vector-set! out 3 (and (vector-ref x 3) (binding (vector-ref x 3))))]
                [else (let loop ([i 0])
                        (unless (= i (vector-length x))
                          (vector-set! out i (syntax (vector-ref x i)))
                          (loop (+ i 1))))])
              out)]
          [(string? x) (let ([out (string-copy x)])
                         (set! syntax-seen (cons (cons x out) syntax-seen))
                         out)]
          [else x])))
    (define (transformer m)
      (let* ([origin (transformer-origin m)]
             [old (assoc origin payloads)]
             [payload (if old
                          (cdr old)
                          (let ([out (list (syntax (transformer-literals m))
                                           (syntax (transformer-rules m))
                                           (map-lr binding (transformer-context m)))])
                            (set! payloads (cons (cons origin out) payloads))
                            out))])
        (make-contextual-transformer (car m)
                                     (metadata origin)
                                     (car payload)
                                     (cadr payload)
                                     (caddr payload))))
    (let ([head (metadata (list (car table) (cadr table) (caddr table)))])
      (if (null? (cdddr table))
          head
          (let* ([h (table-ct-half table)]
                 [macros (map-lr transformer (ct-macros h))]
                 [extension (if (null? (cdddr h))
                                '()
                                (list (cons (car (cadddr h))
                                            (cons (map-lr binding (ct-bindings h))
                                                  (metadata (cddr (cadddr h)))))))])
            (append head
                    (list (append (list macros
                                        (metadata (ct-own-refs h))
                                        (metadata (ct-foreign-refs h)))
                                  extension))))))))

(define (render-export-table table) (render-datum (canonical-export-table table)))

;; Builtin exports are compile-time bindings, never fictitious runtime globals.
;; Keep the three legacy fields and runtime/call row layouts readable.
(define (ct-bindings h)
  (if (null? (cdddr h))
      '()
      (let ([extension (cadddr h)])
        (unless (and (list? extension)
                     (or (= (length extension) 2) (= (length extension) 3))
                     (eq? (car extension) 'binding-context-v2)
                     (list? (cadr extension)))
          (error 'import "unsupported binding interface; rebuild library"))
        (cadr extension))))

;; Public spelling is explicit: prefixes and export aliases may contain colons,
;; just as registry-only dependency keys do. The fallback serves internal legacy
;; three-field halves; imported macro interfaces require the visibility field.
(define (ct-public-macro-names h)
  (if (and (pair? (cdddr h)) (= (length (cadddr h)) 3))
      (caddr (cadddr h))
      (map car (filter (lambda (m) (not (unit-qualified? (car m)))) (ct-macros h)))))
(define (ct-public-macros h)
  (filter (lambda (m) (memq (car m) (ct-public-macro-names h))) (ct-macros h)))
(define (ct-private-macros h)
  (filter (lambda (m) (not (memq (car m) (ct-public-macro-names h)))) (ct-macros h)))

(define (private-macro-key base reserved)
  (let loop ([candidate base] [n 0])
    (if (memq candidate reserved)
        (loop (string->symbol
                (string-append (symbol->string base) ".private." (number->string n)))
              (+ n 1))
        candidate)))

(define (validate-library-interface table)
  (let ([h (table-ct-half table)])
    (unless (and (list? h)
                 (>= (length h) 3)
                 (<= (length h) 4)
                 (list? (ct-macros h))
                 (list? (ct-own-refs h))
                 (list? (ct-foreign-refs h)))
      (error 'import "malformed compile-time interface; rebuild library" (car table)))
    (unless (or (null? (ct-macros h))
                (and (= (length h) 4) (list? (cadddr h)) (= (length (cadddr h)) 3)))
      (error 'import "incompatible macro visibility; rebuild library" (car table)))
    (for-each
      (lambda (m)
        (unless (and (list? m)
                     (= (length m) 6)
                     (symbol? (car m))
                     (contextual-transformer? m)
                     (transformer-origin m)
                     (list? (transformer-literals m))
                     (list? (transformer-rules m))
                     (list? (transformer-context m)))
          (error 'import "incompatible macro context; rebuild library" (car table))))
      (ct-macros h))
    (for-each (lambda (b)
                (unless (and (list? b)
                             (= (length b) 4)
                             (symbol? (car b))
                             (memq (cadr b) '(primitive core auxiliary))
                             (list? (caddr b))
                             (symbol? (cadddr b)))
                  (error 'import
                         "malformed builtin binding interface; rebuild library"
                         (car table))))
              (ct-bindings h))
    (unless (and (list? (ct-public-macro-names h))
                 (not (any-of? (lambda (name)
                                 (not (and (symbol? name) (assq name (ct-macros h)))))
                               (ct-public-macro-names h))))
      (error 'import "malformed public macro interface; rebuild library" (car table)))
    table))

;; One namespace for all public binding kinds. Runtime origins name locations;
;; aliases and forwarding never change them. Hidden macro dependencies remain
;; available to definition contexts without entering this public namespace.
(define (import-table-bindings table)
  (let ([lib (car table)] [h (table-ct-half table)])
    (append (map (lambda (r)
                   (let ([target (string->symbol (cdr r))])
                     (list (car r) 'runtime (list 'runtime target) target)))
                 (cadr table))
            (ct-bindings h)
            (map (lambda (m)
                   (list (car m)
                         'macro
                         (or (transformer-origin m) (list 'legacy-macro lib (car m)))
                         m))
                 (ct-public-macros h)))))

(define (import-tables->bindings tables)
  (apply append (map import-table-bindings tables)))

(define (validate-import-tables tables)
  (let ([seen '()])
    (for-each
      (lambda (table)
        (validate-library-interface table)
        (for-each
          (lambda (b)
            (let ([prior (assq (car b) seen)])
              (if prior
                  (unless (equal? (caddr b) (cadr prior))
                    (error 'import
                           (string-append "conflicting imported binding "
                                          (symbol->string (car b))
                                          " from "
                                          (render-datum (caddr prior))
                                          " and "
                                          (render-datum (car table)))))
                  (set! seen (cons (list (car b) (caddr b) (car table)) seen)))))
          (import-table-bindings table)))
      tables)
    tables))

;; Remove public spellings while retaining the interface's private transformer
;; registry and definition-site references. Import-set views also filter call rows.
(define (import-tables-without-names tables names)
  (map
    (lambda (table)
      (import-set-table (cons 'only
                              (cons (car table)
                                    (filter (lambda (name) (not (memq name names)))
                                            (map car (import-table-bindings table)))))
                        table))
    tables))

;; One explicit declaration must be unambiguous before it replaces older views.
(define (overlay-import-tables newer older)
  (validate-import-tables newer)
  (append newer
          (import-tables-without-names older
                                       (map car (import-tables->bindings newer)))))

;; The implicit default view (change: r7rs-small-alignment, design D11): a program that
;; does not import (scheme base) sees it AND (emit base), the Emit extensions (scheme
;; base) stopped exporting.  An explicit (scheme base) import replaces both, so a program
;; written to the standard sees only R7RS names unless it imports (emit base) too.
(define *implicit-libraries* '((scheme base) (emit base)))

;; IMPORTS plus whichever implicit libraries apply, in the order the hosts append them.
(define (with-implicit-libraries imports)
  (if (member '(scheme base) imports)
      imports
      (append imports
              (filter (lambda (l) (not (member l imports))) *implicit-libraries*))))

;; Only a program receives implicit defaults. A library's tables are always
;; explicit, and any explicit base view replaces the implicit view as a whole.
(define (program-import-tables specs tables)
  (let ([views (apply-import-specs specs tables)])
    (if (member '(scheme base) (import-specs->libraries specs))
        (validate-import-tables views)
        (let ([implicit? (lambda (table) (member (car table) *implicit-libraries*))])
          (overlay-import-tables (filter (lambda (table) (not (implicit? table))) views)
                                 (filter implicit? views))))))

;; Every imported library's exported transformers, ready to cons onto a macro-env.
(define (import-tables->macro-env import-tables)
  (apply append (map (lambda (t) (ct-macros (table-ct-half t))) import-tables)))

;; Every mangled symbol those transformers' templates reference -- the unit's own
;; bindings mangled here, the foreign ones already mangled by their exporter.  These seed
;; both the import environment (above) and the `known` set: `collect-renames` also refuses
;; to rename a unit-qualified identifier structurally, so this is belt to that braces.
(define (import-tables->macro-refs import-tables)
  (apply append
         (map (lambda (t)
                (let ([h (table-ct-half t)])
                  (append (map (lambda (n) (string->symbol (mangle (car t) n)))
                               (ct-own-refs h))
                          (map string->symbol (ct-foreign-refs h)))))
              import-tables)))

;; The macro KEYWORDS an import brings into scope -- external names for the library's
;; exported macros, unit-qualified spellings for the private ones carried alongside them.
(define (import-tables->macro-keywords import-tables)
  (map car (import-tables->macro-env import-tables)))

;; --- re-export of an imported macro (change: library-body-macro-scope) -------------
;; An exported name this unit does not define, but that one of its imports exports as a
;; macro, travels on WITHOUT re-resolution.  Its template was already resolved by the
;; library that defined it, so running `resolve-exported-macros` over it again would
;; re-mangle an already unit-qualified private keyword into a `here:there:name` spelling
;; no entry defines.  The entry is therefore copied verbatim under the EXTERNAL keyword
;; -- which is what makes `(rename <internal> <external>)` work over a re-export for
;; free -- together with every entry it transitively mentions, so a private macro carried
;; alongside the original reaches the second-hop importer too.
;;
;; The source table's referenced symbols become THIS unit's foreign refs: its own-refs
;; mangled by the unit that owns them, its foreign-refs already mangled by whoever owned
;; them first.  That is conservative -- a re-export carries the source's whole reference
;; set rather than only what the copied entries reach -- because these seed the `known`
;; set and the shake roots, where a superset costs an unused name and a subset costs a
;; link-time undefined symbol.
(define (ct-half-union a b)
  (make-ct-half (append (ct-macros a) (ct-macros b))
                (append (ct-own-refs a) (ct-own-refs b))
                (append (ct-foreign-refs a) (ct-foreign-refs b))
                (append (ct-bindings a) (ct-bindings b))
                (append (ct-public-macro-names a) (ct-public-macro-names b))))

(define (import-macro-table key import-tables)
  (let find ([tables import-tables])
    (and (pair? tables)
         (if (assq key (ct-public-macros (table-ct-half (car tables))))
             (car tables)
             (find (cdr tables))))))

;; REQUESTS maps each output keyword to its visible imported keyword. Imported
;; transformer bodies are already resolved; copy their dependency graph intact.
(define (forwarded-macros requests import-tables)
  (let ([entries (quote ())]
        [foreign (quote ())]
        [seen (quote ())]
        [private-origins '()]
        [reserved
          (append (map car requests)
                  (apply append
                         (map (lambda (t) (map car (ct-macros (table-ct-half t))))
                              import-tables)))])
    (define (note-foreign! str)
      (unless (member str foreign) (set! foreign (cons str foreign))))
    ;; copy KEY out of TBL's compile-time half under output keyword OUT, then follow the
    ;; keywords its templates mention that the same table also defines
    (define (copy! tbl out key)
      (unless (memq out seen)
        (set! seen (cons out seen))
        (let* ([h (table-ct-half tbl)] [e (assq key (ct-macros h))])
          (when e
            (set! entries (cons (cons out (cdr e)) entries))
            (if (contextual-transformer? e)
                (for-each
                  (lambda (binding)
                    (when (eq? (cadr binding) 'macro)
                      (let ([found
                              (memp (lambda (m)
                                      (equal? (transformer-origin m) (caddr binding)))
                                    (ct-macros h))])
                        (when found
                          (let* ([key (caar found)]
                                 [origin (transformer-origin (car found))]
                                 [prior (assoc origin private-origins)])
                            (unless prior
                              (let ([hidden (private-macro-key
                                              (string->symbol (mangle (car tbl) key))
                                              reserved)])
                                (set! reserved (cons hidden reserved))
                                (set! private-origins
                                  (cons (cons origin hidden) private-origins))
                                (copy! tbl hidden key))))))))
                  (transformer-context e))
                (for-each (lambda (s) (when (assq s (ct-macros h)) (copy! tbl s s)))
                          (all-symbols (cddr e))))))))
    (for-each (lambda (e)
                (let ([tbl (import-macro-table (cdr e) import-tables)])
                  (when tbl
                    (let ([h (table-ct-half tbl)])
                      (copy! tbl (car e) (cdr e))
                      (for-each (lambda (n) (note-foreign! (mangle (car tbl) n)))
                                (ct-own-refs h))
                      (for-each note-foreign! (ct-foreign-refs h))))))
              requests)
    (make-ct-half (reverse entries)
                  (quote ())
                  (reverse foreign)
                  '()
                  (map car requests))))

;; Resolve owned templates with a callback for imported macro references. The
;; callback records hidden aliases; the same forwarding traversal also serves
;; explicit macro re-exports, without resolving imported bodies a second time.
(define (library-macro-interface name exports own-macros defined-names import-env tables
         . opt)
  (let* ([requests (filter (lambda (e)
                             (and (not (memq (cdr e) defined-names))
                                  (not (assq (cdr e) own-macros))))
                           exports)]
         [owned (resolve-exported-macros
                  name
                  exports
                  own-macros
                  defined-names
                  import-env
                  (lambda (s)
                    (and (import-macro-table s tables)
                         (let ([key (private-macro-key (string->symbol (mangle name s))
                                                       (append (map car exports)
                                                               (map car requests)
                                                               (map car own-macros)))])
                           (unless (assq key requests)
                             (set! requests (append requests (list (cons key s)))))
                           key))))])
    (let ([combined
            (ct-half-union
              (ct-half-union owned (forwarded-macros requests tables))
              (make-ct-half
                '()
                '()
                '()
                (filter
                  (lambda (b) b)
                  (map
                    (lambda (e)
                      (and (not (memq (cdr e) defined-names))
                           (not (assq (cdr e) own-macros))
                           (let ([b (assq (cdr e) (library-body-bindings name tables))])
                             (and b
                                  (memq (cadr b) '(primitive core auxiliary))
                                  (cons (car e) (cdr b))))))
                    exports))))])
      (let* ([public (if (pair? opt)
                         (car opt)
                         (filter (lambda (key) (assq key (ct-macros combined)))
                                 (map car exports)))]
             [reserved (append public (map car (ct-macros combined)))]
             [seen '()]
             [entries
               (map-lr (lambda (entry)
                         (let* ([name (car entry)]
                                [key (if (and (memq name seen) (not (memq name public)))
                                         (private-macro-key name reserved)
                                         name)])
                           (set! seen (cons key seen))
                           (set! reserved (cons key reserved))
                           (cons key (cdr entry))))
                       (ct-macros combined))])
        (make-ct-half entries
                      (ct-own-refs combined)
                      (ct-foreign-refs combined)
                      (ct-bindings combined)
                      public)))))

;; The direct-call view of the same tables (changes: cross-unit-direct-calls,
;; cross-unit-variadic-direct-calls): an alist of
;; (mangled-symbol label arity rest? minimum-label [optional-label]), keyed the way `lower` sees an imported
;; reference -- as the `(global-ref sym)` the resolver produced -- so a call through
;; one can be recognized as having a statically known callee.  CALL rows are
;; (external label exact-arity), (external label minimum-arity rest),
;; (external label minimum-arity rest minimum-label), or, for a body with an optional-argument
;; entry (change: immutable-literals-and-hot-path-sweep, design D7),
;; (external label minimum-arity rest minimum-label optional-label).  A table
;; with no call rows contributes nothing, so importing only values lowers exactly
;; as before.
(define (import-tables->call-alist import-tables)
  (apply
    append
    (map
      (lambda (t)
        (let ([exports (cadr t)])
          (map
            (lambda (c)
              (let* ([tail (cdddr c)]
                     [shape
                       (cond
                         [(null? tail) (list #f #f #f)]
                         [(and (pair? tail) (eq? (car tail) 'rest) (null? (cdr tail)))
                           (list #t #f #f)]
                         [(and (pair? tail)
                               (eq? (car tail) 'rest)
                               (pair? (cdr tail))
                               (string? (cadr tail))
                               (null? (cddr tail))) (list #t (cadr tail) #f)]
                         [(and (pair? tail)
                               (eq? (car tail) 'rest)
                               (pair? (cdr tail))
                               (string? (cadr tail))
                               (pair? (cddr tail))
                               (string? (caddr tail))
                               (null? (cdddr tail))) (list #t (cadr tail) (caddr tail))]
                         [else (error 'compile "malformed library call row" c)])])
                (append (list (string->symbol (cdr (assq (car c) exports)))
                              (cadr c)
                              (caddr c)
                              (car shape)
                              (cadr shape))
                        (if (caddr shape) (list (caddr shape)) '()))))
            (caddr t))))
      import-tables)))

;; The export table's CALL rows for a unit just lowered (change:
;; cross-unit-direct-calls): for each export whose top-level initializer `lower`
;; hoisted as a lambda, its external name, stable code label, and either exact arity
;; or minimum arity plus `rest`, the optional minimum-entry label, and, when the body has
;; one, the optional-argument entry label (design D7) --
;; everything an importer needs to emit a direct call
;; with no access to the library's source.  `procs` is lower's own record of what it
;; emitted (`unit-procs`), so the table can never advertise a label the unit does not
;; define.  A value export gets no row.  A binding the unit ASSIGNS also gets no row,
;; which `unit-procs` filters out, since its slot can hold a different closure after
;; __init (change: library-toplevel-set, issue #14).
(define (export-call-rows exports procs)
  (filter (lambda (x) x)
          (map (lambda (e)
                 (let ([p (assq (cdr e) procs)])
                   (and p
                        (if (and (pair? (cdddr p)) (eq? (cadddr p) 'rest))
                            (cons (car e) (cdr p))
                            (list (car e) (cadr p) (caddr p))))))
               exports)))

;; Classify exports once against the effective environment. Macros have no runtime
;; row, and an absent binding is rejected before either emission path builds a table.
(define (library-runtime-exports exports defined-names macro-env import-env . opt)
  (filter (lambda (e)
            (cond
              [(memq (cdr e) defined-names) #t]
              [(assq (cdr e) macro-env) #f]
              [(assq (cdr e) import-env) #t]
              [(and (pair? opt) (assq (cdr e) (car opt))) #f]
              [else (error 'compile-library
                           "export of a name the library does not define"
                           (cdr e))]))
          exports))

;; A runtime re-export names the original location. Publication does not create a
;; slot in this unit, and an export rename changes only the table key.
(define (runtime-export-rows name exports defined-names import-env)
  (map (lambda (e)
         (cons (car e)
               (if (memq (cdr e) defined-names)
                   (mangle name (cdr e))
                   (symbol->string (cdr (assq (cdr e) import-env))))))
       exports))

;; Stop at the table that supplied the binding, even when it has no call row:
;; another table's same-spelled procedure must not lend it a stability promise.
(define (reexport-call-rows exports defined-names import-tables)
  (filter (lambda (r) r)
          (map (lambda (e)
                 (and (not (memq (cdr e) defined-names))
                      (let find ([tables import-tables])
                        (and (pair? tables)
                             (if (assq (cdr e) (cadar tables))
                                 (let ([row (assq (cdr e) (caddr (car tables)))])
                                   (and row (cons (car e) (cdr row))))
                                 (find (cdr tables)))))))
               exports)))

;; Compile a library's declarations into (list ir-text export-table).
;;   name          : library name (list of symbol parts)
;;   exports       : (external . internal) pairs (see normalize-export)
;;   body-forms    : the library's top-level defines (a mutually-recursive group)
;;   import-tables : the export tables of the libraries THIS library imports (its
;;                   direct dependencies); '() for an import-free library.
;; export-table : (list name ((external-name . mangled-string) ...)
;;                     ((external-name code-label arity [rest]) ...))
;; -- the symbol rows every importer needs, then the CALL rows for the exports whose
;; initializer is a lambda, which let an importer emit a direct call to the
;; procedure's code at a valid static argument count (change:
;; cross-unit-variadic-direct-calls).
;; A library may import other libraries (change: module-generalize): its body
;; resolves those imports' exports as external globals, exactly as a program does.
;; Libraries do not share the prelude (that is Stage 3), so the body uses
;; primitives / core forms / imported bindings only.
;; --- reachability tree-shaking (change: aot-release-profile) -----------------
;; Closed-world (AOT-only) pruning of unreachable library bindings.  Conservative
;; and SOUND: we over-approximate a binding's dependencies by every symbol that
;; appears anywhere in its expanded body (intersected with the unit's own define
;; names).  Local shadowing can only ADD a false dependency -> keep an extra
;; binding, never drop a needed one.  Computed post-expansion so macro-introduced
;; references are visible.  Unit-general: it walks any define->define reference
;; graph from an explicit root set.
(define (all-symbols form) ; every symbol appearing in an s-expr
  (let ([seen (quote ())])
    (let walk ([form form])
      (cond
        [(symbol? form) (list form)]
        [(pair? form) (if (memq form seen)
                          (quote ())
                          (begin
                            (set! seen (cons form seen))
                            (append (walk (car form)) (walk (cdr form)))))]
        [else (quote ())]))))

(define (reachable-names roots dep-alist) ; transitive closure of roots over deps
  (let loop ([work roots] [seen '()])
    (cond
      [(null? work) seen]
      [(memq (car work) seen) (loop (cdr work) seen)]
      [else (let ([deps (cond [(assq (car work) dep-alist) => cdr] [else '()])])
              (loop (append deps (cdr work)) (cons (car work) seen)))])))

;; --- the root set already-emitted IR imposes on a unit -----------------------
;; Moved here from src/compile.ss (change: chez-free-unit-pipeline, design D8) so that both
;; shipping paths -- the Chez driver and emit build -- compute a unit's roots with one
;; implementation rather than two that can drift apart.
;;
;; A used import is LOADED in the referring IR as `ptr @"<mangled>"`; a merely declared
;; (unused) import appears only as `@"<mangled>" = external global`.  So `ptr @"<mangled>"`
;; matches real uses, giving the root references into a unit.  Returns the unit's
;; INTERNAL names to seed reachability.
;;
;; ROOT-TEXT IS NOT ONLY THE PROGRAM (change: import-dag-tree-shaking, design D1).  It is the
;; program's IR *plus* the final IR of every unit already shaken -- which, because the paths
;; finalize units in reverse topological order, is every unit that could import this one.  That
;; is the whole of the backward propagation: roots are a property of TEXT, so "seed a unit with
;; what its importers still reference" is this same search over a longer string, with no new
;; representation and no change to the reachability walk it feeds.
;;
;; Concatenating every finalized unit, rather than only this unit's importers, is not even an
;; over-approximation: a unit emits `ptr @"X:name"` only for a library it imports, so a
;; non-importer's IR contains none of this unit's mangled symbols and contributes nothing.
;; Narrowing the string to actual importers is therefore an optimization of the SEARCH, never a
;; correctness condition -- and it would cost the emit build path the reverse-import map,
;; which it would have to ship through the mode-17 protocol to obtain.
;;
;; The name still says `program-` because a program is what ultimately imposes every root here;
;; the text it is read out of just grew.
;;
;; ONE FORM IS SEARCHED, AND THAT IS AN ASSUMPTION WITH A TEST (design D3).  A cross-unit
;; reference appears twice: this closure load, and -- since cross-unit-direct-calls -- a direct
;; `call fastcc @"<unit>:code:<name>"`.  They are paired exactly in every shipped unit today, so
;; searching the `ptr` form finds every reference.  A codegen change that emitted the direct call
;; WITHOUT loading the closure would break that pairing, and this function would then miss a live
;; reference and prune a needed binding into a link-time undefined symbol.  P9 explicitly rejected
;; that extra-entry approach: variadic direct calls reuse `known-app`, including its closure load.
;; test/aot-tree-shaking-tests.sh asserts the pairing so that a future break is named here rather
;; than discovered as an undefined symbol.
;; Index of NEEDLE in HAY, or -1.  Character-by-character rather than
;; `(string=? (substring hay i (+ i nl)) needle)`, which is what this was while only the
;; Chez driver ran it: that allocates a fresh string at EVERY position, and emit build
;; runs the search once per candidate name over a whole program's IR -- hundreds of
;; candidates against tens of KB, so the allocating form spent more time making garbage than
;; the shake saves.  Behaviour is identical.
;; The inner loop is named `match` DELIBERATELY, and it is this change's proof (change:
;; binding-aware-expander, issue #103).  This file is concatenated with src/match.scm,
;; whose `match` is a macro, and the expander used to resolve a keyword by name without
;; honouring a lexical binding that shadowed it -- so a named let called `match` expanded
;; its own recursive call into the matcher's "no matching clause" raise instead of calling
;; itself, while the identical source worked under Chez.  The loop was renamed `at?` to
;; work around that; it is back, so a regression puts the failure here, in the compiler's
;; own source, where mode 17 found it the first time.
(define (str-search hay needle)
  (let ([hl (string-length hay)] [nl (string-length needle)])
    (let loop ([i 0])
      (cond
        [(> (+ i nl) hl) -1]
        [(let match ([j 0])
           (cond
             [(>= j nl) #t]
             [(char=? (string-ref hay (+ i j)) (string-ref needle j)) (match (+ j 1))]
             [else #f])) i]
        [else (loop (+ i 1))]))))

(define (str-contains? hay needle) (>= (str-search hay needle) 0))

;; Candidates are the unit's exports PLUS the own bindings its exported macros' templates
;; reach (change: library-macro-export, design D6).  A binding reached only through a
;; template is not an export, so nominating from the export list alone would prune it and
;; leave the expansion's reference as a link-time undefined symbol.  The reachability GATE
;; does not move: a candidate is kept only when the program's emitted IR actually mentions
;; it, so a program that imports the library without using the macro still loses it.
(define (program-root-internals root-text unit-name
         candidates) ; candidates: internal names
  (fold-left
    (lambda (acc n)
      (if (and (not (memq n acc))
               (str-contains? root-text
                              (string-append "ptr @\"" (mangle unit-name n) "\"")))
          (cons n acc)
          acc))
    '()
    candidates))

;; Only an export whose target belongs to this unit can nominate a local root.
;; A facade's foreign targets are reached in their owners through accumulated IR.
(define (library-root-candidates name exports table)
  (let* ([prefix (mangle name "")] [size (string-length prefix)])
    (append
      (filter (lambda (target) target)
              (map (lambda (e)
                     (let ([row (assq (car e) (cadr table))])
                       (and row
                            (>= (string-length (cdr row)) size)
                            (string=? prefix (substring (cdr row) 0 size))
                            (string->symbol
                              (substring (cdr row) size (string-length (cdr row)))))))
                   exports))
      (ct-own-refs (table-ct-half table)))))

;; `keep-roots` (optional): when #f (default), compile the WHOLE library unchanged
;; -- byte-identical to before, so the REPL/JIT execution path and committed artifacts are
;; unaffected.  When a list of internal names, emit ONLY the bindings transitively
;; reachable from those roots (the closed-world AOT tree-shake).
;;
;; IMPORTS is the library's import SPECS as written (dl-import-specs), and IMPORT-TABLES
;; the host's tables for the libraries they reach: the specs are applied here, once, so
;; everything below sees the tables each import set makes visible (change:
;; portable-library-surface, design D2).  Specs that are all bare names leave the tables
;; untouched.
(define (compile-library name imports exports body-forms import-tables dump . opt)
  (compile-library* name
                    imports
                    exports
                    body-forms
                    (validate-import-tables (apply-import-specs imports import-tables))
                    dump
                    (if (pair? opt) (car opt) #f)))

(define (compile-library* name imports exports body-forms import-tables dump keep-roots)
  (reset-counter!)
  (reset-unit-procs!)    ; this unit's own call interface (cross-unit-direct-calls)
  (reset-unit-assigned!) ; ...minus what it assigns (library-toplevel-set)
  (set-import-calls! (import-tables->call-alist
                       import-tables)) ; calls INTO its dependencies
  (let* ([front (frontend-expand-forms body-forms
                                       (import-tables->macro-env import-tables)
                                       '()
                                       (library-body-bindings name import-tables)
                                       name)]
         ;; Public spellings remain stable even when their local lowering target
         ;; must be fresh to stay disjoint from imported global locations.
         [exports (map (lambda (e)
                         (let ([alias (assq (cdr e) (frontend-source-aliases front))])
                           (cons (car e) (if alias (cdr alias) (cdr e)))))
                       exports)]
         ;; the library's OWN transformers, plus every macro its imports export
         ;; (change: library-macro-export, design D7).  Its own come FIRST, and
         ;; `macro-lookup` is an `assq`, so a local `define-syntax` shadows an imported
         ;; keyword of the same spelling -- the user-wins shadowing the runtime
         ;; environment already gives a define.
         [own-macro-env (cadr front)]
         [runtime (car front)]
         ;; ...and a body `define` displaces a keyword of that name outright (change:
         ;; binding-aware-expander, issue #103).  A library NEEDS the prune rather than
         ;; inheriting it: `expand-unit-form` expands each body define's initializer on its
         ;; own, so there is no enclosing letrec to make the name a lexical binding the way
         ;; a program's `collect-toplevel` fold does.  Without it a library body and a
         ;; program disagree about the same source (design D3).
         [macro-env (prune-shadowed-macros
                      (append own-macro-env (import-tables->macro-env import-tables))
                      (toplevel-define-names runtime))]
         [import-env-alist (import-tables->env-alist import-tables)]
         ;; imported external names are "known" too (see compile-program-with-imports),
         ;; so a macro introducing one is not hygiene-renamed away.
         ;; EVERY body form is lowered, in source order (change: library-body-declarations,
         ;; issue #16).  `defs` used to be (filter define-form? runtime), which silently
         ;; dropped a command and made define-record-type unusable in a library.  After
         ;; splice-record-types the body holds only defines and commands -- and it is
         ;; computed BEFORE `known`, so a record's binding names count as known
         ;; identifiers and hygiene does not rename references to them away.
         [body (splice-record-types runtime)]
         [known (union (compute-known macro-env body) (map car import-env-alist))]
         [defined-names (map (lambda (p) (car (normalize-define p)))
                             (filter define-form? body))]
         [source-defined-names
           (filter (lambda (n) (memq n (frontend-source-targets front))) defined-names)]
         [source-macro-env
           (prune-shadowed-macros
             (append (filter (lambda (m) (memq (car m) (frontend-source-targets front)))
                             own-macro-env)
                     (map cadddr
                          (filter (lambda (b) (eq? (cadr b) 'macro))
                                  (library-body-bindings name import-tables))))
             defined-names)]
         [public-macro-names
           (map car (filter (lambda (e) (assq (cdr e) source-macro-env)) exports))]
         ;; Exports split by what they name (change: library-macro-export).  A macro export
         ;; has no global, so it contributes no symbol row and no call row -- it travels
         ;; entirely in the compile-time interface below.  Everything downstream of here
         ;; that builds the runtime table reads `runtime-exports`, never `exports`.
         [runtime-exports (library-runtime-exports
                            exports
                            source-defined-names
                            source-macro-env
                            import-env-alist
                            (library-body-bindings name import-tables))]
         [env (make-repl-env)])
    ;; A name bound at the library's top level by EITHER `define` or `define-syntax` is a
    ;; name the library defines, and either may be exported (change: library-macro-export,
    ;; issue #48).  `collect-define-syntax` lifted the transformers out before
    ;; `defined-names` was computed from the runtime body, so the macro half has to be
    ;; consulted separately -- which is what the previous change already did in order to
    ;; report the rejection accurately, and is now what accepts the export.
    ;;
    ;; Binding one name BOTH ways is rejected (design D3).  It was silent before: the
    ;; export took whichever half was looked for first (in practice the procedure) and the
    ;; transformer was discarded without a word.  It cannot be tolerated now, because a
    ;; private macro's keyword and a top-level binding both mangle to `unit:name` and the
    ;; compile-time interface could not tell them apart.
    (for-each (lambda (m)
                (when (memq (car m) defined-names)
                  (error 'compile-library
                         "a library binds one name with both define and define-syntax"
                         (car m))))
              own-macro-env)
    ;; seed the import environment FIRST, so the unit's own defines (registered
    ;; next, consed on top) shadow an imported name of the same spelling.
    (vector-set! env 0 import-env-alist)
    ;; phase 1: register every top-level define (plain names) for mutual reference.
    ;; A command defines nothing, so it registers nothing and is simply skipped.
    (for-each (lambda (f) (when (define-form? f) (unit-register-define! env f))) body)
    ;; where each body procedure is defined, from the body's markers (change:
    ;; add-static-error-context, design D3); empty for a library that has none
    (set-form-location! #f)
    (set-toplevel-locations! (toplevel-form-locations body))
    ;; phase 2: lower each define body as one mutually-recursive group (register? #f).
    ;; Use fold-left (left-to-right in BOTH hosts), not map: the gensym counter is
    ;; mutated per form, and Chez's map vs the prelude's map apply in different
    ;; orders -- which would diverge the AOT-path and REPL-path units.  fold-left
    ;; keeps a library's emitted bytes identical across paths (dev->ship fidelity).
    (if
      (not keep-roots)
      ;; DEFAULT PATH (dev/REPL/JIT + committed artifacts): whole unit, unchanged.
      ;; The fold carries the form's 1-based position alongside the accumulator, so a
      ;; command (which has no name) can be tagged positionally in the dump.
      (let ([progs (reverse
                     (cadr (fold-left
                             (lambda (st f)
                               (list (+ (car st) 1)
                                     (cons (unit-lcode-tagged
                                             env
                                             f
                                             name
                                             dump
                                             (body-form-tag (body-form-name f) (car st))
                                             (and (define-form? f) #t))
                                           (cadr st))))
                             (list 1 (quote ()))
                             body)))]
            ;; Keys use external names; targets retain their defining unit's identity.
            [export-table (runtime-export-rows name
                                               runtime-exports
                                               defined-names
                                               import-env-alist)])
        (list
          (emit-library-batch progs name (unit-procs))
          (export-table-datum
            name
            export-table
            (append (export-call-rows runtime-exports (unit-procs))
                    (reexport-call-rows runtime-exports defined-names import-tables))
            (library-macro-interface name
                                     exports
                                     own-macro-env
                                     defined-names
                                     import-env-alist
                                     import-tables
                                     public-macro-names))))
      ;; PRUNED PATH (closed-world AOT tree-shake): expand each body form ONCE,
      ;; compute the define->define reference graph, keep only what's reachable from
      ;; the roots, and lower/emit just those (in original order, so __init order is
      ;; preserved).  fold-left = left-to-right in both hosts (deterministic).
      ;;
      ;; Each entry is (name-or-#f position expanded-form); #f marks a COMMAND, which
      ;; defines no name and so cannot be reached BY one (change:
      ;; library-body-declarations, design D3).
      (let* ([expanded
               (reverse
                 (cadr (fold-left
                         (lambda (st f)
                           (list (+ (car st) 1)
                                 (cons (list (body-form-name f) (car st) f) (cadr st))))
                         (list 1 (quote ()))
                         body)))]
             [unit-refs (lambda (ne) ; this unit's own names the form mentions
                          (filter (lambda (s) (memq s defined-names))
                                  (all-symbols (caddr ne))))]
             [dep-alist (map (lambda (ne) (cons (car ne) (unit-refs ne)))
                             (filter car expanded))]
             ;; A command's effects are not modelled by reachability, so it is ALWAYS
             ;; kept -- and whatever it references must become a root, or the shake
             ;; could prune a binding a surviving command calls into a link-time
             ;; undefined symbol.
             [cmd-roots (apply append
                               (map unit-refs
                                    (filter (lambda (ne) (not (car ne))) expanded)))]
             [reachable (reachable-names (append keep-roots cmd-roots) dep-alist)]
             [kept (filter (lambda (ne) (or (not (car ne)) (memq (car ne) reachable)))
                           expanded)]
             [progs (reverse (fold-left (lambda (acc ne)
                                          (cons (unit-lcode-tagged
                                                  env
                                                  (caddr ne)
                                                  name
                                                  dump
                                                  (body-form-tag (car ne) (cadr ne))
                                                  (and (car ne) #t))
                                                acc))
                                        (quote ())
                                        kept))]
             ;; Prune local definitions by reachability, but keep foreign re-exports:
             ;; they define no local code to prune. Both symbol and call rows retain
             ;; the same owner targets and labels as the full interface.
             [kept-exports (filter (lambda (e)
                                     (or (not (memq (cdr e) defined-names))
                                         (memq (cdr e) reachable)))
                                   runtime-exports)]
             [export-table
               (runtime-export-rows name kept-exports defined-names import-env-alist)])
        ;; The compile-time interface is NOT pruned: a transformer is not a binding the
        ;; reachability graph models, and an importer that reached the macro is exactly
        ;; what put its referenced bindings in `keep-roots` (design D6).  So the pruned
        ;; table carries the same interface the whole table does.
        (list (emit-library-batch progs name (unit-procs))
              (export-table-datum
                name
                export-table
                (append (export-call-rows kept-exports (unit-procs))
                        (reexport-call-rows kept-exports defined-names import-tables))
                (library-macro-interface name
                                         exports
                                         own-macro-env
                                         defined-names
                                         import-env-alist
                                         import-tables
                                         public-macro-names)))))))

;; Compile a program that imports libraries.  import-tables is a list of the
;; program's DIRECT imports' export tables (as returned by compile-library); the
;; program resolves imported free identifiers to the exporter's external globals.
;; init-libs is the WHOLE transitive import closure in dependency (topological)
;; order (change: module-generalize) -- the units whose one-shot __init the
;; program's @scheme_entry runs, deepest dependency first, before the body.  When
;; init-libs is #f the program's direct imports are used (single-stage callers).
;; Returns IR text.
(define (compile-program-with-imports prelude-forms user-forms import-tables init-libs
         dump)
  (check-library-position user-forms) ; the importing half of compile-forms' guard
  (let* ([imp+rt (collect-imports user-forms)]
         [imported-libs (car imp+rt)]
         [runtime-user (cadr imp+rt)]
         [specs (caddr imp+rt)]
         ;; The tables each import set makes visible (change: portable-library-surface,
         ;; design D2); the host's tables untouched when every import is a bare name.
         [import-tables (program-import-tables specs import-tables)]
         [import-env-alist (import-tables->env-alist
                             import-tables)] ; (ext . mangled-sym)
         ;; A program that imports (scheme base) through a SET has that set as its whole
         ;; view of it (design D3), so the prelude's raw transformers are not prepended:
         ;; the derived forms then arrive only through the set's table, renamed or hidden
         ;; with everything else, exactly as they reach a library that imports it.
         [forms (with-prelude (if (or (scheme-base-import-set? specs)
                                      (assoc '(scheme base) import-tables))
                                  '()
                                  prelude-forms)
                              runtime-user)])
    (reset-counter!)
    ;; a call matching one of these imports' exact/minimum arities lowers to a direct
    ;; call to its code label (changes: cross-unit-direct-calls,
    ;; cross-unit-variadic-direct-calls).
    (set-import-calls! (import-tables->call-alist import-tables))
    (let* ([front (frontend-expand-forms
                    forms
                    (import-tables->macro-env import-tables)
                    '()
                    (append (import-tables->bindings import-tables)
                            (if (assoc '(scheme base) import-tables)
                                '()
                                (compiler-builtin-bindings))
                            (map (lambda (n)
                                   (list n 'primitive (list 'builtin 'primitive n) n))
                                 *prims*))
                    program-unit)]
           ;; the program's own transformers (and the baked prelude's, prepended into
           ;; `forms`), plus every macro its imports export -- the program half of the
           ;; same merge compile-library* does (change: library-macro-export, design D7).
           ;; The program's own come first, so a `define-syntax` at top level shadows an
           ;; imported keyword of the same spelling.
           ;;
           ;; ...and a top-level `define` displaces one entirely, own or imported (change:
           ;; binding-aware-expander, issue #103).  This is the shared path every compilation path takes, and
           ;; the keyword being pruned is usually the baked prelude's -- `when`, `cond` --
           ;; which is safe precisely because only the prelude's TRANSFORMERS are prepended
           ;; here: its procedures were compiled in the baked unit, with their own macro
           ;; environment, so a program cannot un-expand a prelude body (design D3).
           [runtime (car front)]
           [macro-env (prune-shadowed-macros
                        (append (cadr front) (import-tables->macro-env import-tables))
                        (toplevel-define-names runtime))]
           ;; Imported external names are "known" bindings too, so a derived-form
           ;; macro (e.g. `case`) may introduce a reference to one (e.g. `memv`)
           ;; without hygiene renaming it away (change: module-prelude-scheme-base).
           [known (union (compute-known macro-env runtime) (map car import-env-alist))]
           [top (collect-toplevel runtime)]
           [expd top]
           [core0 (rename-program (parse-program expd))]
           [core (inline-primitives
                   (if (null? import-env-alist)
                       core0
                       (resolve-globals core0 (make-repl-env-from import-env-alist))))]
           [a (recognize-let core)]
           [b (convert-assignments a)]
           [s (simplify b)]
           [c (convert-closures s)]
           ;; where each top-level procedure is defined, for its arity-error descriptor
           [ignored (begin
                      (set-form-location! #f)
                      (set-toplevel-locations! (toplevel-form-locations runtime)))]
           [d (lower-program c program-unit)]
           [ignored2 (set-toplevel-locations! (quote ()))])
      ;; every stage, not just the four this path used to show: it runs the same
      ;; recognize-let/convert-assignments/simplify/convert-closures ladder as
      ;; compile-forms, and this is the shared path every compilation path takes once (scheme base) is
      ;; auto-imported (change: emit-dump-stages).
      (dump "collect-toplevel" top)
      (dump "expand" expd)
      (dump "parse+rename+imports" core)
      (dump "recognize-let" a)
      (dump "convert-assignments" b)
      (dump "simplify" s)
      (dump "convert-closures" c)
      (dump "lower" d)
      ;; DEDUPED by symbol (change: library-body-macro-scope).  One mangled symbol can
      ;; now reach the alist under two different keys: its external name, because the
      ;; library exports it, and its own already-resolved spelling, because an imported
      ;; template mentions it.  `memv` is the first real case -- (scheme base) exports it
      ;; AND `case`'s template calls it -- and emitting the declaration twice is a hard
      ;; clang error, `redefinition of global '@scheme.base:memv'`.  `union` preserves
      ;; first-occurrence order, so a program with no such overlap emits the same bytes.
      (emit-program-with-imports d
                                 (or init-libs imported-libs)
                                 (union (quote ()) (map cdr import-env-alist))))))
