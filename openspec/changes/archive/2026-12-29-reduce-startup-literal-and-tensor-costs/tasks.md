# Tasks

## 1. Establish comparable baselines

- [x] 1.1 Record verified source revisions, build commands, toolchain and fixture hashes in a report using `docs/PERFORMANCE-REPORT-TEMPLATE.md`.
- [x] 1.2 Extend `docs/PERFORMANCE-EVALUATION.md` with startup accounting and renderer retention controls. Run baseline pairs twice and record output oracles, noise, acceptance budgets and ordered samples before candidate timing.

## 2. Recover command startup time (#295)

- [x] 2.1 Reproduce the release comparisons in design section 2 outside a manifest tree. Check hello-world output and tabulate cold and warm timings with `--emit` and both memory policies where available.
- [x] 2.2 Add diagnostic phase measurements and reconcile CPU and wall totals with external timings. Record residuals and inspect object and initializer differences for the divergent phase.
- [x] 2.3 Isolate and remove the demonstrated excess work. Add regression coverage for affected cache hits, misses, initializer ordering and failure behavior; run the classified host suites.
- [x] 2.4 Verify the improvement without probes. Publish paired startup results, remaining gap, reader, `str`, `alloc`, `fib` and 8,000-definition REPL memory controls in the report.

## 3. Attribute and reduce Malt costs (#260)

- [x] 3.1 Pin the external package and preserve reproduction commands and patches. Verify the original 95 assertions and seeded XOR oracle under AOT `-O2 -flto`.
- [x] 3.2 Run raw-vector, record traversal, registration-only, active-rendering and no-Malt controls. Record CPU, allocation, retained symbols, section bytes and root paths alongside IR and assembly evidence.
- [x] 3.3 Fix demonstrated Emit costs with focused regression fixtures. Verify unchanged identity, vector interoperability, gradients, callback output and writer tests. Document package-owned findings with an upstream reproduction where applicable.
- [x] 3.4 Repeat uninstrumented CPU and linked-size comparisons with controls. Link results and rejected alternatives from P25 and identify the owner of each remaining cost.

## 4. Reuse quoted pair graphs (#253)

- [x] 4.1 Add source and native fixtures for unused, repeated, cyclic, shared and mixed literals and fresh `cons` results. Confirm the baseline repeats pair allocation and retain static vector controls. Record and verify the ownership policy for standalone, `emit run`, loaded libraries and incremental REPL or dynamic compilation entry points.
- [x] 4.2 Implement the lazy graph cache for eligible sites in `src/emit.ss` and collector-visible ownership for JIT program and unit instances. Check emitted control flow, no construction on hits, no persistent roots in incremental forms, and linear lowering on 4K, 16K and 64K lists with source units.
- [x] 4.3 Exercise forced collection, failed admission or initialization, retry, fresh instances and teardown with both JIT policies and cold and warm native caches. Verify only discarded owners release roots, saved prompt procedures survive redefinition, and repeated transient forms add no cache roots. Record root counts separately from JIT memory, and allocation, IR and executable size under P14.

## 5. Compact Unicode data (#253)

- [x] 5.1 Update the generator and both library readers together. Regenerate `char-data.scm` and `char-category.scm` twice and verify byte-identical outputs and decoded equivalence across supported scalars.
- [x] 5.2 Test simple casing, expansions, unmapped characters, category boundaries and symbol identity through REPL, `emit run`, library artifacts and standalone builds. Verify independent imports.
- [x] 5.3 Inspect each initializer for zero per-entry constructors and confirm smaller IR. Publish cold compile, parse, materialization, initialization, warm import, lookup and object-size comparisons linked from P23.

## 6. Validate the combined build

- [x] 6.1 Format covered sources and run `bash tools/test.sh units`. After the last compiler edit run `make regen` to convergence, then `bash tools/test.sh full`, source units, classified reference suites and `bash tools/test.sh source`. Preserve passing reports before further compiler edits.
- [x] 6.2 Repeat all three comparisons on the combined production build. Verify declared budgets, publish raw evidence and update each issue with residual scope. Reserve `Fixes #N` for fully resolved issues.
- [x] 6.3 Apply one patch bump for the shipped fixes and verify a matching nonempty `CHANGELOG.md` section and `openspec validate reduce-startup-literal-and-tensor-costs --strict`.

## Review handoff

After opening the draft pull request, link it from #295, #260 and #253. Verify that the pull request also links back to all three issues.
