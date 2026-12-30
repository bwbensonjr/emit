;;; repl-core.ss -- the interactive REPL orchestration, in the compiled core.
;;;
;;; Change: repl-embedded-incremental.  This is the incremental, stateful half of
;;; the compiler that used to live in the Chez driver (`run-repl`, compile.ss).
;;; Ported here it compiles under Emit itself, so the interactive `--repl`
;;; runs its compilation in-process (no Chez, no per-form subprocess) -- the same
;;; embedding Path A that emit run uses for batch.
;;;
;;; It is assembled ONLY into the REPL embedded compiler (tools/assemble-core.ss
;;; --repl-entry), after the pure core (parse/expand/passes/emit/core.ss) whose
;;; functions it drives: make-repl-env, expand, normalize-define, define-form?,
;;; define-syntax-form?, define-name, parse-define-syntax, repl-lower-form(*),
;;; repl-register-define!, repl-lcode, emit-repl-module, emit-repl-batch, union*,
;;; *core-keywords*/*prims*/*extra-op-keywords*, and read-all-from-string.
;;;
;;; SESSION STATE lives as top-level mutable globals: being A-linked in one host
;;; process, they persist across the host's repeated `scheme_entry` calls -- which
;;; is exactly the incremental-compilation state `run-repl` threaded by hand.
;;; The form/gensym counter (*repl-n*) is initialized once by init-session and
;;; only ever incremented, never reset per form (run-repl's @__repl_N discipline).

;; #(name->mangled-sym alist, generation)
(define *repl-env* (make-repl-env))

;; ((name . transformer) ...)
(define *repl-macro-env* (quote ()))

;; hygiene "known bindings" set
(define *repl-known* (quote ()))

;; Import views are kept separately from session definitions so replacing the
;; implicit base view can remove names without disturbing earlier compiled code.
;; Each entry holds the import sets from one committed declaration.
(define *repl-import-specs* (quote ()))
(define *repl-import-views* (quote ()))
(define *repl-implicit-base?* #f)
(define *repl-own-names* (quote ()))
(define *repl-own-macros* (quote ()))
(define *repl-source-names* (quote ()))
(define *repl-source-aliases* (quote ()))
(define *repl-owned-globals* (quote ()))
(define *repl-syntax-n* 0)

;; per-form thunk counter (@__repl_N)
(define *repl-n* 0)

;; Loaded units, each the export-table datum (lib-name exports-alist call-rows)
;; compile-library returns -- so a loaded unit's session record IS the import table
;; its dependents need (changes: module-artifacts-vertical-slice,
;; cross-unit-direct-calls).
(define *repl-libs* (quote ()))

;; The session's direct-call table: mangled symbol -> (label . arity), merged from
;; each imported unit's call rows, so an interactive form direct-calls a library
;; procedure exactly as a batch program does (change: cross-unit-direct-calls).
(define *repl-calls* (quote ()))

;; ((lib-name . (import-name ...)) ...) each loaded unit's DIRECT imports -- the run
;; path computes a program's transitive init closure in topological order over this
;; in-memory graph, since the driver's toposort-libs reads files and is Chez-only
;; (change: run-door-user-libraries).
(define *repl-lib-imports* (quote ()))

;; Snapshot used only while the REPL host registers an on-demand directory closure.
;; A failed closure restores these compiler-visible registrations; LLVM modules already
;; added by the host may remain inert, but no library becomes importable from them.
(define *repl-registration-transaction* #f)

(define (repl-registration-begin)
  (if *repl-registration-transaction*
      (cons (quote error) "library registration transaction already active")
      (begin
        (set! *repl-registration-transaction*
          (vector *repl-libs* *repl-lib-imports* *repl-calls*))
        (cons (quote ok) ""))))

(define (repl-registration-rollback)
  (when *repl-registration-transaction*
    (set! *repl-libs* (vector-ref *repl-registration-transaction* 0))
    (set! *repl-lib-imports* (vector-ref *repl-registration-transaction* 1))
    (set! *repl-calls* (vector-ref *repl-registration-transaction* 2))
    (set! *repl-registration-transaction* #f))
  (cons (quote ok) ""))

(define (repl-registration-commit)
  (set! *repl-registration-transaction* #f)
  (cons (quote ok) ""))

;; register a define-syntax in the session (mirrors run-repl's note-syntax!)
(define (repl-note-syntax! form)
  (set! *repl-source-names* (cons (cadr form) *repl-source-names*))
  (repl-merge-source-aliases! (list (cons (cadr form) (cadr form))))
  (let ([entry (parse-define-syntax form)])
    (set! *repl-own-macros* (cons entry *repl-own-macros*))
    (set! *repl-macro-env* (cons entry *repl-macro-env*)))
  (set! *repl-known* (cons (cadr form) *repl-known*)))

;; A membership table over a list, built once for one operation (an import's install).
(define (repl-eq-set lst)
  (let ([t (make-eq-hash-table)])
    (for-each (lambda (x) (hash-table-set! t x #t)) lst)
    t))

;; The session index: a membership index for each session list a form searches (issue #270;
;; change: repl-incremental-session-index, design D2).  The lists stay the session state,
;; and `compile-one-form`'s snapshot restores them as before; each index notices a restored
;; list and rebuilds itself from it.  The environment's own first-entry index is in
;; `*repl-env*` (`repl-env-first`).  The record rides the state vector, so a form extends
;; the tables the previous form left instead of building them again.
(define (make-repl-index)
  (vector (make-list-index 'member)
          (make-list-index 'member)
          (make-list-index 'member)
          (make-list-index 'member)
          (make-repl-scope-state)
          (make-list-index 'cdr)))
;; Built once `make-repl-scope-state` is defined, below.
(define *repl-index* #f)
(define (repl-source-set)
  (list-index-table (vector-ref *repl-index* 0) *repl-source-names*))
(define (repl-own-set) (list-index-table (vector-ref *repl-index* 1) *repl-own-names*))
(define (repl-owned-set)
  (list-index-table (vector-ref *repl-index* 2) *repl-owned-globals*))
(define (repl-known-set) (list-index-table (vector-ref *repl-index* 3) *repl-known*))

;; Register the names a definition form binds: known identifiers for hygiene, and -- since
;; a binding shadows a keyword (change: binding-aware-expander, issue #103) -- a keyword of
;; the same name is dropped from the session's macro environment, so a LATER form's use of
;; that name is an ordinary call.  The batch paths get this from `prune-shadowed-macros`
;; over their whole form list; a session's forms arrive one at a time, so it is applied
;; per form here.  Both are session state, restored with the rest of the snapshot when a
;; form's compile fails.
;;
;; Own names and known names are sets, so a name already present is not consed again: a
;; redefinition leaves both lists as they were (issue #270, design D3).
(define (repl-note-defines! names)
  (for-each
    (lambda (n)
      (set! *repl-own-names*
        (list-index-cons-new *repl-own-names* (list n) (vector-ref *repl-index* 1)))
      (set! *repl-known*
        (list-index-cons-new *repl-known* (list n) (vector-ref *repl-index* 3)))
      (set! *repl-own-macros* (prune-shadowed-macros *repl-own-macros* (list n)))
      (set! *repl-macro-env* (prune-shadowed-macros *repl-macro-env* (list n))))
    names))

;; expand a define's INIT (not its raw signature -- expanding the raw form would
;; treat a dotted param list like `(f . xs)` as an application), then rebuild a
;; simple (define name expanded-init); expand any other form whole.  (run-repl's
;; expand-form.)
(define (repl-expand-form form)
  (if (define-form? form)
      (let ([nd (normalize-define form)])
        (list (quote define) (car nd) (expand (cadr nd) *repl-macro-env* *repl-known*)))
      (expand form *repl-macro-env* *repl-known*)))

;; --- error rendering (for the host to report a compile error on stderr) -----
;; A raised object is normally an R7RS error object ("who: message" + irritants);
;; render it to a plain string.
;;
;; The "best-effort irritant rendering is fine" rationale this carried is what aged
;; (change: reader-datum-parity; issue #52).  The harnesses do discard the text, but
;; USERS do not, and the `?` this fell through to swallowed the one part of the message
;; the user typed -- `(import (bad))` reported "imported library not loaded ?", dropping
;; the library name.  It falls through to render-datum-loose instead, which fixes every
;; LIST irritant on every compilation path at once rather than one call site: render-datum moved to
;; src/core.ss during module-frontend-diagnostics for exactly this reason.
;;
;; The LOOSE renderer, not the strict one: strict raises for a character with no portable
;; external representation, and raising while formatting an error message would replace a
;; diagnostic with a secondary failure (design D4).
;;
;; The symbol/string/number arms stay ahead of it: they are the common irritants and the
;; hot path, and a bare symbol must render as its name rather than acquire quoting.
(define (repl-irritant->string x)
  (cond
    [(symbol? x) (symbol->string x)]
    [(string? x) x]
    ;; A NUMBER renders too (change: reader-lexical-conformance): the reader's reports
    ;; name a source position, and rendering that as "?" told the user nothing about
    ;; where the unterminated comment opened.  Every other numeric irritant gains from
    ;; the same arm.
    [(number? x) (number->string x)]
    [else (render-datum-loose x)]))
(define (repl-irritants->string xs)
  (if (null? xs)
      ""
      (string-append " "
                     (string-append (repl-irritant->string (car xs))
                                    (repl-irritants->string (cdr xs))))))
(define (repl-error->string e)
  (if (error-object? e)
      (string-append (error-object-message e)
                     (repl-irritants->string (error-object-irritants e)))
      "error"))

;; --- compile one entered form (run-repl's `feed`, minus the host framing) ---
;; Snapshot all session state, compile the form under an in-language `guard`, and
;; on a raised error restore the snapshot so a bad form never corrupts the session
;; (design D3).  Returns a (status . payload) pair the host destructures:
;;   (ok     . (ir-text . entry-name))   host JITs + looks up entry-name
;;   (error  . message-string)           host reports on stderr; session continues
;;   (syntax . registered-name)          a define-syntax was registered
(define (compile-one-form form)
  ;; A `load`ed form arrives as (begin MARKER FORM) and is compiled piece by piece; the
  ;; marker names the location every procedure in the pieces after it is defined at
  ;; (change: add-static-error-context, design D5).
  (let ([marker (and (pair? form)
                     (eq? (car form) (quote begin))
                     (pair? (cdr form))
                     (form-location-marker? (cadr form))
                     (cadr form))])
    (when marker (set-form-location! (list (cadr marker) (caddr marker)))))
  (let ([s0 (vector-ref *repl-env* 0)]
        [s1 (vector-ref *repl-env* 1)]
        [sme *repl-macro-env*]
        [sk *repl-known*]
        [son *repl-own-names*]
        [som *repl-own-macros*]
        [ssrc *repl-source-names*]
        [ssaliases *repl-source-aliases*]
        [sog *repl-owned-globals*]
        [ssn *repl-syntax-n*]
        [sn *repl-n*])
    (guard (e (#t (vector-set! *repl-env* 0 s0)
                  (vector-set! *repl-env* 1 s1)
                  (set! *repl-macro-env* sme)
                  (set! *repl-known* sk)
                  (set! *repl-own-names* son)
                  (set! *repl-own-macros* som)
                  (set! *repl-source-names* ssrc)
                  (set! *repl-source-aliases* ssaliases)
                  (set! *repl-owned-globals* sog)
                  (set! *repl-syntax-n* ssn)
                  (set! *repl-n* sn)
                  (cons (quote error) (repl-error->string e))))
      (cond
        ;; A define-library at the prompt is not an expression: ordinary parsing reads it
        ;; as an application over internal defines and reports a malformed body, a message
        ;; about the misparse rather than the limit (issue #49, change:
        ;; module-frontend-diagnostics).  Raised, not returned, so it takes the same
        ;; recoverable path as every other compile-time error -- the guard above restores
        ;; the session snapshot and the host returns to the prompt (design D6).  Whether
        ;; the prompt SHOULD accept one is #49's own question; this states what it does.
        [(define-library-form? form)
          (error 'define-library
                 (string-append "libraries are not defined at the prompt: "
                                (render-datum (cadr form))
                                " -- a library is imported, named in the manifest"))]
        ;; A top-level include, include-ci, or cond-expand at the prompt (change:
        ;; portable-library-surface, design D8).  It may stand for any number of forms --
        ;; definitions, imports, expressions -- and each must be compiled, run, and (for an
        ;; import) initialized before the next, exactly as if it had been typed.  So the
        ;; splice is QUEUED rather than compiled here, and the host drains the queue a form
        ;; at a time through mode 22, handling each result as it handles one typed form.
        ;; A session binding of the keyword shadows it, as a local binding does in a body.
        [(repl-source-splicing-form form)
          =>
          (lambda (splicing)
            (note-unit-include-origins! (list splicing))
            (set! *repl-pending* (splice-toplevel-forms (list splicing) #f (quote ())))
            (cons (quote splice) (number->string (length *repl-pending*))))]
        [(import-form? form)
          ;; (import (L) ...): the unit is already registered (mode 4) so no module is
          ;; emitted here (change: module-artifacts-vertical-slice).  What IS emitted is
          ;; the closure's initialization order: a manifest library's `__init` no longer
          ;; runs at startup, so the prompt is where it runs (change:
          ;; defer-manifest-library-init).
          ;;
          ;; The MERGE deliberately does not happen here -- the host runs those `__init`
          ;; thunks first and then calls mode 6 to merge (design D2).  Ordering it the
          ;; other way would bind a library's names and only then discover that its body
          ;; raises.  The libraries are all checked for registration before any symbol is
          ;; returned, so an unresolved import is still reported from this arm.
          ;; The libraries the import SETS reach (change: portable-library-surface):
          ;; parsing them here is also where a malformed set is reported, before any
          ;; library is resolved or initialized.
          (let* ([libs (import-specs->libraries (cdr form))]
                 [missing (filter (lambda (lib) (not (assoc lib *repl-libs*))) libs)])
            (if
              (pair? missing)
              ;; Directory providers are intentionally not enumerated at startup.  Ask the
              ;; host to resolve these names, register their dependency closure, and retry
              ;; this same import.  No session binding has been merged at this point.
              (cons (quote resolve) "")
              ;; run-closure-order, not the named libraries: an `__init` reads globals the
              ;; libraries it imports define, and this is the emit run command's own ordering
              ;; (design D4), so a session and a delivered program initialize a closure
              ;; alike.
              (begin
                ;; Derive every set's table NOW, while a failure is still a compile-time
                ;; error of this form: a set naming an absent export must be reported
                ;; before any `__init` runs, not from the mode-6 merge after it.
                (repl-candidate-import-views
                  (append *repl-import-specs* (list (cdr form))))
                (cons (quote import) (baked-init-symbols (run-closure-order libs))))))]
        [else (repl-compile-source-form form)]))))

(define (repl-source-splicing-form form)
  (and (pair? form)
       (let ([binding (repl-binding-lookup (repl-session-bindings) (car form))])
         (and binding
              (eq? (cadr binding) 'core)
              (let ([canonical (cons (cadddr binding) (cdr form))])
                (and (splicing-form? canonical) canonical))))))

;; The shared frontend recognizes syntax by binding before the REPL discovers
;; definitions. A renamed define or define-syntax therefore follows the same
;; path as its ordinary spelling, and generated definition groups persist.
(define (repl-compile-source-form form)
  (let* ([old-macros *repl-macro-env*]
         [old-env (vector-ref *repl-env* 0)]
         ;; What every source name means BEFORE this form: the expansion resolves
         ;; against it, and a group's redefinitions carry their values from it.
         [old-bindings (repl-session-bindings)]
         ;; The session's prepared scope (issue #270; change:
         ;; repl-incremental-session-index, design D5).
         [scope (repl-expansion-scope)]
         [expanded (frontend-expand-forms (list form)
                                          old-macros
                                          *repl-known*
                                          old-bindings
                                          (list 'repl *repl-syntax-n*)
                                          scope)]
         [forms (car expanded)]
         [macros (cadr expanded)])
    (repl-scope-after-expansion! scope)
    ;; Only binders originating in source are visible to later source forms.
    ;; Introduced globals and transformers remain in the protected registry.
    ;;
    ;; Source names and known names are sets that grow at the front, and the four filters
    ;; below run only when the form defined a macro: a form that changes nothing leaves
    ;; each session list the same object, so the session index extends rather than
    ;; rebuilds (issue #270; change: repl-incremental-session-index, design D3).
    (set! *repl-source-names*
      (list-index-cons-new *repl-source-names*
                           (frontend-source-targets expanded)
                           (vector-ref *repl-index* 0)))
    (repl-merge-source-aliases! (frontend-source-aliases expanded))
    (set! *repl-syntax-n* (+ *repl-syntax-n* 1))
    (when (pair? macros)
      (set! *repl-macro-env*
        (append macros (filter (lambda (m) (not (assq (car m) macros))) old-macros)))
      (set! *repl-own-macros*
        (append macros
                (filter (lambda (m) (not (assq (car m) macros))) *repl-own-macros*)))
      (set! *repl-own-names*
        (filter (lambda (n) (not (assq n macros))) *repl-own-names*))
      (vector-set! *repl-env*
                   0
                   (filter (lambda (p) (not (assq (car p) macros)))
                           (vector-ref *repl-env* 0)))
      (set! *repl-known*
        (list-index-cons-new *repl-known*
                             (map car macros)
                             (vector-ref *repl-index* 3))))
    (if
      (null? forms)
      (begin
        (repl-scope-sync!)
        (cons (quote syntax) (if (pair? form) (render-datum (cadr form)) "")))
      (let* ([dn (and (null? (cdr forms)) (define-name (car forms)))]
             [d (dump-tagged
                  (make-dumper #f)
                  (if dn
                      (string-append "define " (symbol->string dn))
                      (string-append "form " (number->string (+ *repl-n* 1)))))]
             ;; The slots the session has emitted before this form: the values of its
             ;; environment now, before the form registers any (design D6).  Asked once,
             ;; so the table stays as it is until `emit-repl-module` has used it.
             [prior (let ([slots (list-index-table (vector-ref *repl-index* 5)
                                                   (vector-ref *repl-env* 0))])
                      (lambda (sym) (hash-table-ref/default slots sym #f)))]
             [group? (pair? (cdr forms))]
             ;; Read BEFORE the group registers its generations (design D4).
             [carries (if group?
                          (repl-group-carries *repl-env*
                                              old-bindings
                                              (frontend-source-aliases expanded)
                                              forms)
                          (quote ()))]
             ;; The names this form's definitions bind, gathered as they are noted.
             [defined (quote ())])
        ;; A loaded run of definitions carries one `%form-location` marker per source
        ;; form, but `lower` sees the whole group at once, after the last marker.  So
        ;; record each top-level procedure's own line, keyed by name, exactly as a batch
        ;; program does (design D3); `lower` consults the table before the form's single
        ;; location.  Every other form clears it, so no entry outlives its group.
        (set-toplevel-locations! (if group? (toplevel-form-locations forms) (quote ())))
        ;; A definition of a name that is already a session global stores into that
        ;; global (change: repl-redefinition-in-place, design D1), so map each such
        ;; renamed target to it before anything registers a generation.
        (repl-map-session-targets! old-bindings
                                   (frontend-source-aliases expanded)
                                   forms)
        (for-each
          (lambda (f)
            (let ([names (cond
                           [(define-name f) => list]
                           [(record-type-form? f) (record-type-binding-names f)]
                           [else (quote ())])])
              (set! defined (append names defined))
              (repl-note-defines! names))
            (when (and group? (define-form? f)) (repl-register-define! *repl-env* f)))
          forms)
        (let* ([ils
                 (append
                   ;; Each redefined name's new generation starts out holding the value
                   ;; it replaces, so a piece that reads the name before the group's own
                   ;; `define` of it runs sees that value rather than an empty slot.  A
                   ;; session global redefined in place already holds it, so its carry
                   ;; would store the slot into itself and is left out (change:
                   ;; repl-redefinition-in-place, design D4).
                   (fold-right (lambda (c acc)
                                 (let ([slot (repl-env-lookup *repl-env* (car c))])
                                   (if (equal? (cdr c) (list 'global-ref slot))
                                       acc
                                       (cons (list 'global-set! slot (cdr c)) acc))))
                               (quote ())
                               carries)
                   (map-lr (lambda (f) (repl-lower-form* *repl-env* f (not group?)))
                           (if group? (repl-group-order forms carries) forms)))]
               [il (let loop ([es ils])
                     (if (null? (cdr es))
                         (car es)
                         (list 'seq (car es) (loop (cdr es)))))])
          ;; Keep prior generations addressable by definition-site references
          ;; captured in transformers even after the public name is redefined: each own
          ;; name's current generation is an owned global, and an environment key of its
          ;; own.  Every earlier form left that true for the names it saw, and only a name
          ;; this form defined, or one whose environment entry it added, can have changed;
          ;; so those are the names visited.  When the macro filters above replaced the
          ;; environment, every own name is (issue #270; change:
          ;; repl-incremental-session-index, design D3).  The two tables are the session
          ;; index's, asked again after each cons so they cover it.
          (let ([front (list-index-front (vector-ref *repl-env* 0) old-env)])
            (for-each
              (lambda (n)
                (let* ([p (hash-table-ref/default (repl-env-first *repl-env*) n #f)]
                       [sym (and p (cdr p))])
                  (unless (hash-table-ref/default (repl-owned-set) sym #f)
                    (set! *repl-owned-globals* (cons sym *repl-owned-globals*)))
                  (unless (hash-table-ref/default (repl-env-first *repl-env*) sym #f)
                    (vector-set! *repl-env*
                                 0
                                 (cons (cons sym sym) (vector-ref *repl-env* 0))))))
              (if front
                  (filter (lambda (n) (hash-table-ref/default (repl-own-set) n #f))
                          (append defined (map car front)))
                  *repl-own-names*)))
          ;; Only a macro this form defined can hold a context row naming this form's
          ;; unit, so with none there is nothing to finalize (design D3).
          (when (pair? macros)
            (repl-finalize-transformer-globals! (list 'repl (- *repl-syntax-n* 1))))
          (d "expand" forms)
          (d "parse+rename" il)
          (set-import-calls! *repl-calls*)
          (let* ([lc (repl-lcode il d)] [m (emit-repl-module lc (+ *repl-n* 1) prior)])
            ;; Derive this form's rows now, so the form that added them pays for them.
            (repl-scope-sync!)
            (set! *repl-n* (+ *repl-n* 1))
            (cons (quote ok) (cons (car m) (cadr m)))))))))

;; Map each target a form defines whose SOURCE name is a session global to that global
;; (change: repl-redefinition-in-place, design D1).  The expander renames a redefined
;; binder to a fresh target (`%binding.N.f`) and aliases the source name to it, so the
;; environment does not know the target yet.  With the target mapped to the session
;; global, `repl-define-slot!` finds the slot and stores into it, and a value
;; definition's initializer reads the previous value from it (issue #312).  BINDINGS are
;; the session's bindings before the form: a `session` runtime row is a session global;
;; an imported, primitive, or macro row is not, and its target gets a fresh generation.
(define (repl-map-session-targets! bindings aliases forms)
  (define (source-name-of target)
    (let loop ([as aliases])
      (cond
        [(null? as) target]
        [(eq? (cdar as) target) (caar as)]
        [else (loop (cdr as))])))
  (define (session-global target)
    (let ([b (repl-binding-lookup bindings (source-name-of target))])
      (and b
           (eq? (cadr b) (quote runtime))
           (pair? (caddr b))
           (eq? (car (caddr b)) (quote session))
           (cadddr b))))
  (for-each
    (lambda (f)
      (for-each
        (lambda (target)
          (let ([sym (session-global target)])
            (when (and sym (not (eq? (repl-env-lookup *repl-env* target) sym)))
              (vector-set! *repl-env*
                           0
                           (cons (cons target sym) (vector-ref *repl-env* 0))))))
        (cond
          [(define-name f) => list]
          [(record-type-form? f) (record-type-binding-names f)]
          [else (quote ())])))
    forms))

;; The names a group (a top-level `begin`, or a run of definitions `load` compiled
;; together) redefines, each paired with the IL of the value its SOURCE name meant
;; before the group (change: load-fidelity-and-port-reclamation, design D4).  The
;; group's thunk stores that value into the new generation before any piece runs.
;; Without it, `(begin (define saved ev) (define (ev) 20))` gave `saved` the new,
;; still-empty slot, and a reloaded file that saves a procedure before redefining it
;; trapped.
;;
;; A redefined binder reaches here under the expander's fresh target
;; (`%binding.N.ev`); ALIASES maps the source name back to it, and BINDINGS -- the
;; session's bindings before this form -- say what that source name meant:
;;   - runtime (a session generation or an imported library slot): its global.  A session
;;     generation is redefined in place (change: repl-redefinition-in-place, design D4), so
;;     its carry stores nothing and the group leaves it out; the carry still marks the name
;;     as already bound, which keeps its definition in source order (`repl-group-order`);
;;   - primitive: the primitive's first-class value, lowered as a bare reference;
;;   - a macro, or nothing at all: no prior value, so the generation starts empty
;;     and calling it before its `define` runs still traps.
;; A name the group defines twice is carried once: both definitions assign the one
;; generation every reference in the group resolves to.
(define (repl-group-carries env bindings aliases forms)
  (define (source-name-of target)
    (let loop ([as aliases])
      (cond
        [(null? as) target]
        [(eq? (cdar as) target) (caar as)]
        [else (loop (cdr as))])))
  (define (prior-value target)
    (let ([b (repl-binding-lookup bindings (source-name-of target))])
      (cond
        [(not b) #f]
        [(eq? (cadr b) (quote runtime)) (list (quote global-ref) (cadddr b))]
        [(eq? (cadr b) (quote primitive)) (repl-lower-form* env (cadddr b) #f)]
        [else #f])))
  (let loop ([fs forms] [seen (quote ())] [acc (quote ())])
    (if (null? fs)
        (reverse acc)
        (let* ([target (and (define-form? (car fs)) (define-name (car fs)))]
               [value (and target (not (memq target seen)) (prior-value target))])
          (loop (cdr fs)
                (if target (cons target seen) seen)
                (if value (cons (cons target value) acc) acc))))))

;; The order a group's pieces are lowered in (change: immutable-literals-and-hot-path-sweep,
;; design D8; issue #269).  A `define` whose value is a `lambda`, of a name defined once in
;; the group and not carried -- the session held no value for it -- runs first, in source
;; order; every other piece keeps its source order after them.  So a value definition may
;; call a procedure defined later in the same group, as at the batch top level, which
;; binds procedure definitions before other initializers.  A hoisted piece only allocates
;; a closure, so moving it reorders no observable effect; a carried name keeps its place,
;; so a redefinition still starts from the value it redefines.  The carry assignments
;; precede every piece either way.
(define (repl-group-order forms carries)
  (let* ([targets (map (lambda (f) (and (define-form? f) (define-name f))) forms)]
         [once? (lambda (n)
                  (let loop ([ts targets] [k 0])
                    (cond
                      [(null? ts) (= k 1)]
                      [(eq? (car ts) n) (loop (cdr ts) (+ k 1))]
                      [else (loop (cdr ts) k)])))]
         [hoist? (lambda (f)
                   (and (define-form? f)
                        (lambda-init? (cadr (normalize-define f)))
                        (once? (define-name f))
                        (not (assq (define-name f) carries))))])
    (append (filter hoist? forms) (filter (lambda (f) (not (hoist? f))) forms))))

;; A frontend definition group names globals before the REPL allocates their
;; persistent generations. Freeze those references once registration is complete.
(define (repl-finalize-transformer-globals! unit)
  (define (resolve-row row)
    (let ([origin (caddr row)])
      (if (and (eq? (cadr row) 'runtime)
               (pair? origin)
               (eq? (car origin) 'global)
               (equal? (cadr origin) unit)
               (memq (caddr origin) *repl-own-names*))
          (let ([target (repl-env-lookup *repl-env* (caddr origin))])
            (append (list (car row) 'runtime (list 'session target) target)
                    (cdr (cdddr row))))
          row)))
  ;; An entry none of whose rows changes stays the same object, so the session scope's
  ;; comparison of the macro environment finds only the entries that did (issue #270;
  ;; change: repl-incremental-session-index, design D3).
  (set! *repl-own-macros*
    (map
      (lambda (m)
        (if
          (contextual-transformer? m)
          (let* ([context (transformer-context m)] [resolved (map resolve-row context)])
            (if (let same? ([a context] [b resolved])
                  (or (null? a) (and (eq? (car a) (car b)) (same? (cdr a) (cdr b)))))
                m
                (make-contextual-transformer (car m)
                                             (transformer-origin m)
                                             (transformer-literals m)
                                             (transformer-rules m)
                                             resolved)))
          m))
      *repl-own-macros*))
  (set! *repl-macro-env*
    (map (lambda (m) (or (assq (car m) *repl-own-macros*) m)) *repl-macro-env*)))

;; text -> (status . payload).  Read exactly one form from the host-supplied text
;; (at the prompt, the text mode 31 read from standard input), then compile it.
;; Wrapped in the same guard so a reader error also degrades to an error status
;; rather than aborting the session.
(define (compile-one-form-text text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    ;; The host submits one form at a time, but reader directives belong to the
    ;; whole interactive source.  Seed this slice with the fold-case state mode 31
    ;; read it in; directives in TEXT still override it at their lexical position.
    (let ([forms (read-all-from-string
                   (if *repl-reader-fold?* (string-append "#!fold-case " text) text))])
      (if (null? forms)
          (cons (quote error) "empty form")
          (begin
            ;; each submission starts with no location: a form typed at the prompt has
            ;; none, and a loaded one sets its own from its marker
            (set-form-location! #f)
            (set-toplevel-locations! (quote ()))
            (compile-one-form (car forms)))))))

;; --- prelude as one startup batch (run-repl's load-prelude!) ----------------
;; Load the standard library as ONE mutually-recursive group: collect its macros,
;; pre-register every define name (so forward/mutual references resolve), lower
;; each body reusing those symbols, and emit a single combined module whose
;; globals later interactive forms resolve against.  The interactive thunk counter
;; starts ABOVE the batch's @__repl_1..N range so names never collide in the JIT.
;; Returns the batch IR text (its entry is @scheme_entry -- the host looks it up
;; and calls it once to initialize the prelude's global slots).
(define (repl-load-prelude! forms)
  (for-each
    (lambda (f)
      (cond
        [(define-syntax-form? f) (repl-note-syntax! f)]
        [(define-form? f)
          ;; through repl-note-defines! so the batch states the shadowing rule the same
          ;; way an interactive form does.  A no-op for the prelude as it stands -- no
          ;; prelude name is both a define and a keyword, which
          ;; test/macro-shadow-check.sh keeps true -- and the point is that it stays a
          ;; checked property rather than an assumption buried in this loop.
          (set! *repl-source-names* (cons (define-name f) *repl-source-names*))
          (repl-merge-source-aliases! (list (cons (define-name f) (define-name f))))
          (repl-note-defines! (list (define-name f)))
          (repl-register-define! *repl-env* f)]
        [else (if #f #f)]))
    forms)
  ;; The prelude batch is not the unit under inspection, so its stages appear only at
  ;; the all-units dump level (design D7) -- otherwise every REPL start would bury the
  ;; session under the standard library's lowering.
  (let ([progs
          (fold-left
            (lambda (acc f)
              (if
                (define-form? f)
                (let* ([d (dump-tagged
                            (make-dumper (quote (scheme base)))
                            (string-append "define " (symbol->string (define-name f))))]
                       [il (repl-lower-form* *repl-env* (repl-expand-form f) #f)])
                  (d "parse+rename" il)
                  (cons (repl-lcode il d) acc))
                acc))
            (quote ())
            forms)])
    (set! *repl-n* (length progs))
    ;; A DISTINCT entry name (not scheme_entry): the host links the compiler's own
    ;; @scheme_entry, so the prelude batch's entry must be uniquely named for the
    ;; host's JIT->lookup to find THIS module.  Kept in sync with host.cpp.
    (emit-repl-batch-named (reverse progs) "__repl_prelude")))

;; Initialize a fresh session. The source string's emptiness selects implicit base
;; imports; generated libraries and their compile-time interfaces are registered by
;; the host afterward. Called once by the host at startup.
(define (init-session prelude-src)
  (reset-counter!) ; monotonic gensym for @code_N labels
  (set! *repl-env* (make-repl-env))
  (set! *repl-index* (make-repl-index))
  (set! *repl-macro-env* (quote ()))
  ;; include the intrinsic integrable prims (cons, +, car, …) so a macro template
  ;; that mentions one is treated as a known binding and not hygiene-renamed --
  ;; mirrors compute-known on the batch path (change: first-class-primitives).
  (set! *repl-known*
    (union* (list *core-keywords* *prims* *extra-op-keywords* (map car *integrable*))))
  (set! *repl-n* 0)
  (set! *repl-import-specs* (quote ()))
  (set! *repl-import-views* (quote ()))
  (set! *repl-implicit-base?* (not (string=? prelude-src "")))
  (set! *repl-own-names* (quote ()))
  (set! *repl-own-macros* (quote ()))
  (set! *repl-source-names* (quote ()))
  (set! *repl-source-aliases* (quote ()))
  (set! *repl-owned-globals* (quote ()))
  (set! *repl-syntax-n* 0)
  (set! *repl-libs* (quote ()))
  (set! *repl-calls* (quote ()))
  (set! *repl-lib-imports* (quote ()))
  (set! *repl-registration-transaction* #f)
  (set! *repl-pending* (quote ()))
  (set! *repl-load-contexts* (quote ()))
  (set! *library-answers* (quote ()))
  (set! *library-pending* (quote ()))
  (set! *library-answers-used* (quote ()))
  (set! *repl-reader-fold?* #f)
  (set! *repl-stdin* #f)
  ;; Runtime procedures and transformers arrive through the registered libraries.
  ;; Initialization emits no module; the host registers and auto-imports afterward.
  "")

;; Mode 6 -- merge a registered library's exports into the session scope, so later forms
;; resolve its names to the loaded unit's external globals.  Two callers, told apart by
;; whether the input string is empty.
;;
;; An EMPTY string is the startup auto-import of (scheme base), after the host has
;; registered it.  That was this mode's only job.
;;
;; A NON-EMPTY string is an import form's own text, and this is the COMMIT half of a
;; prompt's `(import (L) ...)` (change: defer-manifest-library-init, design D2).  The host
;; calls it only after running the `__init` thunks that form's arm returned, so a library
;; whose body raised never reaches here and never binds a name.  The form's text is the
;; channel because the host already holds it and the core already knows how to read it,
;; which leaves no second encoding of a library name for the two to agree on.
;;
;; Returns (ok . "") or (error . msg) so the host can warn if a library was not registered.
(define (repl-autoimport text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let* ([specs (if (string=? text "")
                      *repl-import-specs*
                      (append *repl-import-specs*
                              (list (cdr (one-artifact-datum text)))))]
           [views (repl-candidate-import-views specs)])
      ;; Derivation and validation finish before any session field is changed.
      (repl-install-import-views! specs views)
      (cons (quote ok) ""))))

;; Resolve each explicit view independently, retaining its source library for
;; diagnostics. An explicit base view replaces the startup view as one unit.
(define (repl-candidate-import-views declarations)
  (let* ([explicit-base?
           (any-of? (lambda (declaration)
                      (any-of? (lambda (s)
                                 (equal? (import-spec-library s) (quote (scheme base))))
                               declaration))
                    declarations)]
         [resolve
           (lambda (spec)
             (let ([table (assoc (import-spec-library spec) *repl-libs*)])
               (unless table
                 (error 'import
                        "imported library not loaded"
                        (import-spec-library spec)))
               (if (import-set-spec? spec) (import-set-table spec table) table)))]
         [initial (if (and *repl-implicit-base?* (not explicit-base?))
                      (map resolve *implicit-libraries*)
                      (quote ()))])
    (let loop ([remaining declarations] [views initial])
      (if (null? remaining)
          views
          (loop (cdr remaining)
                (overlay-import-tables (map-lr resolve (car remaining)) views))))))

;; A form's aliases go in front.  An older alias of the same name stays in the list,
;; shadowed: the bindings derived from it keep the newest alias's rows in front and mark the
;; older ones superseded, so a redefinition costs what the form adds rather than a copy of
;; every alias (issue #270; change: repl-incremental-session-index, design D4).
(define (repl-merge-source-aliases! aliases)
  (set! *repl-source-aliases* (append aliases *repl-source-aliases*)))

;; The rows one source alias contributes to the session's bindings: a macro row when its
;; target is a session macro, a runtime row when it is a session definition.
(define (repl-alias-rows alias)
  (let ([target (cdr alias)])
    (if (not (hash-table-ref/default (repl-source-set) target #f))
        (quote ())
        (append
          (let ([m (assq target *repl-own-macros*)])
            (if m (list (list (car alias) 'macro (transformer-origin m) m)) (quote ())))
          (if (hash-table-ref/default (repl-own-set) target #f)
              (let* ([p (hash-table-ref/default (repl-env-first *repl-env*) target #f)]
                     [sym (and p (cdr p))])
                (list (list (car alias) 'runtime (list 'session sym) sym)))
              (quote ()))))))

;; The rows every session sees after its own: imports, the compiler's builtins when no
;; implicit base is imported, and `%form-location`, the marker `load` puts before each form
;; it reads (change: add-static-error-context, design D5); calling it only sets which
;; top-level form the next report names.
(define (repl-binding-tail)
  (append (import-tables->bindings *repl-import-views*)
          (if *repl-implicit-base?* (quote ()) (compiler-builtin-bindings))
          (list (list (quote %form-location)
                      (quote primitive)
                      (list (quote builtin) (quote primitive) (quote %form-location))
                      (quote %form-location)))))

;; --- the session scope (issue #270; change: repl-incremental-session-index, D4 and D5) ---
;; What the expander needs from the session on every form, kept up to date by what each
;; form adds rather than derived again:
;;   - the bindings: each alias's rows, newest alias first, in front of the tail;
;;   - the reserved base: a count per symbol of its occurrences in the rows the bindings
;;     answer with (each newest alias's rows and the tail), the known names, and the macro
;;     environment, so a symbol is reserved exactly when `reserve-data!` over those would
;;     reserve it;
;;   - the expander's environment, the bindings followed by the macro rows, with its index.
;; It is derived from the session lists and checks them by identity: when the aliases and
;; known names only grew at the front, and the imports are the same, it adds what is new;
;; otherwise -- after an import, or a failed form's restore -- it is built again.
;;
;; Slots: 0 aliases covered, 1 import views covered, 2 implicit base covered, 3 tail,
;; 4 bindings, 5 key -> its newest alias's rows, 6 superseded rows, 7 reserved base,
;; 8 known names covered, 9 macro environment covered, 10 environment entry (ENV . INDEX)
;; or #f, 11 the macro entries whose rows end ENV, 12 first-row index of the bindings,
;; 13 the list the environment entry must hold.  An expansion can extend the entry's index
;; with a form's own rows (`syntax-lookup-index!`, for a body of many definitions); the
;; entry then holds another list, and is dropped, whether that expansion returned or raised.
(define (make-repl-scope-state)
  (vector #f
          #f
          #f
          (quote ())
          (quote ())
          #f
          #f
          #f
          #f
          #f
          #f
          (quote ())
          (make-list-index 'first)
          #f))
(set! *repl-index* (make-repl-index))

;; Add DELTA to the count of every symbol DATUM holds, each symbol once per datum.
(define (repl-base-adjust! base datum delta)
  (let ([seen (make-eq-hash-table)])
    (let walk ([x datum])
      (cond
        [(symbol? x)
          (unless (hash-table-ref/default seen x #f)
            (hash-table-set! seen x #t)
            (hash-table-set! base x (+ (hash-table-ref/default base x 0) delta)))]
        [(or (pair? x) (vector? x)) (unless (hash-table-ref/default seen x #f)
                                      (hash-table-set! seen x #t)
                                      (if (pair? x)
                                          (begin (walk (car x)) (walk (cdr x)))
                                          (let loop ([i 0])
                                            (unless (= i (vector-length x))
                                              (walk (vector-ref x i))
                                              (loop (+ i 1))))))]
        [else #f]))))

;; Put ALIAS's rows in front of the bindings (and of the environment, when there is one),
;; superseding the rows of the alias it replaces.
(define (repl-scope-add-alias! st alias)
  (let* ([base (vector-ref st 7)]
         [current (vector-ref st 5)]
         [old (hash-table-ref/default current (car alias) (quote ()))]
         [rows (repl-alias-rows alias)]
         [entry (vector-ref st 10)])
    (for-each (lambda (row)
                (hash-table-set! (vector-ref st 6) row #t)
                (repl-base-adjust! base row -1))
              old)
    (hash-table-set! current (car alias) rows)
    ;; Oldest first, so the macro row ends up in front of the runtime row, as before.
    (for-each (lambda (row)
                (repl-base-adjust! base row 1)
                (vector-set! st 4 (cons row (vector-ref st 4)))
                (when entry
                  (set-car! entry (cons row (car entry)))
                  (vector-set! st 13 (car entry))
                  (hash-table-set! (cdr entry) (syntax-binding-key row) row)))
              (reverse rows))))

(define (repl-scope-rebuild! st)
  (let ([base (make-eq-hash-table)] [tail (repl-binding-tail)])
    (vector-set! st 3 tail)
    (vector-set! st 4 tail)
    (vector-set! st 5 (make-eq-hash-table))
    (vector-set! st 6 (make-eq-hash-table))
    (vector-set! st 7 base)
    (vector-set! st 10 #f)
    (for-each (lambda (row) (repl-base-adjust! base row 1)) tail)
    (for-each (lambda (alias) (repl-scope-add-alias! st alias))
              (reverse *repl-source-aliases*))
    (for-each (lambda (n) (repl-base-adjust! base n 1)) *repl-known*)
    (for-each (lambda (m) (repl-base-adjust! base m 1)) *repl-macro-env*)
    (vector-set! st 0 *repl-source-aliases*)
    (vector-set! st 1 *repl-import-views*)
    (vector-set! st 2 *repl-implicit-base?*)
    (vector-set! st 8 *repl-known*)
    (vector-set! st 9 *repl-macro-env*)))

;; Bring the scope up to date with the session lists.
(define (repl-scope-sync!)
  (repl-scope-check-entry! (vector-ref *repl-index* 4))
  (let* ([st (vector-ref *repl-index* 4)]
         [aliases (and (vector-ref st 7)
                       (eq? (vector-ref st 1) *repl-import-views*)
                       (eq? (vector-ref st 2) *repl-implicit-base?*)
                       (list-index-front *repl-source-aliases* (vector-ref st 0)))]
         [known (and aliases (list-index-front *repl-known* (vector-ref st 8)))])
    (if (not known)
        (begin
          (when (vector-ref st 7)
            (set! *list-index-rebuilds* (+ *list-index-rebuilds* 1)))
          (repl-scope-rebuild! st))
        (let ([base (vector-ref st 7)])
          (for-each (lambda (alias) (repl-scope-add-alias! st alias)) aliases)
          (for-each (lambda (n) (repl-base-adjust! base n 1)) known)
          ;; The macro environment changes rarely and not only at the front: compare its
          ;; entries by identity, counting the ones that came and went.
          (unless (eq? (vector-ref st 9) *repl-macro-env*)
            (let ([old (repl-eq-set (vector-ref st 9))]
                  [new (repl-eq-set *repl-macro-env*)])
              (for-each (lambda (m)
                          (unless (hash-table-ref/default new m #f)
                            (repl-base-adjust! base m -1)))
                        (vector-ref st 9))
              (for-each (lambda (m)
                          (unless (hash-table-ref/default old m #f)
                            (repl-base-adjust! base m 1)))
                        *repl-macro-env*)))
          (vector-set! st 0 *repl-source-aliases*)
          (vector-set! st 8 *repl-known*)
          (vector-set! st 9 *repl-macro-env*)))
    st))

;; Source spellings are public aliases, while storage and transformer registries
;; retain actual targets. A new alias never changes a previously captured slot.
(define (repl-session-bindings) (vector-ref (repl-scope-sync!) 4))

;; `(assq NAME BINDINGS)`, from the scope's index when BINDINGS is the list it covers.
(define (repl-binding-lookup bindings name)
  (let ([st (vector-ref *repl-index* 4)])
    (if (eq? bindings (vector-ref st 4))
        (hash-table-ref/default (list-index-table (vector-ref st 12) bindings) name #f)
        (assq name bindings))))

;; The prepared scope for this form's expansion (design D5).
(define (repl-expansion-scope)
  (let* ([st (repl-scope-sync!)] [base (vector-ref st 7)] [bindings (vector-ref st 4)])
    (make-expansion-scope
      (lambda (x) (> (hash-table-ref/default base x 0) 0))
      (lambda (x) (hash-table-ref/default (repl-known-set) x #f))
      (lambda (name)
        (hash-table-ref/default (list-index-table (vector-ref st 12) bindings) name #f))
      (lambda (row) (hash-table-ref/default (vector-ref st 6) row #f))
      (vector-ref st 10)
      (vector-ref st 11))))

;; Drop an environment entry whose index an expansion extended with a form's own rows.
(define (repl-scope-check-entry! st)
  (let ([entry (vector-ref st 10)])
    (when (and entry (not (eq? (car entry) (vector-ref st 13))))
      (vector-set! st 10 #f))))

;; After an expansion: keep the environment it built, or give up an index it extended.
(define (repl-scope-after-expansion! scope)
  (let ([st (vector-ref *repl-index* 4)] [built (expansion-scope-built scope)])
    (if built
        (begin
          (vector-set! st 10 (cons (car built) (syntax-env-index (car built))))
          (vector-set! st 11 (cdr built))
          (vector-set! st 13 (car built)))
        (repl-scope-check-entry! st))))

(define (repl-install-import-views! specs views)
  (let* ([own (repl-eq-set (append *repl-own-names* *repl-owned-globals*))]
         [own-env (filter (lambda (p) (hash-table-ref/default own (car p) #f))
                          (vector-ref *repl-env* 0))]
         [macro-env (prune-shadowed-macros
                      (append *repl-own-macros* (import-tables->macro-env views))
                      *repl-own-names*)]
         [env (append own-env (import-tables->env-alist views))]
         [calls (import-tables->call-alist views)]
         [known (union* (list *repl-own-names*
                              (map car macro-env)
                              (map car env)
                              (map car (import-tables->bindings views))))])
    (vector-set! *repl-env* 0 env)
    (set! *repl-macro-env* macro-env)
    (set! *repl-known* known)
    (set! *repl-calls* calls)
    (set! *repl-import-specs* specs)
    (set! *repl-import-views* views)))

;; --- library import (both-paths REPL half; change: module-artifacts-vertical-slice)
;; Merge a loaded library's exports into the session scope: each external name
;; maps to the exporter's mangled global symbol, so a later form resolves it to an
;; `external global` the JIT binds to the already-loaded unit (design D3).  Returns
;; #f if the named library was not loaded (mode 4) first.
;;
;; SPEC is an import set or a bare library name (change: portable-library-surface,
;; design D4).  The session record is the library's whole export table; a set merges
;; the table it makes visible instead, which is the same derivation the batch paths
;; compile against, so a prompt and a program see the same names.  Importing one library
;; again through a different set adds the newly visible names, as successive imports
;; always have.
(define (repl-import! spec)
  (and (assoc (import-spec-library spec) *repl-libs*)
       (let* ([specs (append *repl-import-specs* (list (list spec)))]
              [views (repl-candidate-import-views specs)])
         (repl-install-import-views! specs views)
         #t)))

;; Assemble the import tables (list (name export-alist call-rows) ...) for a library's
;; direct imports from the already-loaded units in *repl-libs* (change:
;; module-generalize).  Returns #f if any import is not loaded yet, so the host
;; can defer this library and retry after its dependencies load (topological order
;; emerges from the fixpoint preload).
(define (repl-import-tables imports)
  (let loop ([imps imports] [acc '()])
    (if (null? imps)
        (reverse acc)
        (let ([entry (assoc (car imps) *repl-libs*)])
          (and entry
               ;; the session record IS the export table (name exports calls), so it
               ;; is handed to the core as-is (change: cross-unit-direct-calls).
               (loop (cdr imps) (cons entry acc)))))))

;; --- a lone define-library's import environment (modes 7 and 11) ---------------
;; (change: baked-set-on-every-door).  Both the unit-emitting mode and the
;; export-table mode compile ONE library that is not part of a program's closure, and
;; both must resolve its declared imports the same way or the table would describe a
;; different resolution than the emitted unit does.  Returns the export tables for the
;; library's declared imports, or #f when one of them is not loaded in this session --
;; which for emit lib means "neither baked nor named in the manifest".
;;
;; Before this, both passed '() and an import resolved to nothing: a library declaring
;; `(import (scheme base))` failed with `unbound variable map`, and -- the quieter half
;; -- a library importing a library that does not exist compiled SILENTLY, while a
;; program importing one was correctly rejected.
(define (lone-library-tables lib)
  (repl-import-tables (cadr (parse-define-library lib))))

;; Name the unresolved imports, so the diagnostic says which library is missing rather
;; than that something is.  Each name is rendered on its own -- `(nope)`, not the `((nope))`
;; a rendered LIST of names would give, which reads like one nested library name.
;;
;; Takes the import NAMES, not a library form, because both callers need it and only one
;; has a form: the lone-library path (mode 7 / emit lib) parses them out of the
;; define-library, and the PROGRAM path already holds them as `direct` (change:
;; manifest-empty-guards; issue #63).  The program path used to report the constant
;; "program imports a library not found in the manifest", naming nothing -- while the
;; library path two hundred lines away named the library correctly, so the same failure
;; read differently depending on which path found it.  module-system already required the
;; name ("the resulting failure SHALL be reported by import resolution, naming the
;; unresolved library"); only the library half implemented it.
(define (unresolved-imports-msg imps0)
  (let loop ([imps imps0] [missing (quote ())])
    (if (null? imps)
        (string-append
          "unresolved import (not baked, not in a manifest or library path): "
          (join-rendered (reverse missing)))
        (loop (cdr imps)
              (if (assoc (car imps) *repl-libs*) missing (cons (car imps) missing))))))
(define (lone-library-unresolved-msg lib)
  (unresolved-imports-msg (cadr (parse-define-library lib))))

;; Render each datum and join with ", ".
(define (join-rendered ds)
  (let loop ([ds ds] [acc ""] [first? #t])
    (if (null? ds)
        acc
        (loop (cdr ds)
              (string-append acc (if first? "" ", ") (render-datum (car ds)))
              #f))))

;; Compile a library from its source text (host read the file): parse the
;; define-library, resolve its imports against already-loaded units, compile the
;; unit, remember its exports, and return (ok . (ir . init-symbol)) so the host
;; addIRModules the unit and runs its one-shot @"L:__init" once.  If a direct
;; import is not loaded yet, return (deferred . name) so the host retries later
;; (change: module-generalize).  The session gensym counter is preserved across
;; the compile: library code labels are @"L:code_N" (qualified, so a per-library
;; reset is safe), but interactive forms and the prelude share the unqualified
;; @code_N namespace, so the session counter must stay monotonic.
(define (repl-load-library-text text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    ;; Start this library's include record empty (change: chez-free-unit-pipeline, design
    ;; D7).  BEFORE parse-define-library, which is where the include family runs, and on
    ;; every attempt: a library that returns `deferred` is re-submitted after its
    ;; dependencies load, and the record must describe the attempt that succeeded rather
    ;; than the union of all of them.  Mode 16 reads it back -- and the (library ...)
    ;; answers the parse consults, for the same entry (change: portable-library-surface).
    (reset-includes-read!)
    (reset-library-answers-used!)
    (let* ([forms (read-source-forms text)]
           ;; A source that holds NO DATUM cannot yield the define-library this needs, and
           ;; (car '()) is unchecked -- it faulted the path instead of reporting (change:
           ;; manifest-empty-guards; issue #63).  Raise into the guard above rather than
           ;; return early, so the command prefix the host adds is the same one every other
           ;; library error gets.  Byte-empty sources never arrive here (the host folds an
           ;; empty read into "cannot read library source"), but a comment-only one does.
           ;; Unlike an entryless MANIFEST, which is benign, this is an error: see
           ;; manifest-entries.
           [dl (if (null? forms)
                   (error 'library "source holds no define-library form")
                   ;; markers in its body forms (change: add-static-error-context)
                   (parse-define-library (locate-library-form text (car forms))))]
           [name (car dl)]
           [tables (repl-import-tables (cadr dl))]) ; #f if a dep is not loaded yet
      (cond
        ;; Already loaded -> skip (no module).  Every compiler host registers the baked set (mode 8)
        ;; before preloading the manifest, and a manifest may name a baked member -- the
        ;; repository's own emit-libs.scm names both, because the Chez driver resolves them
        ;; from there.  This guard is what makes such an entry a no-op rather than a
        ;; duplicate module (changes: run-door-user-libraries, baked-set-on-every-door).
        ;;
        ;; The test is by library NAME, so it covers whatever the partition holds rather
        ;; than an enumerated subset.  It is now a BACKSTOP rather than the mechanism: mode 9
        ;; omits every baked member from the preload list in the first place (change:
        ;; chez-free-unit-pipeline), so a manifest entry for one no longer reaches this at
        ;; all through a path's preload.  It still fires for an interactive `(import ...)`
        ;; of a baked member, and it is what keeps a stale cache entry or a hand-driven mode
        ;; 4 from adding a duplicate module.
        [(assoc name *repl-libs*) (cons (quote already) name)]
        [(not tables) (cons (quote deferred) name)] ; retry after dependencies load
        [else
          (let ([saved counter])
            ;; A manifest library loaded to satisfy an import is not the unit under
            ;; inspection: level 3 (--dump-all) only, and named in its headers.
            (let ([res (compile-library (car dl)
                                        (dl-import-specs dl)
                                        (caddr dl)
                                        (cadddr dl)
                                        tables
                                        (make-dumper name))])
              (set! counter saved) ; undo compile-library's reset-counter!
              (set! *repl-libs* (cons (cadr res) *repl-libs*)) ; the export table itself
              ;; record this unit's DIRECT imports for the emit run command's init-closure
              ;; topological sort (change: run-door-user-libraries).
              (set! *repl-lib-imports* (cons (cons name (cadr dl)) *repl-lib-imports*))
              (cons (quote ok) (cons (car res) (mangle name "__init")))))]))))

;; The manifest's ENTRY LIST: its single top-level form, or () when the text holds no
;; datum -- a zero-byte file, whitespace only, or comments only (change:
;; manifest-empty-guards; issue #63).  The pair test is the whole point: `car` of a
;; non-pair is unchecked by design (core-language, "the runtime applies the SAME
;; unchecked semantics ... e.g. `(car x)` for a non-pair `x`"), so the three parsers
;; below used to SEGFAULT the host on a datum-free manifest rather than diagnose it.
;;
;; It has to be decided HERE and not in the host, because "empty" means "no datum" and
;; whitespace and comments are the READER's grammar: a byte-length test in C++ passes a
;; comment-only manifest straight through, and re-implementing the comment grammar there
;; would be a second reader.
;;
;; An entryless manifest is BENIGN -- module-system requires that finding no manifest at
;; all stay non-fatal, and a manifest that declares nothing resolves the same set.  That
;; is the opposite of a datum-free library SOURCE, which cannot yield the define-library
;; its caller needs and is an error (see repl-load-library-text).
;;
;; The form is returned AS READ, without checking it is a list: the three parsers below
;; walk it with `(pair? es)` rather than `(null? es)`, which terminates on a proper list's
;; (), on an IMPROPER one's non-pair tail, and immediately on a manifest that is a bare
;; symbol or number.  Those shapes segfaulted too -- `hello`, `42`, `(a . b)` all reached
;; a (car NON-PAIR) -- and one predicate makes the walk total instead of enumerating them.
;;
;; MORE THAN ONE FORM IS AN ERROR (change: reader-input-termination; issue #67).  A manifest
;; is exactly one form -- the list of entries -- and `(cdr forms)` used to be dropped in
;; silence, so the natural mistake of writing one parenthesized group per entry (which LOOKS
;; like a list of entries and READS as several) left the later entries unresolvable.  It then
;; surfaced as an unresolved import naming the importer, blaming the program for a mistake in
;; the manifest.
;;
;; Rejecting rather than CONCATENATING the forms is a grammar decision, not just a guard
;; (design D5): concatenation would make the mistake work, but it widens the documented
;; grammar and is the direction that cannot be taken back.  Admitting it later is additive.
;;
;; The count is named here and the PATH is named by the host: modes 5/9/10 receive only the
;; text, because the host owns file I/O -- and it holds the path at each call site, which
;; matters when a chain has listed three candidates in the narration.
;; More than one top-level form?  -> how many, else #f.  The RULE lives here once; the
;; WORDING differs by channel below, because each prepends its own context -- mode 10's host
;; prints "emit: manifest PATH ..." while a raise prints "manifest: ...".
(define (manifest-extra-forms forms)
  (if (and (pair? forms) (pair? (cdr forms))) (length forms) #f))

(define (manifest-entries text)
  (let ([forms (read-all-from-string text)])
    (if
      (pair? forms)
      (let ([k (manifest-extra-forms forms)])
        ;; Modes 5 and 9 return a bare string and have nowhere to put a status, so this
        ;; RAISES; mode 10 carries an (ok . _) / (error . MSG) pair and reports through it.
        (if k
            (error
              (quote manifest)
              "a manifest is one top-level form (the list of entries); this one holds"
              k)
            (car forms)))
      (quote ())))) ; no datum: an empty manifest, as above

;; Mode 5 -- `repl-manifest-paths`, every (library ...) entry's source path including the
;; baked members -- is RETIRED (change: chez-free-unit-pipeline, design D3).  The REPL host
;; was its only caller and now uses mode 9 like every other path.  The number stays reserved
;; rather than renumbering 6-15 downward: a mode number is a wire protocol between
;; src/emit.cpp and this file, which regen compiles independently, so a gap costs this
;; comment while a renumber costs a window in which the host and the core disagree about
;; what mode 7 means.

;; The manifest's USER libraries: every (library ...) entry that is not a member of the
;; baked set.  A baked member is compiled into the binary and registered by mode 8, or
;; deliberately absent under --no-prelude, so it must never be loaded from the manifest --
;; doing so would emit a duplicate/spurious module, or (under --no-prelude) compile a
;; standard library the session has decided not to have (change: run-door-user-libraries;
;; chez-free-unit-pipeline, issue #101).
;;
;; The test is baked-set MEMBERSHIP, not the single name `(scheme base)` it used to
;; hard-code.  The baked set is a PARTITION -- (emit internal) as well as (scheme base) --
;; and this repository's own emit-libs.scm names both, for the Chez driver.  With one name
;; hard-coded the substrate leaked through the same hole the standard library did: eagerly
;; on the REPL, on demand on the emit run command.
;;
;; Every command uses this now (change: chez-free-unit-pipeline, design D1).  The REPL used to
;; take the whole manifest through mode 5, which is why `emit repl --no-prelude` compiled
;; (scheme base) from the manifest and then bound none of it -- 1.14 s of work performed and
;; discarded against a 0.024 s floor (issue #101).  Mode 5 is retired; see below.
;;
;; Each line is "KEY<TAB>PATH" (change: numeric-conformance).  The key is
;; `(mangle name "")` -- the same canonical unit prefix the emitted symbols carry --
;; so the run host can index the manifest by library name using plain string
;; comparison, without re-implementing library-name equality in C++.  It needs that
;; index because the emit run command now preloads LAZILY: only the libraries in the
;; program's transitive import closure, rather than every entry in the manifest.
(define (repl-manifest-user-paths text)
  (let loop ([es (manifest-entries text)] [acc ""])
    (if
      (not (pair? es)) ; total: (), an improper tail, or a non-list manifest
      acc
      (let* ([entry (car es)]
             [is-lib (and (pair? entry)
                          (eq? (car entry) (quote library)))] ; skip (program ...)
             [name (and is-lib (cadr entry))]
             [src (and is-lib
                       (cond [(assq (quote source) (cddr entry)) => cadr] [else #f]))])
        (loop (cdr es)
              (if (and src (not (baked-member? name)))
                  (string-append acc (mangle name "") "\t" src "\n")
                  acc))))))

;; A SOURCE TEXT's direct imports as structured records (name, canonical key,
;; rendered name).  Serves both shapes the emit run command's lazy preload walks:
;; a PROGRAM (its leading `(import ...)` forms, via the same collect-imports the
;; compile paths use) and a LIBRARY .sld (its `import` declaration, via the same
;; parse-define-library that loading one uses).  Answering for both from one entry
;; point is what lets the host walk the closure outward -- program, then each .sld it
;; reaches -- without the core doing any I/O.  Keys match repl-manifest-user-paths.
;; Returning the name datum as well as its key matters for conventional lookup: the
;; mangled key is deliberately not reversible for every Scheme identifier, while the
;; host needs the original components to derive and validate a safe relative path.
;;
;; This is a pure query: it reads and parses, and registers nothing.
;;
;; It also DIAGNOSES nothing.  The two parsers it borrows now reject what the module
;; front end does not implement -- an import set, an unrecognized declaration (change:
;; module-frontend-diagnostics) -- and this mode's contract is a plain string, so a raise
;; here would escape uncaught and abort the host before the compile that owns the
;; diagnostic ever ran: the user would see the message with no command prefix and a dead
;; process, which is exactly the abort design D6 rules out.  A source whose imports
;; cannot be read simply has none to preload; the guarded compile that follows reports
;; it, once, through its path.
;;
;; It is also the one query that may leave a (library NAME) requirement PENDING (change:
;; portable-library-surface, design D6): the host follows it with mode 23 and, while that
;; names anything, answers through mode 24 and asks again.
(define (repl-source-imports text)
  (set! *library-pending* (quote ()))
  (set! *library-questions-open?* #t)
  (let ([r (repl-source-imports* text)]) (set! *library-questions-open?* #f) r))

(define (repl-source-imports* text)
  (guard (e (#t (quote ())))
    (let* ([forms (read-source-forms text)]
           [lib? (and (pair? forms)
                      (pair? (car forms))
                      (eq? (car (car forms)) (quote define-library)))]
           [names (if lib?
                      (cadr (parse-define-library (car forms)))
                      (car (collect-imports forms)))])
      (map (lambda (name) (list name (mangle name "") (render-datum name))) names))))

;; Mode 23 -- the (library NAME) requirements the last imports query could not answer, as
;; records shaped like mode 12's, so the host reads them with the same code.
(define (repl-library-pending)
  (map (lambda (name) (list name (mangle name "") (render-datum name)))
       (reverse *library-pending*)))

;; Mode 24 -- the host's answers: text holding one list of (NAME . #t-or-#f).
(define (repl-library-answers text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([forms (read-all-from-string text)])
      (add-library-answers! (if (pair? forms) (car forms) (quote ())))
      (cons (quote ok) ""))))

;; Validate a directory provider's selected source before it is registered or cached.
;; The host supplies text and owns the selected path.  This query confirms that the text
;; is exactly one define-library form and returns its canonical key and rendered name;
;; the host compares the key with the requested import and owns the path-rich diagnostic.
(define (repl-library-identity text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([forms (read-source-forms text)])
      (unless (and (pair? forms) (null? (cdr forms)) (define-library-form? (car forms)))
        (error (quote library) "source is not exactly one define-library form"))
      ;; The declared NAME does not depend on any cond-expand clause, and this runs while
      ;; the resolver is still choosing the source -- before its (library NAME)
      ;; requirements can have been answered -- so an unanswered one is tolerated here and
      ;; forgotten (change: portable-library-surface).
      (set! *library-questions-open?* #t)
      (let ([name (car (parse-define-library (car forms)))])
        (set! *library-questions-open?* #f)
        (set! *library-pending* (quote ()))
        (cons (quote ok) (string-append (mangle name "") "\t" (render-datum name)))))))

;; Where the source the host is ABOUT to submit came from (change:
;; library-include-declarations, design D4).  The core is handed source TEXT and never a
;; path, so an `include` in that text would otherwise have nothing to resolve against but
;; the working directory -- the path-parity failure `manifest-search-path` and
;; `baked-set-on-every-door` each had to fix once.  The host calls this before modes 4, 7,
;; 11, and 12; "" means the source has no path (it came from standard input) and its
;; relative includes resolve against the current directory.
;;
;; It is a MODE rather than an environment variable because it is per-source state in a
;; persistent session, not a process-wide flag like EMIT_DUMP_LEVEL: a home left in the
;; environment would silently outlive the compile that set it.
(define (repl-set-source-home path) (set-source-home! path) (cons (quote ok) ""))

;; List the manifest's PROGRAM entries for the emit build command (Chez-free; change:
;; emit-build-bin-entry).  Each `(program NAME (source S) [(output O)])` entry yields
;; THREE newline-separated lines -- NAME, S, and O (O empty when there is no
;; (output ...) clause) -- so the host (`emit run --resolve-program`) can select
;; one by name and hand its source to emit build.  Library entries are
;; ignored (this lists programs, not libraries); uses only \n, mirroring
;; repl-manifest-user-paths.
;;
;; Returns (status . payload) -- the convention modes 4 and 8 already use, for which the
;; host has status_of/normalize_compiler_message -- rather than a bare string (change:
;; manifest-empty-guards; issue #63).  emit build needs an entryless manifest to be
;; DISTINGUISHABLE from one declaring libraries but no program: both yield zero triples,
;; but the first means "you have not written your manifest yet" and the second means
;; "you wrote libraries but no program", and only the reader can tell them apart.  A
;; sentinel line was the alternative and shares a namespace with program names.
;; NOTE this does NOT route through `manifest-entries`: it needs the (ok . _) / (error . MSG)
;; pair, and manifest-entries raises.  That difference is why the form-count RULE is factored
;; into `manifest-extra-forms` and applied here separately -- consolidating only two of the
;; three parsers is what let a two-form manifest through this path after the other two
;; rejected it, so mode 10 narrated a build it then abandoned (change: reader-input-termination).
;;
;; The guard is what lets the HOST name the manifest: it prints "emit: manifest PATH <msg>",
;; and the core is handed only text.  Without it a truncated manifest reported the reader's
;; raise with no file attached, and every command's narration had already listed the candidates.
(define (repl-manifest-programs text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([forms (read-all-from-string text)])
      (if
        (null? forms)
        (cons (quote error) "declares no entries")
        (let ([k (manifest-extra-forms forms)])
          (if
            k
            (cons (quote error)
                  (string-append
                    "holds "
                    (number->string k)
                    " top-level forms; a manifest is one form (the list of entries)"))
            (let loop ([es (car forms)] [acc ""])
              (if
                (not (pair? es)) ; total: (), an improper tail, or a non-list manifest
                (cons (quote ok) acc)
                (let ([e (car es)])
                  (if
                    (and (pair? e) (eq? (car e) (quote program)))
                    (let* ([name (symbol->string (cadr e))]
                           [clauses (cddr e)]
                           [src
                             (cond [(assq (quote source) clauses) => cadr] [else ""])]
                           [out
                             (cond [(assq (quote output) clauses) => cadr] [else ""])])
                      (loop (cdr es) (string-append acc name "\n" src "\n" out "\n")))
                    (loop (cdr es) acc)))))))))))

;; --- emit run command: run an importing program in-process (change: run-door-user-libraries) ---
;; The run host preloads user libraries (mode 4, WITHOUT running __init) and registers
;; the baked (scheme base) (mode 8), then mode 7 compiles the whole program against them.
;; It is a FRESH whole-program compile calling the SAME compile-program-with-imports the
;; AOT path drives, so the emitted program module is byte-identical to the AOT prog.ll.

;; Append (scheme base) to a program's imports unless already present -- the run-path
;; equivalent of the driver's with-scheme-base, matching its direct-import order so the
;; toposort (and thus the program module) agrees byte-for-byte.  Under --no-prelude
;; (host sets EMIT_NO_PRELUDE, read by %no-prelude?) the prelude is not implied, exactly
;; as the driver's with-scheme-base gates on prelude?.
(define (run-with-scheme-base imports)
  (if (%no-prelude?) imports (with-implicit-libraries imports)))

;; Transitive import closure of ROOTS over *repl-lib-imports*, in dependency
;; (topological) order -- deepest dependency first, each once.  Same DFS post-order as
;; the driver's toposort-libs, so init-libs (and the program module) match.  A name on
;; the current DFS path is a back-edge -> import cycle.  A name with no recorded imports
;; (e.g. baked (scheme base), or a leaf) is treated as a leaf.
(define (run-visit-lib name path seen)
  (cond
    [(member name seen) seen]
    [(member name path) (error 'run "import cycle among libraries" name)]
    [else
      (let ([imps (cond [(assoc name *repl-lib-imports*) => cdr] [else (quote ())])])
        (cons name (run-visit-libs imps (cons name path) seen)))]))
(define (run-visit-libs names path seen)
  (if (null? names)
      seen
      (run-visit-libs (cdr names) path (run-visit-lib (car names) path seen))))
(define (run-closure-order roots)
  (reverse (run-visit-libs roots (quote ()) (quote ()))))

;; Mode 8: build the BAKED SET from the generated baked library forms and register every member
;; as a loaded unit (its export table + its declared imports), returning
;; (ok . (ir . init-symbol)) so the host JIT-adds the modules WITHOUT running any __init --
;; the program's @scheme_entry inits them in topo order, exactly as a fresh AOT executable
;; does.  The set is baked in, not read from the manifest (design D6), so a plain program
;; needs no manifest and no files.
;;
;; `ir` is the members' modules joined by *emit-unit-boundary*, because a partition emits
;; more than one and they cannot share an LLVM module -- each emits a fixed @__apply0 and
;; string globals from a reset counter (change: scheme-base-partition).  The host splits on
;; the same marker it already uses for the library/program split.
;;
;; The init field is every member's __init symbol, newline-joined in the SAME dependency
;; order as the modules (compile-baked-set returns its tables in that order).  A host that
;; emits a program ignores this and lets the program's @scheme_entry drive the __inits; the
;; REPL has no program entry, so its host runs them itself, in this order, once
;; (change: baked-set-on-every-door).  It used to be (scheme base)'s symbol alone, "kept
;; for protocol compatibility" -- the emit run command reads only the car of this pair, so widening
;; the cdr leaves it untouched.
(define (run-register-baked-set)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let* ([library-forms (read-baked-library-forms *baked-library-source*)]
           ;; the auto-imported standard library: incidental to the program, level 3 only.
           [baked (compile-baked-set library-forms
                                     (make-dumper (quote (scheme base))))])
      (for-each
        (lambda (p) ; p = (LIBRARY-NAME . EXPORT-TABLE)
          (set! *repl-libs* (cons (cdr p) *repl-libs*)) ; the export table itself
          ;; the emit run command's init-closure topological sort reads these (run-closure-order),
          ;; so a baked member that imports another must declare it here too.
          (set! *repl-lib-imports*
            (cons (cons (car p) (baked-entry-imports (car p))) *repl-lib-imports*)))
        (cdr baked))
      (cons (quote ok) (cons (car baked) (baked-init-symbols (map car (cdr baked))))))))

;; Every baked member's __init symbol, newline-joined in the order given -- one line per
;; module the host is about to add, so the host can pair them positionally.
(define (baked-init-symbols names)
  (let loop ([ns names] [acc ""] [first? #t])
    (if (null? ns)
        acc
        (loop (cdr ns)
              (string-append acc (if first? "" "\n") (mangle (car ns) "__init"))
              #f))))

;; --- artifact cache: registering a library without compiling it --------------------
;; (change: baked-set-artifact-cache.)  A cached library needs four things to enter a
;; session: its NAME, its DIRECT IMPORTS, its EXPORT TABLE, and its `__init` symbol.  Only
;; the table is what emit lib already writes -- the imports are not in it, because a
;; table is keyed on what a library *exports*, not on what it depends on, and the run
;; path's init-closure toposort needs the dependencies (run-closure-order).  So a cache
;; entry carries a metadata datum of its own alongside the unit IR.
;;
;; The IR is deliberately absent from both modes below.  Registration does not read it --
;; it only publishes tables and imports -- so the module text stays entirely the host's
;; business, which keeps the core free of the entry's file layout as well as of its I/O.

;; Mode 14: register every library in a cache entry's metadata, in the order given, with
;; no compilation.  This leaves exactly what mode 8 (baked set) or mode 4 (one library)
;; leaves behind, which is what makes a cache-seeded session indistinguishable from a
;; compiled one (spec: artifact-cache, "The cache never changes what a path produces").
;;
;; Returns the `__init` symbols newline-joined in order -- for a single-member entry that
;; is the one symbol mode 4 returns, so ONE mode serves the baked set and a user library
;; alike and neither host path needs a shape of its own.
;;
;; Every row is validated BEFORE anything is registered.  A malformed entry must leave the
;; session untouched so the caller can fall back to compiling from source (spec: "refused
;; rather than half-registered"); validating as we go would leave a half-seeded session
;; that no fallback could repair.
;;
;; DEPENDENCY ORDER is part of that validation (change: chez-free-unit-pipeline).  A row may
;; be registered only once every library it imports is registered -- already in the session,
;; or earlier in this same entry, which is how the baked set's members satisfy each other.
;; Otherwise this returns (deferred . NAME), mode 4's status for exactly the same condition,
;; so a host that reaches libraries in manifest order retries in its existing fixpoint loop
;; and cannot run a cached unit's __init before the unit it reads globals from has run its
;; own.  Without this the cache would be order-blind precisely where compiling was not.
(define (repl-register-cached-libs meta-text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([data (read-all-from-string meta-text)])
      (if (null? data)
          (error 'cache "cache metadata holds no datum")
          (let* ([datum (one-artifact-datum meta-text)]
                 [rows (if (and (pair? datum) (eq? (car datum) 'explicit))
                           (begin
                             (unless (and (list? datum) (= (length datum) 4))
                               (error 'artifact "malformed registration request"))
                             (explicit-unit-rows (cdr datum)))
                           datum)]
                 [_ (check-cached-rows rows)]
                 [unmet (rows-unmet-import rows)])
            (if unmet
                (cons (quote deferred) unmet)
                (begin
                  (register-cached-rows rows)
                  (cons (quote ok) (baked-init-symbols (map car rows))))))))))

;; The name of the first row whose imports are not all satisfiable, or #f.  "Satisfiable"
;; means registered in the session already or supplied by a row at or before this one.
(define (rows-unmet-import rows)
  (let loop ([rs rows] [have (quote ())])
    (if (null? rs)
        #f
        (let* ([row (car rs)] [name (car row)] [have (cons name have)])
          (if (imports-satisfied? (cadr row) have) (loop (cdr rs) have) name)))))

(define (imports-satisfied? imports have)
  (cond
    [(null? imports) #t]
    [(or (member (car imports) have) (assoc (car imports) *repl-libs*))
      (imports-satisfied? (cdr imports) have)]
    [else #f]))

;; Every row is (NAME IMPORTS TABLE INIT), and the table's own car must be the name it is
;; filed under -- a table paired with the wrong name would resolve imports to another
;; library's symbols, which is the one corruption that would not announce itself.
(define (check-cached-rows rows)
  (unless (list? rows) (error 'cache "metadata rows must be a proper list"))
  (if (null? rows)
      #t
      (let ([row (car rows)])
        (if (not (and (list? row)
                      (= (length row) 4)
                      (list? (car row))
                      (pair? (car row))
                      (list? (cadr row))
                      (string? (cadddr row))
                      (string=? (cadddr row) (mangle (car row) "__init"))))
            (error 'cache "malformed cache metadata row" row)
            (let ([name (car row)] [table (caddr row)])
              (if
                (not (and (list? table)
                          (>= (length table) 3)
                          (<= (length table) 4)
                          (equal? (car table) name)
                          (list? (cadr table))
                          (list? (caddr table))))
                (error 'cache "cache metadata row's table does not match its name" name)
                (begin
                  (validate-library-interface table)
                  (check-cached-rows (cdr rows)))))))))

;; Publish each row.  An already-registered library is left alone rather than duplicated,
;; the same tolerance mode 4's `already` status provides: every compiler host registers the baked
;; set before preloading a manifest, and a manifest may name a baked member.  Its `__init`
;; is still reported, because every baked module is linked regardless and each `__init` is
;; one-shot guarded -- the same reason `run-register-baked-set` names them all.
(define (register-cached-rows rows)
  (if
    (null? rows)
    #t
    (let* ([row (car rows)] [name (car row)])
      (if (not (assoc name *repl-libs*))
          (begin
            (set! *repl-libs* (cons (caddr row) *repl-libs*))
            (set! *repl-lib-imports* (cons (cons name (cadr row)) *repl-lib-imports*))))
      (register-cached-rows (cdr rows)))))

;; Mode 15: the metadata datum for libraries already registered in THIS session, ready for
;; the host to persist beside their IR.  NAMES-TEXT is "" for the whole baked set, in the
;; dependency order the partition declares; otherwise it is newline-joined canonical unit
;; KEYS -- "demo.util", the prefix the unit's symbols carry -- which is how the host names a
;; library everywhere else (mode 9's index, mode 17's input).  It was a rendered list of
;; library-name datums while the baked set was the only client; keys keep library-name
;; equality in the core rather than asking the host to render a datum it never parsed
;; (change: chez-free-unit-pipeline).
;;
;; This is a pure query over state mode 8 or mode 4 has already established, which is the
;; point: it runs *after* the compile and so costs no second compilation to produce what
;; the cache needs.
(define (repl-cached-libs-text names-text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([names (if (string=? names-text "")
                     (map car (baked-library-entries))
                     (keys->registered-names names-text))])
      (cons (quote ok) (render-datum (map cached-lib-row names))))))

;; Newline-joined unit keys -> the library names they are registered under.  A key with no
;; registered library RAISES rather than being skipped: the caller is about to persist an
;; entry described by this list, and a silently shorter list would file a unit's IR under
;; metadata that does not mention it.
(define (keys->registered-names text)
  (let loop ([ls (split-lines text)] [acc (quote ())])
    (if (null? ls)
        (reverse acc)
        (let ([name (registered-name-of-key (car ls))])
          (if (not name)
              (error 'cache "no registered library keyed" (car ls))
              (loop (cdr ls) (cons name acc)))))))

;; TEXT's non-empty lines, in order.  The newline-joined-lines convention several modes
;; already use in both directions; this is its reader.
(define (split-lines text)
  (let loop ([i 0] [start 0] [acc (quote ())])
    (cond
      [(>= i (string-length text))
        (reverse (if (> i start) (cons (substring text start i) acc) acc))]
      [(char=? (string-ref text i) #\newline)
        (loop (+ i 1) (+ i 1) (if (> i start) (cons (substring text start i) acc) acc))]
      [else (loop (+ i 1) start acc)])))

(define (cached-lib-row name)
  (let ([table (assoc name *repl-libs*)])
    (if (not table)
        (error 'cache "library is not registered in this session" name)
        (list name (cached-lib-imports name) table (mangle name "__init")))))

;; A registered library's direct imports, read from the session rather than from the
;; partition declaration, so this serves a user library and a baked member identically.
(define (cached-lib-imports name)
  (cond [(assoc name *repl-lib-imports*) => cdr] [else (quote ())]))

;; Explicit artifacts keep I/O, hashing and publication in the native host.
;; These queries parse and validate semantic payloads without registering them.
(define (one-artifact-datum text)
  (let ([forms (read-all-from-string text)])
    (unless (and (pair? forms) (null? (cdr forms)))
      (error 'artifact "expected exactly one datum"))
    (car forms)))

(define (explicit-unit-rows request)
  (unless (and (list? request)
               (= (length request) 3)
               (string? (car request))
               (string? (cadr request))
               (string? (caddr request)))
    (error 'artifact "malformed unit request"))
  (let* ([key (car request)]
         [exports (one-artifact-datum (cadr request))]
         [rows (one-artifact-datum (caddr request))])
    (unless (and (list? rows) (= (length rows) 1))
      (error 'artifact "expected one full-unit registration row"))
    (check-cached-rows rows)
    (unless (and (string=? key (mangle (caar rows) ""))
                 (equal? exports (caddr (car rows))))
      (error 'artifact "library identity or exports disagree"))
    rows))

;; Mode 25 returns the non-baked dependency keys from an authenticated semantic
;; pair. The host compares each dependency's full generation before mode 14.
(define (repl-explicit-dependencies text)
  (guard (e (#t (cons 'error (repl-error->string e))))
    (let* ([rows (explicit-unit-rows (one-artifact-datum text))]
           [deps (cadr (car rows))])
      (cons 'ok
            (fold-left
              (lambda (out name)
                (if (baked-member? name) out (string-append out (mangle name "") "\n")))
              ""
              deps)))))

;; Mode 26 describes emit lib's separately compiled unit without compiling it a
;; third time. Its source parse also records includes and consulted feature answers.
(define (repl-publication-row text)
  (guard (e (#t (cons 'error (repl-error->string e))))
    (let ([request (one-artifact-datum text)])
      (unless (and (list? request)
                   (= (length request) 2)
                   (string? (car request))
                   (string? (cadr request)))
        (error 'artifact "malformed publication request"))
      (reset-includes-read!)
      (reset-library-answers-used!)
      (let* ([lib (one-artifact-datum (car request))]
             [dl (parse-define-library lib)]
             [exports (one-artifact-datum (cadr request))]
             [rows (list (list (car dl) (cadr dl) exports (mangle (car dl) "__init")))])
        (explicit-unit-rows
          (list (mangle (car dl) "") (cadr request) (render-datum rows)))
        (cons 'ok (render-datum rows))))))

;; Mode 27 exposes manifest artifact locations using the existing grammar. Paths
;; remain manifest-relative until the host resolves them, just like source paths.
(define (repl-manifest-artifacts text)
  (let loop ([entries (manifest-entries text)] [out ""])
    (if (not (pair? entries))
        out
        (let* ([entry (car entries)]
               [artifacts (and (pair? entry)
                               (eq? (car entry) 'library)
                               (assq 'artifacts (cddr entry)))])
          (loop
            (cdr entries)
            (if artifacts
                (string-append out (mangle (cadr entry) "") "\t" (cadr artifacts) "\n")
                out))))))

(define (repl-cached-export-text key)
  (guard (e (#t (cons 'error (repl-error->string e))))
    (let ([name (registered-name-of-key key)])
      (unless name (error 'artifact "library is not registered" key))
      (cons 'ok (render-datum (assoc name *repl-libs*))))))

;; Mode 16: the SOURCE FILES the most recent library registration read -- the library's own
;; source (the host named its path through mode 13) followed by every file the include
;; family opened for it, in read order, newline-joined (change: chez-free-unit-pipeline,
;; design D5/D7).
;;
;; This is the second half of a disk-sourced library's cache key.  The compiler half is the
;; running executable; this half is the content of the files the unit was built from, and a
;; unit that `include`s is not described by its .sld alone.  The host digests these and
;; stores the list IN the entry, which is what lets a later process validate an entry
;; without compiling anything: it re-digests the files the entry names.
;;
;; Like modes 11 and 15, a pure query over state a previous mode established -- no
;; compilation, no I/O.  Scoped to ONE registration: mode 4 resets the record before
;; parsing, so two libraries including the same fragment each report it.
;;
;; The library's own source comes first because it is the only file the reader never opened
;; (the host read it and handed over the text), so the record would otherwise omit exactly
;; the file a reader of the entry would expect to see named.  Empty when the host submitted
;; source with no path (standard input), in which case the caller has nothing to key on and
;; must not cache.
(define (repl-library-sources-text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([home (source-home)])
      (cons
        (quote ok)
        (string-append
          (fold-left (lambda (acc p) (string-append acc p "\n"))
                     (if (string=? home "") "" (string-append home "\n"))
                     (includes-read))
          ;; ...then each (library NAME) answer the parse consulted, as
          ;; "LIBRARY\t#t|#f\tKEY\tNAME" (change: portable-library-surface, design
          ;; D7).  A cached unit chose its cond-expand clauses by these, so it is valid
          ;; only while each still resolves the same way; the host re-asks its resolver.
          (fold-left (lambda (acc a)
                       (string-append acc
                                      "LIBRARY\t"
                                      (if (cdr a) "#t" "#f")
                                      "\t"
                                      (mangle (car a) "")
                                      "\t"
                                      (render-datum (car a))
                                      "\n"))
                     ""
                     (filter (lambda (a) (not (baked-member? (car a))))
                             (library-answers-used))))))))

;; --- the shipping path's tree-shake (change: chez-free-unit-pipeline, design D9) ---
;; Mode 17: recompile ONE registered library, keeping only the bindings a program's emitted
;; IR actually reaches, and return the pruned unit for the host to link in place of the full
;; one.  This is the Chez driver's AOT tree-shake (src/compile.ss's build-modular-artifacts*)
;; made available to emit build, which until now linked whole units and delivered ~2.3x the
;; bytes for the same program (docs/PERFORMANCE.md P8).
;;
;; INPUT, three parts, because the core does no I/O and cannot fetch any of them itself:
;;
;;   <mangled unit key>\n            which library, in the same "scheme.base" key mode 9
;;                                   hands the host, so no library-name parsing in C++
;;   <library source text>           for a user library; EMPTY for a baked member, whose
;;                                   source is *baked-library-source* and needs no host-supplied text
;;   ; ==EMIT-UNIT-BOUNDARY==\n      the marker the host already splits module streams on
;;   <the ROOT IR>                   what the roots are read out of
;;
;; RETURNS (ok . (ir . init-symbol)) -- mode 4's shape, so the host substitutes the pruned
;; module for the full one positionally -- or (error . msg).
;;
;; There is no longer a `keep` answer.  It existed for exactly one reason, the import-graph
;; gate below, and had no other producer; a unit that cannot be pruned now reports why as an
;; error, which the host already narrates as "kept whole (<reason>)" and treats as sound.
;;
;; THE ROOT IR IS NOT ONLY THE PROGRAM (change: import-dag-tree-shaking, design D1).  The host
;; sends the program's IR followed by the final IR of every unit it has already shaken, and it
;; walks its module list in REVERSE link order so that everything importing this unit is in
;; that text by the time this unit is shaken.  The core does not need to know which of those
;; units import this one: a unit emits `ptr @"X:name"` only for a library it imports, so a
;; non-importer contributes no match.
;;
;; PRUNABILITY: every registered library is prunable.  This path used to answer `keep` for a
;; unit another registered library imports -- the Chez driver's rule, whose justification was
;; that an importer kept full could reference a binding its dependency dropped.  Reverse order
;; removes that hazard, and with it the reason `(emit internal)` shipped whole in every
;; delivered binary (`(scheme base)` imports it).
;;
;; A raise is reported WITH the key it was shaking.  A path that gets "kept whole (...)"
;; for every unit needs to know whether the reason was this library's own compile or the
;; protocol never naming a registered library at all, and the two read identically without
;; it -- which cost an afternoon the first time.
(define (repl-shake-library input)
  (shake-at! "start")
  (guard (e (#t (cons (quote error)
                      (string-append "shaking "
                                     (shake-input-key input)
                                     " ["
                                     *shake-step*
                                     "]: "
                                     (repl-error->string e)))))
    (let* ([nl (str-index input #\newline)]
           [key (if (>= nl 0) (substring input 0 nl) "")]
           [rest (if (>= nl 0) (substring input (+ nl 1) (string-length input)) "")]
           [bpos (str-search rest *emit-unit-boundary*)]
           [src (if (>= bpos 0) (substring rest 0 bpos) "")]
           [root (if (>= bpos 0)
                     (substring rest
                                (+ bpos (string-length *emit-unit-boundary*))
                                (string-length rest))
                     rest)]
           [name (begin (shake-at! "resolve") (registered-name-of-key key))])
      (cond
        [(not name) (cons (quote error)
                          (string-append "no registered library keyed " key))]
        [else (shake-registered-library name src root)]))))

;; The key line of mode 17's input, for a diagnostic that must not itself raise.
(define (shake-input-key input)
  (let ([nl (str-index input #\newline)]) (if (>= nl 0) (substring input 0 nl) "?")))

;; The registered library whose canonical unit prefix is KEY, or #f.  Matching on the
;; mangled key rather than on a library name datum keeps library-name equality in the core,
;; where mode 9 already put it, instead of in the host.
(define (registered-name-of-key key)
  (let loop ([ls *repl-lib-imports*])
    (cond
      [(null? ls) #f]
      [(string=? (mangle (car (car ls)) "") key) (car (car ls))]
      [else (loop (cdr ls))])))

;; `imported-by-another?` used to live here and gated the shake: a unit another registered
;; library imports was answered `keep`.  It is GONE (change: import-dag-tree-shaking, design
;; D2).  Its hazard -- an importer kept full referencing a binding its dependency dropped --
;; was a property of ORDER, and the host now finalizes units in reverse link order, so every
;; importer is already pruned and already accounted for in the root text before its dependency
;; is shaken.  Keeping the gate would keep `(emit internal)` whole in every delivered binary,
;; which is the entire cost this change removes.

;; Recompile NAME against the roots ROOT-IR imposes -- the program's IR plus every unit the
;; host has already shaken, which in reverse link order is everything importing NAME (change:
;; import-dag-tree-shaking).  The declaration comes from the
;; partition for a baked member and from the host's source text for a user library -- the
;; two ways a library body reaches this compiler, and the reason a cache-seeded session can
;; still shake: mode 14 registers from prebuilt IR and retains no body forms, but the baked
;; source is compiled INTO this binary and a user library's file is one read away.
;;
;; The pruned table is DISCARDED rather than published: the program was already compiled
;; against the full table (mode 7 runs first), and republishing a smaller one would leave the
;; session describing a library that no longer matches what its importers resolved against.
;; Each step is LABELLED, because every way this can fail arrives at the path as one
;; string and the path can only report it -- "kept whole (match: no matching clause 0)"
;; names neither the step nor the library, and the first bug here cost an afternoon of
;; four-minute self-compiles to place.
;;
;; A PLAIN VARIABLE, not a nested `guard` around each step: the mode already runs inside
;; one guard, and a second one inside its dynamic extent is exactly the shape this compiler
;; has the least coverage of.  Debugging a shake is no time to be discovering that.
(define *shake-step* "")
(define (shake-at! who) (set! *shake-step* who))

(define (shake-registered-library name src root-ir)
  ;; The recompile re-runs this library's `include` declarations, so the record mode 16
  ;; reports must describe THIS read and not the preload's -- the path caches the pruned
  ;; unit against the same source closure a full unit entry is keyed on.
  (reset-includes-read!)
  (reset-library-answers-used!)
  (let* ([_ (shake-at! "parse")]
         [dl (if (baked-member? name)
                 (parse-define-library (baked-library-form name
                                                           (read-baked-library-forms
                                                             *baked-library-source*)))
                 (if (string=? src "")
                     (error "no source text for library" name)
                     ;; the same markers its whole unit got (add-static-error-context)
                     (parse-define-library
                       (locate-library-form src (car (read-all-from-string src))))))]
         [_ (shake-at! "imports")]
         [tables (repl-import-tables (cadr dl))]
         [_ (shake-at! "candidates")]
         [cands (library-root-candidates name (caddr dl) (assoc name *repl-libs*))]
         [_ (shake-at! "roots")]
         [roots (program-root-internals root-ir name cands)]
         [saved counter]
         [_ (shake-at! "compile")]
         [res (compile-library (car dl)
                               (dl-import-specs dl)
                               (caddr dl)
                               (cadddr dl)
                               (if tables tables (quote ()))
                               no-dump
                               roots)])
    (set! counter saved) ; undo compile-library's reset-counter!
    (shake-at! "")
    (cons (quote ok) (cons (car res) (mangle name "__init")))))

;; Mode 7: compile a whole program that may import user libraries.  direct imports are
;; the program's explicit imports plus (scheme base) (run-with-scheme-base); their export
;; tables come from the preloaded units (repl-import-tables), and init-libs is the
;; transitive closure in topo order (run-closure-order).  Returns (ok . (ir . entry)) --
;; the program module's entry is @scheme_entry (its JITDylib definition wins over the
;; linked-in compiler's) -- or (error . msg) if an import is not loaded/known.
(define (compile-program-text text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let ([user-forms (read-source-forms text)])
      (cond
        ;; A lone define-library is compiled as a single unit -- no baked (scheme base),
        ;; no program entry (matches compile-source-rehomed).  The host emits/JITs just
        ;; this module; the 'library status tells it to drop the baked base + preloaded
        ;; units it set up for the program case.  (Used by `emit run --emit < lib.sld`.)
        ;; A lone define-library IS the unit under inspection here (this is emit lib's
        ;; and `emit run --emit < lib.sld`'s path), so it dumps at the ordinary level.
        ;;
        ;; Its imports resolve against the SESSION (mode 8's baked members plus the
        ;; manifest units the host preloaded), which is what lets a library importing
        ;; (scheme base) or another manifest library compile here at all
        ;; (change: baked-set-on-every-door).
        [(single-define-library user-forms)
          =>
          (lambda (unlocated)
            (let* ([lib (locate-library-form text unlocated)]
                   [tables (lone-library-tables lib)])
              (if (not tables)
                  (cons (quote error) (lone-library-unresolved-msg lib))
                  (cons (quote library)
                        (cons (compile-library-form lib (make-dumper #f) tables)
                              "scheme_entry")))))]
        [else
          (let ([direct (run-with-scheme-base (car (collect-imports user-forms)))])
            (let ([tables (repl-import-tables direct)])
              (if
                (not tables)
                ;; `direct` already holds the import names -- name them, as the lone-library
                ;; path does (change: manifest-empty-guards; issue #63).
                (cons (quote error) (unresolved-imports-msg direct))
                (cons (quote ok)
                      (cons (compile-program-with-imports
                              '()
                              ;; a marker before each form, naming its file and line
                              ;; (change: add-static-error-context, design D3)
                              (locate-program-forms text user-forms)
                              tables
                              (run-closure-order direct)
                              (make-dumper #f)) ; the program: the unit under inspection
                            "scheme_entry")))))]))))

;; --- emit lib command: a library's export table as readable text (mode 11) ------
;; (change: emit-cli-unification, design D3).  emit lib writes a library's unit
;; artifact: the `.ll` comes from the emit path (mode 7's single-define-library
;; branch); this mode surfaces the `.exports` sidecar the AOT path's artifact cache
;; expects -- the (NAME ((external . "mangled") ...) ((external "label" arity) ...))
;; datum that compile-library
;; computes but only the Chez driver used to write out.  We compile the lone library
;; the SAME way compile-library-form does (mode 7's 'library path) and return its
;; export table (cadr of compile-library's result), keeping one compile-unit core.

;; Render a library NAME (a list of symbols, e.g. (foo bar)) to its basename
;; "foo.bar" -- the artifact filename stem, matching mangle's dotting and the Chez
;; driver's lib-basename.
(define (lib-name->basename name)
  (let loop ([parts (cdr name)] [acc (library-name-component->string (car name))])
    (if (null? parts)
        acc
        (loop (cdr parts)
              (string-append acc "." (library-name-component->string (car parts)))))))

;; `render-datum` -- which renders the export-table datum, matching what the Chez
;; driver's `write` produces for (NAME export-table) -- lives in core.ss: the module
;; front end's diagnostics name the form the user wrote, and a form has to be rendered
;; INTO the message to survive every command (change: module-frontend-diagnostics).  One
;; renderer, two consumers.

;; Mode 11: compile a lone define-library source and return (ok . payload) where
;; payload is "<basename>\n<export-datum>" -- the host writes <basename>.exports from
;; the datum and names the sibling <basename>.ll (emitted via mode 7).  (error . msg)
;; if the source is not a single define-library or fails to compile.  Uses '() import
;; tables, exactly like compile-library-form, so the export table matches the emitted
;; unit (compile-library is deterministic).
(define (repl-library-exports-text text)
  (guard (e (#t (cons (quote error) (repl-error->string e))))
    (let* ([forms (read-source-forms text)] [lib (single-define-library forms)])
      ;; A define-library that is not alone gets the SAME diagnostic mode 7 gives it,
      ;; rather than this mode's blunter "not a single define-library"
      ;; (change: module-frontend-diagnostics).
      (check-library-position forms)
      (if
        (not lib)
        (cons (quote error) "source is not a single define-library")
        ;; The SAME import tables mode 7 resolves for this library (lone-library-tables),
        ;; not '(): the export table must describe the resolution the emitted unit has,
        ;; and a library importing (scheme base) could not be compiled here at all while
        ;; this passed '() (change: baked-set-on-every-door).
        (let ([tables (lone-library-tables lib)])
          (if (not tables)
              (cons (quote error) (lone-library-unresolved-msg lib))
              ;; no-dump deliberately: this mode recompiles the SAME library mode 7 just
              ;; compiled, purely to recover its export table, so narrating here would
              ;; print every stage of `emit lib --dump` a second time.
              (let* ([dl (parse-define-library lib)]
                     [res (compile-library (car dl)
                                           (dl-import-specs dl)
                                           (caddr dl)
                                           (cadddr dl)
                                           tables
                                           no-dump)]
                     ;; (name export-table call-rows [compile-time-interface]) -- the
                     ;; fourth field appears only for a library that exports a macro
                     ;; (change: library-macro-export). Both hosts canonicalize
                     ;; compiler-owned metadata before the shared graph renderer;
                     ;; fresh and restored dependency graphs produce the same bytes.
                     [nt (cadr res)]
                     [name (car nt)])
                (cons (quote ok)
                      (string-append (lib-name->basename name)
                                     "\n"
                                     (render-export-table nt))))))))))

;; --- the prompt reads its forms with the reader (mode 31) --------------------------
;; (change: reader-input-on-demand, design D6; issues #282 and #283.)  Each form typed or
;; piped at the prompt is read from the standard input port by the reader `read` uses.  The
;; port holds only the lines read so far, and the reader asks it for another only while the
;; form is unfinished (rd-more, src/prelude.scm).  So a form spans any number of lines,
;; reading it costs time linear in its length, and the input after it stays in the port for
;; the code it runs: `(read-line)` at the prompt reads the next line.
;;
;; The port is the session's own, so one port record holds the cursor that both the prompt
;; and the code at the prompt advance.  The process holds two instances of the standard
;; library, the compiler's and the session's, and each makes its own stdin port over the
;; runtime's one buffer; reading the prompt's forms through the compiler's would leave the
;; session's port at the start of the input.  So the host evaluates (current-input-port) in
;; the session at startup and passes that record as this mode's input (emit.cpp,
;; session_stdin_port).  It is kept from the first read, before any form has run, so a form
;; that installs another current input port does not move the prompt off standard input.
;; Without the standard library the host passes text, and the compiler's own port serves.
(define *repl-stdin* #f)
;; The fold-case state the current form was read in, which mode 3 starts its re-read in.
(define *repl-reader-fold?* #f)

;; Returns (form TEXT . FOLD), (eof), or (error . MESSAGE).  TEXT is the form's text, from
;; its first character to its last.  Mode 3 reads it again, from a string, which costs time
;; linear in its length and keeps the host's text-driven paths (imports, `library`
;; requirements, the spliced-form queue) as they are.  FOLD is the fold-case state at the
;; form's start, after any directive before it, which is the state that re-read must begin
;; in; mode 3 takes it from *repl-reader-fold?*, set here.  MESSAGE is the reader's own
;; diagnostic, located from the start of the form that failed.
(define (repl-read-form)
  (if (not *repl-stdin*)
      (set! *repl-stdin* (if (string? (repl-input)) (current-input-port) (repl-input))))
  (let ([r (repl-read-form-from *repl-stdin*)])
    (cond
      [(eq? (car r) (quote form)) (set! *repl-reader-fold?* (cddr r)) r]
      [(eq? (car r) (quote error))
        (cons (quote error) (repl-read-message (cadr r) (cddr r)))]
      [else r])))

;; The reading itself, over port P.  Returns (form TEXT . FOLD), (eof), or (error TEXT .
;; FOLD), where an error's TEXT runs from where the failed form starts to the end of the
;; text read, for repl-read-message to read again.  Leaves P's cursor where design D6's two
;; rules put it: past the rest of the form's line, or past the rest of the line the reader
;; failed on.  Between forms it first lets the port drop the text already read.
(define (repl-read-form-from p)
  (%port-compact! p)
  (rd-set-more! (%port-more p))
  (let* ([st (rd-state-from-cell (%record-ref p 6))]
         [from (%record-ref p 3)]
         [fold0 (rd-fold? st)]
         [s (%port-buf p)]
         [i (rd-skip-ws s (string-length s) from st)])
    (cond
      ;; an unterminated block comment before the form: the reader read to the end
      [(rd-fail? i) (rd-set-more! #f)
                    (let ([s (%port-buf p)])
                      (%record-set! p 3 (string-length s))
                      (cons (quote error)
                            (cons (substring s from (string-length s)) fold0)))]
      [(< i (string-length (%port-buf p)))
        (let* ([fold (rd-fold? st)]
               [s (%port-buf p)]
               [r (rd-finish st (rd-datum s (string-length s) i st))]
               [s (%port-buf p)])
          (rd-set-more! #f)
          (if (rd-fail? (cdr r))
              (begin
                (%record-set! p 3 (repl-after-error s (car r) (rd-fail-pos (cdr r))))
                (cons (quote error) (cons (substring s i (string-length s)) fold)))
              (begin
                (%record-set! p 3 (repl-after-form s (cdr r)))
                (cons (quote form) (cons (substring s i (cdr r)) fold)))))]
      [else (rd-set-more! #f) (%record-set! p 3 i) (list (quote eof))])))

;; The rest of the form's line: when only whitespace or a `;` comment follows the form up
;; to the next line feed, the cursor moves past that line feed, so code the form runs
;; starts reading at the next line.  Anything else after the form stays, for that code or
;; the next form.  Only text already read is examined: the port reads whole lines, so the
;; form's line is all there and this never waits.
(define (repl-after-form s end)
  (let ([n (string-length s)])
    (let loop ([j end])
      (cond
        [(= j n) n]
        [(char=? (string-ref s j) #\newline) (+ j 1)]
        [(char=? (string-ref s j) #\;) (repl-past-line s j)]
        [(rd-ws? (string-ref s j)) (loop (+ j 1))]
        [else end]))))

;; Recovery after a read error: the cursor moves past the first line feed at or after the
;; position the reader failed at, so the session continues with the next line.  A failure
;; that only end of input can cause -- an unfinished list, string, |identifier|, block
;; comment, or datum -- consumed everything, so the cursor moves to the end and the next
;; read reports end of input, which ends the session.
(define (repl-after-error s why pos)
  (if (memq
        why
        (quote
          (rd-eof rd-unterminated-list rd-unterminated-string rd-bar rd-block-comment)))
      (string-length s)
      (repl-past-line s pos)))

;; Just past the first line feed at or after J in S, or the end of S.
(define (repl-past-line s j)
  (cond
    [(>= j (string-length s)) (string-length s)]
    [(char=? (string-ref s j) #\newline) (+ j 1)]
    [else (repl-past-line s (+ j 1))]))

;; The reader's diagnostic for TEXT, which starts with a form the reader rejected: TEXT is
;; read again, as a string in fold state FOLD, and the error that raises is rendered as
;; every other prompt error is.  So the message is the one `read-from-string` gives for
;; the same text, located from the start of the form.
(define (repl-read-message text fold)
  (guard (e (#t (repl-error->string e)))
    (if fold (read-all-from-string-ci text) (read-all-from-string text))
    "read: unrecognized syntax"))

;; --- the queue a spliced prompt form leaves (change: portable-library-surface) ---
;; The forms an `include` or `cond-expand` typed at the prompt stands for, still to be
;; compiled.  Rides the session state, because the host drains it over several calls.
(define *repl-pending* (quote ()))

;; Mode 22 -- compile the next queued form.  Returns what mode 3 returns for a typed form,
;; or (done . "") when the queue is empty.  An IMPORT is handed back as its own TEXT
;; instead, (text . "(import ...)"): the host's import handling -- resolve, register,
;; initialize, then merge through mode 6 -- is driven by a form's text, and an import form
;; holds only names, which render exactly.  The first form that fails empties the queue,
;; so a broken included file stops where it broke rather than running on without the
;; definitions it failed to make.
(define (repl-next-pending)
  (if (null? *repl-pending*)
      (cons (quote done) "")
      (let ([f (car *repl-pending*)])
        (set! *repl-pending* (cdr *repl-pending*))
        (if (import-form? f)
            (guard (e (#t (set! *repl-pending* (quote ()))
                          (cons (quote error) (repl-error->string e))))
              (cons (quote text) (render-datum f)))
            (let ([r (compile-one-form f)])
              (when (eq? (car r) (quote error)) (set! *repl-pending* (quote ())))
              r)))))

;; Loading owns only transient source/reader/splice context. Definitions and the
;; monotonic counters committed by nested forms deliberately survive a pop.
(define *repl-load-contexts* (quote ()))
(define (repl-load-begin path)
  (set! *repl-load-contexts*
    (cons (vector (source-home) (includes-read) *repl-reader-fold?* *repl-pending*)
          *repl-load-contexts*))
  (set-source-home! path)
  (set-includes-read! (quote ()))
  (set! *repl-reader-fold?* #f)
  (set! *repl-pending* (quote ()))
  (cons (quote syntax) ""))
(define (repl-load-end)
  (if (null? *repl-load-contexts*)
      (cons (quote error) "load context stack is empty")
      (let ([s (car *repl-load-contexts*)])
        (set! *repl-load-contexts* (cdr *repl-load-contexts*))
        (set-source-home! (vector-ref s 0))
        (set-includes-read! (vector-ref s 1))
        (set! *repl-reader-fold?* (vector-ref s 2))
        (set! *repl-pending* (vector-ref s 3))
        (cons (quote syntax) ""))))

;; --- cross-call state persistence -------------------------------------------
;; The assembled program is one @scheme_entry, so *repl-env* etc. are locals
;; re-created on every host call.  Bundle them into a vector held in the runtime
;; (repl-state-ref / repl-state-set!), restoring into the working globals at entry
;; and saving them back before returning, so the session persists across calls.
;; `counter` (util.ss's gensym counter) MUST persist too: @code_N labels are
;; module-global, so the counter has to stay monotonic across forms or two forms'
;; code labels collide in the JIT.  (repl-state-ref) is #f before the first save.
(define (repl-restore-state!)
  (let ([s (repl-state-ref)])
    (when (vector? s)
      (set! *repl-env* (vector-ref s 0))
      (set! *repl-macro-env* (vector-ref s 1))
      (set! *repl-known* (vector-ref s 2))
      (set! *repl-n* (vector-ref s 3))
      (set! counter (vector-ref s 4))
      (set! *repl-libs* (vector-ref s 5))
      (set! *repl-lib-imports* (vector-ref s 6))
      (set! *repl-calls* (vector-ref s 7))
      ;; The host's source home (change: library-include-declarations, design D4).  It
      ;; rides the state vector for the same reason the rest of this does: the assembled
      ;; program's globals are re-created on every host call, so a home set by mode 13
      ;; would be gone by the time mode 4/7/11/12 needed it.
      (set-source-home! (vector-ref s 8))
      ;; And the record of what the include family READ, for exactly the same reason: mode
      ;; 4 fills it and mode 16 reads it back, one host call later (change:
      ;; chez-free-unit-pipeline).  Without this the record is always empty by the time it
      ;; is asked for, so a library's cache entry would be keyed on its .sld alone and an
      ;; edit to an included file would not invalidate it -- the one failure this whole
      ;; tracker exists to prevent, and invisible under Chez, whose globals persist.
      (set-includes-read! (vector-ref s 9))
      ;; Reader directives span the interactive source even though the host
      ;; submits it one form at a time: the fold-case state mode 31 read the
      ;; current form in, for mode 3.  And the port the prompt reads from, which
      ;; mode 31 takes once (change: reader-input-on-demand, design D6).
      (set! *repl-reader-fold?* (vector-ref s 10))
      (set! *repl-stdin* (vector-ref s 11))
      (set! *repl-registration-transaction* (vector-ref s 12))
      (set! *repl-pending* (vector-ref s 13))
      ;; (library NAME) answers and questions span host calls: mode 12 records what is
      ;; pending, 23 reports it, 24 answers, and every later parse reads the answers.
      (set! *library-answers* (vector-ref s 14))
      (set! *library-pending* (vector-ref s 15))
      (set! *library-answers-used* (vector-ref s 16))
      (set! *repl-import-specs* (vector-ref s 17))
      (set! *repl-import-views* (vector-ref s 18))
      (set! *repl-implicit-base?* (vector-ref s 19))
      (set! *repl-own-names* (vector-ref s 20))
      (set! *repl-own-macros* (vector-ref s 21))
      (set! *repl-owned-globals* (vector-ref s 22))
      (set! *repl-syntax-n* (vector-ref s 23))
      (set! *repl-source-names* (vector-ref s 24))
      (set! *repl-source-aliases* (vector-ref s 25))
      (set! *repl-load-contexts* (vector-ref s 26))
      ;; The session index (change: repl-incremental-session-index, design D2), so the
      ;; next form extends these tables rather than building them again.
      (set! *repl-index* (vector-ref s 27)))))
(define (repl-save-state!)
  (repl-state-set! (vector *repl-env*
                           *repl-macro-env*
                           *repl-known*
                           *repl-n*
                           counter
                           *repl-libs*
                           *repl-lib-imports*
                           *repl-calls*
                           (source-home)
                           (includes-read)
                           *repl-reader-fold?*
                           *repl-stdin*
                           *repl-registration-transaction*
                           *repl-pending*
                           *library-answers*
                           *library-pending*
                           *library-answers-used*
                           *repl-import-specs*
                           *repl-import-views*
                           *repl-implicit-base?*
                           *repl-own-names*
                           *repl-own-macros*
                           *repl-owned-globals*
                           *repl-syntax-n*
                           *repl-source-names*
                           *repl-source-aliases*
                           *repl-load-contexts*
                           *repl-index*)))

;; --- the dispatched embedded entry (design D2) -------------------------------
;; The host sets (repl-mode)/(repl-input) via rt_repl_set, then calls this ccc
;; `scheme_entry` (the assembled program's trailing expression).  One entry, four
;; operations, so the existing single-scheme_entry emission is reused unchanged:
;;   0 init-session no prelude   1 init-session with the baked-in *baked-library-source*
;;   2 retired: the input-completeness probe, replaced by 31   3 compile-one-form
;;   4 load-library (source text -> unit IR + __init)   5 manifest text -> source paths
;;   6 merge a library into the session: "" = (scheme base) at startup, else an import
;;     form's text, the commit half of a prompt's import (defer-manifest-library-init)
;;   7 emit run command: compile a whole program with imports  8 emit run command: register baked (scheme base)
;;   9 emit run command: manifest text -> "KEY\tPATH" per user library (omitting (scheme base))
;;  10 emit build command: manifest text -> program entries (NAME/source/output triples)
;;  11 emit lib command: library source -> "<basename>\n<export-table datum>"
;;  12 source text -> structured direct-import descriptors (for lazy resolution)
;;  13 where the NEXT source submitted came from, so its includes resolve beside it
;;  14 artifact cache: metadata datum -> register those libraries, no compilation
;;  15 artifact cache: "" (baked set) or names -> the metadata datum to persist
;;  18 selected library source -> canonical key and rendered declared name
;;  19/20/21 begin, roll back, or commit an on-demand registration transaction
;;  22 compile the next form a prompt include/cond-expand queued (mode 3 said `splice`)
;;  23 the (library NAME) requirements mode 12 left pending   24 the host's answers
;;  25 validate explicit payloads and return non-baked dependency keys
;;  26 describe an emit lib publication   27 manifest artifact locations
;;  28 serialize one registered library's export table without compilation
;;  29/30 enter or leave a `load`'s source context
;;  31 read the prompt's next form from standard input: (form TEXT . FOLD), (eof), or
;;     (error . MESSAGE) (change: reader-input-on-demand, design D6)
;; State is restored before and saved after each op (init modes seed it fresh).
(define (repl-dispatch)
  (repl-restore-state!)
  (let ([mode (repl-mode)])
    (let ([result
            (cond
              [(= mode 0) (init-session "")]
              [(= mode 1) (init-session *baked-library-source*)]
              [(= mode 4) (repl-load-library-text (repl-input))] ; load a library unit
              ;; 5 is RETIRED (chez-free-unit-pipeline): every command uses mode 9.
              [(= mode 6) (repl-autoimport
                            (repl-input))] ; merge a library: "" = (scheme base)
              [(= mode 7) (compile-program-text
                            (repl-input))] ; emit run command: whole program
              [(= mode 8) (run-register-baked-set)] ; emit run command: the baked set
              [(= mode 9) (repl-manifest-user-paths
                            (repl-input))] ; every command: manifest's user libraries
              [(= mode 10) (repl-manifest-programs
                             (repl-input))] ; emit build command: program entries
              [(= mode 11) (repl-library-exports-text
                             (repl-input))] ; emit lib command: export table
              [(= mode 12) (repl-source-imports
                             (repl-input))] ; emit run command: a source's imports
              [(= mode 13) (repl-set-source-home
                             (repl-input))] ; every command: the next source's path
              [(= mode 14) (repl-register-cached-libs
                             (repl-input))] ; cache: register prebuilt units
              [(= mode 15) (repl-cached-libs-text
                             (repl-input))] ; cache: metadata to persist
              [(= mode 16)
                (repl-library-sources-text)] ; cache: a library's source files
              [(= mode 17) (repl-shake-library
                             (repl-input))] ; emit build command: prune a unit
              [(= mode 18) (repl-library-identity
                             (repl-input))] ; resolver: validate selected source
              [(= mode 19) (repl-registration-begin)]
              [(= mode 20) (repl-registration-rollback)]
              [(= mode 21) (repl-registration-commit)]
              [(= mode 22) (repl-next-pending)] ; the prompt's queued spliced forms
              [(= mode 23) (repl-library-pending)] ; unanswered (library NAME)s
              [(= mode 24) (repl-library-answers
                             (repl-input))] ; the host's answers to them
              [(= mode 25) (repl-explicit-dependencies (repl-input))]
              [(= mode 26) (repl-publication-row (repl-input))]
              [(= mode 27) (repl-manifest-artifacts (repl-input))]
              [(= mode 28) (repl-cached-export-text (repl-input))]
              [(= mode 29) (repl-load-begin (repl-input))]
              [(= mode 30) (repl-load-end)]
              [(= mode 31) (repl-read-form)] ; the prompt's next form from stdin
              [else (compile-one-form-text (repl-input))])])
      (repl-save-state!)
      result)))
