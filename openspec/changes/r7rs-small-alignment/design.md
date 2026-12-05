# Design

## Context

`proposal.md` gives the motivation, and `audit.md` is the measured ledger that every decision
below refers to (B1 to B16). The current state that shapes the approach:

- **Generated `(scheme base)`.** `(scheme base)` is generated from `src/prelude.scm` by the
  partition declaration in `src/prelude-surface.scm`. The partition already places one
  definition in several libraries, keeps a name private per library, and publishes extensions
  through `(emit list)` (filter, fold-right, iota). Runtime re-exports preserve the original
  binding (`module-system`).
- **Implicit default view.** It is assembled in `src/core.ss`. An explicit import of
  `(scheme base)` replaces it. Library bodies get no implicit import.
- **Program shape.** `collect-toplevel` (`src/parse.ss:747`) requires a final expression,
  which becomes the program's printed value. `apply` is special-cased by the expander
  (`src/passes/expand.ss:1758`). `define-values` is rejected in `src/parse.ss:406` and
  `src/passes/expand.ss:1681`. `define-record-type` is lowered only by `collect-toplevel`.
- **Ports.** Ports are records. A file input port slurps the whole file into a string (the
  `%read-file` primitive), so every input port is a string plus a cursor. There is no byte
  buffer port, and strings are character-indexed.
- **Exceptions.** `raise` (`src/prelude.scm:678`) calls the handler with the chain popped.
  When the handler returns, it calls `%raise`, which aborts the process. That abort is B10.
- **Program-only compiler.** The compiler core is in-process for `emit repl` and `emit run`
  (both JIT) and absent from standalone executables. That is the constraint behind the
  answer chosen for `(scheme eval)`.
- **Regeneration cost.** Every edit to `src/prelude.scm`, `src/prelude-surface.scm`,
  `src/parse.ss`, `src/passes/*.ss`, or `src/core.ss` is a compiler-input change. It costs a
  `make regen` barrier (5 self-compiles, about 5 minutes) plus the full validation set in
  `CLAUDE.md`.

## Goals / Non-Goals

**Goals:**

- Every R7RS-small §7.3 name is either bound in its R7RS library or listed in the ledger as a
  deliberate deviation with a citation.
- `test/r7rs/exclusions.tsv` contains no `unimplemented` row.
- Group the work so each phase crosses the regen barrier at most once and can be reviewed and
  released on its own.

**Non-Goals:**

