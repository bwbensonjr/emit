## ADDED Requirements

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
