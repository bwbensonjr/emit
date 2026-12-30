## MODIFIED Requirements

### Requirement: Redefinition of top-level bindings

REPL mode SHALL allow a later form to redefine a top-level name. Redefining a name the session
already defines SHALL update that binding in place, so every form, including one compiled
earlier, observes the newest definition. A value saved before the redefinition SHALL keep the
value it holds. Redefining an imported, prelude, or primitive name SHALL create a session binding
for later forms; earlier forms and the library SHALL keep the imported binding.

#### Scenario: Redefinition takes effect for subsequent forms

- **WHEN** `(define y 1)` is entered, then `(define y 2)`, then `(+ y y)`
- **THEN** the final form evaluates to `4`, using the most recent definition of `y`

#### Scenario: Redefining a procedure

- **WHEN** `(define (f) 10)` is entered, then `(define (f) 20)`, then `(f)`
- **THEN** the final form evaluates to `20`

#### Scenario: Earlier compiled forms observe a redefinition

- **WHEN** `(define (step) 1)`, `(define (run) (step))`, `(define saved step)`, and
  `(define-syntax call-step (syntax-rules () ((_) (step))))` are entered as separate forms, then
  `(define (step) 2)`, then `(list (run) (step) (saved) (call-step))`
- **THEN** the final form evaluates to `(2 2 1 2)`: the caller and the macro use the new
  definition, and the saved value keeps the old procedure

#### Scenario: The prompt agrees with a built program

- **WHEN** the definitions and final expression of the previous scenario are entered form by form
  at the prompt, loaded with `load`, run with `emit run`, and built with `emit build`
- **THEN** all four produce `(2 2 1 2)`

#### Scenario: Shadowing an imported name is prospective, later redefinitions are not

- **WHEN** `(define (f x) (abs x))`, `(define (abs x) 0)`, `(define (g x) (abs x))`, and
  `(define (abs x) 1)` are entered as separate forms, then `(list (f -3) (g -3) (abs -3))`
- **THEN** the final form evaluates to `(3 1 1)`: `f` keeps the library's `abs`, while `g`, compiled
  against the session's `abs`, observes its later redefinition

#### Scenario: A redefinition whose initializer fails keeps the previous value

- **WHEN** `(define x 1)` is entered, then `(define x (car '()))`, which reports a runtime error,
  then `x`
- **THEN** the final form evaluates to `1`

## ADDED Requirements

### Requirement: JIT optimization preserves the REPL's open world

Every module admitted to the persistent REPL JIT, whether a baked library, a manifest library, or an
interactive form, SHALL be optimized with the session's profile before materialization.
Optimization SHALL preserve externally visible definitions and references between modules; it
SHALL NOT merge forms, internalize a binding a later form can reference, assume the set of future
forms is closed, or change the session's definition and redefinition semantics.

#### Scenario: A later optimized form sees an earlier definition

- **WHEN** a session at `-O1` or `-O2` enters `(define (square n) (* n n))` and then enters
  `(square 9)` as a separate form
- **THEN** the later form prints `81`, resolving the externally visible binding from the earlier
  optimized module

#### Scenario: Redefinition under optimization matches an unoptimized session

- **WHEN** a session at `-O1` or `-O2` defines a procedure, defines a second procedure that calls
  it, saves it in another value, redefines the procedure, and calls the name, the second
  procedure, and the saved value
- **THEN** the name and the second procedure use the new definition while the saved value retains
  the old procedure, exactly as in an unoptimized session

#### Scenario: Heap and symbol identity survive optimized module boundaries

- **WHEN** an optimized form stores a heap value and an interned symbol in persistent globals and
  a later optimized form reads and compares them
- **THEN** the heap value remains valid and the equal symbol is `eq?`, because optimization does
  not replace the persistent runtime state

#### Scenario: Imported libraries use the session profile

- **WHEN** a session at `-O1` or `-O2` starts with baked and manifest libraries and later imports
  and calls one of their exported procedures
- **THEN** the libraries and form modules materialize successfully under that profile and the call
  produces the same value as at `-O0`

### Requirement: A session's JIT optimization profile is fixed and backend-only

The profile SHALL be fixed when the session starts and SHALL apply uniformly for the lifetime of
that session.  A profile changes backend optimization only: the embedded Scheme compiler's pass
ladder, the IR it emits, macro state, globals, heap, symbol table, error recovery, and result
printing SHALL retain their existing behavior.

#### Scenario: Compile and runtime errors remain isolated

- **WHEN** an optimized session receives a form that fails to compile or traps at runtime and is
  then given a valid form
- **THEN** the failure is reported through the existing channel and the valid form still
  evaluates, as it does at `-O0`

#### Scenario: Optimization does not change compiler-stage observation

- **WHEN** an optimized session is started with `--dump` and a form is entered
- **THEN** the Scheme compiler's existing pass stages are printed unchanged before the backend
  optimization, and the form's result is identical to the result without `--dump`

### Requirement: A group's redefinition starts from the previous value

When one top-level group (a top-level `begin`, or a run of definitions compiled together by `load`) defines a name the session already binds, the group's definition of that name SHALL hold the previous value until the group's own definition of it runs. Definitions in one group SHALL be able to refer to each other in either order. A name defined more than once in one group SHALL behave as one variable assigned in order.

#### Scenario: A group reads a name before redefining it

- **WHEN** `(define (ev) 10)` is entered, then `(begin (define saved ev) (define (ev) 20))`, then `(list (saved) (ev))`
- **THEN** the final form evaluates to `(10 20)`

#### Scenario: Mutually recursive definitions in a group

- **WHEN** `(begin (define (f x) (g x)) (define (g x) (* x 2)))` is entered, then `(f 3)`
- **THEN** the final form evaluates to `6`

#### Scenario: Redefining a group reaches the new definitions

- **WHEN** `(begin (define (f) (g)) (define (g) 1))` is entered, then `(begin (define (f) (g)) (define (g) 2))`, then `(f)`
- **THEN** the final form evaluates to `2`

#### Scenario: A name defined twice in a group is one variable

- **WHEN** `(begin (define x 1) (define y x) (define x 2))` is entered, then `(list y x)`
- **THEN** the final form evaluates to `(1 2)`

#### Scenario: Earlier forms observe a group's redefinition

- **WHEN** `(define (g) 1)` and `(define (h) (g))` are entered as separate forms, then `(begin (define (g) 2))`, then `(h)`
- **THEN** the final form evaluates to `2`, as the redefinition rule requires for already-compiled forms

## REMOVED Requirements

### Requirement: JIT optimization preserves the REPL's incremental open world

**Reason**: Its scenario "Redefinition remains prospective under optimization" states the old
contract, and a MODIFIED block cannot rename a scenario.

**Migration**: Restated unchanged in meaning, apart from that scenario, as "JIT optimization
preserves the REPL's open world" and "A session's JIT optimization profile is fixed and
backend-only".

### Requirement: A group's redefinition starts from the value it redefines

**Reason**: Its scenario "Earlier forms keep what they captured" states the old contract, and a
MODIFIED block cannot rename a scenario.

**Migration**: Restated as "A group's redefinition starts from the previous value", with that
scenario replaced by "Earlier forms observe a group's redefinition".
