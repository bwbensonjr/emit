# Spec Delta

## ADDED Requirements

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
