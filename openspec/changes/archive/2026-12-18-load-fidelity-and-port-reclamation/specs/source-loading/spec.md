# Spec Delta

## ADDED Requirements

### Requirement: Consecutive loaded definitions compile as one unit

`load` SHALL compile each maximal run of consecutive top-level definitions (`define`, `define-values`, `define-record-type`, `define-syntax`) as one unit, as a top-level `begin` is compiled, so definitions in a run may refer to each other in either order. Every other form SHALL be compiled and run alone, in file order, after every earlier form has run. Each form in a run SHALL keep its own source location for diagnostics.

#### Scenario: Mutually recursive procedures load as they run

- **WHEN** a file defines `(define (f x) (g x))`, then `(define (g x) (* x 2))`, then evaluates `(display (f 3))`, and the REPL loads it
- **THEN** it prints `6`, the same output `emit run` produces for that file, and no unbound-variable error is reported

#### Scenario: A non-definition form ends a run

- **WHEN** a loaded file defines `f` calling `g`, then evaluates an expression, then defines `g`
- **THEN** the first run, containing only `f`, is reported as an unbound reference to `g`, exactly as before this change, and no later form runs

#### Scenario: A load inside a file takes effect before the next form compiles

- **WHEN** a loaded file calls `(load "helpers.scm")` and its next form is a definition that uses a procedure `helpers.scm` defines
- **THEN** the helper file has been loaded before that definition is compiled, and the definition succeeds

#### Scenario: A procedure in a run reports its own line

- **WHEN** a run of definitions spans several lines, and a procedure defined on line 3 of that run later fails with a runtime error
- **THEN** the diagnostic names the procedure as defined at that file's line 3, not at the line where the run begins

#### Scenario: Redefinition across reloads keeps the earlier value

- **WHEN** one loaded file defines `evolving-proc` returning `10`, and a second loaded file contains `(define saved-proc evolving-proc)` followed by `(define evolving-proc (lambda () 20))`
- **THEN** `(list (saved-proc) (evolving-proc))` evaluates to `(10 20)`

### Requirement: A load failure names each file once

The message of an error propagated by `load` SHALL carry the `load: <path>: ` prefix exactly once for each load the failure passes through, outermost first. A failure inside a nested load SHALL therefore name the outer file and then the file that failed, each once. A reader error already located as `<path>:<line>:<col>` SHALL keep that location and gain no second copy of the path.

#### Scenario: A compile error names the file once

- **WHEN** the REPL loads `bad.scm`, whose only form is `(define (f x) (undefined-helper x))`, and `undefined-helper` is not defined anywhere
- **THEN** the reported message is `load: bad.scm: ` followed by the compiler's unbound-variable message, and `load: bad.scm:` appears in it exactly once

#### Scenario: A nested failure names each file once

- **WHEN** `outer.scm` loads `inner.scm`, a form in `inner.scm` fails to compile, and a caller guards `(load "outer.scm")`
- **THEN** the caught message begins `load: outer.scm: load: inner.scm: `, and neither prefix is repeated

## MODIFIED Requirements

### Requirement: Failure stops loading and preserves completed effects

Missing files, reader errors, compile errors, and runtime exceptions SHALL stop the current load and propagate a catchable error naming the file. Earlier completed effects SHALL remain; later forms SHALL not execute. Loader-owned resources and nested contexts SHALL be restored. A caught failure SHALL leave the host usable for subsequent loads and REPL forms.

A compile error in a run of definitions SHALL prevent every form of that run from running.

#### Scenario: Error after an effect

- **WHEN** a file increments a counter, raises an error, and then increments it again
- **THEN** the caller can catch the error, the counter has increased once, and a later valid load succeeds

#### Scenario: Reader error after completed forms

- **WHEN** a valid side-effecting form precedes malformed source
- **THEN** its effect occurs before the reader error is raised and no subsequent form executes

#### Scenario: A compile error in a run discards that run

- **WHEN** a file displays `before`, then defines `a`, then defines `b` with a reference to an undefined name
- **THEN** `before` is displayed, the compile error is raised naming the file, and `a` is not defined in the session
