# Spec Delta

## MODIFIED Requirements

### Requirement: Parameter objects and parameterize

`make-parameter` SHALL return a parameter object, a procedure whose zero-argument call returns its
current value, and SHALL accept an optional converter applied to the initial value and to every
bound value. `parameterize` SHALL bind parameters for the dynamic extent of its body and restore
them on every exit, including an escape or a raise, as `dynamic-wind` does. It SHALL expand to the
extension `with-parameters`, exported by `(emit base)`, and SHALL work in code that imports only
`(scheme base)`.

#### Scenario: A parameter returns its value when called

- **WHEN** a program evaluates `(let ((p (make-parameter 10))) (p))`
- **THEN** the result is `10`

#### Scenario: parameterize binds for the dynamic extent and restores after

- **WHEN** a program evaluates
  `(let ((p (make-parameter 1))) (list (p) (parameterize ((p 2)) (p)) (p)))`
- **THEN** the result is `(1 2 1)`

#### Scenario: The converter is applied to the initial and bound values

- **WHEN** a program makes a parameter with a converter and reads it, then reads it inside a
  `parameterize`
- **THEN** both values are the converter's results, not the raw arguments

#### Scenario: An escape out of parameterize restores the previous value

- **WHEN** a program escapes via a continuation out of a `parameterize` body and then reads the
  parameter
- **THEN** the value read is the one in effect before the `parameterize`

#### Scenario: A parameter is callable like any accessor procedure

- **WHEN** a program passes a parameter object where a zero-argument procedure is expected and the
  receiver calls it
- **THEN** the parameter's current value is returned, so a parameter is substitutable for a plain
  accessor at the call site

#### Scenario: The binding procedure is callable directly

- **WHEN** a program calls `with-parameters` with a computed list of parameters and values and a
  thunk
- **THEN** the parameters hold those values for the thunk's dynamic extent and are restored on exit,
  identically to `parameterize`

#### Scenario: parameterize works under a standard-only import

- **WHEN** a program declares only `(import (scheme base))` and evaluates `(let ((p (make-parameter 1))) (parameterize ((p 2)) (p)))`
- **THEN** the result is `2`, and `with-parameters` is unbound in that program

## ADDED Requirements

### Requirement: Returning from a handler for raise raises a secondary exception

When a handler installed by `with-exception-handler` returns from a call caused by
`(raise obj)`, a secondary exception SHALL be raised in the handler's dynamic environment, the
environment in effect when the handler was installed. An enclosing `guard` or outer handler SHALL be
able to catch it. The process SHALL NOT trap unless no outer handler exists.
`raise-continuable` SHALL be unaffected.

#### Scenario: An outer guard catches the secondary exception

- **WHEN** a program evaluates `(guard (e (#t 'outer)) (with-exception-handler (lambda (x) 'ignored) (lambda () (+ 1 (raise 'an-error)))))`
- **THEN** the result is `outer`, and the handler ran exactly once

#### Scenario: The handler's side effects are visible

- **WHEN** the handler sets a flag before returning, as in the R7RS suite's `test-exception-handler-2`
- **THEN** the flag is set and the outer `guard` result is returned

#### Scenario: No outer handler aborts as before

- **WHEN** a handler returns from a `raise` with no enclosing `guard` or handler in a standalone program
- **THEN** the program terminates with a nonzero exit status and a diagnostic
