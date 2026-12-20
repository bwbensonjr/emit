# Spec Delta

## ADDED Requirements

### Requirement: Simplify finds a binding's uses without re-walking its scope

The simplify pass SHALL determine how a bound name occurs without walking that binding's whole
scope again for each binding. A program's top-level forms, each a nested binding, and its
definitions, one group of bindings, SHALL be simplified in time roughly linear in their number.
This SHALL NOT change which bindings the pass inlines, propagates, or drops, or the intermediate
language it produces.

#### Scenario: Doubling top-level forms roughly doubles simplify time

- **WHEN** programs of 2,000 and then 4,000 top-level uses of a one-step macro are compiled
- **THEN** the time spent in the simplify pass grows roughly linearly with the number of forms

#### Scenario: Doubling definitions roughly doubles simplify time

- **WHEN** programs of 2,000 and then 4,000 one-line procedure definitions are compiled
- **THEN** the time spent in the simplify pass grows roughly linearly with the number of
  definitions

#### Scenario: Output is unchanged

- **WHEN** the same program is compiled by the compiler before and after this requirement is met
- **THEN** the emitted IR is byte-identical, for a corpus that includes the demo programs, large
  top-level and definition fixtures, and the compiler's own source

#### Scenario: Shadowing still hides a binding

- **WHEN** a group binds `x` and an inner `lambda`, `let`, or `letrec` rebinds `x`
- **THEN** occurrences under the inner binder do not count as uses of the outer `x`, as before

#### Scenario: Inlining that creates self-reference is still detected

- **WHEN** a `letrec` binds `f` and `g`, `f` is called once from `g`'s body and is inlined there,
  and the inlined body calls `g`
- **THEN** `g` is treated as self-referencing and is not inlined, as before

### Requirement: Front-end passes do not rescan a large body per binding or form

The front end SHALL NOT rescan a whole body or program once per binding or per form where one
pass, a set, or an index gives the same answer. This covers `letrec` classification in
`convert-assignments`, top-level effect naming in `collect-toplevel`, and expander lookups in a
body's environment. It SHALL NOT change the intermediate language or IR the compiler produces.

#### Scenario: A large test group classifies in linear time

- **WHEN** an SRFI 64 test group of 500 and then 1,000 tests is compiled
- **THEN** the time spent in `convert-assignments` grows roughly linearly with the number of tests

#### Scenario: Many top-level forms are named in linear time

- **WHEN** programs of 2,000 and then 4,000 top-level forms are compiled
- **THEN** the time spent in `collect-toplevel` grows roughly linearly with the number of forms

#### Scenario: A lookup index answers as the walk would

- **WHEN** an identifier is looked up in an environment whose binding list has been indexed, and
  an earlier binding of the same key shadows a later one
- **THEN** the lookup returns the earlier binding, the same row a walk of the list would return

#### Scenario: Output is unchanged by the front-end fixes

- **WHEN** the same program is compiled by the compiler before and after this requirement is met
- **THEN** the emitted IR is byte-identical, for the same corpus as the simplify requirement
