# Tasks

## 1. Exact `expt` without false overflow (#222)

- [x] 1.1 Rewrite `%expt-exact` in `src/prelude.scm` per design D1 so the base is squared only when
      the halved exponent is nonzero, and correct the comment above it to name `(expt 2 59)` as
      exact and `(expt 2 60)` as the first trap. Verify with `bash tools/test.sh units`.
- [x] 1.2 Add the `core-language` delta's new cases to `test/numeric-conformance-tests.sh`:
      `check` cases for `(expt 2 32)`, `(expt 2 59)`, `(expt -2 59)`, `(expt 10 18)`,
      `(expt 3 37)`, and `(expt 2.0 10)` to confirm the inexact path is unchanged, plus `trap_msg`
      cases for `(expt 2 60)` and `(expt 10 19)` next to the existing `(expt 2 61)` case. Verify the
      new cases fail against the installed 0.15.0 `emit` before regen.
- [x] 1.3 Commit the prelude edit and its tests on their own, then run `make regen` (it should
      converge at fixed-point iteration 2) and verify that the generated `lib/scheme/base.sld`
      diff is limited to `%expt-exact`.
- [ ] 1.4 Run `bash tools/test.sh full`, `bash tools/test.sh units`, the classified reference suites,
      and `bash tools/test.sh source`. Verify they all pass and that
      `test/numeric-conformance-tests.sh` passes natively. Record any known #117 lli failures as
      such, not as regressions.

## 2. SRFI 28 `format` (#223)

- [x] 2.1 Copy `srfi/28.sld` from snow-fort `lassi.io/lassi/srfi/28` 0.9 (archive SHA-256
      `9452791e67a806afb10efa202d458a6b2919613008e6b293e97ff8fa412900b0`) to `lib/srfi/28.sld`,
      unmodified. Run a scratch program that imports `(srfi 28)` under `emit run` from the
      checkout to verify it compiles and `(format "~a scored ~s~%" "alice" "17")` returns the
      expected string. If it needs edits, stop and revise design D5 to a documented port before
      continuing.
- [x] 2.2 Pin the source by adding `lib/srfi/28.sld` to `lib/srfi/upstream.sha256`, and add the
      pristine package (`package.scm`, `srfi/28.sld`) under `test/snow/packages/srfi-28-0.9/`
      with entries in `test/snow/sources.sha256`. Verify that `test/srfi-upstream-tests.sh` and
      `test/snow-provenance-tests.sh` pass and that a one-byte edit to `lib/srfi/28.sld` makes the
      upstream check fail.
- [x] 2.3 Add `lib/srfi/28.sld` to the install inventory: `LIBDATA`/`LIBDIRS` handling in the
      `Makefile` if needed, and the file list in `test/srfi-install-tests.sh`. Add a scenario that
      runs an installed `(srfi 28)` program from an unrelated directory. Verify that
      `test/srfi-install-tests.sh` passes.
- [x] 2.4 Add `test/srfi-28-tests.sh` and register it in `tools/test-registry.json` next to
      `srfi-132-tests.sh`. It should cover each directive, a template with no directives, extra
      arguments, the three guarded error cases, and `format` being unbound without the import,
      each under `emit run`, an `emit build` executable, and `emit repl`. Verify it passes with
      `bash tools/test.sh --suite` using its ID.
- [x] 2.5 Document SRFI 28: a `lib/srfi/README.md` paragraph giving the package, version,
      unmodified status, and MIT notice location, and a `docs/MODULES.md` and `docs/PROJECTS.md`
      mention next to the other shipped SRFIs. Verify that the documented example runs as written.

## 3. A REPL-only set of interactive procedures, starting with `load` (#181)

- [ ] 3.1 In `src/emit.cpp`, declare the REPL-only interactive set as one list of import
      declarations, currently `(import (only (scheme load) load))`, with a comment naming it
      REPL-only and pointing at its `docs/PROJECTS.md` entry. In `run_repl`, inside the existing
      `if (prelude)` branch after the `(scheme base)` auto-import, run each declaration through
      the prompt-import path (resolve → `register_repl_closure` → `run_init_list` → mode-6 commit)
      with no result echo. On failure, warn `warning: auto-import (scheme load): ...` and continue.
      Narrate each import with `vsay`. Rebuild with `make`, then verify that `(load "f.scm")` works
      as the first prompt form and that `emit repl --no-prelude` still reports `load` unbound.
- [ ] 3.2 Extend `test/source-load-tests.sh` with the `interactive-repl` delta scenarios:
      first-prompt `load` without import, `read` still unbound, a harmless explicit re-import, a
      session `(define (load f) ...)` taking precedence, `--no-prelude` unbound, a batch program
      without the import failing as unbound, a file loaded by `emit run` that calls `load`
      without importing it failing catchably, an unresolvable `(scheme load)` warning while the
      session still evaluates `(+ 1 2)`, and the implicit import narrated only at
      `EMIT_VERBOSITY=verbose` and never on stdout. Verify the suite passes.
- [ ] 3.3 Measure REPL startup to the first prompt per design D4: cold and warm `EMIT_CACHE`, before
      and after, median of 5. Record the numbers in the pull request description. Verify the
      warm-cache regression is within the D4 threshold, or switch to the lazy alternative and
      revise the design before continuing.
- [ ] 3.4 Update the docs. In `docs/PROJECTS.md` *What is in scope without an import*, add a
      *REPL-only interactive procedures* subsection listing `load` as the set's only member. Say
      that the set applies only to an `emit repl` session, including files loaded from it, and that
      programs, libraries, and files loaded by `emit run` must import `(scheme load)`. Update the
      `docs/MODULES.md` load section to match. Verify the documented REPL transcript reproduces.
- [ ] 3.5 Run the native checks for the host change (`bash tools/test.sh dev --changed main`, the
      REPL suites `test/repl-interactive-tests.sh`, `test/modules-repl-tests.sh`, and
      `test/prelude-base-repl-tests.sh`) and verify they pass, with no regenerated compiler input
      in the diff from this group.

## 4. Release and integration

- [ ] 4.1 Bump `VERSION` to `0.16.0` and add a `CHANGELOG.md` section naming #223 (new
      `(srfi 28)`), #222 (the `expt` fix and corrected boundary), and #181 (`load` in a REPL-only
      set of interactive procedures). Verify `tools/release-handoff.sh preflight` accepts it.
- [ ] 4.2 Run `openspec validate srfi-28-expt-and-repl-load --strict` and fix anything it reports,
      then confirm every delta scenario maps to a test added in groups 1 to 3.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync specs, archive, and open one pull request that
  includes `Fixes #222`, `Fixes #223`, and `Fixes #181`.
- Merging the reviewed pull request releases 0.16.0.
