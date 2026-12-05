# Proposal

## Why

Emit's R7RS-small conformance work has happened in many slices: issue #33's relocation and
cheap-tier work, #27's numerics, #25's reader prefixes, and the vendored suite in
`test/r7rs/`. What remains is spread across two open issues (#33, #27), one stale-manifest
defect (#228), and 90 `unimplemented` rows in `test/r7rs/exclusions.tsv`, several of whose
reasons are now out of date. For example, `(scheme lazy)` is still recorded as blocked on
#79, which has been closed since 2026-08-14.

A fresh audit, run on 2026-12-05 against `build/emit` 0.17.0 by probing every name in
R7RS §7.3 through `emit run` (ledger in `audit.md`), found that:

- 17 `(scheme base)` names, 2 `(scheme file)` names, and 4 standard libraries are still
  missing.
- Some behavior contradicts the standard. A program cannot end in a definition. `apply` is
  syntax rather than a procedure. `define-values` rejects every binding shape.
  `define-record-type` is refused in a body. Vector quasiquote does not unquote. A custom
  `syntax-rules` ellipsis is rejected. Returning from a handler for `raise` traps instead of
  raising a secondary exception.
- `(scheme base)` exports 28 names R7RS does not define, and `(scheme char)` exports one.
  Because of that, a program written to the standard library surface sees a namespace the
  standard does not define.

The project is pre-1.0, so a surface correction is a minor bump rather than a major one.
Doing it now costs less than doing it after more packages depend on the current surface.

## What Changes

- **Record the audit.** Commit `audit.md` as the authoritative ledger. It classifies every
  R7RS-small name and every remaining suite exclusion as *implemented*, *scheduled here*, or
  *deliberate deviation* (with a cited rationale). Then fold it into `docs/MODULES.md` and
  refresh the reasons in `test/r7rs/exclusions.tsv`.
- **Fix the stale exclusions** reported in #228: remove the three rows the suite now passes.
- **Program structure (§5.1).** A program may end in a definition. Printing the value of a
  final expression stays, as a documented Emit deviation.
- **`apply` becomes a first-class procedure.** Direct calls keep their current
  specialization.
- **Derived syntax.** Add `let-values`, `let*-values`, `define-values` in every R7RS binding
  shape at top level and in bodies, and `syntax-error`. Allow `define-record-type` in bodies.
  Make vector quasiquote unquote, and support a custom ellipsis identifier in `syntax-rules`.
- **Optional arities.** `make-list` and `make-bytevector` take an optional fill.
  `write-string` takes an optional port, start, and end.
- **Exceptions (§6.11).** When a handler returns from a non-continuable `raise`, a secondary
  exception is raised in the handler's dynamic environment, where an outer `guard` can catch
  it.
- **Reader and writer.** The datum-comment forms the suite requires are read errors. `write`
  wraps symbols that would read back as numbers (`|+i|`, `|-i|`) in vertical bars. Exponent-form flonums
  always carry a fraction digit and drop the `printf` leftovers, so they print as `1.0e-323`,
  `1.5e-7`, and `1.0e300` rather than `1e-323`, `1.5e-07`, and `1e+300`. That matches the
  emitter's canonical IR spelling and the suite's subnormal rows. The values themselves already
  round-tripped, so this is a visible output change rather than a correctness fix.
- **Binary I/O.** Add binary ports and every bytevector I/O name in `(scheme base)`:
  `binary-port?`, `read-u8`, `peek-u8`, `u8-ready?`, `write-u8`, `read-bytevector`,
  `read-bytevector!`, `write-bytevector`, `open-input-bytevector`, `open-output-bytevector`,
  and `get-output-bytevector`. Also add `char-ready?`, `utf8->string`, `string->utf8`, and the
  `(scheme file)` openers `open-binary-input-file` and `open-binary-output-file`.
- **New standard libraries.** Add `(scheme lazy)`, `(scheme eval)`, `(scheme repl)`, and
  `(scheme r5rs)`. `eval`, `environment`, and `interaction-environment` work in the REPL and
  under `emit run`, where the compiler is already in-process. `emit build` reports that they
  are not available in a standalone executable, so it never silently links the compiler.
- **Features.** `features` also reports `full-unicode` and the platform identifiers (`posix`,
  the OS, and the architecture) from R7RS Appendix B.
- **BREAKING: `(scheme base)` and `(scheme char)` export exactly their R7RS-small names.** The
  28 base extensions (`fold-left`, `andmap`, `memp`, `list-head`, `void`, `unwind-all!`,
  `with-parameters`, `list->bytevector`, the hash-table family, `read-from-string` and its two
  variants, `port-closed?`, `flonum?`, and `read-all-stdin`) move to a new `(emit base)`
  library. `char-general-category` moves to `(emit char)`. A program with no import
  declaration keeps seeing `(emit base)` through the implicit default view. A program or
  library that imports `(scheme base)` explicitly sees only R7RS names unless it also imports
  `(emit base)`.

Out of scope and recorded as deliberate deviations in the ledger:

- Exact rationals and bignums (#27, unchanged).
- `(scheme complex)`.
- Re-entrant (non-escape) continuations, per `openspec/explorations/continuations-and-control.md`.
- `s`/`f`/`d`/`l` exponent markers, which are not in R7RS-small.
- REPL `define-library` (#49), a product question rather than a conformance one.
- Export-time template diagnostics (#56), which need marks-based hygiene.

## Capabilities

### New Capabilities

- `binary-io`: binary ports, bytevector input and output, bytevector string ports, binary
  file ports, and UTF-8 conversion.
- `lazy-evaluation`: the `(scheme lazy)` promise library (`delay`, `delay-force`, `force`,
  `make-promise`, `promise?`).
- `runtime-evaluation`: `(scheme eval)` and `(scheme repl)`. This covers environments,
  `eval`, `interaction-environment`, which execution paths provide them, and the
  standalone-executable diagnostic.

### Modified Capabilities

- `r7rs-conformance`: an audit ledger classifies every R7RS-small name and suite exclusion,
  and exclusion reasons may not name a closed issue as a blocker.
- `module-system`: standard libraries export exactly their R7RS names. Adds `(emit base)` and
  its place in the implicit default view, adds the `(scheme r5rs)` aggregate, and extends
  `features`.
- `core-language`: a program may end in a definition, `apply` is a procedure, the optional
  arities of `make-list` and `make-bytevector`, and the fixed exponent spelling of printed
  flonums.
- `macro-system`: `let-values`, `let*-values`, `define-values`, `syntax-error`,
  `define-record-type` in bodies, a custom ellipsis, and vector quasiquote.
- `dynamic-extent`: a secondary exception when a handler returns from `raise`.
  `with-parameters` becomes an `(emit base)` extension, and `parameterize` keeps working under
  a standard-only import.
- `frontend-diagnostics`: dotted `define-values` is no longer an unsupported shape.
  Malformed formals are still reported.
- `io-ports`: `write-string` optional arguments and the datum-comment read errors.
- `write-library`: number-like symbols are written with vertical bars.
- `character-library`: `char-general-category` leaves `(scheme char)` for `(emit char)`.

## Impact

- **Compiler inputs** (each phase that touches them is a `make regen` barrier):
  - `src/prelude.scm` and `src/prelude-surface.scm`: the new `(emit base)` partition member,
    derived macros, and arities.
  - `src/passes/expand.ss`: `define-values`, body records, ellipsis, quasiquote, and `apply`.
  - `src/parse.ss`: `collect-toplevel`, `define-values`, and `*integrable*` arities.
  - `src/core.ss`: the implicit import set.
  - The generated `lib/scheme/base.sld` and new generated `lib/emit/base.sld`.
- **Runtime:** the flonum printer's exponent spelling (`flonum_format` in `src/runtime/runtime.c`),
  binary port representation, byte file I/O primitives, and port readiness for
  `char-ready?` and `u8-ready?`.
- **Libraries:** new `lib/scheme/{lazy,eval,repl,r5rs}.sld` and `lib/emit/char.sld`. Edits to
  `lib/scheme/{char,file}.sld`. `emit-libs.scm` and installed-payload lists.
- **Hosts:** `eval` on the REPL and `emit run` paths reuses the in-process compiler. The AOT
  path gains one diagnostic.
- **Tests and docs:** `test/r7rs/exclusions.tsv` and the conformance suite, focused unit
  tests per phase, `docs/MODULES.md`, and `CHANGELOG.md`.
- **Compatibility:** printed exponent-form flonums change spelling (for example `1e+300`
  becomes `1.0e300`). Programs that compare printed numbers as text will see the difference;
  the values read back identically. A library or program that imports `(scheme base)` explicitly and uses an
  Emit extension must add `(import (emit base))`. Every shipped library and pinned package
  suite is checked and migrated in this change.
- **Release:** one pull request and one minor `VERSION` bump (0.18.0) for the whole change. Issues #33 and #228 close, and #27 is updated to show
  `rationalize` has landed.
