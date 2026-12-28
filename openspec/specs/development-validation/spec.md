# development-validation Specification

## Purpose

Defines how Emit developers obtain focused feedback, select comprehensive verification, preserve regression coverage, and reproduce CI validation with bounded and observable costs.

## Requirements

### Requirement: Validation profiles are explicit and selectable

A shared validation command SHALL expose development, full-native, compatibility, source-consistency, source-unit, and reference profiles with stable suite identifiers. It SHALL support listing and selecting suites, reject unknown or empty selections, and report selected checks and their results. The development profile SHALL NOT be presented as comprehensive validation.

#### Scenario: Developer selects a regression suite

- **WHEN** a developer requests an existing suite by its identifier
- **THEN** that suite runs without executing unrelated suites and its result determines the command status

#### Scenario: Invalid selection does not pass vacuously

- **WHEN** a requested profile or suite is unknown or selection yields no runnable checks
- **THEN** validation reports the selection error and exits non-zero

#### Scenario: Full native validation is independent of Chez

- **WHEN** full-native validation runs without Chez installed
- **THEN** the complete native regression inventory executes, with no missing-Chez success skips

### Requirement: Change classification is conservative and visible

Validation SHALL classify documentation, native-host, runtime, compiler-source, library, build/test infrastructure, packaging, and release-input changes. It SHALL union obligations for mixed changes and select full code validation for unclassified paths or unavailable change history. Documentation-only classification SHALL use an explicit allowlist excluding executable inputs and fixtures. The selection and reason SHALL be inspectable before execution.

#### Scenario: Documentation changes avoid compiler provisioning

- **WHEN** every changed file is allowlisted non-executable documentation
- **THEN** CI runs lightweight validation and a successful policy result without provisioning LLVM or running a compiler matrix

#### Scenario: Mixed and unknown changes retain code coverage

- **WHEN** a diff includes documentation and runtime changes, an unknown path, or an unresolved comparison base
- **THEN** classification does not treat it as documentation-only and enables the conservative code gates

#### Scenario: Deleted and renamed inputs remain visible

- **WHEN** compiler sources or build inputs are deleted or renamed
- **THEN** both sides of the change participate in classification and required source or infrastructure checks remain selected

#### Scenario: Packaging-only changes rely on channel rehearsal

- **WHEN** every changed file is a channel recipe outside the source archive (`packaging/**`, `flake.nix`, or `flake.lock`) or allowlisted documentation
- **THEN** compatibility CI provisions no LLVM toolchain and runs no native, source, unit, or archive jobs
- **AND** the distribution-channel rehearsal runs and is that change's proof

#### Scenario: Packaging mixed with code keeps code coverage

- **WHEN** a diff changes a channel recipe together with any input that is not a channel recipe or documentation
- **THEN** classification selects the code gates that input requires, in addition to channel rehearsal

### Requirement: Regression assertions have explicit retained coverage

Every existing native and developer regression assertion SHALL have an owner in a versioned coverage inventory, including its host, profile, isolation requirements, and required trigger. Moving a check to a less frequent profile SHALL be explicit. Removing a duplicate SHALL require equivalent retained assertions; costly tests SHALL NOT be removed solely for being slow.

#### Scenario: A slower suite is reorganized

- **WHEN** repeated setup or duplicate executions are removed from a suite
- **THEN** its original behavioral assertions remain mapped to executable checks and negative-case isolation is preserved

#### Scenario: Full and reference inventories remain auditable

- **WHEN** maintainers compare the old runners with the new inventory
- **THEN** every old assertion group is retained or has an explained equivalent replacement, including performance and cross-host-only checks

### Requirement: Parallel checks do not share mutable build state

Validation SHALL bound concurrency and prevent simultaneous writes to shared build outputs, configuration, caches, installed fixtures, or bootstrap artifacts. Checks with shared mutations SHALL run serially or in isolated workspaces. A failed worker SHALL fail the aggregate result, retain its diagnostics, and be reaped on cancellation.

#### Scenario: Configuration and installation tests overlap

- **WHEN** checks that change PREFIX, VERSION, or effective native configuration are selected together
- **THEN** each observes its intended configuration without races or mutation of the developer's source checkout

#### Scenario: Concurrent and serial executions agree

- **WHEN** the same selected suites run with one worker and with bounded parallel workers
- **THEN** their assertion outcomes agree and no worker failure is lost

### Requirement: Feedback performance is measured separately from coverage reduction

Validation reports SHALL identify commit, platform, toolchain, selected coverage, cache state, build/provision/test durations, and suite results. Before-and-after evidence SHALL cover compiler, runtime, native-host, and documentation edits. Comparisons SHALL distinguish fewer checks from faster execution of equal coverage and SHALL NOT count skips, provisioning, or queued time as test speedups.

