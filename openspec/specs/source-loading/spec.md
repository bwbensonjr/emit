# source-loading Specification

## Purpose

Defines procedure-based sequential evaluation of Scheme source files in a host interaction environment, including persistence, failure behavior, and standalone availability restrictions.

## Requirements

### Requirement: First-class source loading procedure

`(scheme load)` SHALL export a first-class one-argument `load` procedure accepting a filename string and returning the unspecified value. Non-string filenames and unsupported argument counts SHALL raise catchable errors. The optional R7RS environment argument SHALL be documented as unsupported in this release.

#### Scenario: Indirect call with a computed filename

- **WHEN** a program imports `(scheme load)` and calls `load` through a variable with a computed existing filename
- **THEN** the file is evaluated and the call returns the unspecified value

#### Scenario: Invalid arguments

- **WHEN** `load` receives a non-string filename or a second environment argument
- **THEN** it reports an argument error rather than silently ignoring the argument

### Requirement: Sequential persistent interaction scope

In `emit repl`, loaded forms SHALL use the existing session interaction scope. In `emit run`, they SHALL use a separate persistent interaction scope seeded with the standard library. Loaded forms SHALL NOT capture caller lexical or batch top-level bindings. Definitions, macros, imports, and redefinitions SHALL follow REPL semantics; batch compilation semantics SHALL remain unchanged.

#### Scenario: Definitions and macros are available to later forms

- **WHEN** a REPL loads a file defining a macro and a procedure and later forms use them
- **THEN** later file forms and subsequent prompt forms observe those definitions

#### Scenario: Repeated loads execute again

- **WHEN** the same file is loaded twice
- **THEN** its expressions execute twice and redefinitions follow the REPL redefinition rules

#### Scenario: Run scope persists without lexical capture

- **WHEN** an `emit run` program loads one file defining `x` and another file using `x`
- **THEN** the second file sees the loaded binding, while neither loaded file implicitly sees the caller's local or batch bindings

#### Scenario: Loaded imports use existing module behavior

- **WHEN** a loaded file imports a library and then uses its exports
- **THEN** normal resolution and dependency-first once-only initialization occur before use

#### Scenario: Library declarations remain unsupported

- **WHEN** a loaded form is a `define-library` declaration
- **THEN** it reports the existing named interaction-context diagnostic and does not install a library

#### Scenario: A reload reaches procedures loaded earlier

- **WHEN** a REPL loads a file defining `(define (g) 1)` and `(define (f) (g))`, then loads a second
  file that redefines `(define (g) 2)`, and then enters `(f)`
- **THEN** the final form evaluates to `2`, because `f` calls the session's one binding of `g`

### Requirement: Loading preserves output and port behavior

`load` SHALL suppress expression result echoes and leave current input and output ports unchanged. Explicit output from loaded code SHALL use the caller's current ports. Ordinary loading SHALL emit no host narration at default or quiet verbosity; verbose narration SHALL name the file and report form count and elapsed time on stderr.

#### Scenario: Only explicit file output appears

- **WHEN** a file containing `(+ 1 2)` and `(display "hello")` is loaded under redirected current ports
- **THEN** only `hello` is written to the current output port, no result value is echoed, and both current ports retain their original identities

### Requirement: Nested loads resolve paths without changing process directory

An outer `load` SHALL resolve a relative filename against the process working directory. A nested `load` SHALL resolve a relative filename beside its immediately loading source file. Source-relative includes SHALL retain their existing rules. Completion or failure SHALL restore the previous source context without changing process working directory.

#### Scenario: Nested sibling file

- **WHEN** a file outside the working directory loads a sibling by relative name
- **THEN** the sibling is loaded and subsequent independent loads still resolve against the working directory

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

### Requirement: Standalone executables retain a small runtime

Standalone executables SHALL resolve the `load` binding without a compiler or LLVM dependency and SHALL raise a catchable unsupported-host error when it is called. Documentation SHALL explicitly state this host restriction and recommend libraries or `include` for statically built programs.

#### Scenario: Standalone call is explicit and catchable

- **WHEN** a standalone program imports `(scheme load)` and guards a call to `load`
- **THEN** the program links without compiler dependencies and its handler receives an unsupported-host error

### Requirement: Escape continuations preserve loader cleanup

A live escape continuation invoked by loaded code SHALL retain its normal Scheme behavior. Escaping out of a load SHALL close its source port and restore nested source contexts through dynamic-wind cleanup, leaving subsequent loads usable.

#### Scenario: Escape from a loaded file into its caller

- **WHEN** a loaded file invokes a live caller continuation and skips the remaining file forms
- **THEN** the caller receives the escape value, unwind thunks run once, and another load resolves paths and evaluates normally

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
