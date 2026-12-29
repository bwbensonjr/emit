# Spec Delta

## ADDED Requirements

### Requirement: Quoted pair graphs are constructed once per reached site

Sites owned by a standalone program, an `emit run` execution, or a loaded library instance SHALL construct each quoted pair graph on first evaluation and reuse the complete graph thereafter. Sharing, cycles, symbol identity and safe heap stores SHALL be preserved. Incrementally compiled expressions without such an owner SHALL NOT install persistent literal cache roots.

#### Scenario: An unused branch stays cold

- **WHEN** a procedure returns `'(a b)` only on one branch and callers never select it
- **THEN** no pairs are allocated for that site

#### Scenario: A shared cycle survives collection

- **WHEN** a procedure returning `'#(#1=(a . #1#) #1#)` is called repeatedly with garbage collection between calls
- **THEN** both elements refer to the same pair, its tail refers to itself and its head is `eq?` to `'a`
- **AND** calls after the first allocate no pairs for that graph

#### Scenario: Runtime construction remains fresh

- **WHEN** a procedure returns `(cons 1 '(2))` twice and the first outer pair is mutated
- **THEN** the second outer pair remains unchanged

### Requirement: JIT literal roots follow their owner

A cached graph SHALL remain live while its owning program or library instance can execute. Discarding an owner SHALL release its literal cache roots without affecting other owners or independently reachable graph values. A fresh instance SHALL have empty caches even when it reuses a native object artifact.

#### Scenario: An instance is discarded and admitted again

- **WHEN** a JIT instance is discarded after reaching a literal, and a fresh instance is admitted from the same native artifact
- **THEN** the discarded instance's cache no longer retains its graph, and the fresh instance first constructs its own graph on evaluation

#### Scenario: A saved REPL procedure survives redefinition

- **WHEN** a prompt-defined procedure containing a quoted pair is saved, its binding is redefined, and the saved procedure is called after collection
- **THEN** the saved procedure still works under the existing REPL semantics
- **AND** repeated prompt definitions and calls create no persistent literal cache roots

### Requirement: Statically known library-local call targets

An ordinary call at matching arity to a library's own unassigned fixed-arity procedure SHALL use its known code label. The call SHALL still evaluate the closure and check that it is callable, preserving errors if a library initializer reaches the call before the callee is initialized. Calls through assignable bindings SHALL observe the currently installed procedure.

#### Scenario: Library procedures call one another

- **WHEN** a procedure calls a same-library fixed-arity binding initialized to a lambda and never assigned
- **THEN** the emitted code calls the known label without loading the closure's code pointer
- **AND** a call before that binding's initializer still reports the ordinary call error
