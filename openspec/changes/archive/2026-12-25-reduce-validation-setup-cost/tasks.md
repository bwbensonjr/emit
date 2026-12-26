# Tasks

## 1. Prepare LLVM once per automatic main push (#266)

- [x] 1.1 Record the November 2 paired runs, their matching identities, source-build counts, and provisioning durations in the validation evidence. Record the December 11 runs as a control where the workflows built different macOS LLVM majors. Verify that source build time, preparation time, and queue time are reported separately wherever observable.
- [x] 1.2 Extend trusted resolver discovery and producer verification for successful same-repository compatibility pushes to `main`, alongside the existing trusted producer. Add fixtures for acceptance, missing or expired artifacts, exact identity mismatch, rejected provenance, and fallback. Run the resolver and bundle regressions, including the existing runner-image mismatch case.
- [x] 1.3 Route automatic `main` preparation through Source Compatibility and keep the standalone scheduled and manual refreshes. Update the recipe-input classifier and its tests for the new ownership. Verify a cold recipe-changing push selects the required proofs and one preparation matrix, a later consumer can restore an eligible bundle, and PRs, tags, and rehearsals still have the required jobs and trust restrictions.
- [x] 1.4 Record the workflow and trust changes in `docs/TOOLCHAIN.md` and the validation evidence. Run the existing proof-reuse, transport, and required-validation regressions. Use a fixture or non-publishing rehearsal to exercise a missing installation through preparation and reuse, and record the observed dispositions and selected coverage.

## 2. Attribute full-native setup cost (#267)

- [x] 2.1 Add invocation CPU and elapsed metrics for seed creation and build, plus per-suite workspace setup, command and cleanup durations. Preserve existing report fields and failure diagnostics. Extend the runner tests to verify the new fields on serial, parallel, and failed runs, with unavailable measurements represented explicitly.
- [x] 2.2 Record at least two controlled current full-profile baseline runs with identical inputs and initial cache conditions. Use targeted timing and existing compiler tracing to apportion workspace copies, cache-related recompilation, and process setup. Record CPU and wall time separately, and use the phase data to identify which reuse candidate from D3 warrants implementation.

## 3. Reuse the measured immutable inputs (#267)

- [x] 3.1 Implement the smallest reuse path supported by the baseline, retaining a clean private fallback. In runner regression tests, force the optimized and fallback paths and verify workspace contents and metadata, independent writes, seed integrity, diagnostic retention, and cleanup after failure or cancellation.
- [x] 3.2 Run representative installation, build configuration, cache invalidation, and recovery suites with the original and candidate setup, including concurrent workers. Verify the same outcomes, isolated mutable state, and unchanged seed and checkout. Exercise macOS and Linux and document which setup method each host used.
- [x] 3.3 Run at least two equal-coverage full-profile comparisons per measured configuration using the baseline controls. Record aggregate user and system CPU, per-phase elapsed costs, ranges, and assertion inventory in the validation and performance records. Verify a repeatable reduction in aggregate CPU attributable to setup savings, with no repeatable increase in full-profile elapsed time, before claiming #267 is fixed.

## 4. Integrated validation

- [x] 4.1 Run the classified required checks and validate this change with `openspec validate reduce-validation-setup-cost --strict`. Verify the pull request has separate results for #266 and #267, uses `Fixes` only for completed scope, and records any remaining scope against the relevant issue.

## Workflow follow-up

- Use `emit-finish-change` to sync, archive, and prepare the implementation pull request once the change passes validation.
- After rollout, check the next qualifying cold `main` push and a later matching consumer. Compare source-build counts and verified artifact reuse against the reviewed cold-run evidence.
