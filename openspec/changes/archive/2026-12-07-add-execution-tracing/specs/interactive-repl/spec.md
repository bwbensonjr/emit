# Spec Delta

## MODIFIED Requirements

### Requirement: A REPL session has a small set of interactive procedures without an import

A session started with the prelude SHALL import a declared, documented set of interactive
procedures at startup, as if each had been typed as an import before the first prompt. The set is
`load` from `(scheme load)`, and `trace` and `untrace` from `(emit trace)`. No other execution path
or context SHALL receive the set: they require the usual import. `--no-prelude` SHALL skip it.

#### Scenario: load works at the first prompt

- **WHEN** a session started with no options evaluates `(load "defs.scm")` as its first form, where
  `defs.scm` defines `greeting`, and then evaluates `greeting`
- **THEN** the file loads and the second form prints the value `defs.scm` defined

#### Scenario: trace works at the prompt without an import

- **WHEN** a session started with no options evaluates `(define (sq n) (* n n))`, then
  `(trace sq)`, then `(sq 3)`
- **THEN** standard error carries the trace lines `|(sq 3)` and `|9`, and the session prints `9`

#### Scenario: Only the declared procedures are added

- **WHEN** a session started with no options references `read` or `open-input-file`, which
  `(scheme load)`'s own dependencies define, or `trace-lambda` or `trace-procedure`, which
  `(emit trace)` exports outside the set
- **THEN** each is reported as an unbound variable

#### Scenario: An explicit import of (scheme load) changes nothing

- **WHEN** a session evaluates `(import (scheme load))` and then calls `load`
- **THEN** the import succeeds without a conflict diagnostic and `load` behaves as before

#### Scenario: An explicit import of (emit trace) adds the rest of the library

- **WHEN** a session evaluates `(import (emit trace))` and then uses `trace-lambda` and `trace`
- **THEN** the import succeeds without a conflict diagnostic and both work

#### Scenario: A session definition replaces the implicit load

- **WHEN** a session evaluates `(define (load f) (list 'mine f))` and then `(load "x")`
- **THEN** the result is `(mine "x")` and no file is read

#### Scenario: --no-prelude leaves load unbound

- **WHEN** `emit repl --no-prelude` evaluates a form that references `load` or `trace`
- **THEN** the form reports that name as an unbound variable

#### Scenario: Batch programs still require the import

- **WHEN** an `emit run` or `emit build` program that imports only `(scheme base)` calls `load`
  or uses `trace`
- **THEN** compilation reports that name as unbound

#### Scenario: A file loaded by emit run still requires the import

- **WHEN** an `emit run` program imports `(scheme load)` and loads a file that calls `load`
  without importing `(scheme load)` itself
- **THEN** the load fails with a catchable error reporting `load` as an unbound variable, because
  the `emit run` interaction scope is not a REPL session
