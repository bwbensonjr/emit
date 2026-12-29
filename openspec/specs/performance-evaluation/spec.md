# performance-evaluation Specification

## Purpose

Define reproducible performance investigations that connect observed costs to generated code and controlled experiments, allowing maintainers and agents to compare alternatives without weakening correctness.

## Requirements

### Requirement: Investigations identify reproducible inputs and execution conditions

Performance reports SHALL identify source revisions and dirty inputs, fixture hashes, correctness oracles, platform, toolchain, compiler/linker options, execution path, and cache state. They SHALL provide reproduction commands and distinguish compilation, startup, execution, and output costs where relevant. Missing provenance SHALL be explicit.

#### Scenario: Another maintainer repeats a comparison

- **WHEN** a performance comparison is published
- **THEN** its versioned fixtures, build commands, settings, and expected results allow both sides to be reconstructed without retained temporary files
- **AND** unavailable historical evidence is identified rather than treated as verified

### Requirement: Measurements retain samples and isolate the claimed cause

Comparisons SHALL preserve raw samples, sample order, warm-up policy, and median and spread. They SHALL use alternating or randomized paired runs, validate results, and distinguish elapsed time, process CPU, allocation volume, collection activity, resident memory, and artifact size. Unavailable metrics SHALL be marked unavailable, never inferred from another metric.

#### Scenario: A release changes both a representation and its printing

- **WHEN** an investigation attributes a slowdown to printing
- **THEN** controlled workloads separate printing from representation/traversal costs before causal attribution
- **AND** background contention and insufficient resolution are recorded as limitations

### Requirement: Generated-code evidence tests a stated hypothesis

Each evaluated optimization SHALL state its predicted mechanism and affected workloads before comparison. Reports SHALL connect the relevant source operation to emitted IR, optimized IR, and final machine code where applicable, showing surviving calls, allocations, checks, or dependencies. Artifact differences alone SHALL NOT establish an execution speedup.

#### Scenario: An indirect call disappears without a timing benefit

- **WHEN** a candidate removes a call in generated code but the timing comparison is inconclusive
- **THEN** the report records the code change and inconclusive timing separately
- **AND** does not claim a measured speedup

### Requirement: Alternatives have explicit acceptance and rejection evidence

Investigations SHALL compare the baseline with focused alternatives using equivalent work and preserved correctness. Acceptance criteria SHALL be declared before candidate timing and cover the intended benefit, unaffected controls, memory, size, and complexity. Rejected and inconclusive experiments SHALL retain their evidence and rationale; unstable timing SHALL NOT become a mandatory CI gate.

#### Scenario: A faster candidate retains excessive memory

- **WHEN** a candidate improves throughput but exceeds the declared retention or complexity budget
- **THEN** the report records the trade-off and rejects it or explicitly revises the design before acceptance

### Requirement: Maintainers and agents share one evaluation process

The repository SHALL provide a documented investigation process, a reusable report template, executable writer fixtures and measurement tooling, and a repository agent skill that follows that process. The skill SHALL reference the documentation rather than maintain a separate methodology. Tool narration and machine data SHALL follow the existing output convention.

#### Scenario: A maintainer investigates without an agent

- **WHEN** the maintainer follows the documented writer investigation commands
- **THEN** the fixtures, samples, correctness checks, and report can be produced without invoking the skill

#### Scenario: An agent investigates a later issue

- **WHEN** the performance evaluation skill is invoked
- **THEN** it uses the shared process and template, labels uncertainty, and selects validation according to the changed inputs

### Requirement: Open performance work is tracked in GitHub Issues

The repository SHALL use GitHub Issues as the source of truth for open speed, memory, binary-size, and related resource or build-time work. Contributor guidance SHALL explain how to find, file, and update that work. Issues SHALL describe the observed symptom, available reproduction steps and evidence, and the remaining work or question.

#### Scenario: An investigation identifies follow-up work

- **WHEN** a performance evaluation identifies actionable follow-up work
- **THEN** the finding is tracked in a labeled GitHub issue, reusing an issue that already covers its scope
- **AND** the issue links to any checked-in evidence and distinguishes measurements from hypotheses

#### Scenario: Implementation addresses only part of an issue

- **WHEN** an OpenSpec change starts work on a tracked finding
- **THEN** the change and issue link to one another
- **AND** a partial fix records the remaining scope in an open issue
- **AND** the fixing pull request uses a closing reference for each issue whose tracked scope it resolves

### Requirement: Migrated performance findings retain their evidence

The repository SHALL retain the existing performance document anchors and historical evidence. Each migrated finding SHALL link to the issue covering its open scope or record why it was left as history. The document SHALL link to the open performance issue list for current status.

#### Scenario: An entry contains a shipped fix and unresolved work

- **WHEN** a backlog entry contains a resolved measurement or optimization and an actionable remaining concern
- **THEN** the entry retains its evidence and links to an issue scoped to the remaining concern
- **AND** that issue links back to the entry

#### Scenario: A historical finding has no actionable remainder

- **WHEN** triage verifies that an entry is resolved, superseded, or deliberately declined
- **THEN** the document preserves the finding and its disposition without adding an open issue for it

### Requirement: JIT startup attribution accounts for the whole command

A startup investigation SHALL reconcile end-to-end wall and process CPU differences with measured phases through guest entry and exit. It SHALL report unexplained time and verify any claimed recovery with uninstrumented binaries.

#### Scenario: Guest compilation time is unchanged

- **WHEN** `emit run -O2` slows down while guest compilation timings remain stable
- **THEN** the report separates front-end, JIT setup, baked library loading and initialization, guest work and shutdown costs
- **AND** compares packed and page-based execution under equivalent cache conditions

### Requirement: Application traversal and renderer retention are attributed independently

Reports attributing application overhead to optional renderers SHALL distinguish traversal CPU and allocation, registration, callback execution and linked code size. They SHALL identify retained symbols and their reachability and include an application-free control.

#### Scenario: A renderer is retained but never called

- **WHEN** a tensor workload registers a renderer and completes without rendering
- **THEN** the report compares equivalent traversal with registration disabled and with a separate active rendering case
- **AND** reports bytes retained through registration separately from any measured execution cost and states which component owns each finding
