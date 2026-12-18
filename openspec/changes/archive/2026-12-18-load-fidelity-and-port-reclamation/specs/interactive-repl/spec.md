# Spec Delta

## ADDED Requirements

### Requirement: A group's redefinition starts from the value it redefines

When one top-level group (a top-level `begin`, or a run of definitions compiled together by `load`) defines a name the session already binds, the group's definition of that name SHALL hold the previous value until the group's own definition of it runs. Definitions in one group SHALL be able to refer to each other in either order. A name defined more than once in one group SHALL behave as one variable assigned in order.

#### Scenario: A group reads a name before redefining it

- **WHEN** `(define (ev) 10)` is entered, then `(begin (define saved ev) (define (ev) 20))`, then `(list (saved) (ev))`
- **THEN** the final form evaluates to `(10 20)`

#### Scenario: Mutually recursive definitions in a group

- **WHEN** `(begin (define (f x) (g x)) (define (g x) (* x 2)))` is entered, then `(f 3)`
- **THEN** the final form evaluates to `6`

#### Scenario: Redefining a group reaches the new definitions

- **WHEN** `(begin (define (f) (g)) (define (g) 1))` is entered, then `(begin (define (f) (g)) (define (g) 2))`, then `(f)`
- **THEN** the final form evaluates to `2`

#### Scenario: A name defined twice in a group is one variable

- **WHEN** `(begin (define x 1) (define y x) (define x 2))` is entered, then `(list y x)`
- **THEN** the final form evaluates to `(1 2)`

#### Scenario: Earlier forms keep what they captured

- **WHEN** `(define (g) 1)` and `(define (h) (g))` are entered as separate forms, then `(begin (define (g) 2))`, then `(h)`
- **THEN** the final form evaluates to `1`, as the existing redefinition rule requires for already-compiled forms