#### Scenario: A performance comparison is published

- **WHEN** implementation claims improved development feedback
- **THEN** reproducible measurements show the selected edit workflow and equal-coverage full-suite timing, with cold and warm dependency costs distinguished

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

### Requirement: Superseded PR work is cancellable without weakening release gates

CI SHALL cancel obsolete runs for the same PR while keeping different PRs independent. Release publication SHALL NOT be cancelled by a newer PR run. Required check aggregation SHALL distinguish intentional documentation-only omissions from missing or failed required code checks.

#### Scenario: A PR receives another commit

- **WHEN** a newer validation run starts for the same PR
- **THEN** obsolete PR validation is cancelled while unrelated PRs and tagged release validation continue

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

### Requirement: An executed result can satisfy an identical tree

A validation run SHALL be satisfied by an earlier run, instead of executing its native, source, unit, and reference jobs, only when the earlier run is a successful same-repository pull-request run that executed those jobs itself, the tree it tested is identical to the tree being validated, and its recorded plan covers every gate the current plan requires. Otherwise the run SHALL execute its jobs.

#### Scenario: A merge commit with the pull request's tree is not re-tested

- **WHEN** a push to `main` creates a merge commit whose tree is identical to the tree its pull request's last run tested, and that run's required validation succeeded
- **THEN** the push run reuses that result and provisions no toolchain

#### Scenario: A different tree is validated in full

- **WHEN** `main` moved after the pull request's last run, so the merge commit's tree differs from the tree that run tested
- **THEN** the push run executes its required jobs exactly as it would without reuse

#### Scenario: Insufficient coverage is not reused

- **WHEN** the candidate run's recorded plan omits a gate the current plan requires, such as `full` mode, complete reference verification, or archive rehearsal for a release tag
- **THEN** the current run executes its required jobs

#### Scenario: A reused result is never a source of reuse

- **WHEN** the only candidate run with an identical tree itself reused another run's result
- **THEN** that candidate is rejected and the current run executes its required jobs

#### Scenario: Fork and toolchain-recipe runs are not reused

- **WHEN** the candidate run came from a fork, or the change touches an input of trusted dependency preparation
- **THEN** the candidate is rejected and the current run executes its required jobs with trusted toolchains

### Requirement: Reuse is visible and verifiable

Each run SHALL record whether it executed or reused. A reusing run SHALL name the reused run, its commit, its tree, and that run's plan in its narration, its uploaded plan, and its aggregated required check, so the evidence can be followed to the executed jobs. When reuse cannot be determined, for example because the API is unavailable or the plan artifact is missing or unreadable, the run SHALL execute instead of failing or passing.

#### Scenario: The aggregated check names its evidence

- **WHEN** a run's required check succeeds through reuse
- **THEN** its log and plan artifact name the reused run's URL, commit, tree, and mode

#### Scenario: Reuse lookup failure falls back to execution

- **WHEN** the reuse lookup cannot reach the GitHub API, or the candidate's plan artifact has expired or does not parse
- **THEN** the run narrates the reason and executes its required jobs

### Requirement: External package coverage transfers are explicit

Transferring external package assertions out of Emit SHALL document their new executable owners, hosts, and triggers in the coverage inventory. The transfer SHALL retain package execution-path coverage in emit-packages and package-contract coverage in Emit before retiring the old suites.

#### Scenario: Package semantics move to their owning repository

- **WHEN** the pinned collection suites are retired
- **THEN** the coverage map names collection-owned checks for package semantics and execution paths, including artifact reuse and source-driver checks
- **AND** Emit retains executable fixture checks for installation, update, and library-root resolution

### Requirement: Emit package integration validation is self-contained

Emit's required build, test, and release gates SHALL validate the package contract using Emit-owned fixtures. They SHALL NOT fetch the external collection or depend on its availability or revision. Emit SHALL maintain no collection compatibility pin. External package semantics and their compatibility with released Emit SHALL be owned by emit-packages.

#### Scenario: Collection commits require no Emit maintenance

- **WHEN** emit-packages publishes another commit without a change to Emit
- **THEN** Emit's required validation inputs are unchanged and no pin edit, Emit pull request, or Emit release is needed

#### Scenario: Collection unavailability does not affect Emit gates

- **WHEN** the collection repository is unavailable and Emit's other declared prerequisites are present
- **THEN** Emit's package integration checks run from fixtures without contacting the collection

#### Scenario: An Emit package-contract regression fails locally

- **WHEN** Emit can no longer install or update a valid fixture package or resolve its installed library
- **THEN** Emit's required checks fail with the affected operation and expected and actual result

### Requirement: A scaled regression input is sized by the bound it proves

