# runtime-evaluation Specification

## Purpose

The R7RS-small `(scheme eval)` and `(scheme repl)` libraries. This capability says which execution
paths provide runtime evaluation, through the in-process compiler. It also says how a standalone
executable refuses runtime evaluation at build time without linking the compiler.

## Requirements

### Requirement: The eval and repl standard libraries

Emit SHALL provide `(scheme eval)`, exporting `environment` and `eval`, and `(scheme repl)`,
exporting `interaction-environment`. Without the import these names SHALL be unbound.

#### Scenario: Names require the import

- **WHEN** a program that imports neither library references `eval`
- **THEN** compilation reports `eval` as unbound

### Requirement: eval compiles and runs a datum in an environment

On the REPL and `emit run` paths, `(eval expr env)` SHALL compile `expr` with the session's or run's
compiler core in environment `env` and return its value or values. `(environment set ...)` SHALL
return an environment whose bindings are those of the given import sets, which SHALL resolve exactly
as an `import` declaration does. Compile errors and runtime errors inside `eval` SHALL be raised as
conditions a `guard` can catch.

#### Scenario: eval in a constructed environment

- **WHEN** `emit run` executes `(eval '(* 7 3) (environment '(scheme base)))`
- **THEN** the result is `21`

#### Scenario: A definition through eval is visible to a later eval in the same environment

- **WHEN** a program evaluates `(let ((e (environment '(scheme base)))) (eval '(define z 4) e) (eval 'z e))` under `emit run`
- **THEN** the result is `4`

#### Scenario: A compile error inside eval is catchable

- **WHEN** a program evaluates `(guard (c (#t 'caught)) (eval '(if) (environment '(scheme base))))` under `emit run`
- **THEN** the result is `caught` and the process continues

#### Scenario: An unknown library in environment is reported

- **WHEN** a program evaluates `(environment '(no such lib))`
- **THEN** an error is raised naming the unresolved library

### Requirement: interaction-environment is the session's top level

In the REPL, `(interaction-environment)` SHALL return the session's own mutable top-level
environment, so a definition made through `eval` in it SHALL be visible to later forms typed at the
prompt. Under `emit run` it SHALL return a mutable environment that starts with the program's implicit
default view.

#### Scenario: eval at the REPL defines a prompt-visible name

- **WHEN** a REPL session evaluates `(eval '(define w 9) (interaction-environment))` and then `w`
- **THEN** the second form prints `9`

### Requirement: Standalone executables refuse runtime evaluation at build time

`emit build` SHALL NOT link the compiler into an executable. When a program or a transitively
imported library references a runtime-evaluation binding (`eval`, `environment`,
`interaction-environment`, `scheme-report-environment`, or `null-environment`), `emit build` SHALL
refuse before linking. The diagnostic SHALL name the binding and its library, say that `emit run`
and `emit repl` provide it, and exit non-zero. Importing such a library without referencing those
bindings SHALL NOT be refused.

#### Scenario: Building an eval-using program is refused

- **WHEN** `emit build` is given a program that imports `(scheme eval)` and calls `eval`
- **THEN** it exits non-zero without producing an executable, and stderr names `eval`, `(scheme eval)`, and `emit run`

#### Scenario: The same program runs under emit run

- **WHEN** the same program is run with `emit run`
- **THEN** it runs to completion with the result `eval` computed

#### Scenario: An aggregate import without a reference still builds

- **WHEN** `emit build` is given a program that imports `(scheme r5rs)` and uses only `car` and `display`
- **THEN** the executable is produced and runs
