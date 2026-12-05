# lazy-evaluation Specification

## Purpose

The R7RS-small `(scheme lazy)` library: promises created by `delay`, `delay-force`, and
`make-promise`, forced by `force`, with the iterative forcing that keeps lazy streams in bounded space.

## Requirements

### Requirement: The lazy standard library

Emit SHALL provide an ordinary importable `(scheme lazy)` library exporting exactly `delay`,
`delay-force`, `force`, `make-promise`, and `promise?`. Without the import these names SHALL be
unbound. The library SHALL work identically under the REPL, `emit run`, user-library artifacts, and
standalone executables.

#### Scenario: Names require the import

- **WHEN** a program that does not import `(scheme lazy)` references `force`
- **THEN** compilation reports `force` as unbound

#### Scenario: Same behavior on every path

- **WHEN** a program importing `(scheme lazy)` is run with `emit run` and built with `emit build`
- **THEN** both produce identical output

### Requirement: A promise is forced at most once

`delay` SHALL create a promise whose expression is evaluated by the first `force` and whose value is
cached for every later `force`. `promise?` SHALL recognize every promise and no other value.

#### Scenario: The body runs once

- **WHEN** a program forces `(delay (begin (set! n (+ n 1)) n))` twice, starting from `n` = 0
- **THEN** both forces return `1` and `n` is `1`

#### Scenario: Reentrant force uses the first value

- **WHEN** a promise's body forces the same promise recursively, as in the R7RS §4.2.5 example with `x` and `count`
- **THEN** `force` returns the value the R7RS example specifies (`6`)

### Requirement: delay-force iterates in bounded space

`delay-force` SHALL allow an iterative lazy algorithm to run in bounded space: forcing a chain of
`delay-force` promises SHALL NOT grow the control stack or retain the chain.

#### Scenario: A long delay-force loop completes

- **WHEN** a program forces `(define (loop n) (delay-force (if (= n 0) (delay 'done) (loop (- n 1)))))` with `n` = 1000000
- **THEN** the result is `done` and the program does not exhaust the stack

### Requirement: make-promise wraps a value

`(make-promise obj)` SHALL return a promise that forces to `obj`, and SHALL return `obj` unchanged
when `obj` is already a promise.

#### Scenario: make-promise is idempotent on promises

- **WHEN** a program evaluates `(force (make-promise 5))` and `(let ((p (delay 1))) (eq? p (make-promise p)))`
- **THEN** the results are `5` and `#t`