A regression check whose input is scaled to cross a compiler or runtime limit SHALL derive its size
from that limit, with a stated margin, rather than from a fixed number. Its size SHALL still exceed
the limit, so the check fails on the defect it guards. Shrinking such an input SHALL keep every
assertion, host, and negative control, and SHALL NOT be reported as an equal-coverage speedup.

#### Scenario: The input follows the limit

- **WHEN** the macro depth limit is read from the compiler source and is 1,000
- **THEN** the expansion-depth check uses 2,000 sibling macro uses at top level and 2,000 in a body,
  and it would use 4,000 of each if the limit became 2,000

#### Scenario: The guarded defect still fails the check

- **WHEN** sibling macro uses are counted toward the depth limit, as before issue #227 was fixed
- **THEN** the expansion-depth check fails, because its sibling count exceeds the limit

#### Scenario: The reduction is reported as a smaller input

- **WHEN** a change reduces a scaled input and reports the suite's new duration
- **THEN** the report names the old and new input sizes, separately from any faster execution of
  equal inputs

### Requirement: Independent CI proofs run concurrently

When a CI run requires both the source-consistency proof and the independent-host proof, they
SHALL run on separate runners at the same time, not one after the other. The required-validation
result SHALL fail if either proof fails and SHALL count a skipped part only when the plan did not
select it.

#### Scenario: Both proofs are selected

- **WHEN** a release pull request selects source consistency, source units, and full reference
  verification
- **THEN** source consistency runs on one runner and units with reference on another, and both
  results are uploaded

#### Scenario: One proof fails

- **WHEN** the reference part fails and the source part passes
- **THEN** required validation fails and names the verification job

#### Scenario: Only one proof is selected

- **WHEN** a plan selects source consistency but no units or reference suites
- **THEN** the other part performs no proof steps, and required validation passes on the source
  result alone

### Requirement: Native suites are scheduled longest first

The native test runner SHALL start suites in descending order of their recorded expected
duration, and SHALL start a suite with no recorded duration before every suite that has one. The
schedule SHALL change only start order: the selected suites, their isolation, their outcomes, and
the report's suite order SHALL be the same as under any other order.

#### Scenario: The longest suite starts first

- **WHEN** a profile is run with more than one worker, and its suites include the one with the
  longest recorded duration
- **THEN** that suite is among the first suites started, not left to start after shorter ones

#### Scenario: A new suite has no recorded duration

- **WHEN** a suite is added to the registry without a recorded duration
- **THEN** it starts before the suites that have one, and the run still selects and reports it

#### Scenario: Order does not change results

- **WHEN** the same profile runs once in registry order and once longest first
- **THEN** both runs select the same suites, report them in registry order, and agree on every
  suite's outcome

### Requirement: Native CI cells use measured worker counts

Each native CI cell SHALL run its suites on a worker count set per runner in the workflow, three
on `macos-15` and on `ubuntu-24.04`, with each suite's child commands on one job. A count above two
SHALL be adopted only when CI runs at it pass in every cell without a suite timeout and every cell
on that runner has a lower mean test time than at two workers. A cell's profile and coverage SHALL
NOT change with its worker count.

#### Scenario: A cell sizes its workers

- **WHEN** the native matrix runs on Ubuntu and on macOS
- **THEN** the macOS and Ubuntu cells each run three suites at a time, and each report records
  the worker count it used

#### Scenario: A count that does not pay is not adopted

- **WHEN** CI runs at a higher worker count pass but leave one of a runner's cells with a mean
  test time no lower than its mean at two workers
- **THEN** that runner keeps two workers, and the measurement and decision are recorded

#### Scenario: Coverage is the same at the new worker count

- **WHEN** a release pull request runs the native matrix at the new worker counts
- **THEN** every cell runs the same profile and suites it ran at two workers, including full
  regression on LLVM 22

### Requirement: Proof reuse and its policy checks run on Python 3.13 and 3.15

The CI proof-reuse command and its lightweight proof-reuse, policy, bundle, and
change-classification checks SHALL run with Python 3.13 and Python 3.15.

#### Scenario: The CI proof-reuse command starts

- **WHEN** the command receives a valid CI plan on either interpreter
- **THEN** it emits the resulting plan on stdout and applies the same reuse eligibility and fallback rules

#### Scenario: A developer previews the proof-reuse plan

- **WHEN** a developer requests a dry run for a commit with a first parent on either interpreter
- **THEN** the command classifies that diff and emits a plan on stdout

#### Scenario: Lightweight validation exercises the policy fixtures

- **WHEN** the proof-reuse, policy, bundle, and change-classification suites run on either interpreter
- **THEN** fixture imports succeed and the suites run their existing assertions
