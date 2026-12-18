;;; compile.ss -- the CHEZ-HOSTED driver for the compiler core.
;;;
;;; NOT the everyday entry point.  Emit is self-hosting: `build/emit`
;;; (verbs run/repl/build/lib) is the sole user-facing command, and `make` builds it
;;; from the committed IR with LLVM alone -- no Chez anywhere.  See src/README.md
;;; and docs/PIPELINE.md.
;;;
;;; What this file is still for is being a SECOND, INDEPENDENT HOST for the same
;;; core sources.  It `include`s the very flat files the Chez-free `cat` assembly
;;; concatenates, so running a program through both and diffing the emitted IR
;;; cross-checks the self-hosted compiler against an implementation that shares
;;; none of its runtime.  That is what the Chez-gated suites do (./run-dev-tests.sh:
;;; self-emission equivalence, the self-hosting fixed point, --dump parity, and the
;;; cross-path byte-identity checks); ./run-all-tests.sh needs none of it. Both
;;; hosts use the shared closed-world AOT tree-shaking implementation.
;;;
;;; Usage, when you do want it (run from the repo root; needs `chez` on PATH):
;;;   chez --libdirs src --script src/compile.ss SRC.scm [-o OUT] [--dump]
;;;
;;; Reads the top-level forms from SRC.scm (a sequence of `define`s and
;;; expressions), runs the pipeline (dumping the IL after each stage to stderr
;;; with --dump), emits OUT.ll, and links it with the C runtime + libgc into the
;;; executable OUT.

;; Chez's own bindings, for the effects below (ports, `process`, `system`, time).
;; This form is read ONLY by Chez: compile.ss is the driver, and the `cat` assembly
;; that feeds the self-hosted compiler its own source (CORE_FLAT in tools/regen.sh)
;; lists the included files below but never this one -- so Emit never sees, and does
;; not need to understand, `(chezscheme)`.
(import (chezscheme))

;; The Chez-hosted driver includes the SAME flat source the Chez-free `cat`
;; assembly concatenates (change: self-hosting-completion) -- there is no separate
;; `(library ...)` tree to maintain.  `match`/`util` are flat files (no library
;; wrapper), the passes are flat, and `core.ss` no longer `(include ...)`s them,
;; so the driver concatenates them here in the same order the `regen` recipe does.
;; This file remains the driver: it owns every effect -- file reads/writes, the
;; host target header, and the toolchain/JIT -- and delegates forms->IR to core.
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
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

