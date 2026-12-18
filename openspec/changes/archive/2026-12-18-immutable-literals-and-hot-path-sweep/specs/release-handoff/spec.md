# Spec Delta

## MODIFIED Requirements

### Requirement: Preflight reports stage-specific readiness before any handoff write

Before writing, the handoff SHALL check base freshness, task completion against recorded
evidence, specification conflicts, version advancement over every existing release tag, a
matching nonempty changelog section, and bootstrap obligations. Each failed check SHALL be named
with its stage and a corrective action, and SHALL stop the handoff. Task completion SHALL count
only task-list checkboxes; a bullet that begins with a Markdown link is not a task.

#### Scenario: Tasks are incomplete

- **WHEN** the named change has unchecked tasks
- **THEN** preflight fails at the implementation stage, lists the unchecked tasks, and commits nothing

#### Scenario: Checked tasks lack evidence

- **WHEN** every task is checked but a required validation has no recorded passing result for the current inputs
- **THEN** preflight reports the missing evidence instead of treating checked boxes as proof

#### Scenario: A concurrent version merged first

- **WHEN** another pull request has released the same or a higher version since this branch was cut
- **THEN** preflight fails at the version stage, names the conflicting tag, and asks for a higher version and changelog heading

#### Scenario: A delta conflicts with the main specification

- **WHEN** a modified requirement in the change no longer matches the main specification it rewrites
- **THEN** the handoff stops before archive and names the requirement and the divergent scenarios or prose

#### Scenario: Bootstrap output is stale

- **WHEN** the diff changes a compiler input and the committed bootstrap does not correspond to the current source
- **THEN** preflight fails at the bootstrap stage and names `make regen` and the source check as the remedy

#### Scenario: A linked evidence bullet is not a task

- **WHEN** every task in the change is checked and its task file also contains
  `- [Native evidence](https://example.com/run): passed`
- **THEN** the task check passes, agreeing with `openspec instructions apply`, and the link is not
  reported as an unchecked task

#### Scenario: Unknown checkbox markers are still rejected

- **WHEN** a task file contains `- [ ] pending`, `- [~] partial`, and `- [x] done`
- **THEN** the task check fails and reports the first two as unchecked
