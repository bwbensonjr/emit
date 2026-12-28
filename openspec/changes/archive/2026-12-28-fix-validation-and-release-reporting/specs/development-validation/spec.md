# Development Validation Delta

## ADDED Requirements

### Requirement: Proof reuse and its policy checks run on Python 3.13 and 3.15

The CI proof-reuse command and its lightweight proof-reuse, policy, bundle, and change-classification checks SHALL run with Python 3.13 and Python 3.15.

#### Scenario: The CI proof-reuse command starts

- **WHEN** the command receives a valid CI plan on either interpreter
- **THEN** it emits the resulting plan on stdout and applies the same reuse eligibility and fallback rules

#### Scenario: A developer previews the proof-reuse plan

- **WHEN** a developer requests a dry run for a commit with a first parent on either interpreter
- **THEN** the command classifies that diff and emits a plan on stdout

#### Scenario: Lightweight validation exercises the policy fixtures

- **WHEN** the proof-reuse, policy, bundle, and change-classification suites run on either interpreter
- **THEN** fixture imports succeed and the suites run their existing assertions
