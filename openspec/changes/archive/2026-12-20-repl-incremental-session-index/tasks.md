# Tasks

## 1. Baselines and inventory (no edits)

- [x] 1.1 On the unmodified tree, write `measurements.md` with the revision, machine and
  toolchain. Record `emit repl` over `bench/gen-late.py N 200 GROUP_FILE` at N = 0, 1,000, 2,000
  and 4,000, median of 3, run from the repository root: whole-session seconds, group-only seconds,
  per late form, and peak RSS. The group is `load`ed, not piped, so #282's quadratic input cost
  stays out of the figures. Add one `sample` of the late phase at 4,000. Verify the per-late-form
  figures reproduce the 2026-12-20 loaded-group check (7.2 ms at 1,000, 20.4 ms at 4,000) within
  noise
- [x] 1.2 Under Chez, count calls and list elements walked for each step in design.md's Context
  table during the late phase at N = 1,000 and 4,000, and record any step that is not in the
  table. Verify every step that scales with definitions is either listed in `measurements.md` for
  groups 3 to 4 or recorded as a non-goal with its share. Decide design D5's open question
  (`initial-macros` and `macro-rows`) from the measured share, and record the decision
- [x] 1.3 Inventory every writer of each session list (`*repl-env*` slot 0, `*repl-own-names*`,
  `*repl-owned-globals*`, `*repl-known*`, `*repl-source-names*`, `*repl-source-aliases*`,
  `*repl-own-macros*`, `*repl-macro-env*`) and every consumer that enumerates a list in order
  rather than looking it up. Record which lists' order reaches IL or IR. Verify the record names,
  for D3 and D4, which lists may change order and whether a shadowed alias row is visible to any
  consumer
- [x] 1.4 Write `bench/repl-ir-identity.sh` (design D8). It drives the compile entry under Chez
  over a transcript corpus and writes each form's IR module, then compares two source trees form
  by form. Run it with the base commit as both sides. Verify it reports every form identical, and
  that a deliberately perturbed copy of `emit.ss` is reported as differing

## 2. Release checks read their whole input (#280, design D10)

- [x] 2.1 Add a case to `test/release-tag-tests.sh` that accepts a commit whose `CHANGELOG.md` is
  about 1 MB with the target section first, run 20 times in a loop. Verify it fails on the
  unmodified tree, so the regression is deterministic
- [x] 2.2 Make `tools/changelog-section.awk` read to end of input after its section, with no
  `exit`. Verify 2.1 passes, the existing `release-tag`, `release-source` and `release-handoff`
  tests pass, and the 40-by-10 concurrent reproduction from #280 reports only `0 0`
- [x] 2.3 Search `tools/release-*.sh` for pipelines under `pipefail` whose reader can exit before
  end of input on writer output larger than a pipe buffer. Fix each one, including
  `archived_in_head` (`tools/release-handoff.sh:267`) and the submodule check
  (`tools/release-source.sh:28`), and list the pipelines left alone, with the reason, in
  `measurements.md`. Add a large-listing case for `archived_in_head` to
  `test/release-handoff-tests.sh`. Verify the new case fails before the edit and passes after,
  and that `test/release-handoff-tests.sh`, `test/release-tag-tests.sh` and
  `test/release-source-tests.sh` pass, run directly as the compatibility workflow runs them
- [x] 2.4 Commit the release-tooling edits and tests on their own. Verify
  `tools/release-tag.sh check HEAD` passes 20 times in a row on this branch after a placeholder
  `CHANGELOG.md` section exists (group 6)

## 3. Session index (#270, design D2, D3, D7, D8)

- [x] 3.1 Add `test/repl-session-index-tests.ss` (design D8), following
  `test/artifact-cache-core-tests.ss`. It drives the transcript described in D8, and after every
  form it compares each cache with a rebuild from its list and the maintained bindings with the
  current derivation. Register it in the source-units profile. Verify it passes on the
  unmodified tree, where the comparisons check derivations against themselves, and that it would
  catch a dropped entry: an injected fault in the test's own copy fails it
- [x] 3.2 Add the session-index record and its identity-keyed caches (D2) to `src/repl-core.ss`,
  with a state-vector slot saved and restored beside the others. Switch `repl-eq-set` and
  `repl-env-first-table` callers to the caches. Verify `bash tools/test.sh units` passes,
  including 3.1, and that the test's rebuild counter is zero on successful forms and nonzero
  after a failure injected late in a form, once the indexes have covered its additions
