# Spec Delta

## ADDED Requirements

### Requirement: Exact expt returns every result inside the fixnum range

An exact `expt` with a non-negative exact integer exponent SHALL return its exact result whenever
that result lies in the fixnum range [−2^60, 2^60−1]. Computing it SHALL NOT raise the overflow
diagnostic for an intermediate value the result does not need. A result outside the range SHALL
still raise the overflow diagnostic.

#### Scenario: Exact powers that fit the fixnum range are returned

- **WHEN** a program evaluates `(expt 2 32)`, `(expt 2 59)`, `(expt -2 59)`, `(expt 10 18)`, and
  `(expt 3 37)`
- **THEN** the results are the exact `4294967296`, `576460752303423488`,
  `-576460752303423488`, `1000000000000000000`, and `450283905890997363`

#### Scenario: The first power past the fixnum range traps

- **WHEN** a program evaluates `(expt 2 60)` or `(expt 10 19)` with no enclosing guard
- **THEN** each aborts via the fixnum-overflow diagnostic, since `2^60` is one past the largest
  fixnum `1152921504606846975`

#### Scenario: The inexact path is unchanged

- **WHEN** a program evaluates `(expt 2.0 10)` and `(expt 2 -1)`
- **THEN** the results are the flonums `1024.0` and `0.5`
