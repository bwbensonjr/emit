# Tasks

## 1. Baselines (no edits)

- [x] 1.1 On the unmodified tree, write `measurements.md` with the revision, machine and toolchain. It records:
  - `frontend-expand-forms` stage time under Chez for `defs2000` and `defs4000` (archived `bench/time-stages.sh`), with a `compile-profile 'source` breakdown grouped by line in `src/passes/expand.ss`;
  - native `emit run` medians of three for `defs2000`, `defs4000`, `macro4000` and `hello.scm`, plus one self-compile (archived `bench/measure.sh` and `alternate.py`).

  Verify that the profile names the scans in design D1, or record which ones it does not
- [x] 1.2 Record each native cell's serial time, test time, worker count and top ten suites from run 50572681964 in `measurements.md`. This is the CI baseline for design D4. Verify the figures match the `emit-native-*.json` reports in that run's `compatibility-*` artifacts

## 2. Expander body registration (#255, design D1)

- [x] 2.1 Add expander tests for behavior the edit must keep, and verify they pass on the unmodified tree with `bash tools/test.sh units`:
  - a duplicate internal definition;
  - `define` and `define-syntax` of one name in a library body;
  - a `define-record-type` whose names are registered once;
  - a `begin` of definitions at top level;
  - a source alias that is not duplicated when a name is defined through two forms;
  - the order of the `frontend-source-targets`, `frontend-private-targets` and `frontend-source-aliases` lists for a small program.
- [x] 2.2 Replace `declarations` with an eq table and `top-targets` with an equal table in `src/passes/expand.ss`. Verify `bash tools/test.sh units` passes
- [x] 2.3 Add eq sets beside `registered`, `source-aliases`, `source-targets` and `private-targets`. Each addition to a list also updates its set, and each membership test reads the set. Verify `bash tools/test.sh units` passes, and that `grep -n "memp\|memq\|assq\|assoc" src/passes/expand.ss` shows none of these lists scanned inside `body` or `note-top-target!`
- [x] 2.4 Add the per-body key-to-kinds table for `group` and switch both duplicate checks to it, keeping their error calls. Verify `bash tools/test.sh units` passes, including the duplicate tests from 2.1
- [x] 2.5 Run `make format` and update the comments in `body` and `frontend-expand-forms` to cite issue #255 and this change. Verify `make format-check` is clean
- [x] 2.6 Re-measure `frontend-expand-forms` under Chez for `defs2000` and `defs4000` and record the results in `measurements.md`. Verify the ratio is at most about 2.3. If it is not, profile once more; fix a remaining cause only if it is local and output-identical, adding a task here, otherwise record it as remaining #255 scope
- [x] 2.7 Run the archived IR-identity harness (`bench/ir-identity.sh`) with 0.23.1 as the before compiler and the edited source as the after compiler. Verify there are no differing programs, and that any failures fail on both sides
- [x] 2.8 Commit the expander edit and its tests alone. Then run `make regen` and commit the regenerated `bootstrap/` files. Verify regen reaches a fixed point, and that `emit-boot --emit < build/embed.scm` produces byte-identical output under the 0.23.1 and new compilers
- [x] 2.9 Run the compiler acceptance set and record the results in `measurements.md`: `bash tools/test.sh full`, `units`, the classified targeted reference suites, and `source`. Verify all pass, and that `python3 tools/source-fingerprint.py --status` reports `matching`
- [x] 2.10 Record native after-timings for the same workloads as 1.1, with medians of three alternated against 0.23.1. Update P28 in `docs/PERFORMANCE.md` and the regen budget in `CLAUDE.md` if the self-compile figure moves. Verify the native `defs4000`/`defs2000` ratio is reported, and that `hello.scm` and the self-compile did not slow down beyond noise

## 3. Longest-first scheduling (#276, design D3)

- [x] 3.1 Add `tools/test-durations.py`, which writes `tools/test-durations.json` from one or more `emit-native-*.json` reports using each suite's largest `seconds`, narrating its inputs, output and suite count per `docs/OUTPUT.md`. Generate the file from run 50572681964's four reports. Verify that it lists every suite in those reports, and that a rerun on the same inputs produces identical bytes
- [x] 3.2 Make `tools/test-runner.py` read the durations file and submit the selected suites with unrecorded suites first, then in descending duration, with ties in registry order. A malformed file is an error, and a missing file means registry order. Keep the report in registry order. Verify new cases in `test/test-runner-tests.py`: submission order for recorded, unrecorded and tied suites; report order unchanged; outcomes equal at `--jobs 1` and `--jobs 2`; and the malformed-file error
- [x] 3.3 Document longest-first order, the durations file and how to regenerate it in `docs/DEVELOPMENT.md`, next to the concurrency text. Verify `python3 test/validation-coverage-tests.py` and `python3 test/test-runner-tests.py` pass

## 4. Worker count per runner (#276, design D4)

- [x] 4.1 Add a matrix `include` to the `native` job in `.github/workflows/compatibility.yml` that sets `jobs` per runner (planned 4 on `ubuntu-24.04` and 3 on `macos-15`; measured outcome 3 and 3, see 4.3), and export `EMIT_TEST_JOBS` from it in the build step. Keep the profile selection unchanged. Verify that `python3 test/ci-policy-tests.py`, `python3 test/ci-reuse-tests.py` and `python3 test/validation-coverage-tests.py` pass, updated only where they pin the job layout
- [x] 4.2 Commit groups 3 and 4 with no compiler-source edits. Verify `bash tools/compiler-inputs.sh --list` names none of the changed files
- [x] 4.3 Push a draft pull request. From its CI run, record each cell's worker count, serial time, test time and wall time in `measurements.md` against the 1.2 baseline, keeping faster execution separate from coverage. Verify all four cells pass with no suite timeout, and that the release pull request ran the full profile on LLVM 22. If a platform fails for resource reasons, lower its count, rerun, and record the decision
- [x] 4.4 Update P24's CI native-matrix paragraph in `docs/PERFORMANCE.md` with the measured cell times. Verify the figures match 4.3

## 5. Release and issues

- [x] 5.1 Bump `VERSION` to 0.23.2 and add a matching `CHANGELOG.md` section covering the expander fix and the CI scheduling. Verify `tools/release-tag.sh check HEAD` reports ok for 0.23.2
- [x] 5.2 Post the results to #255 and #276. On #276, record macOS queueing as external and LLVM 22 on release pull requests as declined. Decide each issue's PR keyword from 2.6 and 4.3: `Fixes #N` only when the issue's remaining scope is met, otherwise `Part of #N`. Verify both comments exist and that the keyword choices are in `measurements.md`

## Workflow follow-up

- Finish with the `emit-finish-change` skill: preflight, sync the specs, archive, then mark the pull request ready.
- After merge, follow the 0.23.2 release with `tools/release-handoff.sh follow`.
