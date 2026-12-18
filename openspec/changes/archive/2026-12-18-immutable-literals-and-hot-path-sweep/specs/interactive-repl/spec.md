# Spec Delta

## ADDED Requirements

### Requirement: A group assigns its new procedures before its other definitions run

In one top-level group (a top-level `begin`, or a run of definitions that `load` compiles together),
each name the session did not already bind to a value, defined once in the group by a
`lambda`-valued definition, SHALL be assigned before any other definition in the group runs. A
definition of a name already bound to a value, or of a name defined twice, SHALL keep its
source-order assignment.

#### Scenario: A value definition calls a later procedure

- **WHEN** `(begin (define a (f 1)) (define (f x) (+ x 1)))` is entered at the prompt, then `a`
- **THEN** the final form evaluates to `2`, the value `emit run` gives for the same definitions,
  and no `not a procedure` trap is reported

#### Scenario: A loaded run of definitions behaves the same

- **WHEN** the REPL loads a file containing `(define a (f 1))`, then `(define (f x) (+ x 1))`, then
  `(display a)`
- **THEN** it prints `2`, as `emit run` of that file does

#### Scenario: A lambda bound by a plain define is hoisted too

- **WHEN** `(begin (define a (f 1)) (define f (lambda (x) (* x 10))))` is entered, then `a`
- **THEN** the final form evaluates to `10`

#### Scenario: A redefined procedure still starts from the value it redefines

- **WHEN** `(define (ev) 10)` is entered, then `(begin (define saved ev) (define (ev) 20))`, then
  `(list (saved) (ev))`
- **THEN** the final form evaluates to `(10 20)`, as before this requirement

#### Scenario: A name defined twice keeps source order

- **WHEN** `(begin (define x 1) (define y x) (define x (lambda () 2)))` is entered, then `y`
- **THEN** the final form evaluates to `1`

#### Scenario: A non-lambda forward reference is unchanged

- **WHEN** `(begin (define a b) (define b 1))` is entered at the prompt
- **THEN** the session reports the same result it reported before this requirement
