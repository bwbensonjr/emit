# Spec Delta

## ADDED Requirements

### Requirement: A REPL session has a small set of interactive procedures without an import

A session started with the prelude SHALL import a declared, documented set of interactive
procedures at startup, as if each had been typed as an import before the first prompt. The set is
`load` from `(scheme load)`. No other execution path or context SHALL receive the set: they
require the usual import. `--no-prelude` SHALL skip it.

#### Scenario: load works at the first prompt

- **WHEN** a session started with no options evaluates `(load "defs.scm")` as its first form, where
  `defs.scm` defines `greeting`, and then evaluates `greeting`
- **THEN** the file loads and the second form prints the value `defs.scm` defined

#### Scenario: Only the declared procedures are added

- **WHEN** a session started with no options references `read` or `open-input-file`, which
  `(scheme load)`'s own dependencies define
- **THEN** each is reported as an unbound variable, as it was before this change

#### Scenario: An explicit import of (scheme load) changes nothing

- **WHEN** a session evaluates `(import (scheme load))` and then calls `load`
- **THEN** the import succeeds without a conflict diagnostic and `load` behaves as before

#### Scenario: A session definition replaces the implicit load

- **WHEN** a session evaluates `(define (load f) (list 'mine f))` and then `(load "x")`
- **THEN** the result is `(mine "x")` and no file is read

#### Scenario: --no-prelude leaves load unbound

- **WHEN** `emit repl --no-prelude` evaluates a form that references `load`
- **THEN** the form reports `load` as an unbound variable, as it did before this change

#### Scenario: Batch programs still require the import

- **WHEN** an `emit run` or `emit build` program that imports only `(scheme base)` calls `load`
- **THEN** compilation reports `load` as an unbound variable

#### Scenario: A file loaded by emit run still requires the import

- **WHEN** an `emit run` program imports `(scheme load)` and loads a file that calls `load`
  without importing `(scheme load)` itself
- **THEN** the load fails with a catchable error reporting `load` as an unbound variable, because
  the `emit run` interaction scope is not a REPL session

### Requirement: A missing interactive library does not prevent a session from starting

If a library supplying the REPL's interactive procedures cannot be resolved, registered, or
initialized at startup, the session SHALL warn on standard error at every verbosity, naming the
library, and SHALL continue to the first prompt with the standard library in scope and that
library's procedures unbound.

#### Scenario: An unresolvable (scheme load) warns and continues

- **WHEN** a session starts where no library provider supplies `(scheme load)`
- **THEN** standard error carries a warning naming `(scheme load)`, the prompt appears, and
  `(+ 1 2)` evaluates to `3`

#### Scenario: The implicit import is narrated at verbose verbosity

- **WHEN** a session starts at `EMIT_VERBOSITY=verbose` and again at default verbosity
- **THEN** the verbose run names the implicit `(scheme load)` import on standard error, the default
  run does not, and neither writes it to standard output
