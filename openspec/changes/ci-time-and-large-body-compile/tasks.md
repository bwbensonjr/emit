# Tasks

## 1. Tracking

- [x] 1.1 File a `performance` issue for CI native-matrix time per `docs/PERFORMANCE-EVALUATION.md`. Include the run 50353437774 baseline (per-cell serial and wall time, the top suites, the macOS queueing, the 30-minute `verification` job) and the scope this change leaves: `--jobs` matched to runner cores with longest-first order, and LLVM 22 on `compat` for release pull requests. Link #267. Verify the issue exists with the label, and that `proposal.md` names it

## 2. `expansion-depth` sized by the depth limit (design D1)

- [x] 2.1 Make `test/expansion-depth-tests.sh` read `*macro-depth-limit*` from `src/passes/expand.ss`, fail when the value is missing or not a positive integer, set `SIBLINGS` to twice it, and narrate the limit and both sizes. Verify `bash tools/test.sh --suite expansion-depth` passes, and that it fails with a clear message when pointed at a copy of `expand.ss` without the definition
- [x] 2.2 Update the `expansion-depth` row in `docs/VALIDATION-COVERAGE.md` and P28's mention of the suite in `docs/PERFORMANCE.md` to state the derived size and the old one. Verify `python3 test/validation-coverage-tests.py` passes

## 3. Batched R7RS surface probe (design D2)

- [x] 3.1 Add per-library batching with the error-driven fallback to `tools/r7rs-surface-probe.py`. Keep `probe_one` as the per-name path and expose it as `--per-name`. Take the worker count from `EMIT_JOBS`, falling back to `os.cpu_count()`. Verify that the batched and `--per-name` runs produce identical classification tables on the current tree, and that both fail in the same way on the missing-row and stale-row fixtures from `test/r7rs-surface-tests.sh`
- [x] 3.2 Record batched and per-name wall and CPU time in `measurements.md`. Update `docs/MODULES.md`'s description of the probe. Verify `bash tools/test.sh --suite r7rs-surface` and `--suite r7rs-alignment` pass

## 4. Parallel verification proofs (design D3)

- [x] 4.1 Turn the `verification` job in `.github/workflows/compatibility.yml` into a `part: [source, proof]` matrix. The `source` part runs the source check, the `proof` part installs Chez and runs units and reference, each gated on the plan, with artifacts `compiler-verification-source` and `compiler-verification-proof`. Verify `python3 test/ci-policy-tests.py`, `python3 test/ci-reuse-tests.py`, and `python3 test/verification-setup-tests.py` pass, updated where they pin the job layout
- [ ] 4.2 Commit groups 2 to 4 as one commit with no compiler-source edits. Verify `bash tools/compiler-inputs.sh --list` names none of the changed files, and that CI on the pushed branch shows both verification parts running at once

## 5. Baselines and profiles (no compiler edits)

- [x] 5.1 On the unmodified tree, record in `measurements.md` the revision, machine, toolchain, and alternated timings with raw samples. Cover: `expansion-depth` at 5,000 and at the derived size; `macro2000`/`macro4000` and `defs2000`/`defs4000` under `emit run`, with simplify stage time under Chez; the SRFI 64 group at 250, 500, and 1,000 tests under `run` and `build`; `hello.scm`; and one self-compile. Copy the generators and `alternate.py` into `bench/` under this change. Verify each baseline reproduces within noise on a second run
- [x] 5.2 Profile the `emit build` growth on the 1,000-test group with `--dump` stage timing and `sample`, separating Emit's passes from LLVM optimization and object emission (design D5). Verify the result is either an admitted local fix, recorded as a task under group 7, or a profile posted to #255 or a new issue with the item marked out of scope in `measurements.md`

## 6. Simplify occurrence summaries (#255, design D4)

- [x] 6.1 Build an IR-identity harness under this change's `bench/`, modeled on the sweep's `ir-identity2.sh`. Under Chez it compiles every import-free `demos/*.scm` program, the macro, definitions, and sibling fixtures, using a before and an after compiler, and diffs the IR. The compiler's own source cannot pass through the Chez `--emit-ir` filter, which resolves no imports, so task 8.1 compares it natively. Verify it reports identical output when both sides are the current compiler
- [x] 6.2 Make `sfy` return an occurrence summary with each node, merged smaller-into-larger, removing bound names at binders, and using the host-neutral eq tables. Verify `bash tools/test.sh units` passes and the harness reports identical IR (summaries computed but not yet consulted)
- [x] 6.3 Make `sfy-bind` take `uses` and `self` from the per-source summaries and the group total, with the rule 3 subtraction and the rule 2a and rule 1 updates. Rewrite only the sources that contain the name. Remove the per-binding `sfy-uses` survey. Verify `bash tools/test.sh units` passes, the harness reports byte-identical IR on the whole corpus, and Chez simplify stage time on `macro2000` to `macro4000` and `defs2000` to `defs4000` grows roughly linearly
- [x] 6.4 Add unit cases covering the shadowing scenario and the inline-creates-self-reference scenario from the `compiler-pipeline` delta, comparing the simplified IL with the expected IL. Verify they pass under `bash tools/test.sh units`

## 7. Conditional: expander lookups and build growth (design D5)

- [x] 7.1 With D4 in place, re-profile `defs2000` under Chez with full stacks and apply the gate to the remaining expander lookups. Verify the outcome is either a fix whose harness run shows identical IR, recorded in `design.md` (D5 outcome), or a profile posted to #255 with the item marked out of scope in `measurements.md`
- [x] 7.2 Implement the fixes admitted by tasks 5.2 and 7.1: `il-refs-any?` in `convert-assignments`, the symbol set in `collect-toplevel`, the kept environment and lookup index in the expander, and the one-pass `duplicate-name?`. Verify `bash tools/test.sh units` passes, the harness reports identical IR on the whole corpus, and each fixture's stage time scales as the profile predicted

## 8. Regeneration, release inputs, and validation

- [x] 8.1 Run `make regen` once, after all compiler-source edits. Verify it converges at iteration 1, which an output-identical change must, that `build/ctlb/before-emit-boot --emit` and the regenerated `build/emit-boot --emit` give byte-identical output for `build/embed.scm` (the compiler's self-compile), and that `python3 tools/source-fingerprint.py --status` reports `matching`
- [x] 8.2 Record the after-measurements in `measurements.md`: `expansion-depth` reported three ways (old size on old compiler, old size on new, new size on new), the 5.1 workloads, `hello.scm`, and the self-compile. Verify no workload regresses beyond noise, then update `docs/PERFORMANCE.md` P28 with the new status
- [x] 8.3 Bump `VERSION` to 0.23.1 and add a nonempty `CHANGELOG.md` section. Verify the policy job's VERSION check accepts it
- [x] 8.4 Run `bash tools/test.sh full`, `bash tools/test.sh source`, `bash tools/test.sh units`, and the reference suites named by `tools/test.sh --classify main`. Verify all pass, and record each duration in `measurements.md`
- [x] 8.5 Post the outcome to #255. Say "Fixes #255" only if every cause is fixed, otherwise "Part of #255" with the remaining scope. Update the CI-time issue with the measured savings. Verify both comments are posted

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync the deltas, archive, and open the pull request.
- After merge, follow the 0.23.1 release through tag, source release, and channels.
