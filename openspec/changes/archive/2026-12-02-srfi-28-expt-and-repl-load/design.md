# Design

## Context

See proposal.md for the motivation and the three issues. The relevant current state:

- **`expt`.** `%expt-exact` (`src/prelude.scm:362`) squares the base on every step, including the
  step whose halved exponent is 0. The fixnum range is [−2^60, 2^60−1]: `emit run` 0.15.0 accepts
  `(+ 1152921504606846975 0)` and traps on `(+ 1152921504606846975 1)`. So the existing prelude
  comment ("`(expt 2 60)` is exact") and #222's suggested regression case `(expt 2 60)` are both off
  by one. `(expt 2 59)` is the largest exact power of two, and `(expt 2 60)` should trap.
- **REPL startup.** After registering the baked set, `run_repl` in `src/emit.cpp` (near line 3813)
  auto-imports `(scheme base)` with mode 6 and an empty string. A prompt `(import (L))` goes through
  `process_form` and `handle_form_result`: compile (status `resolve`) → `register_repl_closure` →
  status `import` → `run_init_list` → mode 6 with the form text. That commit adds the declaration
  to `*repl-import-specs*`, where later declarations overlay earlier ones
  (`repl-candidate-import-views`).
- **`emit run` load scope.** `source_load_request` opens the interaction scope lazily on the first
  `load` (op 0) with mode 6 and `""`, which seeds it with `(scheme base)` alone. To reach that code,
  the batch program must have imported `(scheme load)`, so the library is already registered and
  initialized at that point.
- **SRFI 28 source.** The snow-fort package `lassi.io/lassi/srfi/28` 0.9 (archive SHA-256
  `9452791e67a806afb10efa202d458a6b2919613008e6b293e97ff8fa412900b0`) contains a single
  `srfi/28.sld` that imports only `(scheme base)` and `(scheme write)`. It carries Scott G. Miller's
  2002 copyright and an MIT SPDX line. Its errors are `(error 'format "...")` calls, which give the
  catchable, `format`-naming behavior #223 asked for.

## Goals / Non-Goals

**Goals:**

- Each fix stays inside the component it fixes: a prelude helper, the host's REPL startup, and one
  new library file.
- Reuse existing paths: the prompt-import path for the REPL-only set, and the unmodified-SRFI
  provenance and installation machinery for SRFI 28.

**Non-Goals:**

- SRFI 48 (intermediate format strings, port or `#t` destinations, `~d`/`~x`/`~b`/`~o`, widths).
  That belongs in a separate issue if it is wanted.
- A new binding class for REPL-only names, or adding `load` to `(scheme base)`. The REPL-only set
  is a list of ordinary imports, and `load` is its only member.
- Changing `expt`'s inexact path. Squaring a flonum past its last use can produce an unused
  infinity but never a wrong result. The new code shares that path and drops the extra square
  there too, with identical results.

## Decisions

### D1. `expt`: test the halved exponent before squaring

Compute the accumulator first, halve the exponent, and recur with the squared base only when the
halved exponent is nonzero, as #222 proposes. This is enough to avoid false traps: a base square is
computed only when it will be multiplied into the result at least once, so its magnitude is at most
the result's. The accumulator's partial products are also bounded by the result, because every
factor has magnitude at least 1 (bases 0 and ±1 are trivial). So no intermediate value can
overflow when the result fits. The comment is corrected to name `(expt 2 59)` and `(expt 2 60)`.

*Alternative considered:* checking magnitudes before squaring. That is more code and gives no
better result, since the bound above already makes overflow happen only when the result overflows.

### D2. The REPL-only set is a declared list of ordinary startup imports

