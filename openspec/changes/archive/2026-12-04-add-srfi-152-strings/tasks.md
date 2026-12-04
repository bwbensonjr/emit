# Tasks

## 1. Pristine reference and probe

- [x] 1.1 Copy the R7RS files of srfi-152 commit `3462b35` (`srfi-152.sld`, `macros.scm`,
  `portable.scm`, `extend-comparisons.scm`, `chibi-test.scm`) into a scratch library root,
  changing only the library name to `(srfi 152)` and the include paths. Then run a small
  program on `emit run` and an `emit build` executable that imports
  `(except (scheme base) string=? string<? string>? string<=? string>=? string-map)`, the
  matching `except` of `(scheme char)`, and `(srfi 152)`, and calls `string-index`,
  `string-take`, `string-split`, and `string-join`. Record, in the pull request notes, what
  happens with the reserved `%substring` definition (design D2, finding 2) and every other
  obstacle. File an issue for any obstacle that is an Emit defect, and add any non-defect edit
  to the D2 patch scope before continuing.
- [x] 1.2 Vendor the complete pristine repository tree at `3462b35` (excluding `.git`) into
  `test/snow/packages/srfi-152-3462b35/`, add SHA-256 digests to `test/snow/sources.sha256`, and
  record the URL, commit, and download date in `test/snow/README.md`. Verify with
  `bash test/snow-provenance-tests.sh`.

## 2. The `(srfi 152)` library

- [x] 2.1 Create `lib/srfi/152/macros.scm` as a byte-identical copy and `lib/srfi/152/portable.scm`
  with `%substring` renamed to `substring/shared` at all 17 occurrences, plus one comment at the
  definition citing the reserved-name rule (design D2). Make no other edit. Verify with
  `diff` against the pinned copies: the only differences are the rename lines and the
  comment.
- [x] 2.2 Write `lib/srfi/152.sld` as one `define-library` per designs D1 and D3. It imports
  `(rename (scheme base) (string-map base-string-map))`, `(scheme char)`, and `(scheme cxr)`. It
  exports the 44 SRFI procedures and re-exports the 29 R7RS names, with
  `(rename base-string-map string-map)`. It includes `152/macros.scm` and `152/portable.scm`. A
  header comment cites the reference commit and `lib/srfi/README.md`. Verify that
  `(import (srfi 152))` resolves from the checkout, and that the program from 1.1 now runs with
  no `except` at all.
- [x] 2.3 Verify the conflict-free guarantee on every compilation path (Chez, `emit run`,
  `emit repl`, and `emit build`). A program and a library that import `(scheme base)`,
  `(scheme char)`, and `(srfi 152)` with no `except` must both compile, including uses of the
  integrable primitives `string=?`, `string-length`, `substring`, and `string-append` in value
  position as well as call position. If a re-exported integrable is reported as a conflict, file
  an issue and fix the re-export path in this change, since the string-library spec depends on
  it.
- [x] 2.4 Generate `test/snow/srfi-152-emit.patch` from the pristine `srfi-152.sld` and
  `portable.scm` to the shipped `152.sld` and `152/portable.scm`. Pin `lib/srfi/152/macros.scm` in
  `lib/srfi/upstream.sha256`. Extend `test/snow-provenance-tests.sh` so that applying the patch
  must reproduce the shipped bytes. Verify that a deliberate one-byte edit to each shipped file
  makes the guard fail and name that file.
- [x] 2.5 Add `lib/srfi/152-LICENSE.txt`, carrying the MIT Scheme and scsh terms from
  `portable.scm` and the SRFI document's MIT notice. Add a SRFI 152 paragraph to
  `lib/srfi/README.md` covering the commit, the `%substring` rename and why, the
  re-exported comparisons, and the shared results of
  whole-range selections. Verify that `bash test/snow-provenance-tests.sh` still passes.

## 3. Widened `string-map` and form-feed whitespace (compiler input)

- [x] 3.1 In `src/prelude.scm`, rewrite `string-map` per design D4. Accept character and string
  results, raise for any other result, and build iteratively with a known-length fast path when
  every result is a character. Update the private-helper names in `src/prelude-surface.scm` to
  match. Verify under Chez with `bash tools/test.sh units`, and check the R7RS
  `string-map` cases in `test/r7rs/r7rs-tests.scm` with `bash test/r7rs-suite-tests.sh`.
- [x] 3.2 Add `test/string-library/string-map.scm`, which imports no SRFI and covers the three
  new core-language scenarios (string results concatenate, a numeric result is a guarded error,
  and a one-million-character map) plus the existing `"bcd"` case. Measure the
  one-million-character `char-upcase` map against `main`, and record both times for the
  CHANGELOG or pull request.
