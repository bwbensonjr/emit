## MODIFIED Requirements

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