- Numeric tower work (#27): bignums, exact rationals, `(scheme complex)`.
- Re-entrant continuations (B16).
- Marks-based hygiene (#56).
- REPL `define-library` (#49).
- Changing the final-value echo (B2).
- Any performance work. Each phase measures the size of a hello-world executable against the
  baseline, so binary-size regressions are caught rather than assumed (see the risks).

## Decisions

### D1. One umbrella change, executed in six phases

The phases are ordered so that cheap, local fixes come first and the breaking surface change
comes last:

| phase | content | crosses regen? |
|---|---|---|
| 1 | Ledger, #228, exclusion retagging, ledger check tooling | no (data and tests only) |
| 2 | Trailing definitions, `apply` procedure, arities, datum-comment errors, barred symbols, flonum exponent spelling | yes |
| 3 | Values forms, `syntax-error`, body records, custom ellipsis, vector quasiquote, secondary exception | yes |
| 4 | Binary I/O, readiness predicates, UTF-8 | yes, plus runtime |
| 5 | `(scheme lazy)`, `(scheme eval)`, `(scheme repl)`, `(scheme r5rs)` | host and libraries; regen only if a hook touches a compiler input |
| 6 | `(emit base)` and `(emit char)`, implicit view, `features`, migration | yes |

**Delivery: one branch, one pull request, one `VERSION` bump** (decided 2026-12-05). The
change ships as a single minor release, 0.18.0. Phases are units of work and commits, not of
review or release. Each phase ends at a regen barrier, committed on its own, so the branch history
keeps a readable before/after IR diff per phase even though the pull request shows the net change.
The changelog gets one `## 0.18.0` section with a **BREAKING** subsection for phase 6. Spec sync
and archive happen once, in that same pull request, through the `emit-finish-change` workflow.

Accepted costs:
- **#228 stays red on `main` until the change merges.** The user is not concerned by this.
- **A long-lived branch.** It must absorb other compiler changes that merge to `main` meanwhile.
  Rebase between phases, never in the middle of a regen barrier. Resolve bootstrap seed conflicts
  by taking the superset-primitive-table seed and running `make regen`, then re-run that phase's
  validation.
- **A large review.** The per-phase commits and the per-phase executable-size notes in the pull
  request description are the reviewer's map.

*Alternative considered:* one pull request per phase, with bumps deferred under
`## Unreleased`. Rejected by the user in favor of a single pull request.

*Alternatives considered:* separate changes per area. The user chose one umbrella, to keep the
ledger and the work it schedules in one reviewable place.

### D2. A trailing definition ends the program with no printed value

When `collect-toplevel` reaches the end of its forms with bindings pending, it builds the
program with the unspecified value as its result. The final-value printer already prints
nothing for the unspecified value (verified: `(if #f #f)` as a program prints nothing), so no
host or runtime change is needed and `emit run`/`emit build` fidelity holds automatically.
The empty-program error stays.

The echo of a final *expression* stays, per the user's decision, and is recorded in the ledger
as a deviation.

*Alternative considered:* removing the echo. Rejected by the user because of churn across the
test and demo corpus.

### D3. `apply` becomes a `(scheme base)` procedure, with direct calls still specialized

Define `apply` in the prelude as a variadic procedure over the existing apply machinery, and
publish it as an ordinary export. The expander's special case is kept, but it now fires only
when the operator identifier *resolves to that binding*. The binding-aware expander already
decides "is this the base binding" for other names, which is also what makes a shadowing
`let` work (scenario in `core-language`). In value position the reference is an ordinary
global.

*Alternative considered:* an `*integrable*` eta entry. Rejected because `apply`'s arity is
unbounded and its last argument is spread, which the per-arity integrable table cannot
express.

### D4. Optional arities go through `*integrable*`, one entry per arity

`make-list`, `make-bytevector`, and `write-string` widen the same way #33 widened
`make-vector` and `string-copy`. Each arity gets its own `*integrable*` entry, base arity
first. A prelude `define` of an integrable name would shadow the primitive at every arity and
lose the bare-primcall code generation. The documented consequence carries over: an optional
form is available to a direct call but not through a value reference. The ledger records
this as a known limitation, not a deviation, because R7RS does not observe it.

`write-string` is a prelude procedure rather than an integrable, so it simply gains optional
parameters.

### D4a. Printed exponent form uses the emitter's canonical scientific spelling

`flonum_format` (`src/runtime/runtime.c`) keeps its shortest-round-trip digit search and its
positional range. When the result is in exponent form, it rewrites only the spelling:
- one digit, `.`, the remaining digits or `0`;
- `e`, then the exponent with no `+` and no leading zeros.

That is exactly `scientific-text` in `src/emit.ss`, which the emitter already uses for flonum
literals in generated IR. After this change, printed text and IR text have one spelling, and the
runtime keeps its strtod round-trip guard on the rewritten text.

**Why the IR does not move.** `canonical-decimal` re-parses whatever `number->string` prints
(`flonum-parts`) and re-spells it. The printer change is therefore invisible to generated IR,
provided `flonum-parts` accepts the new form. It already accepts Chez's `1e18` and Emit's old
`1e+02`, and the new form is a subset of what those cover. `test/self-emit-equiv.sh` (10 flonum
IR byte-equality cases) and the regen fixed point are the checks.

**Why this spelling.** Positional form always shows a decimal point (`100.0`), so after this
change every printed flonum has one. The suite's subnormal rows pass verbatim, which restores
their coverage of reading subnormals. The `printf` leftovers (`+`, zero padding) go in the same
change, so the format changes once.

*Alternative considered:* keeping `1e-323` as a deliberate deviation. Rejected by the user on
2026-12-05. It would have left three suite rows permanently excluded, and their subnormal-read
coverage with them.

**Found in implementation: two suite rows move the other way.** The suite's
`(test-precision "±1.7976931348623157e+308" ...)` rows accept only chibi's `e+308` spelling
(or an infinity), and passed before this change only because `%g` writes the `+`. Without the
`+` they fail, though the value round-trips. They are excluded as
`deliberate:r7rs-small-alignment-D4a`: a net gain of one row over keeping `%g`'s spelling, with
the subnormal coverage kept.

### D5. Derived syntax: prelude macros where possible, expander forms where necessary

- **`let-values` and `let*-values`:** prelude `syntax-rules` macros over `call-with-values`.
  Writing them this way was confirmed in #33.
- **`define-values`:** the expander lowers it, in both definition contexts (top level in
  `collect-toplevel`, bodies in the definition group), into one hidden binding that holds the
  values as a list, followed by one `define` per formal. The formals are destructured with an
  arity check, so a count mismatch is reported. The hidden name is fresh, so it cannot capture
  a user identifier. The parse-level rejection in `src/parse.ss:406` goes away, and the
  `frontend-diagnostics` delta moves to diagnosing only malformed formals.
- **`syntax-error`:** an expander special form that raises a frontend diagnostic when it is
  expanded. It cannot be a macro, because nothing would then fail at compile time.
- **Body `define-record-type`:** reuse the existing record lowering (`record-type-bindings`)
  from the body definition-group scan. The descriptor is created by an expression in the body,
  so each evaluation of the body creates a distinct type. That is exactly what the
  local-distinctness scenario requires.
- **Custom ellipsis:** when the second element of a `syntax-rules` form is an identifier,
  that identifier becomes the ellipsis for the transformer. Pattern compilation and template
  instantiation already take the ellipsis test in one place. Making it a parameter of the
  transformer, instead of a hard-coded `...`, is the whole change. The `(... ...)` escape
  continues to name the default ellipsis.
- **Vector quasiquote:** the quasiquote rewriter turns `` `#(t ...) `` into
  `(list->vector `(t ...))` when the vector contains an unquote at the current depth, and
  leaves it as a literal otherwise.

### D6. Secondary exception on handler return

In `raise`, a handler that returns now causes a call to `raise` with a fresh error object
(message `"handler returned from non-continuable raise"`, with the original object as an
irritant). The call happens while the handler chain is still popped to the outer handlers,
which is the handler's dynamic environment as R7RS defines it. With no outer handler, that
`raise` reaches `%raise` and aborts exactly as before. The change is local to one prelude
procedure.

### D7. Binary ports mirror textual ports

A binary port is a port record holding a bytevector buffer and a cursor, created by the same
record constructor with a kind flag. This keeps the `io-ports` rule that ports live on the
record layer, and gives `binary-port?` and `textual-port?` a single field to test.

- **Input:** `open-input-bytevector` wraps a copy of the bytevector. `open-binary-input-file`
  slurps the file through a new `%read-file-bytes` primitive that returns a bytevector. This
  is the same trade-off as `%read-file`, and the documentation is updated with it.
- **Output:** an output bytevector port grows its buffer by doubling. `get-output-bytevector`
  copies the written prefix. `open-binary-output-file` writes bytes through a new
  `%write-file-bytes` or fd-level primitive in `runtime.c`, flushed on close and on
  `flush-output-port`.
- **Readiness:** `char-ready?` and `u8-ready?` return `#t` for every port Emit currently
  creates, because every input port is fully buffered in memory. If a streaming port is added
  later, these predicates gain a `poll(2)` primitive then. The current answer is correct by
  construction, not an approximation.
- **UTF-8:** `string->utf8` and `utf8->string` are runtime primitives. The runtime already
  owns the encoding used by `%read-file` and the printer, and a malformed sequence is
  reported through the existing wrong-typed-argument trap path, so it is catchable.

### D8. `(scheme lazy)` is an ordinary hand-written library

It uses the R7RS §7.3 reference implementation: promises are boxes, and `force` runs an
iterative loop that implements `delay-force` in bounded space. It is written over
`define-record-type`, with `delay`, `delay-force`, and `make-promise` exported as macros or
procedures. #79 (a template referring to a record binding) is fixed, so library macro export
works. It is not baked: it resolves through the manifest like `(scheme inexact)`.

### D9. Runtime evaluation through a host hook, refused at build time

- **The hook.** `(scheme eval)` reuses the host request channel `(scheme load)` already
  has: `%load-request`, a runtime function pointer that `emit run` and `emit repl`
  (`src/emit.cpp`, `source_load_request`) install on startup and a standalone runtime
  leaves null. `eval` renders its datum, asks the host to compile it as one form through the
  same per-form compile-and-load path the REPL uses, and invokes the returned entry in
  Scheme, so values, raises, and escapes behave as an ordinary call's. A separate
  `%host-eval` primitive was not needed.
- **Environments.** An environment value is a record holding its import sets.
  `environment` resolves those sets eagerly, exactly as an `import` declaration does, into
  the host's interaction scope; `eval` compiles in that scope, so definitions through `eval`
  persist. *As built, every environment shares the one interaction scope* (the one `load`
  evaluates into), so a definition made through one environment is visible through another.
  This satisfies the runtime-evaluation scenarios; per-environment top levels would need a
  host scope per environment, and are recorded as a ledger deviation in `docs/MODULES.md`.
- **The REPL's environment.** `interaction-environment` returns an environment over the
  interaction scope: under `emit repl` that is the session's own top level; under
  `emit run` it is the run's scope over the implicit default view.
- **The build refusal.** It is a link-time check in `emit build`: if the program's resolved
  references (after tree-shaking) include a binding owned by `(scheme eval)` or
  `(scheme repl)`, or one of the eval-family bindings of `(scheme r5rs)`, the build stops
  with the diagnostic. Keying on references rather than imports is what lets an
  `(import (scheme r5rs))` program still build (runtime-evaluation scenario). The
  null-pointer path in the runtime is a backstop that should be unreachable.

*Alternatives considered:* linking the compiler into executables on demand (rejected by the
user, against the binary-size goal), and marking the libraries deliberately absent (rejected
by the user).

### D10. `(scheme r5rs)` is a re-export aggregate

A hand-written library imports the R7RS libraries and re-exports the R5RS list. It defines
only the R5RS-specific names that have no R7RS home: `null-environment` and
`scheme-report-environment` (over `environment`, accepting only version 5), plus
`exact->inexact` and `inexact->exact`, which already exist as aliases. Because re-exports
preserve the original binding, importing it alongside `(scheme base)` causes no conflict.

### D11. Extensions move to `(emit base)` and `(emit char)` without duplicating stateful definitions

`(emit base)` becomes a new partition member, generated beside `(scheme base)` and baked,
because the compiler's own build reaches these names through the implicit view.

- **Where each extension is defined.** Each of the 28 base extensions is homed by one rule.
  If a `(scheme base)` export or derived-macro template references it (`with-parameters` from
  `parameterize`, and whichever of `unwind-all!` and others the templates reach, enumerated in
  task 6.1), it is homed in the `(emit internal)` substrate and `(emit base)` re-exports it.
  Otherwise it is homed in `(emit base)` directly.
- **Why not dual assignment.** The partition can emit a definition into two libraries, but
  that would duplicate the hash-table record type: a table made through one copy would fail
  `hash-table?` from the other. A single definition plus re-export keeps one binding.
- **`display` and `write` stay in `(scheme base)`.** R7RS places them only in
  `(scheme write)`, but `(scheme base)` keeps exporting them as a ledgered deviation (decided
  with the user during phase 6), so a program that imports only `(scheme base)` can still print.
  `(scheme write)` re-exports the same bindings. The surface check allow-lists exactly these two.
- **`(emit char)`** is a hand-written library over the same character-data tables
  `(scheme char)` uses. It exports `char-general-category`.
- **The implicit view.** It becomes `(scheme base)` + `(emit base)`. Any explicit
  `(scheme base)` import set replaces both. `--no-prelude` omits both. Library bodies get
  neither.
- **Migration.** Shipped libraries (`lib/emit/*.sld`, `lib/srfi/*.sld`) and pinned package
  suites that use an extension under an explicit `(scheme base)` import gain
  `(import (emit base))`. The surface check from `r7rs-conformance` rejects any non-R7RS
  export from a `(scheme ...)` library.

*Alternatives considered:* a deprecation window that keeps re-exports from `(scheme base)` for
one release (rejected by the user), and spreading the extensions across topical libraries
(`(emit hash-table)`, `(emit list)`). That remains possible later, as additions to
`(emit base)`, but it is out of scope.

### D12. `features` gains platform identifiers from the runtime

`features` already derives from one declaration. The platform part (`posix`, `darwin` or
`linux`, `x86-64` or `aarch64`) comes from a runtime primitive answered by preprocessor
conditionals in `runtime.c`, so a standalone executable reports its own target.
`full-unicode` is added to the static part. `cond-expand` is evaluated at compile time and
uses the compiling host's identifiers. Emit has no cross-compilation, so the two agree. The
open question below covers a future cross-target.

## Risks / Trade-offs

- **Phase 6 breaks explicit-import code that silently relied on extensions.**
  - Mitigation: the surface check, a full run of the package suites (`tools/test.sh full`
    includes the pinned suites), and a `CHANGELOG.md` migration note with the one-line fix,
    `(import (emit base))`.
- **Base growth costs executable size.** Phase 4 adds about 15 procedures to `(scheme base)`,
  and phase 6 adds a second baked library.
  - Mitigation: tree-shaking already prunes unreferenced library procedures. Each phase
    records hello-world executable size before and after, and the pull request description lists
    each phase's figures. Growth over 2%
    gets an entry in `docs/PERFORMANCE.md` rather than being accepted silently.
- **Printed-flonum churn.** Golden outputs and tests that contain exponent-form text change.
  Known cases: `test/numeric-conformance-tests.sh` expects `1e+10`, `1e+16`, `1e+30`, and `1e+300`.
  `test/dump-parity-tests.sh` compares Chez-hosted and Emit dumps, and Chez prints `1e18`, so
  framing already differed there.
  - Mitigation: grep `test/`, `demos/`, and docs for `[0-9]e[+-]` before the edit, update each
    expectation in the same commit, and confirm dump parity still compares like with like.
- **`apply` resolution regressions.** Making `apply` a binding could cost call-site
  performance if specialization stops firing.
  - Mitigation: an IR-level test that a direct `(apply f lst)` still lowers to the
    specialized form, and the regen fixed point compares compiler IR.
- **Running `eval` on the REPL machinery couples it to REPL internals.**
  - Mitigation: route both through one compile-and-load entry in the shared core, so dev→ship
    fidelity is preserved and there is no second evaluator.
- **Exclusion churn.** Un-excluding about 80 rows may expose new wrong answers.
  - Mitigation: each one gets an issue (`issue-NN`) instead of `unimplemented`, as the
    `r7rs-conformance` delta requires. The phase is not complete until the suite is green.
- **The regen barrier spans multiple compiler-input files per phase.**
  - Mitigation: finish all of a phase's compiler-source edits before running `make regen`,
    and never interleave with a `make format` reformat (`CLAUDE.md`).

## Migration Plan

- The whole change releases as 0.18.0 when its single pull request merges. Phases 1 to 5 are
  additive; phase 6 is the breaking part of the same release:
  - `CHANGELOG.md` gets a **BREAKING** section listing the 29 moved names and the import that
    restores them.
  - `docs/MODULES.md` replaces its "extension tier" text with the `(emit base)` library.
  - Rollback is reverting the pull request, since no on-disk format changes. Library cache
    artifacts are invalidated by the existing staleness rules when `(scheme base)`'s export
    table changes.

## Open Questions

- **Cross-target `features`.** If Emit gains cross-compilation, should `cond-expand` use the
  target's platform identifiers rather than the host's? This does not affect this change
  (there is no cross-target), and D12 isolates the answer to one function.
- **Topical extension libraries.** Whether some extensions should later get topical homes such
  as `(emit hash-table)`. That would be additive on top of `(emit base)` and does not change
  this change's tasks.
