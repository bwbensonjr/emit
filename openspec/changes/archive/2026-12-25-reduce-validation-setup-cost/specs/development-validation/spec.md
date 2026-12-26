## ADDED Requirements

### Requirement: Native validation reports setup costs separately

Native validation SHALL report seed setup and build time, suite workspace setup and execution time, and aggregate user and system CPU for a full invocation. Cache work SHALL be attributed where observable, with cache state and any measurement limits recorded. CI queueing and dependency provisioning SHALL be accounted for separately from native validation.

#### Scenario: A full-profile report accounts for parallel work

- **WHEN** full native validation finishes with parallel workers
- **THEN** the report gives invocation CPU, separate elapsed setup and test phases, and per-suite workspace setup and command durations
- **AND** elapsed times across overlapping suites are distinguishable from invocation wall time

### Requirement: Native validation reuses immutable setup within an invocation

Native validation SHALL reuse immutable setup where doing so measurably reduces full-profile CPU or setup cost. Suites SHALL retain independent mutable state and the same selected coverage. The runner SHALL use an isolated copy when the cheaper setup cannot preserve these properties.

#### Scenario: Concurrent suites consume the same seed

- **WHEN** concurrent suites derive workspaces from one seed using the lower-cost setup
- **THEN** a mutation by either suite is invisible to the seed, the other suite, and the developer checkout
- **AND** installation, cache invalidation, failure, and recovery assertions have the same outcomes as with independent full copies

#### Scenario: A workspace cannot use the cheaper setup

- **WHEN** a platform lacks the required copy support or a suite needs an independently constructed mutable input
- **THEN** the runner uses an isolated workspace and records the selected setup method

## MODIFIED Requirements

### Requirement: CI toolchains are reusable and verified

CI SHALL reuse immutable dependency installations identified by OS, architecture, LLVM/libgc revisions, build recipe, and relevant SDK constraints. It SHALL verify artifact digest, trusted producer identity, selected versions, and native compiler/linker/runtime probes before use. Caches SHALL be optional acceleration, with an exact-recipe source fallback. Untrusted PR runs SHALL NOT publish trusted toolchains.

#### Scenario: A cold validation runner reuses a toolchain

- **WHEN** its ref-scoped cache is absent but a matching trusted toolchain artifact exists
- **THEN** it verifies and uses that installation without rebuilding LLVM

#### Scenario: An artifact is invalid or unavailable

- **WHEN** dependency verification fails or no matching artifact exists
- **THEN** the invalid installation is not used and CI either provisions the exact documented recipe or fails visibly without substituting a major or skipping checks

#### Scenario: Reference backend prerequisites are exercised

- **WHEN** a toolchain is provisioned or restored for verification
- **THEN** its pinned `llvm-as`, `llvm-link`, and `lli` assemble, link, and execute a bitcode probe, in addition to native embedding probes
- **AND** the Chez driver resolves relative library roots on the CI Chez version without relying on unavailable host procedures

#### Scenario: A cold recipe-changing push runs compatibility validation

- **WHEN** an automatic `main` push requires validation with a toolchain identity for which there is no reusable installation
- **THEN** one preparation path builds that identity for validation and trusted publication, without starting a second preparation workflow for the same push and identity
- **AND** consumers verify the bundle before running the selected checks
- **AND** later runs can reuse it as a trusted artifact once its producer run succeeds

#### Scenario: A candidate bundle has ineligible provenance

- **WHEN** a bundle comes from a fork, a pull request, a tag, a rehearsal, a failed run, or a run outside the approved workflow and `main` event combinations
- **THEN** cross-run discovery rejects it as a trusted dependency and continues with verified reuse or the exact-recipe fallback
