# Tasks

## 1. Python 3.15 validation compatibility

- [x] 1.1 Update the startup and dry-run path imports in `tools/ci-reuse.py`. On Python 3.13 and 3.15, run `--help` and exercise both `--plan` with a plan from `tools/ci-policy.py` and `--dry-run` with a commit that has a first parent. Use `--event pull_request` and `--repo` for both plan paths. Verify they emit valid plan JSON with the expected execution decision without contacting GitHub.
- [x] 1.2 Update the fixture imports in `test/ci-policy-tests.py`, `test/ci-reuse-tests.py`, `test/ci-bundle-tests.py`, and `test/test-classify-tests.py`. Run all four scripts on both interpreters and record the results, including same-tree reuse, release-tag reuse, and API-failure fallback. Verify the affected files have no remaining calls to the removed loader method.

## 2. Release handoff narration

- [x] 2.1 Add assertions to `test/release-handoff-tests.sh` for the final stderr summaries of both successful outcomes. Assert that unchanged `VERSION` yields status zero, skipped tagging, source and channel records, and empty publication identities. Verify the new no-release assertion fails against the current script.
- [x] 2.2 Select the no-release summary in `tools/release-handoff.sh` from the skipped tagging record. Run `bash test/release-handoff-tests.sh` and verify its full publication, pending, failure, and unchanged-version cases pass.

## 3. Writable artifact cache budget

- [x] 3.1 Measure portable and native cache growth in scratch storage across two binary identities, execution profiles, and a root-set entry. Verify both binaries return the same result and the first can still use its entries. Record the baseline and the observed eviction result in the performance record.
- [x] 3.2 Implement grouped eviction and publication coordination for the writable cache. Extend the artifact-cache fixture to cover pressure across tiers, two installations, concurrent invocations, and preservation of unrelated and shared files. Run the artifact-cache and native-object-cache suites.

## 4. Patch release and integration checks

- [x] 4.1 Advance `VERSION` by one patch from the current release base and add the matching nonempty `CHANGELOG.md` entry for all three fixes. Verify the version and changelog with `tools/release-tag.sh check` on the committed validation snapshot.
- [x] 4.2 Classify the implementation diff with `tools/test.sh --classify BASE --ci`, run the validation selected for that diff, and record the results for handoff. Verify the compiler-input inventory rules out regeneration and check the plan with `openspec validate fix-validation-and-release-reporting --strict`.

## Validation evidence

- Python 3.13.18 and 3.15.2 each passed 77 policy, proof reuse, bundle, and classifier checks and both CLI planning paths. Release handoff passed 48 checks.
- The native profile passed 88 of 89 suites. The remaining `global-roots` suite and the `file-streaming` control both passed in a rerun with access to macOS memory counters. The sandbox blocks the system call used by `/usr/bin/time -l`.
- Source units passed 22 suites and targeted independent-host verification passed four. The source check matched all six bootstrap modules.
- The committed implementation passed the version guard and release-source archive checks for 0.26.2. The compiler-input inventory found no changed inputs.
- The GitHub full reference proof reached the cold `build --stdlib` completion line in `native-object-cache` and then aborted with an LLVM allocation failure. In a Linux arm64 container with LLVM 22.1.2, the original build was killed after that line on three cold runs, while the revised build exited zero on all three. Both revised cache suites passed on Linux arm64 and macOS arm64, with 35 portable-cache checks and 44 native-cache checks. The portable fixture covers maintenance and status propagation for explicit Scheme `exit`.

## Workflow follow-up

- Finish with `emit-finish-change`. Include `Fixes #301`, `Fixes #303`, and `Fixes #256` in the pull request body.
