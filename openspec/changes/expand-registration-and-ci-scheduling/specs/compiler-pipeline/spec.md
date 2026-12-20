## MODIFIED Requirements

### Requirement: Front-end passes do not rescan a large body per binding or form

The front end SHALL NOT rescan a whole body or program once per binding or per form where one
pass, a set, or an index gives the same answer. This covers `letrec` classification in
`convert-assignments`, top-level effect naming in `collect-toplevel`, and the expander's lookups
and definition registration in a body. It SHALL NOT change the intermediate language or IR the
compiler produces.

#### Scenario: A large test group classifies in linear time

- **WHEN** an SRFI 64 test group of 500 and then 1,000 tests is compiled
- **THEN** the time spent in `convert-assignments` grows roughly linearly with the number of tests

#### Scenario: Many top-level forms are named in linear time

- **WHEN** programs of 2,000 and then 4,000 top-level forms are compiled
- **THEN** the time spent in `collect-toplevel` grows roughly linearly with the number of forms

#### Scenario: Many definitions expand in linear time

- **WHEN** programs of 2,000 and then 4,000 one-line top-level definitions are compiled
- **THEN** the time spent in expansion grows roughly linearly with the number of definitions

#### Scenario: Duplicate definitions are still rejected

- **WHEN** a body defines the same name twice, or a library body binds one name with both
  `define` and `define-syntax`
- **THEN** expansion reports the same error, naming the same identifier, as before this
  requirement was met

#### Scenario: A lookup index answers as the walk would

- **WHEN** an identifier is looked up in an environment whose binding list has been indexed, and
  an earlier binding of the same key shadows a later one
- **THEN** the lookup returns the earlier binding, the same row a walk of the list would return

#### Scenario: Output is unchanged by the front-end fixes

- **WHEN** the same program is compiled by the compiler before and after this requirement is met
- **THEN** the emitted IR is byte-identical, for the same corpus as the simplify requirement
