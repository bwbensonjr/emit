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
