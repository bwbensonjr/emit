## ADDED Requirements

### Requirement: A library procedure accepts any number of fixed parameters

A procedure defined in a library SHALL accept the same fixed parameter counts as one defined in a
program, on `emit run`, `emit repl`, and `emit build`. Moving a definition from a program into a
library SHALL NOT make it fail to compile because of its arity.

#### Scenario: A nine-parameter procedure loads from a library on every path

- **WHEN** a library `(t nine)` exports `(define (f a b c d e g h i j) (+ a j))` and a program
  imports it and writes `(f 1 2 3 4 5 6 7 8 9)`
- **THEN** `emit run`, `emit repl`, and the executable from `emit build` each print `10`, and
  no path reports `definition arity exceeds REPL max`

#### Scenario: An exported many-parameter procedure is called directly and as a value

- **WHEN** a program calls a twelve-parameter library export directly, through `apply`, and through
  a variable holding it
- **THEN** all three calls return the same correct result
