## ADDED Requirements

### Requirement: Fixed parameters beyond the pinned arity arrive through overflow

When a unit is compiled at a pinned closure arity `K` (library, REPL, and baked units), a procedure
with more than `K` fixed parameters SHALL compile, and the callee SHALL bind parameters `K` and above
from the `overflow` vector, in order. Its entry arity check SHALL be unchanged. Calls passing at most
`K` arguments SHALL keep `ptr null` overflow and allocate nothing.

#### Scenario: A nine-parameter library procedure binds every parameter

- **WHEN** a library compiled at `K` = 8 defines `(define (f a b c d e g h i j) (list a i j))` and a
  program calls `(f 1 2 3 4 5 6 7 8 9)`
- **THEN** the result is `(1 8 9)`

#### Scenario: Overflow parameters survive a tail call and a rest list

- **WHEN** a library procedure with ten fixed parameters and a rest parameter is called with twelve
  arguments, and passes its ninth and tenth parameters and its rest list to itself in a tail call
  that terminates on the second iteration
- **THEN** both iterations see the correct ninth and tenth parameters and the two-element rest list

#### Scenario: The wrong argument count past K is an arity error

- **WHEN** a nine-parameter library procedure is called with eight or ten arguments
- **THEN** the call reports an arity error, as it would for a procedure within `K`

#### Scenario: Calls within K stay allocation-free

- **WHEN** the IR for a library call passing eight or fewer arguments is inspected
- **THEN** it passes `ptr null` as `overflow` and contains no overflow allocation