The host declares the set in one place: a list of import declarations, currently just
`(import (only (scheme load) load))`, with a comment saying the set is REPL-only and must be kept
in step with `docs/PROJECTS.md`. The `only` makes the members explicit procedure names rather than
"whatever the library exports". At REPL startup, after the `(scheme base)` auto-import, the host
runs each declaration through the same resolve → register → initialize → commit path a typed
import uses. The only difference is failure reporting: a failure produces a warning naming the
library instead of a form error. Because each commit records an ordinary declaration, the spec's
rules hold without new code: a later import exposing another `load` overlays it, a session
definition takes precedence, a typed `(import (scheme load))` re-imports the same binding, and an
explicit `(scheme base)` set does not affect it. `--no-prelude` skips it in the same
`if (prelude)` branch. Adding a member later means adding one declaration and its documentation.

*Alternatives considered:*

- **Lazy import on the first unbound reference.** This would cost nothing at startup and could not
  fail there. But it needs a retry hook in the core's unbound-variable path, and that path is
  shared with every other diagnostic. It is the fallback if D4's measurement shows the eager import
  is too expensive.
- **Moving `load` into `(scheme base)`.** That changes R7RS's library boundary for every program
  and makes batch programs accept code that R7RS rejects, which is the opposite of REPL-only.
- **A REPL-only builtin binding class in the core.** That needs its own shadowing rules, where D2
  inherits all of them from imports.

### D3. The set does not extend to other interaction scopes

The interaction scope `emit run` opens for loaded files stays seeded with `(scheme base)` alone, so
a loaded file must import `(scheme load)` to call `load`, as programs and libraries must. The
REPL-only set exists for typing at the prompt. A file is source that may also be built or loaded
elsewhere, so it states its imports. A file loaded *from the REPL* shares the session scope and so
sees the set, as it already sees every earlier prompt definition. That is a property of the
session, not of the file, and the docs say so.

### D4. Measure the REPL startup cost before accepting D2

Eager startup now registers and initializes `(scheme load)`, `(scheme read)` and `(scheme file)`
from the conventional root. Measure REPL startup to the first prompt, cold and warm cache, at
`-O0`, before and after the change, and record the numbers in the change's validation notes. If
the warm-cache regression is more than about 10% of startup, switch to the lazy alternative in D2
before finishing, and revise the design.

### D5. SRFI 28 ships unmodified and pinned

`lib/srfi/28.sld` is the package's `srfi/28.sld`, byte for byte, with its digest added to
`lib/srfi/upstream.sha256` and a README paragraph like the one for SRFI 1/2/8/227. The pristine
archive and its digest go under `test/snow/`, following the existing provenance tests. The
library's single file needs no include and no license sidecar, since the notice is in the source.

## Risks / Trade-offs

- [The unmodified source might not compile under Emit, which was not checked during planning] →
  The first SRFI 28 task compiles it under `emit run` before anything else is wired in. If it needs
  a change, it becomes a documented port, as SRFI 64 and 132 are, and D5 is revised.
- [REPL startup gets slower] → D4 measures it, with a defined fallback.
- [A file that calls `load` without importing it works when loaded from the REPL and fails under
  `emit run`] → This is inherent in sharing the session scope (D3). The `emit run` failure is a
  catchable unbound-variable error naming `load`, and the docs tell file authors to import it.
- [The startup import fails where the standard library cannot be resolved, such as a checkout
  `emit` run outside the tree] → The session warns and continues, as the spec requires. A test
  covers the case.
- [The `expt` change is a compiler-source edit] → It lands as its own commit, then `make regen`
  (expected to converge at iteration 2), full native regression, source units, and
  `bash tools/test.sh source`.
- [`load` without an import works at the REPL and fails in a batch program] → This is intended and
  stated in the spec. The batch failure is an unbound-variable diagnostic at compile time, not a
  difference in behavior, and the docs say to add the import in program files.

## Migration Plan

No migration is needed. Existing sessions that import `(scheme load)` keep working, and existing
programs are unaffected. The release is 0.16.0, with a `CHANGELOG.md` section listing all three
issues. Rollback is a revert of the change's commits followed by `make regen`.
