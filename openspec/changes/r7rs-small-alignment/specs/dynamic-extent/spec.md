# Spec Delta

## MODIFIED Requirements

### Requirement: Parameter objects and parameterize

The language SHALL provide `make-parameter`, returning a **parameter object**: a procedure that,
called with zero arguments, returns the parameter's current value. `make-parameter` SHALL accept an
optional **converter** procedure, applied to the initial value and to every value subsequently bound.

The language SHALL provide `parameterize`, binding one or more parameter objects to new values for
the dynamic extent of its body and restoring the previous values on exit. Restoration SHALL occur on
**every** exit, including an escape and an unhandled raise, on the same terms as `dynamic-wind`.

The procedure `parameterize` expands into SHALL be `with-parameters`, taking a list of parameter
objects, a list of values, and a thunk — a declared **extension** exported by `(emit base)`, not by `(scheme base)` (R7RS has no name
for it). The restoration logic SHALL live in exactly one place. `parameterize` SHALL keep working in
a program or library that imports only `(scheme base)`, because its expansion resolves
`with-parameters` in the library that defines the macro and not in the importer.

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