;; Port-based reader (Chez I/O; the driver owns effects).  `core.ss` no longer
;; defines this -- the self-hostable core has no ports -- so the driver supplies
;; the port reader it needs to slurp source files and stdin.
(define (read-forms port) ; -> ordered list of all top-level forms in PORT
  (let loop ([forms '()])
    (let ([e (read port)]) (if (eof-object? e) (reverse forms) (loop (cons e forms))))))

;; The self-hostable core reads source via the in-language `read-all-from-string`
;; (provided by the prelude to a running program).  Under Chez the driver supplies
;; it over a string port, so `core.ss`'s `read-forms-from-string` works here too.
(define (read-all-from-string str) (read-forms (open-input-string str)))
;; ... and (emit base)'s located twins, which `core.ss`'s `read-source-forms` and the
;; include reader call with the file a read error should name (change:
;; locate-read-errors, design D5).  Chez's reader reports its own errors in its own words,
;; so the file is unused here: this host is the reference compiler for the compiler's
;; sources, not a diagnostic surface.
(define (read-all-from-source str file) (read-all-from-string str))
(define (read-all-from-source-ci str file) (read-all-from-string str))

(define runtime-c "src/runtime/runtime.c")

;; --- toolchain discovery (change: allow-llvm-install-flexibility) ----------
;; The Chez driver cannot source tools/llvm-env.sh, so discovery stays single-sourced by
;; SHELLING OUT to that same layer (`tools/llvm-env.sh --print-env`) and reading the
;; resolved values -- a bare `chez --script src/compile.ss ...` from the repo root thus
;; picks up any LLVM the shared layer can find.  An explicit env override still wins; if
;; the layer is unavailable, a legacy Homebrew keg is the last-resort fallback.
(define (getenv-ne name) ; getenv, but empty string counts as unset
  (let ([v (getenv name)]) (and v (> (string-length v) 0) v)))
(define (shell-line cmd) ; run CMD, return its first stdout line, or #f
  (let* ([pipes (process cmd)] [from (car pipes)] [to (cadr pipes)])
    (close-port to)
    (let ([ln (get-line from)])
      (close-port from)
      (and (not (eof-object? ln)) (> (string-length ln) 0) ln))))
(define (ensure-slash s) ; a bin dir path the `tool` helper can suffix
  (if (and (> (string-length s) 0) (char=? (string-ref s (- (string-length s) 1)) #\/))
      s
      (string-append s "/")))
(define (string-suffix? suf s)
  (let ([sl (string-length s)] [ul (string-length suf)])
    (and (>= sl ul) (string=? (substring s (- sl ul) sl) suf))))
(define (macos?) (string-suffix? "osx" (symbol->string (machine-type))))

;; Read `NAME=VALUE` lines from `tools/llvm-env.sh --print-env` into an alist ('() if the
;; layer is absent or errors); this is the single shared discovery implementation.
(define *llvm-env*
  (guard (e [#t '()])
    (if (file-exists? "tools/llvm-env.sh")
        (let* ([pipes (process "tools/llvm-env.sh --print-env 2>/dev/null")]
               [from (car pipes)]
               [to (cadr pipes)])
          (close-port to)
          (let loop ([acc '()])
            (let ([ln (get-line from)])
              (if (eof-object? ln)
                  (begin (close-port from) (reverse acc))
                  (let ([i (let scan ([k 0])
                             (cond
                               [(>= k (string-length ln)) #f]
                               [(char=? (string-ref ln k) #\=) k]
                               [else (scan (+ k 1))]))])
                    (loop (if i
                              (cons (cons (substring ln 0 i)
                                          (substring ln (+ i 1) (string-length ln)))
                                    acc)
                              acc)))))))
        '())))
(define (from-layer name) (cond [(assoc name *llvm-env*) => cdr] [else #f]))

(define gc-inc
  (or (getenv-ne "EMIT_GC_INC") (from-layer "EMIT_GC_INC") "/opt/homebrew/include"))
(define gc-lib
  (or (getenv-ne "EMIT_GC_LIB") (from-layer "EMIT_GC_LIB") "/opt/homebrew/lib"))
;; LLVM tool dir for the jit/bitcode backends (kept with a trailing slash for `tool`).
(define llvm-bin
  (ensure-slash (or (getenv-ne "EMIT_LLVM_BIN")
                    (from-layer "EMIT_LLVM_BIN")
                    "/opt/homebrew/opt/llvm@22/bin")))
;; libgc shared object for `lli --dlopen=`: .dylib on macOS, .so elsewhere (fixes the JIT
;; backend off macOS, where the old hardcoded libgc.dylib does not exist).
(define gc-dylib
  (or (getenv-ne "EMIT_GC_DYLIB")
      (from-layer "EMIT_GC_DYLIB")
      (string-append gc-lib "/libgc." (if (macos?) "dylib" "so"))))
;; AOT C compiler (D6): explicit CC wins, then the shared layer's resolved CC (a system
;; clang when present, else the discovered LLVM clang); the in-Scheme branch is the
;; last-resort fallback when the layer is unavailable.
(define aot-cc
  (or (getenv-ne "CC")
      (from-layer "CC")
      (if (getenv-ne "EMIT_LLVM_BIN")
          (string-append llvm-bin "clang")
          (if (shell-line "command -v clang 2>/dev/null")
              "clang"
              (string-append llvm-bin "clang")))))

;; Module header: the `target datalayout`/`target triple` lines for the host.
;; Without them clang fills in its own effective triple when it loads our IR and
;; warns (-Woverride-module).  We ask the system clang what it would emit for an
;; empty translation unit -- the canonical, portable way to learn the host's
;; exact triple (which -print-target-triple does not report on macOS).
(define (host-target-header)
  (let* ([pipes (process (string-append aot-cc
                                        " -S -emit-llvm -x c -o - - 2>/dev/null"))]
         [from (car pipes)]
         [to (cadr pipes)])
    (put-string to "int __scheme_llvm_probe;\n")
    (close-port to)
    (let loop ([acc '()])
      (let ([ln (get-line from)])
        (cond
          [(eof-object? ln) (close-port from) (apply string-append (reverse acc))]
          [(and (>= (string-length ln) 7) (string=? (substring ln 0 7) "target "))
            (loop (cons (string-append ln "\n") acc))]
          [else (loop acc)])))))

;; A program's source text as the shipped driver hands it to the core: an interpreter
;; line is dropped and its newline kept, so every later line keeps its number (change:
;; shebang-scripts), and the form-line scanner sees what the reader saw.
(define (program-source-text path)
  (let* ([p (open-input-file path)] [text (get-string-all p)])
    (close-port p)
    (if (and (>= (string-length text) 3)
             (char=? (string-ref text 0) #\#)
             (char=? (string-ref text 1) #\!)
             (memv (string-ref text 2) '(#\/ #\space)))
        (let find ([i 0])
          (if (or (= i (string-length text)) (char=? (string-ref text i) #\newline))
              (substring text i (string-length text))
              (find (+ i 1))))
        text)))

(define (read-program path) ; -> ordered list of all top-level forms (file I/O)
  (let* ([p (open-input-file path)] [forms (read-forms p)]) (close-port p) forms))

;; --- the include reader this driver installs (change: library-include-declarations,
;; design D2/D3/D5) ---------------------------------------------------------
;; The core performs no I/O and knows nothing about paths: it hands this procedure the
;; filename as WRITTEN plus the token of the file that named it, and receives
;; (TOKEN . FORMS) back.  Resolution is therefore entirely the driver's, and this
;; implementation is INDEPENDENT of the Chez-free one in src/include-reader.ss -- the same
;; arrangement the stage dumper has, and the reason the two can be diffed against each
;; other by the cross-host equivalence suites.
;;
;; A relative filename resolves against the directory of the file that named it (the
;; original source when the declaration is in the .sld itself), which is the rule the
;; manifest already applies to a library's (source ...).  Source read from stdin has no
;; path, so its home is "" -- the current directory.
(define *source-home* "")
(define (set-source-home! path) (set! *source-home* path))

;; Resolution is `manifest-relative` (defined below with the manifest machinery): a path
;; written inside a file is relative to THAT file, absolute paths are used as given.  One
;; rule, one implementation -- an included file and a manifest's (source ...) resolve the
;; same way, which is what a reader of either can then predict.
(define (resolve-include filename base)
  (manifest-relative (or base *source-home*) filename))

;; `who` is the declaration that named the file, so a missing file names the form the user
;; wrote as well as the path it resolved to.
;;
;; Every path served is also RECORDED: a library's source is no longer one file, so the
;; artifact cache has to know the others or an edit to an included file leaves a stale
;; unit in place under a `reuse ... [fresh]` line (design D10).  The reader is the only
;; place that sees them, so it is the only place that can collect them.
(define (driver-include-reader who filename base)
  (let ([path (resolve-include filename base)])
    (unless (file-exists? path)
      (error who
             (string-append "cannot read "
                            (render-datum filename)
                            " (resolved to "
                            path
                            ")")))
    (set! *includes-read* (cons path *includes-read*))
    ;; `include-ci` folds symbol case, and folds it AT READ TIME (change:
    ;; reader-token-path, issue #61) so that R7RS 7.1.1 survives it: the characters
    ;; between vertical bars are the symbol's name literally, and a fold applied to the
    ;; forms afterwards cannot honor that -- by then `|MixedCase|` and `MixedCase` are one
    ;; interned symbol.  Chez's reader already draws the distinction under
    ;; `case-sensitive`: it folds `MixedCase` to `mixedcase` and leaves `|MixedCase|`
    ;; alone.  This is the parameter's whole purpose, so the driver does not implement
    ;; folding at all -- it asks for it.
    ;;
    ;; This DOES restore two independent implementations of one rule, which
    ;; library-include-declarations design D6 avoided on purpose.  The reason to accept
    ;; that: D6's single implementation was guaranteeing the WRONG answer on both paths,
    ;; and a post-read fold cannot be made right.  Path resolution and cycle detection in
    ;; this same procedure already live under that regime, pinned by the cross-host
    ;; equivalence suites rather than by construction.  One known divergence: Chez folds
    ;; Unicode (`ÉCOLE` -> `école`) and Emit's substrate fold is ASCII, so the two agree on
    ;; ASCII source and nowhere else.  `include-ci` exists for old case-folding Scheme,
    ;; which is ASCII; the limit is recorded in docs/MODULES.md.
    (cons path
          (if (eq? who 'include-ci)
              (parameterize ([case-sensitive #f]) (read-program path))
              (read-program path)))))

;; resolved paths served since the last reset
(define *includes-read* '())
(define (reset-includes-read!) (set! *includes-read* '()))
(define (includes-read) (reverse *includes-read*))

(set-include-reader! driver-include-reader)

;; The unit's own source, read when the unit is PARSED (change: portable-library-surface,
;; design D9): this driver parses every library in a closure before compiling any, so by
;; the time a body's include is expanded *source-home* names some other file.
(set-source-home-reader! (lambda () *source-home*))

;; (library NAME) feature requirements, answered by THIS driver's resolver (change:
;; portable-library-surface, design D6): available exactly when `manifest-lookup` -- the
;; lookup an `import` of NAME takes -- resolves it, so a positive answer selects the same
;; provider the import then uses (the lookup memoizes).  Not found is #f; any other
;; failure (a source declaring a different name) is reported as it would be for an import.
;;
;; The lookup may validate a directory source, which PARSES it -- moving the source home
;; and adding to the include record of the library being parsed right now.  Both are put
;; back, so the asking library's own includes still resolve beside it and its record still
;; describes only it.
(define *driver-manifest* #f)
(define (driver-manifest)
  (unless *driver-manifest* (set! *driver-manifest* (read-manifest *manifest-path*)))
  *driver-manifest*)
(define (driver-library-available? name)
  (let ([home *source-home*] [incs *includes-read*])
    (dynamic-wind
      (lambda () (if #f #f))
      (lambda ()
        (guard (e [(and (message-condition? e)
                        (equal? (condition-message e)
                                "library not found in manifests or library paths")) #f])
          (manifest-lookup (driver-manifest) name)
          #t))
      (lambda () (set-source-home! home) (set! *includes-read* incs)))))
(set-library-predicate! driver-library-available?)

(define (dump stage form)
  (fprintf (current-error-port) ";; ==== after ~a ====\n" stage)
  (pretty-print form (current-error-port))
  (newline (current-error-port)))

;; --- output verbosity (see docs/OUTPUT.md) --------------------------------
;; One control, three levels, read from EMIT_VERBOSITY (unset = default) and
;; overridable by -q/-v.  All narration goes to stderr; stdout stays data-only
;; (the --emit-ir filter never narrates).  0 = quiet, 1 = default, 2 = verbose.
(define driver-verbosity
  (let ([v (getenv "EMIT_VERBOSITY")])
    (cond
      [(not v) 1]
      [(or (string=? v "quiet") (string=? v "q") (string=? v "0")) 0]
      [(or (string=? v "verbose") (string=? v "v") (string=? v "2")) 2]
      [else 1])))

;; concise status line to stderr, suppressed at quiet.  fprintf-style.
(define (note fmt . args)
  (when (>= driver-verbosity 1) (apply fprintf (current-error-port) fmt args)))

;; verbose-only per-pass stage announcement (concise; no full form dump).  Shares
;; core.ss's injected `dump` side-channel, so the pure core stays port-free.
(define (announce-stage stage form)
  (when (>= driver-verbosity 2) (fprintf (current-error-port) "  stage ~a\n" stage)))

;; The dumper this run selected (`dump`, `announce-stage`, or `no-dump`), published so
;; the modular path -- which is reached through build-modular-artifacts*, several frames
;; below the argument loop that chooses it -- can narrate too.  Set once per run in the
;; argument loop (change: emit-dump-stages).
(define *dumpf* no-dump)

;; --- prelude (standard library prepended to every program) ---------------
;; The prelude is a *file*, so reading it is the driver's job; the pure core's
;; `with-prelude` merges the already-read forms (user-wins shadowing).
(define prelude-path "src/prelude.scm")

;; Read source (+ prelude) and assemble the ordered form list the core compiles.
(define (program-forms src prelude?)
  (set-source-home! src) ; includes resolve beside the source, not the CWD
  (let ([user-forms (read-program src)])
    (if prelude? (with-prelude (read-program prelude-path) user-forms) user-forms)))

;; --- optional self-hosted forms->IR via a compiled `schemec` (path C, D4) --
;; When enabled (env SCHEMEC=<path> or --via-schemec), the forms->IR step shells
;; out to the compiled `schemec` (a text->IR filter) instead of running the core
;; in-process.  The driver still owns everything else: it merges the prelude
;; (with-prelude), then serializes the already-merged forms to text on schemec's
;; stdin and reads the emitted core IR from its stdout.  `schemec` prepends no
;; prelude and no target header -- those stay the driver's job.  The in-process
;; path is retained (it builds schemec, and is the default/fallback).
(define default-schemec "build/schemec")
(define (schemec-binary) (or (getenv "SCHEMEC") default-schemec))

;; forms (already prelude-merged) -> IR text, via the schemec co-process.  Write
;; every form then close stdin; schemec reads to EOF, compiles, writes IR to
;; stdout.  It reads all input before emitting, so write-then-read cannot
;; deadlock on the pipe.
(define (forms->ir-via-schemec forms)
  ;; Chez `process` merges the child's stderr into the stdout pipe, which would
  ;; corrupt the captured IR; send schemec's stderr to /dev/null (a compile error
  ;; there surfaces as empty IR and a downstream clang failure).
  (let* ([pipes (process (string-append (schemec-binary) " 2>/dev/null"))]
         [from (car pipes)]
         [to (cadr pipes)])
    (for-each (lambda (f) (write f to) (newline to)) forms)
    (close-port to)
    (let ([ir (get-string-all from)]) (close-port from) ir)))

;; Driver: assemble forms, run forms->IR (in-process core, or schemec when
;; via?), prepend the host target header, and write the .ll.  The header (a
;; clang subprocess) is an effect and stays here so the core stays host-agnostic.
(define (compile-file src ll dumpf prelude? via?)
  (let* ([forms (program-forms src prelude?)]
         [ir (if via? (forms->ir-via-schemec forms) (compile-forms forms dumpf))]
         [text (string-append (host-target-header) ir)])
    (let ([out (open-output-file ll 'replace)]) (display text out) (close-port out))))

;; --- backends -----------------------------------------------------------
;; Optimization level for the AOT / bitcode SHIP path (change: aot-release-profile,
;; the "release profile").  Previously the ship binary was linked at clang's default
;; -O0 -- so it was both slower and larger than the JIT (dev beat ship).  Compiling
;; the module with an optimizing pipeline is behavior-preserving and, on the
;; Ackermann probe, both faster and ~14% smaller.  This is a link/codegen-time step:
;; the emitter's textual IR and the committed bootstrap/*.ll are unchanged, so IR
;; byte-identity and the self-hosting fixed point are unaffected.  The JIT/REPL (dev)
;; path is not gated by this.
(define ship-opt "-O2")
;; Link-time optimization for the AOT ship path (change: cross-unit-direct-calls,
;; design D3).  The AOT link hands clang several separately-emitted modules -- the
;; runtime, each library unit, the program -- so without `-flto` the optimizer never
;; sees across a unit boundary and a cross-unit direct call buys nothing: measured on
;; a 30-million-call probe, the direct call alone and LTO alone each change nothing
;; (0.07s either way), while together they are 0.01s.  It also SHRINKS the delivered
;; binary here (58144 -> 35024 bytes on that probe), so it does not cost the size wins
;; P1 bought.  The JIT/REPL execution path is not gated by this, and the bitcode exit needs it
;; even less: llvm-link already merges the whole set into one module before -O2.
(define ship-lto "-flto")
;; One emitted OUT.ll drives three exits.  AOT uses `aot-cc` (a system clang when present,
;; else the discovered LLVM clang; see the toolchain-discovery block above).  The JIT and
;; bitcode exits use the discovered LLVM tools (`llvm-bin`, from EMIT_LLVM_BIN or
;; `llvm-config --bindir`) -- no fixed keg path.
(define (tool t) (string-append llvm-bin t))
(define (sh who cmd)
  (unless (zero? (system cmd)) (error 'compile (string-append who " failed") cmd)))

(define (require-llvm-tools)
  (for-each
    (lambda (t)
      (unless (file-exists? (tool t))
        (error 'compile
               (string-append "required LLVM tool not found: "
                              (tool t)
                              "  (install LLVM -- apt: 'llvm', brew: 'llvm' -- "
                              "or set EMIT_LLVM_BIN to your LLVM bin directory)"))))
    '("lli" "llvm-as" "llvm-link" "clang")))

;; AOT (default): textual IR -> native exe via the system clang.  Unchanged.
(define (link ll exe)
  (sh "clang"
      (string-append aot-cc
                     " "
                     ship-opt
                     " "
                     ship-lto
                     " -I"
                     gc-inc
                     " -L"
                     gc-lib
                     " "
                     runtime-c
                     " "
                     ll
                     " -lgc -lm -o "
                     exe)))

;; Bitcode: assemble OUT.ll -> OUT.bc (the inspectable/opt-able artifact),
;; then codegen the .bc + runtime to a native exe (LLVM 22 clang).
(define (emit-bitcode ll bc)
  (sh "llvm-as" (string-append (tool "llvm-as") " " ll " -o " bc)))
(define (build-bitcode-exe bc exe)
  (sh "clang(bc)"
      (string-append (tool "clang")
                     " "
                     ship-opt
                     " -I"
                     gc-inc
                     " -L"
                     gc-lib
                     " "
                     runtime-c
                     " "
                     bc
                     " -lgc -lm -o "
                     exe)))

;; JIT: assemble the program, compile the runtime to bitcode, llvm-link them
;; (so the C main + rt_* join the module), and run in-process via lli with
;; libgc loaded.  lli executes the linked module's main.
(define (run-jit ll base)
  (let ([pbc (string-append base ".bc")]
        [rbc (string-append base ".rt.bc")]
        [cbc (string-append base ".combined.bc")])
    (sh "llvm-as" (string-append (tool "llvm-as") " " ll " -o " pbc))
    (sh "clang-emit"
        (string-append (tool "clang")
                       " -I"
                       gc-inc
                       " -emit-llvm -c "
                       runtime-c
                       " -o "
                       rbc))
    (sh "llvm-link" (string-append (tool "llvm-link") " " pbc " " rbc " -o " cbc))
    (sh "lli" (string-append (tool "lli") " --dlopen=" gc-dylib " " cbc))))

(define (strip-ext s)
  (let ([i (let loop ([i (- (string-length s) 1)])
             (cond
               [(< i 0) #f]
               [(char=? (string-ref s i) #\.) i]
               [else (loop (- i 1))]))])
    (if i (substring s 0 i) s)))

;; --- interactive REPL: launch the embedded-compiler host ----------------
;; The REPL is now Chez-free (change: repl-embedded-incremental): the whole
;; incremental loop -- read a complete form, compile it against the persistent
;; session state, JIT and run it, print the value -- lives in the emit repl command
;; (build/emit, change: emit-cli-unification), which A-links the EMBEDDED compiler
;; and does its own compilation in-process.  This driver only ensures the binary is
;; up to date and then hands the terminal over to it (it inherits this process's
;; stdin/stdout/stderr, so prompts, values, and diagnostics flow straight through).
;; There is no Chez per-form compilation, no frame protocol, and no persistent Chez
;; state any more.
(define repl-command "build/emit repl")

;; Rebuild the binary whenever the runtime/host sources, the embedded compiler (and
;; the core sources behind it), or the recipe changed -- not merely when the
;; binary is missing: it links a runtime + compiler snapshot and the JIT resolves
;; rt_* / prelude globals from the host process, so a stale binary silently lacks
;; anything added since it was built (changes: fix-stale-repl-host-rebuild,
;; repl-embedded-incremental, emit-cli-unification).  `make` no-ops when the binary
;; is already up to date.
(define (ensure-host)
  (unless (zero? (system "make emit 1>&2"))
    (error 'repl "failed to build the REPL host")))

;; Launch the host, inheriting our stdio, and exit with its status.  --no-prelude
;; is passed through so the host seeds the session without the standard library.
(define (run-repl prelude?)
  (ensure-host)
  (exit (system (string-append repl-command (if prelude? "" " --no-prelude")))))

;; --- core filter mode: stdin source text -> stdout IR text ---------------
;; The self-hosting-facing shape of the core (design D2): read all of stdin as
;; source, run the pure pipeline, and write IR to stdout.  The target header and
;; toolchain are intentionally left to the driver/host, so a future self-hosted
;; core runs as a plain text filter without any filesystem/subprocess surface.
(define (emit-ir-filter prelude?)
  (let* ([user-forms (read-forms (current-input-port))]
         [forms (if prelude?
                    (with-prelude (read-program prelude-path) user-forms)
                    user-forms)]
         [ir (compile-forms forms no-dump)])
    (display ir (current-output-port))
    (flush-output-port (current-output-port))))

;; --- import-aware AOT build (change: module-artifacts-vertical-slice) ------
;; A program with top-level (import (L)) forms is built by resolving each L
;; through a manifest to its source, compiling the library to a unit .ll (+ a
;; readable .exports table), compiling the program against the imports' export
;; tables, and linking runtime + every unit .ll + the program into one exe.
;; Reading the manifest/sources and writing/linking artifacts are driver effects;
;; the pure core provides compile-library / compile-program-with-imports.
;; Manifest location (change: manifest-search-path).  This bootstrap-only driver
;; implements candidates 1-3 -- EMIT_MANIFEST, then ./emit-libs.scm -- and NOT the
;; host's executable-relative / install-prefix candidates (design D4): it runs from a
;; checkout under `chez --script` and is never installed, so "beside the executable"
;; has no meaning here.  What parity requires is that both sides resolve the SAME
;; manifest to the SAME source bytes, which is the relative-path rule below.
(define *manifest-path* (or (getenv "EMIT_MANIFEST") "emit-libs.scm"))
(define *manifest-explicit?* (and (getenv "EMIT_MANIFEST") #t))
(define *library-paths* (quote ()))
(define *library-paths-enabled?* #t)
(define *resolved-libraries* (quote ()))

;; The directory part of a path ("" when it has none, i.e. the current directory).
(define (dir-of path)
  (let loop ([i (- (string-length path) 1)])
    (cond
      [(< i 0) ""]
      [(char=? (string-ref path i) #\/) (substring path 0 i)]
      [else (loop (- i 1))])))

;; A path written INSIDE a manifest is relative to that manifest, not to the CWD, so
;; a manifest carries its library sources with it and resolves identically from any
;; working directory (spec: module-system "Paths inside a manifest").  Absolute paths
;; are used as given.  Mirrors manifest_relative() in src/emit.cpp.
(define (manifest-relative manifest p)
  (let ([d (dir-of manifest)])
    (if (or (string=? p "") (char=? (string-ref p 0) #\/) (string=? d ""))
        p
        (string-append d "/" p))))

;; manifest file (one s-expression) -> list of (name source-path artifact-dir).
;; Only `(library ...)` entries are libraries; `(program ...)` entries (emit build
;; targets, change: emit-build-bin-entry) are ignored here so that resolving library
;; imports is unchanged by their presence.
(define (read-manifest path)
  (if (not (file-exists? path))
      (if *manifest-explicit?*
          (error 'build (string-append "library manifest not found: " path))
          (quote ()))
      (map (lambda (entry) ; (library NAME (source S) [(artifacts A)])
             (let ([name (cadr entry)] [clauses (cddr entry)])
               (list
                 name
                 (manifest-relative
                   path
                   (cond
                     [(assq 'source clauses) => cadr]
                     [else (error 'build "manifest entry missing (source ...)" name)]))
                 ;; An explicit (artifacts A) is written in the manifest, so it follows
                 ;; the same rule; the "build/lib" DEFAULT is the driver's own and stays
                 ;; relative to the invocation.
                 (cond
                   [(assq 'artifacts clauses)
                     =>
                     (lambda (c) (manifest-relative path (cadr c)))]
                   [else "build/lib"])
                 (string-append "manifest " path))))
           (filter (lambda (entry) (and (pair? entry) (eq? (car entry) 'library)))
                   (car (read-program path))))))

(define (path-list-separator)
  (if (string-suffix? "nt" (symbol->string (machine-type))) #\; #\:))

(define (split-path-list text)
  (let ([n (string-length text)] [separator (path-list-separator)])
    (let loop ([i 0] [start 0] [acc (quote ())])
      (cond
        [(= i n) (let ([part (substring text start i)])
                   (if (string=? part "")
                       (error 'build "EMIT_LIBRARY_PATH contains an empty element")
                       (reverse (cons part acc))))]
        [(char=? (string-ref text i) separator)
          (let ([part (substring text start i)])
            (if (string=? part "")
                (error 'build "EMIT_LIBRARY_PATH contains an empty element")
                (loop (+ i 1) (+ i 1) (cons part acc))))]
        [else (loop (+ i 1) start acc)]))))

(define (absolute-library-root path)
  ;; path-build is absent in the CI Chez 9.5 host. Root joining needs no newer
  ;; host API: both supported platforms use slash-separated absolute paths.
  (if (path-absolute? path)
      path
      (string-append (ensure-slash (current-directory)) path)))

(define (dedupe-library-roots roots)
  (let loop ([roots roots] [seen (quote ())] [out (quote ())])
    (if (null? roots)
        (reverse out)
        (let ([root (absolute-library-root (car roots))])
          (if (member root seen)
              (loop (cdr roots) seen out)
              (loop (cdr roots) (cons root seen) (cons root out)))))))

(define (string-has-char? text char)
  (let loop ([i 0])
    (and (< i (string-length text))
         (or (char=? (string-ref text i) char) (loop (+ i 1))))))

(define (library-relative-path name)
  (define (component part)
    (cond
      [(symbol? part) (let ([text (symbol->string part)])
                        (and (> (string-length text) 0)
                             (not (string=? text "."))
                             (not (string=? text ".."))
                             (not (string-has-char? text #\/))
                             (not (string-has-char? text #\\))
                             (not (string-has-char? text (integer->char 0)))
                             text))]
      [(and (integer? part) (exact? part) (>= part 0)) (number->string part)]
      [else #f]))
  (let loop ([parts name] [out (quote ())])
    (cond
      [(null? parts)
        (and (pair? out)
             (let join ([parts (reverse out)] [path ""])
               (if (null? (cdr parts))
                   (string-append path (car parts) ".sld")
                   (join (cdr parts) (string-append path (car parts) "/")))))]
      [(not (pair? parts)) #f]
      [else (let ([part (component (car parts))])
              (and part (loop (cdr parts) (cons part out))))])))

(define (project-library-root)
  (let ([dir (dir-of *manifest-path*)])
    (if (string=? dir "") "lib" (string-append dir "/lib"))))

(define (user-library-root)
  ;; Same rule as the native host (change: user-library-root, design D1): an absolute
  ;; XDG_DATA_HOME, else HOME/.local/share, else no user root.  Never created here.
  (let ([xdg (getenv "XDG_DATA_HOME")] [home (getenv "HOME")])
    (cond
      [(and xdg (path-absolute? xdg) (> (string-length xdg) 0))
        (string-append xdg "/emit/lib")]
      [(and home (> (string-length home) 0))
        (string-append home "/.local/share/emit/lib")]
      [else #f])))

(define (configured-library-roots)
  (if (not *library-paths-enabled?*)
      (quote ())
      (let* ([environment (getenv "EMIT_LIBRARY_PATH")]
             [prefix (getenv "EMIT_PREFIX")]
             [user (user-library-root)]
             [roots (append *library-paths*
                            (if environment (split-path-list environment) (quote ()))
                            (list (project-library-root))
                            (if user (list user) (quote ()))
                            (if prefix
                                (list (string-append prefix "/share/emit/lib"))
                                (quote ())))])
        (dedupe-library-roots roots))))

(define (validate-library-source name path)
  (set-source-home! path)
  (let ([forms (read-program path)])
    (unless (and (pair? forms) (null? (cdr forms)) (define-library-form? (car forms)))
      (error 'build "library source is not exactly one define-library form" path))
    (let ([declared (car (parse-define-library (car forms)))])
      (unless (equal? declared name)
        (error 'build
               "resolved library source declares a different name"
               name
               declared
               path)))))

(define (manifest-lookup manifest name)
  (cond
    [(assoc name *resolved-libraries*) => cdr]
    [(assoc name manifest)
      =>
      (lambda (entry)
        (note "resolve ~s -> ~a  [~a]\n" name (cadr entry) (cadddr entry))
        (set! *resolved-libraries* (cons (cons name entry) *resolved-libraries*))
        entry)]
    [else
      (let ([relative (library-relative-path name)])
        (let loop ([roots (configured-library-roots)])
          (cond
            [(or (not relative) (null? roots))
              (error 'build "library not found in manifests or library paths" name)]
            [else
              (let ([path (string-append (car roots) "/" relative)])
                (if
                  (file-exists? path)
                  (begin
                    (validate-library-source name path)
                    (let ([entry (list name
                                       path
                                       "build/lib"
                                       (string-append "directory " (car roots)))])
                      (note "resolve ~s -> ~a  [directory ~a]\n" name path (car roots))
                      (set! *resolved-libraries*
                        (cons (cons name entry) *resolved-libraries*))
                      entry))
                  (loop (cdr roots))))])))]))

(define (lib-basename name) ; (foo bar) -> "foo.bar"
  (let loop ([parts (cdr name)] [acc (library-name-component->string (car name))])
    (if (null? parts)
        acc
        (loop (cdr parts)
              (string-append acc "." (library-name-component->string (car parts)))))))

(define (program-imports src) (car (collect-imports (read-program src))))

(define (write-text path text)
  (let ([o (open-output-file path 'replace)]) (display text o) (close-port o)))

;; --- prelude as (scheme base) (change: module-prelude-scheme-base, Stage 3) ---
;; Runtime and macro bindings both arrive through generated library interfaces.
;; Raw prelude reads above remain only for the explicit legacy flat/filter paths.
(define scheme-base-lib '(scheme base))
;; a program's imports plus the implicit (scheme base) and (emit base) when the prelude
;; is enabled (deduped, so an explicit import is not doubled; an explicit (scheme base)
;; replaces both -- with-implicit-libraries, src/core.ss).
(define (with-scheme-base imports prelude?)
  (if prelude? (with-implicit-libraries imports) imports))

;; --- library dependency graph (change: module-generalize) ------------------
;; A library may import other libraries, so the build resolves the TRANSITIVE
;; closure of a program's imports, orders it topologically (dependencies before
;; dependents), and rejects cycles -- all in the driver; the pure core only ever
;; sees one unit's forms plus its dependencies' export tables as data.

;; Parse a library name's source (via the manifest) into (name imports exports body).
;; The home is set to the .sld before it is parsed, so an `include` in it resolves beside
;; the library source rather than beside whatever the driver read last (design D5).  The
;; files the parse pulled in are recorded under the library's name, for the artifact cache
;; (design D10) -- every library in the closure is parsed here, fresh or not, so the list
;; is available whether the unit is rebuilt or reused.
(define (read-define-library manifest name)
  (let ([path (cadr (manifest-lookup manifest name))])
    (set-source-home! path)
    (reset-includes-read!)
    (reset-library-answers-used!)
    (let ([dl (parse-define-library
                ;; the same body-form markers the shipped driver inserts (design D3)
                (locate-library-form (program-source-text path)
                                     (car (read-program path))))])
      (set! *library-includes* (cons (cons name (includes-read)) *library-includes*))
      ;; ...and the (library NAME) answers its cond-expands consulted, which the unit's
      ;; freshness also depends on (change: portable-library-surface, design D7).
      (set! *library-answers-of*
        (cons (cons name
                    (filter (lambda (a) (not (baked-member? (car a))))
                            (library-answers-used)))
              *library-answers-of*))
      ;; "The source" is no longer one file, so say which files a unit was assembled from
      ;; -- at verbose only, since it is detail about an input rather than an outcome
      ;; (docs/OUTPUT.md).
      (when (and (>= driver-verbosity 2) (pair? (includes-read)))
        (for-each
          (lambda (p) (fprintf (current-error-port) "  include ~a -> ~a\n" path p))
          (includes-read)))
      dl)))

;; (library-name . (included-path ...))
(define *library-includes* '())
(define (library-includes name)
  (cond [(assoc name *library-includes*) => cdr] [else '()]))

;; (library-name . ((required-name . #t-or-#f) ...))
(define *library-answers-of* '())
(define (library-answers-of name)
  (cond [(assoc name *library-answers-of*) => cdr] [else '()]))

;; Topologically sort the transitive closure of `roots` (a list of library names).
;; Returns (values order dl-cache): `order` lists every library in the closure with
;; dependencies before dependents; `dl-cache` is an alist name -> parsed
;; define-library so callers avoid re-reading sources.  A back-edge (a name already
;; on the current DFS path) is an import cycle -> compile-time error.
(define (toposort-libs roots manifest)
  (let ([order '()] [visited '()] [cache '()])
    (define (get-dl name)
      (cond
        [(assoc name cache) => cdr]
        [else (let ([dl (read-define-library manifest name)])
                (set! cache (cons (cons name dl) cache))
                dl)]))
    (define (visit name path)
      (cond
        [(member name visited) (if #f #f)] ; already finished (diamond)
        [(member name path)
          (error 'build "import cycle among libraries" (reverse (cons name path)))]
        [else
          (for-each (lambda (dep) (visit dep (cons name path))) (cadr (get-dl name)))
          (set! visited (cons name visited))
          (set! order (cons name order))])) ; finished after its deps
    (for-each (lambda (r) (visit r '())) roots)
    (values (reverse order) cache)))

;; --- compiler-identity stamp (change: artifact-compiler-stamp) -------------
;; Artifact freshness must depend on the COMPILER, not just the library source:
;; a compiler/emitter change with unchanged source would otherwise reuse stale
;; IR (the classic Make footgun -- the toolchain is not a listed prerequisite).
;; We stamp each unit with a version marker + a content hash of the compiler
;; sources that determine emitted IR, matching Rust (.rlib SVH), GHC (.hi
;; version), Go, and Bazel.  In this driver path the compiler runs as interpreted
;; source, so those files are on disk at run time -- hashing them IS the running
;; compiler's identity.

;; Version marker for the stamp FORMAT (D1): bump by hand to force a global
;; invalidation deliberately (e.g. if the stamp scheme itself changes).
;; Version 2: the sidecar gained the include list (D10).
;; Version 3: ...and the (library NAME) answers (change: portable-library-surface, D7).
;; Version 4: origin identities and lexical transformer context are required.
(define compiler-stamp-version 5)

;; Exactly the (include ...) block at the top of this file PLUS this file itself,
;; in a fixed order -- the sources that turn library source -> IR in this path.
;; KEEP IN SYNC with the include block near line 20 (change: artifact-compiler-stamp).
(define compiler-source-files
  '("src/match.scm" "src/util.scm" "src/parse.ss" "src/passes/expand.ss"
    "src/passes/recognize-let.ss" "src/passes/convert-assignments.ss"
    "src/passes/simplify.ss" "src/passes/convert-closures.ss" "src/passes/lower.ss"
    "src/emit.ss" "src/prelude-surface.scm" "src/core.ss" "src/compile.ss"))

;; A file's raw bytes as a bytevector (binary; content-based, immune to touch /
;; checkout / clock skew -- the mtime fragility that just bit us on sources).
(define (file-bytes path)
  (let* ([p (open-file-input-port path)] [bv (get-bytevector-all p)])
    (close-port p)
    (if (eof-object? bv) (bytevector) bv)))

;; Dependency-free 64-bit FNV-1a folded into `acc` (D2).  Non-cryptographic: it
;; guards against accidental staleness, not adversarial collisions, and adds no
;; dependency ("no new dependencies").
(define fnv64-prime 1099511628211)
(define fnv64-mask (- (expt 2 64) 1))
(define (fnv1a-bytes acc bv)
  (let ([n (bytevector-length bv)])
    (let loop ([i 0] [h acc])
      (if (= i n)
          h
          (loop (+ i 1)
                (bitwise-and (* (bitwise-xor h (bytevector-u8-ref bv i)) fnv64-prime)
                             fnv64-mask))))))

;; The compiler-identity stamp (D1): (emit-artifact-stamp VERSION HEX-DIGEST),
;; the digest hashing the compiler sources (fixed order) then the host target
;; header -- both determine the emitted IR (the header is prepended to every
;; .ll).  Computed ONCE per build (D4) and compared to each unit's recorded stamp.
(define fnv64-offset-basis 14695981039346656037)
(define (compiler-stamp header)
  (let* ([h (fold-left (lambda (acc f) (fnv1a-bytes acc (file-bytes f)))
                       fnv64-offset-basis
                       compiler-source-files)]
         [h (fnv1a-bytes h (string->utf8 header))])
    (list 'emit-artifact-stamp compiler-stamp-version (number->string h 16))))

;; Read back a unit's recorded stamp datum, or #f if the sidecar is absent/empty
;; (a torn write fails safe toward rebuild -- D3).
(define (read-stamp stampf)
  (and (file-exists? stampf)
       (let ([forms (read-program stampf)]) (and (pair? forms) (car forms)))))

;; The sidecar carries the compiler identity AND the files the source INCLUDED (change:
;; library-include-declarations, design D10): (emit-artifact-stamp V HEX (path ...)).
;; The identity is compared for equality; the include list is a set of extra
;; prerequisites.  A sidecar written before this change has no fourth element, which reads
;; as "no includes" -- and the version bump invalidates those anyway.
;;
;; Version 3 appends a fifth element (change: portable-library-surface, design D7): the
;; (library NAME) answers the unit's cond-expands consulted, ((NAME . #t-or-#f) ...).  The
;; unit is fresh only while each NAME still resolves the same way.
(define (stamp-datum stamp includes answers) (append stamp (list includes answers)))
(define (stamp-identity d) (if (and (pair? d) (>= (length d) 4)) (list-head d 3) d))
(define (stamp-includes d) (if (and (pair? d) (>= (length d) 4)) (cadddr d) '()))
(define (stamp-answers d) (if (and (pair? d) (= (length d) 5)) (list-ref d 4) '()))

(define (answers-fresh? answers)
  (or (null? answers)
      (and (eq? (driver-library-available? (caar answers)) (cdar answers))
           (answers-fresh? (cdr answers)))))

;; Is every recorded include no newer than the artifacts?  A missing one is NOT fresh:
;; the file the unit was built from is gone, so the unit cannot be trusted to describe it.
(define (includes-fresh? paths ll expf)
  (or (null? paths)
      (and (file-exists? (car paths))
           (let ([it (file-modification-time (car paths))])
             (and (time<=? it (file-modification-time ll))
                  (time<=? it (file-modification-time expf))))
           (includes-fresh? (cdr paths) ll expf))))

;; A library's artifacts are FRESH when both exist, neither is older than the
;; source OR anything the source included, AND the recorded compiler stamp equals
;; the current one (change: module-generalize + artifact-compiler-stamp +
;; library-include-declarations).  file-modification-time returns a time-utc object;
;; compare with time<=? (src not newer than the artifact).
(define (artifacts-fresh? src ll expf stampf stamp)
  (and (file-exists? ll)
       (file-exists? expf)
       (let ([st (file-modification-time src)])
         (and (time<=? st (file-modification-time ll))
              (time<=? st (file-modification-time expf))))
       (let ([d (read-stamp stampf)])
         (and (equal? (stamp-identity d) stamp)
              (includes-fresh? (stamp-includes d) ll expf)
              (answers-fresh? (stamp-answers d))))))

;; Why an artifact is being rebuilt, for narration (docs/OUTPUT.md): absent,
;; its source changed, a file its source included changed, or the compiler that
;; produced it differs (stamp mismatch).  Compute this BEFORE the rebuild rewrites
;; the artifacts.
(define (rebuild-reason src ll expf stampf stamp)
  (cond
    [(not (and (file-exists? ll) (file-exists? expf))) "missing"]
    [(let ([st (file-modification-time src)])
       (not (and (time<=? st (file-modification-time ll))
                 (time<=? st (file-modification-time expf))))) "source changed"]
    [(not (equal? (stamp-identity (read-stamp stampf)) stamp)) "compiler changed"]
    [(not (includes-fresh? (stamp-includes (read-stamp stampf)) ll expf))
      "included source changed"]
    [(not (answers-fresh? (stamp-answers (read-stamp stampf))))
      "a (library ...) requirement's answer changed"]
    [else "stale"]))

;; Compile+link a program that imports libraries.  `exe` is the output path.
;; Resolves the transitive import closure, builds/reuses each unit in topological
;; order (its import env drawn from its already-built dependencies' export tables),
;; compiles the program against its DIRECT imports, and links runtime + every unit
;; in the closure + the program.  The program's @scheme_entry runs the whole
;; closure's __init in dependency order (change: module-generalize).
;; Build the modular artifact SET without linking (change: driver-backend-rehome):
;; resolve the transitive import closure (incl. the auto-imported (scheme base)
;; when the prelude is enabled), build/reuse each unit .ll (with the host header),
;; compile the program .ll against its direct imports, and RETURN the ordered unit
;; .ll list (topological/link order) plus the program .ll.  The three backends
;; (aot/jit/bitcode) each consume this same set, so re-home + import resolution is
;; one path, not per-backend.
;; --- closed-world AOT tree-shaking (change: aot-release-profile) -------------
;; `program-root-internals` and `str-contains?` used to live here.  They MOVED to
;; src/core.ss (change: chez-free-unit-pipeline, design D8), because emit build now
;; shakes too and the rule for "which of a unit's candidate names does this program's IR
;; actually mention" must have exactly one implementation.  It has already had one subtle
;; bug fixed in it (`member` vs `memq`, below), and a divergence between the two paths
;; would surface as undefined symbols at link time on one of them only.  This driver keeps
;; the calls; core.ss carries the definitions and the reasoning.

;; `shake?` (AOT ship path) prunes EVERY unit in the closure to the bindings still
;; reached, walking the closure in reverse topological order so that each unit is
;; shaken against its importers' already-pruned form (change: import-dag-tree-shaking,
;; design D1).  The first cut shook only a direct import of the program that no other
;; unit imported -- sound, but it left the substrate whole once (scheme base) began
;; importing it.  Backward propagation is what retires that limit.
(define (build-modular-artifacts src out prelude?)
  (build-modular-artifacts* src out prelude? #f))
(define (build-modular-artifacts* src out prelude? shake?)
  (set-source-home! src)
  (let* ([user-forms (read-program src)]
         ;; Stage 3: the prelude's procedures come from the auto-imported (scheme
         ;; base) library, not a prepend; only its derived-form macros are merged
         ;; as prelude-forms (compile-time).  --no-prelude adds neither.
         [direct-imports (with-scheme-base (car (collect-imports user-forms)) prelude?)]
         [manifest (read-manifest *manifest-path*)]
         [prelude-forms '()]
         [header (host-target-header)]
         ;; compiler identity, computed ONCE per build (D4) and compared to each
         ;; unit's recorded .stamp in artifacts-fresh? (change: artifact-compiler-stamp).
         [stamp (compiler-stamp header)])
    (let-values ([(order dl-cache) (toposort-libs direct-imports manifest)])
      ;; build/reuse each unit in topo order, accumulating (name . export-table)
      ;; and the .ll paths for linking.
      (let loop ([libs order] [tables '()] [lls '()])
        (if
          (null? libs)
          ;; every unit ready: compile the program against its DIRECT imports'
          ;; tables, ordering the whole closure's inits by topo order.
          (let* ([direct-tables (map (lambda (n) (cdr (assoc n tables)))
                                     direct-imports)]
                 [prog-ll (string-append out ".ll")] ; beside the exe, not the source
                 ;; The libraries above each moved the source home to their own .sld, and
                 ;; the program's top-level includes splice again inside the compile below
                 ;; (change: portable-library-surface), so put it back on the program.
                 [_ (set-source-home! src)]
                 ;; The program is the unit under inspection; the library units above
                 ;; keep no-dump, matching the shipped paths' default (design D7 --
                 ;; the driver has no --dump-all).
                 [prog-ir (compile-program-with-imports
                            prelude-forms
                            ;; the same markers the shipped
                            ;; driver inserts (design D3)
                            (locate-program-forms (program-source-text src) user-forms)
                            direct-tables
                            order
                            *dumpf*)]
                 ;; No name->ll map here any more: the shake produces a .ll for EVERY unit,
                 ;; so nothing falls back to the full artifact (import-dag-tree-shaking).
                 [prog-text (string-append header prog-ir)])
            (write-text prog-ll prog-text)
            (note "compile ~a -> ~a  [~a bytes]\n"
                  src
                  prog-ll
                  (string-length prog-text))
            (if
              (not shake?)
              (values (reverse lls) prog-ll) ; unit .ll's in link order + program .ll
              ;; AOT tree-shake: rebuild EVERY unit to the roots imposed on it, in
              ;; REVERSE topological order (change: import-dag-tree-shaking, design D1).
              ;;
              ;; The old rule shook only a direct import of the program that no other unit
              ;; imports, with this justification: an importer kept full could reference a
              ;; binding a dependency dropped.  That hazard is entirely a property of
              ;; ORDER.  Finalize importers first and it cannot arise -- so both gates go,
              ;; and with them the reason `(emit internal)` shipped whole in every binary
              ;; ever built (`(scheme base)` imports it, so it was unprunable by
              ;; construction: 348,536 B and 161 symbols to support 1 standard-library
              ;; binding in a `car`-only program).
              ;;
              ;; `root-text` accumulates: the program's IR, then each unit's FINAL (pruned)
              ;; IR as it is produced.  Because we walk in reverse topo order, every unit
              ;; that could import NM is already in that string when NM is shaken.  Units
              ;; that do NOT import NM are in it too and cost nothing -- a unit emits
              ;; `ptr @"X:name"` only for a library it imports, so a non-importer mentions
              ;; none of NM's symbols.  See program-root-internals in src/core.ss.
              ;;
              ;; Historical note kept because it cost a debugging session: the retired
              ;; guard used `member`, not `memq`, because a library name is a LIST of
              ;; symbols read from different places (the toposort, the program's source,
              ;; each .sld's import clause) -- equal? but never eq?.  With `memq` it
              ;; silently never fired, which was unreachable until (scheme base) imported
              ;; the substrate and the fixed point failed to link (scheme-base-partition).
              (let shake ([rest (reverse order)]
                          [root-text prog-text]
                          [done (quote ())])
                (if
                  (null? rest)
                  ;; final list back in topo (link) order -- the linker's order is not
                  ;; the shake's order and this change does not alter it.
                  (values (map (lambda (nm) (cdr (assoc nm done))) order) prog-ll)
                  (let* ([nm (car rest)]
                         [dl (cdr (assoc nm dl-cache))]
                         [exps (caddr dl)]
                         ;; the unit's exports plus what its exported macros' templates
                         ;; reach (change: library-macro-export, design D6)
                         [cands
                           (library-root-candidates nm exps (cdr (assoc nm tables)))]
                         [roots (program-root-internals root-text nm cands)]
                         [imp-t (map (lambda (n) (cdr (assoc n tables))) (cadr dl))]
                         [res (compile-library (car dl)
                                               (dl-import-specs dl)
                                               (caddr dl)
                                               (cadddr dl)
                                               imp-t
                                               no-dump
                                               roots)]
                         [txt (string-append header (car res))]
                         [pll (string-append out "." (lib-basename nm) ".pruned.ll")])
                    (write-text pll txt)
                    ;; A unit the program does not import directly can only have been
                    ;; rooted through an importer -- worth saying, because that is the
                    ;; case that used to be impossible.
                    (note "shake ~s -> ~a  [~a exports reached, ~a bytes~a]\n"
                          nm
                          pll
                          (length roots)
                          (string-length txt)
                          (if (member nm direct-imports) "" ", via importers"))
                    (shake (cdr rest)
                           (string-append root-text txt)
                           (cons (cons nm pll) done)))))))
          ;; build or reuse one library
          (let* ([name (car libs)]
                 [entry (manifest-lookup manifest name)]
                 [art-dir (caddr entry)]
                 [dl (cdr (assoc name dl-cache))]
                 [base (lib-basename name)]
                 [ll (string-append art-dir "/" base ".ll")]
                 [expf (string-append art-dir "/" base ".exports")]
                 [stampf (string-append art-dir "/" base ".stamp")])
            (if (artifacts-fresh? (cadr entry) ll expf stampf stamp)
                ;; reuse: read the export table back from the artifact
                (let ([table (car (read-program expf))])
                  (note "reuse ~s -> ~a  [fresh]\n" name ll)
                  (loop (cdr libs) (cons (cons name table) tables) (cons ll lls)))
                ;; rebuild: import env comes from this lib's already-built deps.
                ;; Capture the reason BEFORE writing (the writes make it fresh again).
                (let* ([reason (rebuild-reason (cadr entry) ll expf stampf stamp)]
                       [imp-tables (map (lambda (n) (cdr (assoc n tables))) (cadr dl))]
                       [res (compile-library (car dl)
                                             (dl-import-specs dl)
                                             (caddr dl)
                                             (cadddr dl)
                                             imp-tables
                                             no-dump)]
                       [ll-text (string-append header (car res))])
                  (sh "mkdir" (string-append "mkdir -p " art-dir))
                  (write-text ll ll-text)
                  ;; `render-export-table`, not `write`: the export datum carries a
                  ;; library's compile-time interface, whose templates may hold
                  ;; characters that Chez's `write` and Emit's own reader spell
                  ;; differently. Canonical metadata and one graph renderer on
                  ;; every compilation path keep emit lib's artifact byte-identical
                  ;; to the driver's, independently of fresh/restored dependencies.
                  (let ([o (open-output-file expf 'replace)])
                    (display (render-export-table (cadr res)) o)
                    (newline o)
                    (close-port o))
                  ;; write the .stamp LAST so a torn write fails safe toward
                  ;; rebuild (D3); `write` (not display) so the digest string
                  ;; round-trips as a string, not a symbol.
                  (let ([o (open-output-file stampf 'replace)])
                    (write (stamp-datum stamp
                                        (library-includes name)
                                        (library-answers-of name))
                           o)
                    (newline o)
                    (close-port o))
                  ;; The macro count rides the existing metrics clause and only when
                  ;; there is one, so a library that exports no macro narrates exactly
                  ;; what it always did (change: library-macro-export; docs/OUTPUT.md).
                  (note
                    "compile ~s -> ~a  [~a bytes~a, recompile: ~a]\n"
                    name
                    ll
                    (string-length ll-text)
                    (let ([n (length (ct-macros (table-ct-half (cadr res))))])
                      (if (= n 0) "" (string-append ", " (number->string n) " macros")))
                    reason)
                  (loop (cdr libs)
                        (cons (cons name (cadr res)) tables)
                        (cons ll lls))))))))))

;; --- modular-set backend consumers (change: driver-backend-rehome) ---------
;; Each takes the unit .ll's (link order) + the program .ll and drives one exit.
(define (lls->string lls)
  (apply string-append (map (lambda (l) (string-append l " ")) lls)))

;; AOT: clang links runtime + every unit + program -> native exe.
(define (link-modular-aot unit-lls prog-ll exe)
  (sh "clang"
      (string-append aot-cc
                     " "
                     ship-opt
                     " "
                     ship-lto
                     " -Wno-override-module -I"
                     gc-inc
                     " -L"
                     gc-lib
                     " "
                     runtime-c
                     " "
                     (lls->string unit-lls)
                     prog-ll
                     " -lgc -lm -o "
                     exe))
  (note "link ~a + ~a unit(s) -> ~a  [aot ~a ~a, modules]\n"
        prog-ll
        (length unit-lls)
        exe
        ship-opt
        ship-lto))

;; assemble each .ll in the set to a sibling .bc; return the .bc paths in order.
(define (assemble-set lls)
  (map (lambda (ll)
         (let ([bc (string-append ll ".bc")])
           (sh "llvm-as" (string-append (tool "llvm-as") " " ll " -o " bc))
           bc))
       lls))

;; JIT: assemble the whole set + the runtime to bitcode, llvm-link them into one
;; module (so the units' scheme.base:* globals, the program, and rt_* / C main all
;; join), and run in-process via lli with libgc loaded.
(define (run-jit-modular unit-lls prog-ll base)
  (let* ([rbc (string-append base ".rt.bc")]
         [cbc (string-append base ".combined.bc")]
         [bcs (assemble-set (append unit-lls (list prog-ll)))])
    (sh "clang-emit"
        (string-append (tool "clang")
                       " -I"
                       gc-inc
                       " -emit-llvm -c "
                       runtime-c
                       " -o "
                       rbc))
    (sh "llvm-link"
        (string-append (tool "llvm-link") " " (lls->string bcs) rbc " -o " cbc))
    (sh "lli" (string-append (tool "lli") " --dlopen=" gc-dylib " " cbc))))

;; Bitcode: llvm-link the whole set into one program .bc (the inspectable/opt-able
;; artifact), then codegen that .bc + runtime to a native exe.
(define (build-bitcode-modular unit-lls prog-ll exe base)
  (let* ([bc (string-append base ".bc")]
         [bcs (assemble-set (append unit-lls (list prog-ll)))])
    (sh "llvm-link" (string-append (tool "llvm-link") " " (lls->string bcs) "-o " bc))
    (sh "clang(bc)"
        (string-append (tool "clang")
                       " "
                       ship-opt
                       " -Wno-override-module -I"
                       gc-inc
                       " -L"
                       gc-lib
                       " "
                       runtime-c
                       " "
                       bc
                       " -lgc -lm -o "
                       exe))
    (note "link ~a + ~a unit(s) -> ~a -> ~a  [bitcode, modules]\n"
          prog-ll
          (length unit-lls)
          bc
          exe)))

;; --- argument handling ---
;; `via?` (env SCHEMEC=<path> or --via-schemec) routes the batch forms->IR step
;; through the compiled `schemec` (path C, D4) instead of the in-process core.
(define (main args)
  (let loop ([args args]
             [src #f]
             [out #f]
             [dump? #f]
             [backend "aot"]
             [prelude? #t]
             [repl? #f]
             [emit-ir? #f]
             [via? (and (getenv "SCHEMEC") #t)])
    (cond
      [(null? args)
        (cond
          [repl? (run-repl prelude?)]
          [emit-ir? (emit-ir-filter prelude?)]
          [else
            (unless src
              (error
                'compile
                "usage: compile.ss SRC.scm [-o OUT] [--dump] [-q|-v] [--backend aot|jit|bitcode] [--no-prelude] [-L DIR] [--no-library-paths] [--via-schemec]\n   or: compile.ss --repl [--no-prelude]\n   or: compile.ss --emit-ir [--no-prelude] < SRC.scm  (IR text on stdout)\n   (-L/--library-path and EMIT_LIBRARY_PATH add conventional library roots; the user root $XDG_DATA_HOME/emit/lib or ~/.local/share/emit/lib follows project lib/)\n   (-q/-v or env EMIT_VERBOSITY=quiet|verbose control status output; see docs/OUTPUT.md)\n   (--via-schemec / env SCHEMEC=<path>: run forms->IR through the compiled schemec)"))
            (let* ([out (or out (strip-ext src))]
                   [ll (string-append out ".ll")]
                   ;; --dump = full per-pass form trace; -v = concise stage names; else silent
                   [dumpf (cond
                            [dump? dump]
                            [(>= driver-verbosity 2) announce-stage]
                            [else no-dump])])
              ;; The modular path is reached through build-modular-artifacts*, which does
              ;; not take a dumper, so publish it here (change: emit-dump-stages).  Before
              ;; this, --dump on the DEFAULT path (prelude on, or any import) was silently
              ;; ignored: only --no-prelude + no imports, the compile-file path below, ever
              ;; dumped.  Wiring the existing dumper through is what lets the shipped
              ;; binary's dump be checked against this one on the modular path every command takes
              ;; (test/dump-parity-tests.sh).
              (set! *dumpf* dumpf)
              (cond
                ;; Module-aware path for ALL backends (change: driver-backend-rehome):
                ;; a program that imports libraries -- or, with the prelude enabled, any
                ;; program (it auto-imports (scheme base), Stage 3) -- resolves its
                ;; libraries once into the modular artifact set, which aot/jit/bitcode
                ;; each consume.  This is what re-homes jit/bitcode (no prelude prepend,
                ;; and they now handle imports) (changes: module-artifacts-vertical-slice,
                ;; module-prelude-scheme-base, driver-backend-rehome).
                [(or prelude? (pair? (program-imports src)))
                  ;; shake only the AOT ship path (closed-world); jit/bitcode consume full units.
                  (let-values ([(unit-lls prog-ll) (build-modular-artifacts*
                                                     src
                                                     out
                                                     prelude?
                                                     (string=? backend "aot"))])
                    (case (string->symbol backend)
                      [(aot) (link-modular-aot unit-lls prog-ll out)]
                      [(bitcode) (require-llvm-tools)
                                 (build-bitcode-modular unit-lls prog-ll out out)]
                      [(jit) (require-llvm-tools)
                             (run-jit-modular unit-lls prog-ll out)]
                      [else (error 'compile
                                   "unknown backend (want aot|jit|bitcode)"
                                   backend)]))]
                [else
                  ;; --no-prelude + no imports: a single self-contained module (no (scheme
                  ;; base)), driven to any backend as before.
                  (compile-file src ll dumpf prelude? via?)
                  (case (string->symbol backend)
                    [(aot) (link ll out)
                           (note "link ~a -> ~a~a  [aot]\n"
                                 ll
                                 out
                                 (if via? "  (via schemec)" ""))]
                    [(bitcode) (require-llvm-tools)
                               (let ([bc (string-append out ".bc")])
                                 (emit-bitcode ll bc)
                                 (build-bitcode-exe bc out)
                                 (note "link ~a -> ~a -> ~a  [bitcode]\n" ll bc out))]
                    [(jit) (require-llvm-tools) (run-jit ll out)]
                    [else (error 'compile
                                 "unknown backend (want aot|jit|bitcode)"
                                 backend)])]))])]
      [(string=? (car args) "--manifest")
        (set! *manifest-path* (cadr args))
        (set! *manifest-explicit?* #t)
        (loop (cddr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(or (string=? (car args) "-L") (string=? (car args) "--library-path"))
        (set! *library-paths* (append *library-paths* (list (cadr args))))
        (loop (cddr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "--no-library-paths")
        (set! *library-paths-enabled?* #f)
        (loop (cdr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "--no-manifest-chain")
        ;; The bootstrap driver reads one manifest; accept the production command's
        ;; compatibility control so scripts can share resolver arguments.
        (loop (cdr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "-o")
        (loop (cddr args) src (cadr args) dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "-q")
        (set! driver-verbosity 0)
        (loop (cdr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "-v")
        (set! driver-verbosity 2)
        (loop (cdr args) src out dump? backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "--dump")
        (loop (cdr args) src out #t backend prelude? repl? emit-ir? via?)]
      [(string=? (car args) "--backend")
        (loop (cddr args) src out dump? (cadr args) prelude? repl? emit-ir? via?)]
      [(string=? (car args) "--no-prelude")
        (loop (cdr args) src out dump? backend #f repl? emit-ir? via?)]
      [(string=? (car args) "--repl")
        (loop (cdr args) src out dump? backend prelude? #t emit-ir? via?)]
      [(string=? (car args) "--emit-ir")
        (loop (cdr args) src out dump? backend prelude? repl? #t via?)]
      [(string=? (car args) "--via-schemec")
        (loop (cdr args) src out dump? backend prelude? repl? emit-ir? #t)]
      [else (loop (cdr args) (car args) out dump? backend prelude? repl? emit-ir? via?)])))

;; cond-expand's platform identifiers (design D12), read from the host Chez's machine
;; type the way the native entries read them from the runtime: a6osx/arm64osx/ta6le/...
;; A riscv64 Chez names its machine rv64le or trv64le (issue #248).
(set-platform-features!
  (let ([m (symbol->string (machine-type))])
    (append (if (or (string-suffix? "osx" m) (string-suffix? "le" m)) '(posix) '())
            (cond
              [(string-suffix? "osx" m) '(darwin)]
              [(string-suffix? "le" m) '(linux)]
              [else '()])
            (let has? ([i 0])
              (cond
                [(> (+ i 2) (string-length m)) '()]
                [(string=? (substring m i (+ i 2)) "a6") '(x86-64)]
                [(and (<= (+ i 5) (string-length m))
                      (string=? (substring m i (+ i 5)) "arm64")) '(aarch64)]
                [(and (<= (+ i 4) (string-length m))
                      (string=? (substring m i (+ i 4)) "rv64")) '(riscv64)]
                [else (has? (+ i 1))])))))

(main (command-line-arguments))