- [x] 3.3 In `src/prelude.scm`, make `rd-ws?` also accept 12 (form feed) and 11 (vertical tab),
  per design D6 (#226). Leave the line-continuation intraline test and the literal readers
  unchanged. Add `test/reader-whitespace-tests.sh`, which runs the three new core-language reader
  scenarios under `emit run`, an `emit build` executable, `emit repl`, and the Chez driver (the
  #226 reproduction is the page-break case), and register it in `tools/test-registry.json`.
  Verify it under Chez with `bash tools/test.sh units` before regeneration, and natively after
  3.4.
- [x] 3.5 In `src/passes/expand.ss` `body`, keep `pending` as `(form . depth)` pairs per design
  D7 (#227). A macro result is pushed at its form's depth plus one, and the children of
  `begin`, `include`, and `cond-expand` splices at their parent's depth. Add
  `test/expansion-depth-tests.sh`, which runs the four new core-language scenarios on
  `emit run`, `emit repl`, an `emit build` executable, and the Chez driver, and register it in
  `tools/test-registry.json`. Verify under Chez with `bash tools/test.sh units` before
  regeneration, and natively after 3.4.
- [x] 3.6 Accept zero or one argument in the ten string comparisons, and make a one-argument
  `string-append` allocate, per designs D3 (revised) and D7a. Change the `string=?` integrable
  entry to the `cmp` value eta, make a lone `expand-compare` operand still evaluate, give the
  four prelude orderings a rest list, update the five `string-ci` procedures in
  `lib/scheme/char.sld`, and route a lone `string-append` argument through the runtime append.
  Add `test/string-library/comparisons.scm` with the four new core-language scenarios, run it
  from `test/srfi-152-tests.sh` on every path, and verify that the pinned upstream SRFI 152
  suite passes with no failures.
- [x] 3.4 With the compiler-source edits (3.1, 3.3, 3.5, 3.6, and the formatter's layout of them)
  finished, run `make regen` once more. Then run `bash tools/test.sh full`,
  `bash tools/test.sh units`, the classified reference suites, and `bash tools/test.sh source`,
  with the long suites in the background and their reports kept. Record the self-compile count
  and time. Classify any `module-scaffold-byte-identity` drift on `scheme.base` in that script's
  header and regenerate its baseline, and do the same for `emit.internal` drift. Commit the
  regenerated bootstrap, `lib/scheme/base.sld`, and `lib/emit/internal.sld` with the source
  edits.
  *Observed (2026-12-04):* the final compiler-source regen converged at fixed-point iteration 2
  (5 self-compiles) in 519 s. `tools/gen-scheme-base.sh` was run after it rather than before,
  so a second regen (iteration 1, 4 self-compiles, 421 s) re-recorded the source fingerprint,
  which now matches. Full: 77/77 after the baseline refresh (1,846 s). Units: 16/16. Source:
  passed (437 s). Classified reference: 33/33 (969 s). Byte-identity drift is confined to
  scheme.base and emit.internal and is classified in `test/module-scaffold-baseline.sh`.

## 4. Acceptance

- [x] 4.1 Write `test/snow/srfi-152-split.py` per design D5. It drops the pinned
  `chibi-test.scm` header (`import` and `cond-expand`), emits the SRFI 64 branch's `test`,
  `test-exit`, and `test-begin` forms verbatim, copies every other byte, and fails if the header
  differs from the pinned shape. Wire it into `test/srfi-upstream-tests.sh` with a driver that
  imports `(scheme base)`, `(scheme char)`, `(srfi 152)`, and `(srfi 64)` with no `except`. Verify
  that the suite completes with no failures on `run`, `build`, `repl`, and Chez, and pin the
  observed pass count.
- [x] 4.2 Write `test/string-library/known-answers.scm` covering every string-library scenario.
  That includes the 44-name and 29-name export checks, the unbound `string-index` without the
  import, the guarded errors, non-ASCII indexing, the zero- and one-argument comparisons, and the
  million-element join and split. Add `test/srfi-152-tests.sh` to run it and `string-map.scm` on
  `emit run`, `emit repl`, and an `emit build` executable, modelled on `test/srfi-132-tests.sh`.
  Verify that both programs print their completion datum on every path.
- [x] 4.3 Register `srfi-152` in `tools/test-registry.json` next to the `srfi-28` entry (profile
  `full`, category `library`). Update the pinned ownership in `test/validation-coverage-tests.py`
  and `docs/VALIDATION-COVERAGE.md`. Verify that `bash tools/test.sh --suite srfi-152` runs it and
  that the full profile lists it.

## 5. Packaging

- [x] 5.1 Add `lib/srfi/152/*.scm` and `lib/srfi/152-LICENSE.txt` to `LIBDATA` in the `Makefile`.
  Extend `test/srfi-install-tests.sh` so that an installed Emit, run from an unrelated directory
  with no custom roots, runs, builds, and interactively imports a program using `(scheme base)`,
  `(scheme char)`, `(scheme write)`, and `(srfi 152)`, with `string-split` working on each
  command. Verify that the staged payload has no test files and that a repeated install is
  unchanged.
- [x] 5.2 Measure the executable size of a small `string-split` program against the same program
  without `(srfi 152)` and record the difference in `lib/srfi/README.md`. Verify, by building a
  program that never imports it, that the library adds nothing to that executable.

## 6. Release metadata and integration

- [x] 6.1 Bump `VERSION` to `0.17.0` and add a `## 0.17.0` section to `CHANGELOG.md` covering
  `(srfi 152)`, the widened `string-map`, the form-feed reader fix (#226), the expansion-depth fix (#227), the zero- and one-argument comparisons, the allocating one-argument `string-append`, and the
  reference. Verify with `bash test/version-tests.sh`.
- [x] 6.2 Run `make format-check`, confirming that `lib/srfi/152.sld` is covered and that the
  verbatim and patched include files are excluded the same way the `132/` files are. Then run
  `bash tools/test.sh dev --changed main` and `openspec validate add-srfi-152-strings --strict`.
  Verify that all three pass.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: preflight, spec sync, archive, and one pull request
  that releases 0.17.0 when merged, with `Fixes #226` and `Fixes #227` in its description.
