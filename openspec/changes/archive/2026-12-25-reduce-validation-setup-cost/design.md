# Design

## Context

Both workflow entry points call `prepare-toolchains.yml`. Each matrix job first restores its ref-scoped dependency cache, then `tools/ci-prepare.sh` tries an approved bundle and falls back to the pinned recipe. Compatibility already distributes the resulting bundle to its own jobs. `tools/ci-resolve.py` currently approves only successful runs of `dependency-preparation.yml` on `main`. The current source fallback for a consumer on a different runner image is recorded in #237. [Preparation workflow](../../../.github/workflows/prepare-toolchains.yml) · [Resolver](../../../tools/ci-resolve.py) · [#237](https://github.com/bwbensonjr/emit/issues/237)

`tools/test-runner.py` builds a seed checkout once. All 89 current full-profile registry entries use the workspace path, which copies the seed and provides private home, cache, and temporary directories. A suite's `seconds` spans setup through cleanup. The aggregate report also records elapsed build and test phases. Those fields cannot isolate the cost of copying or explain the October CPU comparison on their own. [Runner](../../../tools/test-runner.py) · [Registry](../../../tools/test-registry.json)

## Goals / Non-Goals

**Goals**

- Run one automatic preparation matrix for a recipe-changing push to `main`, with verified reuse within and across runs.
- Recover a measurable share of full-native setup cost while retaining the same coverage, correctness checks, and per-suite isolation.
- Make the evidence for provisioning, native setup, and test execution independently auditable.

**Non-Goals**

- Writable user-cache eviction ([#256](https://github.com/bwbensonjr/emit/issues/256)), dependency version updates, and changes to the matrix, profiles, or worker policy.

## Decisions

### D1. Compatibility owns automatic push preparation

On `main` pushes, Source Compatibility prepares the tools for its own jobs and produces the same artifacts that later runs can consume. Remove the dedicated workflow's push trigger and retain its scheduled and manual refresh jobs. This removes the observed race at the trigger, without adding cross-workflow polling to the compatibility critical path. Scope the guarantee to automatic preparation for the same push. A manually requested or scheduled refresh is a separate event.

Extend the resolver's producer allowlist to two explicit combinations: successful same-repository Source Compatibility `push` runs on `main`, and successful same-repository Trusted Dependency Preparation refreshes from `main`. Keep discovery of previously successful trusted push artifacts during migration. Require the run metadata and bundle manifest to agree on repository, workflow ref, run ID, and commit. Preserve exact bundle identity, archive verification, and the native and reference probes. A successful run without an eligible bundle continues the search. In-flight, failed, fork, PR, tag, and rehearsal candidates stay ineligible. Preserve the same-run candidate path and the existing exact-recipe fallback for runner-image mismatches or missing artifacts.

Keep the recipe-input inventory used by the classifier and proof-reuse policy as an explicit list after removing the old trigger path list. Update its regression test to check that changes to recipe and trusted-transport inputs still force an executed proof. The transfer of ownership adds no dependency on the standalone refresh for required checks. Record the producer run, selected identity, and whether preparation reused an installation or invoked a source build.

### D2. Attribute the current runner's costs before choosing reuse

Use the current full-native registry and the controlled invocation procedure in `docs/VALIDATION-BASELINE.md`. Separate one-time snapshot, Git initialization, and seed build from per-suite workspace materialization, process execution, and cleanup. Use invocation-level user and system CPU across the runner and its children, plus per-suite elapsed phase timing. For attribution, use controlled serial or selected-suite runs where process CPU cannot be safely split across parallel workers. Use existing compiler-invocation tracing and targeted cold versus warm cache comparisons to distinguish repeated compilation from filesystem copying. Report unobservable costs as such. Keep the CI checkout, queue, and toolchain preparation phases separate from these figures. [Baseline procedure](../../../docs/VALIDATION-BASELINE.md) · [Performance evaluation guide](../../../docs/PERFORMANCE-EVALUATION.md)

### D3. Reuse the seed with private writes

For copy-dominated setup, first measure copy-on-write workspace creation on supported filesystems, preserving symlinks, executable modes, timestamps, and independent file contents. Fall back to the current copy from a clean destination when the operation is unsupported or incomplete. A copy-on-write workspace retains the same private Git, build, install, and cache behavior as the current workspace. Hard links to writable seed files would let a worker modify the seed and are unsuitable here.

If tracing instead identifies repeated cache or fixture preparation as the material cost, reuse only the identified immutable inputs within the invocation. Admit a shared artifact only where the existing validity checks still hold for the consumer's paths, configuration, source, and compiler identity. Keep cache writes, invalidation probes, runtime-generated fixtures, and all install/configuration/recovery state private. Prefer the smallest measured optimization and retain the existing isolated path for suites that exercise those mutations. Compare with the original isolation path using the same registry, toolchain, worker count, and initial cache conditions. Close #267 once repeated equal-coverage runs show lower aggregate CPU attributable to reduced setup work, with no repeatable regression in full-profile elapsed time. Present the CPU and elapsed results separately.

## Risks / Trade-offs

- **A failed compatibility run can leave a verified bundle unavailable to later runs.** Cross-run publication requires a successful approved producer. An existing eligible bundle, the next scheduled or manual refresh, or exact source preparation still serves future runs.
- **Runner images can differ during a rollout.** Use exact identity to distinguish a real duplicate from a second toolchain required by another image. Retain the image-mismatch fallback and test a matching-identity and differing-identity pair.
- **Filesystem support and cache benefits vary by host.** Report the workspace method used. Cover the optimized and fallback paths in isolation tests and measure on macOS and Linux before claiming a cross-platform gain.

## Migration Plan

Land resolver support, recipe classification checks, and trigger ownership together so future compatibility bundles are discoverable on the first qualifying push. Retain discovery for eligible existing refresh artifacts until they expire normally. Roll back the workflow and resolver changes together if trusted artifact reuse or required-check execution regresses. Keep the native runner optimization independently revertible. [Toolchain documentation](../../../docs/TOOLCHAIN.md)