- [x] 3.3 Keep list identity on successful forms (D3). The `macros` filters run only when a macro
  was defined, `prune-shadowed-macros` returns its input when nothing matched, known and
  source-names grow at the front through the caches, and `repl-note-defines!` stops consing
  duplicates. Verify units pass, the 3.1 rebuild counter stays zero across the definitions and
  redefinitions, and `bench/repl-ir-identity.sh` reports every form identical
- [x] 3.4 Run `make format` and update the comments at each changed site to cite #270 and this
  change, replacing the "rebuilt from them each time and never stored" note in `repl-core.ss`.
  Verify `make format-check` is clean

## 4. Bindings, expander scope and prior slots (#270, design D4, D5, D6)

- [x] 4.1 Maintain the session bindings as a prepended list with an import tail rebuilt on import
  (D4), and stop `repl-merge-source-aliases!` from filtering the whole list. Apply the first-entry
  view at any enumerating consumer found in 1.3. Verify units pass, 3.1's bindings comparison
  passes after every form including redefinitions, and `bench/repl-ir-identity.sh` reports every
  form identical
- [x] 4.2 Add the optional prepared-scope argument to `frontend-expand-forms` (D5): a base
  reserved set and the prepared environment with its seeded lookup index. Pass it from
  `repl-compile-source-form` and `repl-source-splicing-form`, and include `initial-macros` and
  `macro-rows` if 1.2 decided to. Verify units pass, and the archived IR-identity harness
  (`openspec/changes/archive/2026-12-19-ci-time-and-large-body-compile/bench/ir-identity.sh`)
  reports no differing batch programs against the base commit
- [x] 4.3 Pass a membership predicate for prior slots to `emit-repl-module` (D6), keeping the
  list form for other callers. Verify units pass and `bench/repl-ir-identity.sh` reports every
  form identical
- [x] 4.4 Under Chez, repeat 1.2's counts. Verify that no step in the Context table walks a
  session-sized list on a successful late form, or that each remaining one is recorded as a
  non-goal with its share
- [x] 4.5 Run `make format`, update comments to cite #270 and this change, and verify
  `make format-check` is clean

## 5. Regeneration and compiler acceptance

- [x] 5.1 Commit the compiler-source edits from groups 3 and 4 with their tests, with nothing
  else in the commit. Run `make regen` and commit the regenerated `bootstrap/` on its own. Verify
  regen reaches a fixed point and `python3 tools/source-fingerprint.py --status` reports
  `matching`
- [x] 5.2 Run the compiler acceptance set and record results in `measurements.md`:
  `bash tools/test.sh full`, `bash tools/test.sh units`, the classified targeted reference
  suites, and `bash tools/test.sh source`. Verify all pass. A known #117 `lli` failure counts
  only if it fails identically on the base commit
- [x] 5.3 Run the spec's interactive scenarios against `build/emit repl` with 4,000 prior
  definitions: late lookups of `g0` and `g3999`, redefinition of `g10` with a captured caller,
  and the failed form defining `h`. Verify the transcript output matches the spec, and add it as
  a case in the REPL interactive suite

## 6. Measurement, documentation and release notes

- [x] 6.1 Repeat 1.1 on the regenerated build, alternating with the 0.23.2 build, median of 3.
  Verify design D9's gate: per late form at 4,000 within 1.25 times the cost at 1,000. Otherwise
  record the profiled remainder and its classification
- [x] 6.2 Add `docs/PERFORMANCE.md` P38 for the REPL session index, linking #270, this change's
  `measurements.md`, and #282 as the related input-size curve. Verify the links resolve
- [x] 6.3 Bump `VERSION` to 0.23.3 and add a nonempty `## 0.23.3` section to `CHANGELOG.md`
  covering #270 and #280. Verify `tools/release-tag.sh check HEAD` passes
- [x] 6.4 Draft the closing comments for #270, with the before and after table, and for #280,
  and a pointer on #282. Verify the pull request body is set to use `Fixes #270` and
  `Fixes #280` only, with #282 referenced without a closing keyword

## Workflow follow-up

- When archiving, repoint P38's evidence link in `docs/PERFORMANCE.md` from
  `openspec/changes/repl-incremental-session-index/measurements.md` to the archived path.
- Finish the change with the `emit-finish-change` skill: preflight, spec sync, archive, commit,
  and pull request through `tools/release-handoff.sh`.
- Merging the reviewed pull request releases 0.23.3. Follow it with `tools/release-handoff.sh
  follow`.
