# time-library Specification

## Purpose

Defines the R7RS-small `(scheme time)` standard library: its exports, the clocks behind
them, and identical behavior on every execution path.

## Requirements

### Requirement: The time standard library

Emit SHALL provide an ordinary, explicitly imported `(scheme time)` library exporting
`current-second`, `current-jiffy`, and `jiffies-per-second`. It SHALL NOT be auto-imported, and
SHALL resolve through the same build, install, and manifest discovery as the other standard
libraries.

#### Scenario: The library is unbound without its import

- **WHEN** a program that imports only `(scheme base)` calls `(current-jiffy)`
- **THEN** compilation reports `current-jiffy` as an unbound variable

#### Scenario: The library imports from an installed prefix

- **WHEN** an installed Emit compiles a program importing `(scheme time)` from a directory with no
  project manifest
- **THEN** every export resolves through the installed standard-library manifest and the program
  runs

### Requirement: current-jiffy is a monotonic exact count

`current-jiffy` SHALL return an exact nonnegative integer from a clock that never decreases within
one process, unaffected by changes to the wall clock. `jiffies-per-second` SHALL return the exact
integer `1000000000`, and SHALL return the same value on every call.

#### Scenario: Elapsed jiffies measure elapsed time

- **WHEN** a program records `(current-jiffy)`, loops until `(current-second)` has advanced by
  at least 0.2, then records `(current-jiffy)` again
- **THEN** both values are exact integers, the second is not less than the first, and their
  difference divided by `(jiffies-per-second)` is between 0.1 and 10

#### Scenario: Successive reads never decrease

- **WHEN** a program reads `(current-jiffy)` 100000 times in a loop
- **THEN** no read is less than the read before it

### Requirement: current-second is wall-clock time in seconds

`current-second` SHALL return an inexact real number of seconds since the POSIX epoch, with a
fractional part, derived from the system's real-time clock. R7RS specifies TAI; Emit SHALL
document that it returns POSIX (UTC-based) time, as is common practice.

#### Scenario: current-second agrees with the system clock

- **WHEN** a program writes `(current-second)` and the test compares it with the host's `date +%s`
  read at the same moment
- **THEN** the value is inexact and within 5 seconds of the host's epoch seconds

### Requirement: Time procedures behave identically on every execution path

`(scheme time)` SHALL be importable and SHALL satisfy the requirements above under `emit run`,
`emit repl`, and a standalone executable from `emit build`, with no network access or extra
link inputs.

#### Scenario: A built executable keeps time without Emit present

- **WHEN** a program that prints whether `(current-jiffy)` is an exact integer and whether
  `(current-second)` is inexact is built with `emit build` and run with Emit's environment
  variables unset
- **THEN** it prints the same results as the same program under `emit run` and `emit repl`
