# Proposal

## Why

On November 2, Source Compatibility and Trusted Dependency Preparation both built all four LLVM toolchain tuples from source on the same push, with matching cache keys. The full-native runner also copies the seed workspace for every current full-profile suite, and the older equal-coverage comparison measured 38% more aggregate CPU after suite isolation and parallelism were introduced. [#266](https://github.com/bwbensonjr/emit/issues/266) · [Source Compatibility run](https://github.com/bwbensonjr/emit/actions/runs/41378616136) · [Trusted Dependency Preparation run](https://github.com/bwbensonjr/emit/actions/runs/41378616196) · [#267](https://github.com/bwbensonjr/emit/issues/267) · [Validation results](../../../docs/VALIDATION-RESULTS.md#controlled-equal-coverage-comparison)

## What Changes

- Give automatic compatibility validation and trusted dependency publication on a `main` push one preparation path. Use the verified bundle from that path for the same run and make it available to later runs after its producer succeeds. Preserve the existing checks for exact identity, provenance, and toolchain behavior.
- Measure current full-native CPU and elapsed costs for seed creation and build, per-suite workspace setup, cache work, and suite execution. Reduce the measured repeated work by reusing immutable inputs while keeping private mutable state for each suite. Compare the same profile, worker count, suite inventory, and assertion outcomes before and after.
- Keep provisioning and queue time separate from native-test cost in the evidence. Track the two issues independently in the implementation pull request and close each when its acceptance criteria are met.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `development-validation` gains single preparation for a cold `main` push, per-phase setup reporting, and measurable reuse of immutable inputs during isolated native validation.

## Impact

- CI workflow triggers, trusted artifact resolution, and the tests that enforce toolchain-recipe classification and required checks.
- The native test runner, its reports, and suite-isolation regression checks on macOS and Linux.
- Validation and performance records. Writable user-cache eviction remains tracked in [#256](https://github.com/bwbensonjr/emit/issues/256).
