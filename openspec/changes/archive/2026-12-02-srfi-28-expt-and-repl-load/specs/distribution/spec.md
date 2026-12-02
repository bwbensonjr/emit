# Spec Delta

## MODIFIED Requirements

### Requirement: Selected SRFIs ship as optional ordinary libraries

Emit SHALL ship `(srfi 1)`, `(srfi 2)`, `(srfi 8)`, `(srfi 27)`, `(srfi 28)`, `(srfi 227)`, and the documented
`(srfi 64)` and `(srfi 132)` ports as ordinary sources under `lib/srfi/`. They SHALL be available
through existing checkout and installed conventional roots, loaded through
explicit imports, and excluded from the baked and implicit import sets.
Project providers SHALL retain precedence over installed copies.

#### Scenario: An installed program needs no test-fixture path

- **WHEN** an installed Emit runs, builds, or interactively imports a program using
  the shipped SRFIs from an unrelated directory with no custom SRFI roots
- **THEN** each library and dependency resolves through installed providers and
  works without `test/snow`, a checkout, or network access

#### Scenario: Checkout sources use the same conventional layout

- **WHEN** a command runs in the checkout or uses its manifest's conventional root
- **THEN** SRFI imports resolve from `lib/srfi/` and do not require fixture paths

#### Scenario: Unused SRFIs add no session or executable payload

- **WHEN** a program or session never imports a SRFI directly or transitively
- **THEN** the SRFI is neither compiled, registered, initialized, nor linked merely
  because its source is installed
- **AND** the session gains none of its public bindings

#### Scenario: A project overrides an installed SRFI

- **WHEN** an exact project entry or an earlier project root supplies a non-baked SRFI
- **THEN** that provider is selected ahead of the installed copy on every command

#### Scenario: Availability is queried through the library resolver

- **WHEN** a program tests `(library (srfi 64))` with installed providers enabled
- **THEN** it observes the same selected provider as an import
- **AND** shipping these sources does not add new global SRFI feature identifiers

#### Scenario: SRFI 132 resolves with its SRFI 27 dependency

- **WHEN** an installed Emit builds a program that imports only `(scheme base)` and `(srfi 132)`
- **THEN** `(srfi 132)` and the `(srfi 27)` it imports resolve from the installed providers and
  the executable runs

#### Scenario: SRFI 28 resolves from the installed providers

- **WHEN** an installed Emit runs, builds, and interactively imports a program that imports
  `(scheme base)`, `(scheme write)`, and `(srfi 28)` from an unrelated directory
- **THEN** `(srfi 28)` resolves from the installed providers and `format` works on each command
