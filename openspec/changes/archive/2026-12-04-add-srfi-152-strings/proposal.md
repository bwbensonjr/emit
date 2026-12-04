# Proposal

## Why

R7RS-small gives strings little beyond construction, indexing, copying, and comparison. Ordinary
programs that search, split, join, trim, or pad text either write those helpers by hand or reach
for a library Emit doesn't ship. SRFI 152 (String Library, reduced) is the portable answer: a
final SRFI, aligned with the R7RS string procedures, using plain indices rather than cursors.
Shipping it as an optional library, as `(srfi 132)` and `(srfi 28)` were, closes that gap without
growing the baked prelude.

## What Changes

- Ship SRFI 152 as an optional `(srfi 152)` library under `lib/srfi/`, imported explicitly like
  the other bundled SRFIs. It exports all 73 names in the SRFI 152 procedure index. 44 of them
  are new string procedures, among them `string-index`, `string-contains`, `string-split`,
  `string-join`, `string-pad`, `string-trim-both`, `string-fold`, and `string-segment`. The
  other 29 are R7RS procedures the SRFI also lists. For those, `(srfi 152)` re-exports Emit's own
  `(scheme base)` and `(scheme char)` bindings, so `(srfi 152)` on its own provides the whole
  documented surface.
- Build it from the SRFI 152 reference implementation (John Cowan, after Olin Shivers' SRFI 13
  and SRFI 130 code) at repository commit `3462b35` (2026-11-13). No snow-fort package exists.
  The reference's `portable.scm` and `macros.scm` ship **byte for byte**. Only the library
  declaration is Emit's own, because the reference names its library `(srfi-152)` and redefines
  eleven R7RS names.
- **Importing `(scheme base)` and `(srfi 152)` together is conflict-free.** The reference
  redefines the ten string comparisons, so that they accept zero or one argument, and also
  redefines `string-map`. Under Emit's strict import-conflict rule, those redefinitions would make
  `(import (scheme base) (srfi 152))` fail to compile unless the program excluded all eleven
  names. Instead:
  - `(srfi 152)` re-exports Emit's comparisons, and those accept zero or one argument and
    return `#t`, as the reference's do. The reference's own test program requires that. R7RS
    specifies two or more arguments, so the change is a compatible extension.
  - The prelude's `string-map` is extended in the way SRFI 152 requires: the mapped procedure
    may return a string as well as a character, and the results are concatenated. R7RS leaves
    a non-character result unspecified, so every R7RS program keeps its meaning, and one binding
    serves both libraries.
- **The reader skips form feed and vertical tab as whitespace** (#226). The reference's
  `portable.scm` uses form-feed page breaks, as much MIT Scheme and scsh-derived code does.
  Emit's reader read each form feed as a one-character symbol, so the native compiler rejected
  the file while the Chez-hosted compiler, which reads source with Chez's `read`, accepted it.
  The fix applies to source, `read`, and the REPL alike, so every compilation path agrees.
- **Sibling macro uses no longer add up to the expansion depth limit** (#227). The expander
  counted every macro use in a body, or at a program's top level, against one shared depth, so
  about 1,000 sibling uses failed as "macro expansion did not terminate". The upstream SRFI 152
  test program has about 750 tests in one SRFI 64 `test-group` and hit it. Depth is now counted
  along each chain of expansions, so a runaway macro is still caught.
- **`string-append` always returns a newly allocated string.** With one argument it returned
  that argument, which R7RS forbids and the upstream SRFI 152 test checks.
- Record the pristine reference, its digests, and the shipped library declaration's derivation,
  the same way the SRFI 132 port is recorded. Run the upstream test program, about 750
  assertions, on every execution path as acceptance.
- Bump `VERSION` from 0.16.0 to 0.17.0 (a new optional library is a minor bump) and add a
  `CHANGELOG.md` section.

## Capabilities

### New Capabilities

- `string-library`: the `(srfi 152)` surface. This covers its 44 string procedures and their
  results, the re-exported R7RS names and the conflict-free import guarantee, and the documented
  matching behavior of the shared comparisons.

### Modified Capabilities

- `core-language`: "String and vector interconversion and bulk string operations" widens
  `string-map` so the mapped procedure may return a string. Each result is converted to a string,
  the results are concatenated, and any other result is reported as an error. New requirements make
  the ten string comparisons accept zero or one argument, make `string-append` always
  allocate, make the reader treat form feed and vertical tab as whitespace, and another bounds expansion
  depth per chain of expansions rather than per body.
- `distribution`: "Selected SRFIs ship as optional ordinary libraries" adds `(srfi 152)`.
  "Installed SRFI sources preserve their complete source closure" adds SRFI 152's pinned
  include files and pristine reference record.

## Impact

- **Compiler input:** `src/prelude.scm` (`string-map` and its private helpers, and the
  reader's `rd-ws?`) and `src/passes/expand.ss` (body expansion depth) change, which
  crosses the `make regen` barrier. The generated `lib/scheme/base.sld` and `lib/emit/internal.sld` change with it, and
  `src/prelude-surface.scm` changes if helper names do.
- **New sources:** `lib/srfi/152.sld`, `lib/srfi/152/portable.scm` and `lib/srfi/152/macros.scm`
  (verbatim), and `lib/srfi/152-LICENSE.txt`. `lib/srfi/README.md` and `lib/srfi/upstream.sha256`
  gain entries.
- **Test tree:** a pristine reference under `test/snow/packages/srfi-152-3462b35/`, a split
  script that derives the upstream test program's runnable body, an Emit-authored known-answer
  suite, and a new `string-map` core-language case.
- **Install payload:** gains the `(srfi 152)` sources (about 60 KB). Programs that don't import
  it are unaffected.
- **Not in scope:** SRFI 13, SRFI 130 cursors, SRFI 135 texts, and SRFI 14 character sets. Also
  out of scope are the reference's unexported internals (`string-reverse`, the KMP partial-search
  helpers).
