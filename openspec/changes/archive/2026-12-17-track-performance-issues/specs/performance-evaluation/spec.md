# Spec Delta

## ADDED Requirements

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
