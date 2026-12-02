# Proposal

## Why

Three small gaps hold back the most common things Emit users do. Emit has no way to format a string
with values (#223). Exact `expt` traps on results that fit easily in a fixnum, such as
`(expt 2 32)` (#222). And `load`, the main tool for interactive development, cannot be used at the
REPL until you type `(import (scheme load))` (#181). Each is small, and one release can fix all three.

## What Changes

- **SRFI 28 ships as an optional library (#223).** `(import (srfi 28))` provides
  `(format format-string obj ...)`, which returns a string and supports the `~a`, `~s`, `~%` and `~~`
  directives. The source is the unmodified snow-fort package `lassi.io/lassi/srfi/28` 0.9 (Scott G.
  Miller's reference implementation, MIT), with its digest pinned in `lib/srfi/upstream.sha256` like
  SRFI 1, 2, 8 and 227. It is imported explicitly, is not part of the prelude, and adds no global
  feature identifier. An incomplete or unknown directive, or a missing argument, raises a catchable
  error that names `format`. Extra arguments are ignored, as in the reference implementation.
- **Exact `expt` stops squaring the base after its last use (#222).** `%expt-exact` in
  `src/prelude.scm` squares the base on its final step even though the result is never used, so
  any result that needs a base above about 2^30 traps. After the fix, every exact power whose
  result fits in the fixnum range returns that result, and a result outside the range still raises
  the overflow diagnostic. The prelude comment is also corrected. It claims `(expt 2 60)` is exact,
  but the fixnum range is −2^60 to 2^60−1, so `(expt 2 60)` is correctly an overflow. The largest
  exact power of two is `(expt 2 59)`.
- **`load` joins a small set of REPL-only interactive procedures (#181).** At startup, an
  `emit repl` session imports a declared set of interactive procedures, as if the user had typed
  those imports, so `load` works at the first prompt. The set is defined in one place and
  documented, and for now `load` is its only member. Only the REPL session gets it. Batch
  programs, libraries, and files loaded by `emit run` keep requiring `(import (scheme load))`.
  `--no-prelude` skips the set, a session definition of `load` or a later import of another
  `load` replaces it, and if `(scheme load)` cannot be resolved the session warns and starts
  without it.

No change is **BREAKING**. A REPL session that already imports `(scheme load)` re-imports the
same binding, which is legal.

## Capabilities

### New Capabilities

- `format-strings`: The optional `(srfi 28)` library: the `format` procedure, its four directives,
  its error behavior, and its source and licensing.

### Modified Capabilities

- `core-language`: A new requirement says that an exact `expt`
  whose result fits in the fixnum range returns it, with scenarios for the boundary just inside and
  just outside the range.
- `interactive-repl`: New requirements define the REPL-only set of interactive procedures
  available without an import (currently `load`), limit it to the REPL session, and specify how it
  interacts with `--no-prelude`, redefinition, later imports and resolution failure.
- `distribution`: The *Selected SRFIs ship as optional ordinary libraries* requirement adds
  `(srfi 28)` to the shipped set.

## Impact

- **Compiler source:** `src/prelude.scm` (`%expt-exact` and its comment). This is a compiler-source
  edit, so `make regen` is required and the generated `lib/scheme/base.sld` changes.
- **Host:** `src/emit.cpp` declares the REPL-only interactive set and imports it after the
  `(scheme base)` auto-import at REPL startup. This file is rebuilt by plain `make`, not regen.
- **Libraries and install:** a new `lib/srfi/28.sld`, an `upstream.sha256` entry,
  `lib/srfi/README.md`, the install inventory in the `Makefile` and `test/srfi-install-tests.sh`,
  and the snow provenance checks.
- **Tests:** `test/numeric-conformance-tests.sh` (expt boundaries), `test/source-load-tests.sh`
  (the REPL-only set, and that `emit run` loads still need the import), and a new SRFI 28 test script that runs across
  `emit run`, `emit build` and `emit repl`.
- **Docs:** `docs/PROJECTS.md` (*What is in scope without an import*), `docs/MODULES.md` (the load
  section and the shipped SRFIs), `CHANGELOG.md`.
- **Release:** a minor `VERSION` bump to 0.16.0, since a new library is added.
- **REPL startup:** registering and initializing `(scheme load)` and the `(scheme read)` and
  `(scheme file)` it imports. The cost is measured and recorded, and a large regression would mean
  reconsidering the lazy alternative described in the design.
