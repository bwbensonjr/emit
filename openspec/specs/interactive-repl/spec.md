# interactive-repl Specification

## Purpose

Defines the interactive read-eval-print loop: a persistent top-level environment in which
top-level `define`s survive across entered forms and may be redefined, incremental
per-form compilation to independent LLVM IR modules, execution in a single long-lived LLVM
ORC/LLJIT process (shared GC heap, symbol table, and runtime), and interactive printing of
each form's value. Whole-program (batch) compilation is unchanged.
## Requirements
### Requirement: Persistent top-level environment across forms

In REPL mode the compiler SHALL treat each entered form independently and SHALL bind
top-level `define`s as persistent global bindings that remain visible to every
subsequently entered form, rather than folding all top-level forms into a single
monolithic `letrec`. Whole-program (batch) compilation SHALL retain its existing
monolithic-`letrec` behavior unchanged.

#### Scenario: A later form sees an earlier definition

- **WHEN** a form `(define x 41)` is entered and then a separate form `(+ x 1)` is entered
- **THEN** the second form evaluates to `42`, resolving `x` to the binding established by
  the first form

#### Scenario: A later definition builds on an earlier one

- **WHEN** `(define (square n) (* n n))` is entered and then `(square 9)` is entered as a
  separate form
- **THEN** the second form evaluates to `81`

#### Scenario: Batch compilation is unaffected

- **WHEN** a program file containing the same sequence of top-level forms is compiled in
  batch mode
- **THEN** it is compiled as a single whole-program module exactly as before this change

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

### Requirement: Incremental per-form compilation to independent modules

REPL mode SHALL compile each entered form into its own LLVM IR module that declares every
previously-defined global binding and every required `rt_*` runtime function as
`external`, defines global slots for any bindings the form introduces, and exposes exactly
one entry thunk that evaluates the form, initializes any new slots, and returns the value
to be printed. A form SHALL be able to reference globals defined by earlier forms and
SHALL NOT be able to reference globals defined by later forms. This compilation SHALL be
performed by the embedded compiler **in-process** — with no Chez Scheme process and no
per-form subprocess — with the compiler's per-form compilation state (the REPL environment,
macro environment, known-names set, and form counter) persisting across forms in the one
host process.

#### Scenario: Prior globals are referenced as external

- **WHEN** a form that uses an earlier-defined binding is compiled
- **THEN** its emitted module declares that binding's global symbol and the `rt_*`
  functions it uses as `external`, and defines only the globals the form itself introduces

#### Scenario: Forward references are rejected

- **WHEN** a form references a name that has not yet been defined by any earlier form
- **THEN** compilation of that form reports an unbound-variable error rather than
  succeeding

#### Scenario: Forms are compiled without Chez

- **WHEN** a sequence of forms is entered in a `--repl` session
- **THEN** each form is compiled by the embedded compiler within the host process (no Chez
  process, no per-form subprocess), and definitions entered earlier remain visible to later
  forms because the compiler's state persists in-process

### Requirement: Persistent JIT host preserves runtime state across forms

REPL mode SHALL execute entered forms in a single long-lived process in which the garbage
collector is initialized exactly once and the GC heap, symbol-intern table, and `rt_*`
runtime persist for the entire session. Each form's module SHALL be added to the running
JIT and its entry thunk resolved and called such that heap values (pairs, closures,
strings, symbols) produced by one form remain valid and usable by later forms.

#### Scenario: Heap values survive across forms

- **WHEN** `(define p (cons 1 2))` is entered and then `(car p)` is entered as a separate
  form
- **THEN** the second form evaluates to `1`, dereferencing the pair allocated during the
  first form without a fresh heap being initialized

#### Scenario: Interned symbols remain eq? across forms

- **WHEN** a symbol is produced in one form and the same symbol is produced in a later
  form and compared with `eq?`
- **THEN** the comparison reports true, because the symbol-intern table persists

### Requirement: Read-eval-print loop prints results interactively

The project SHALL provide an interactive REPL driver that reads a Scheme form from input,
drives the existing reader/expander/codegen to produce the form's IR, executes it in the
persistent JIT host, and prints the resulting value using the runtime value printer, then
awaits the next form. Entering end-of-input SHALL end the session cleanly.

When the form's result is the unspecified value, the REPL SHALL print nothing for that result —
neither the value's written representation nor a trailing newline — and SHALL proceed directly to the
next prompt. Any other value, including `#f` and `()`, SHALL be printed as before. Output the form
itself produced (via `display`, `write`, `newline`, and the like) is unaffected: suppression applies
only to the echo of the result.

This keeps side-effecting forms quiet at the prompt, matching Chez Scheme's waiter and Racket's REPL,
and is the reason the unspecified value must be distinct from `#f` and `()` — those are legitimate
results that must still print.

#### Scenario: A form is read, evaluated, and printed

- **WHEN** the user enters `(+ 1 2)` at the REPL prompt
- **THEN** the REPL prints `3` and prompts for the next form

#### Scenario: End of input ends the session

- **WHEN** the input stream reaches end-of-file
- **THEN** the REPL exits cleanly without error

#### Scenario: A side-effecting form echoes nothing

- **WHEN** the user enters `(display "hi")` at the REPL prompt
- **THEN** the REPL prints `hi` — the form's own output — and then prompts for the next form with no
  echoed result value, rather than printing `hi()`

#### Scenario: An unspecified result from a mutation echoes nothing

- **WHEN** the user enters `(vector-set! v 0 1)` at the REPL prompt
- **THEN** the REPL prints nothing and prompts for the next form

#### Scenario: A top-level define echoes nothing

- **WHEN** the user enters `(define square (lambda (n) (* n n)))` at the REPL prompt
- **THEN** the REPL prints nothing and prompts for the next form, rather than echoing
  `#<procedure>` as though the definition evaluated to the procedure
- **AND** a subsequent `(square 7)` prints `49`, so the definition took effect

#### Scenario: Legitimate #f and empty-list results still print

- **WHEN** the user enters `(null? 1)` and then `(list)` at the REPL prompt
- **THEN** the REPL prints `#f` and then `()` — suppression applies only to the unspecified value, not
  to falsity or emptiness

### Requirement: Persistent JIT host stays in sync with the runtime source

Before the persistent JIT host is used — whether launched by `emit repl` or by a REPL
test harness — the project SHALL ensure the `emit` binary is up to date with respect to
the runtime, host, and embedded-compiler sources it links. The `emit` binary SHALL be
(re)built whenever `src/runtime/runtime.c`, the merged `emit` host source (the run/REPL
dispatch), the assembled/compiled compiler it embeds (and the core sources behind it),
or the build recipe is newer than the existing binary, so that every `rt_*` runtime
function and the embedded compiler entry the host relies on are present and resolvable.
It SHALL NOT be sufficient for the binary to merely exist; an out-of-date binary SHALL
be rebuilt before use.

#### Scenario: A newly added runtime function is available to the prelude

- **WHEN** a new `rt_*` function is added to `src/runtime/runtime.c` and `emit repl` is
  then started (via the driver or a test harness) with an `emit` binary that predates
  the change
- **THEN** the binary is rebuilt before the first form is evaluated, and a prelude
  procedure that uses the new runtime function resolves and evaluates successfully instead
  of failing with `Failed to materialize symbols`

#### Scenario: A compiler-source change rebuilds the host

- **WHEN** a compiler core source (a pass, `emit`, or the assembly step) is changed and
  `emit repl` is then started with an `emit` binary that predates the change
- **THEN** the binary is rebuilt before the first form is evaluated, so the REPL compiles
  forms with the updated compiler rather than a stale embedded copy

#### Scenario: An up-to-date host is not rebuilt

- **WHEN** `emit repl` is started and `build/emit` is newer than `runtime.c`, the merged
  host source, the embedded compiler, and the build recipe
- **THEN** the freshness check performs no compilation and the session starts without
  rebuilding the binary

#### Scenario: A prelude-defined global resolves across forms

- **WHEN** the REPL loads the standard prelude and a later form references a
  prelude-defined global procedure such as `(map (lambda (x) (* x x)) (quote (1 2 3 4)))`
- **THEN** the form evaluates to `(1 4 9 16)`, because the prelude batch module
  materialized successfully and its global slots are resolvable

### Requirement: The session's standard library does not depend on the manifest

A REPL session's standard library SHALL come from the baked library set registered at startup, so
that the availability of `(scheme base)` and the derived-form macros does **not** depend on the
directory the session was started in, on whether a manifest was found, or on what that manifest
names. Starting a session in a project directory SHALL never produce a session in which
standard-library names are unbound.

The converse SHALL also hold: a session's standard library never *comes* from the manifest. A
manifest entry naming a member of the baked set SHALL NOT be loaded, compiled, or read for its
source by a session, in either prelude mode. This applies to every baked member — the standard
library and the substrate it stands on — rather than to one name, and makes the REPL's seeding
identical to the `emit run` command's.

`--no-prelude` SHALL remain the single way to start a session without the standard library, and SHALL
skip registering the baked set entirely. A session started that way SHALL report an unbound variable
for a standard-library name, as it does today, and SHALL compile no member of the baked set from any
source. A manifest library that imports a baked member SHALL therefore fail to resolve in such a
session, reported as an unresolved import, rather than being silently satisfied by a standard library
the session does not otherwise have.

*Registration* of the manifest's own libraries SHALL remain eager, because a session is an open
world in which any prompt may import any of them: at startup every manifest library SHALL be read
or reused from cache, compiled if necessary, and admitted to the session, so that the set of
importable libraries and the set of libraries that failed to load are both fixed before the first
prompt. Their *initialization* SHALL NOT be eager — see "A manifest library is initialized when
the session first imports it". The baked set is the exception at both ends: it is registered **and**
initialized at startup, because every session auto-imports it.

#### Scenario: A session in a project directory resolves standard-library names

- **WHEN** `emit repl` starts in a directory whose manifest names only that project's own libraries,
  and the user evaluates a form calling `map`
- **THEN** the form returns its value, and no warning is printed that `(scheme base)` is unloaded

#### Scenario: A session with no manifest at all resolves standard-library names

- **WHEN** `emit repl` starts in a directory with no manifest present and no manifest installed
- **THEN** the session starts with the standard library available, and a form using a derived form
  such as `cond` over a standard-library procedure evaluates correctly

#### Scenario: --no-prelude still yields a bare session

- **WHEN** `emit repl --no-prelude` starts and the user references a standard-library name
- **THEN** the session reports an unbound variable, and the baked set was not registered

#### Scenario: --no-prelude with a manifest costs no standard-library compile

- **WHEN** `emit repl --no-prelude` starts in a directory where a manifest resolves and names the
  baked members, and again where no manifest resolves
- **THEN** neither session compiles any baked member, and their startup costs are of the same order
  rather than differing by the cost of compiling the standard library

#### Scenario: A manifest entry for a baked member is free with the prelude

- **WHEN** `emit repl` starts against a manifest that names `(scheme base)` and the substrate, as
  this repository's own manifest does
- **THEN** the session's standard library is the registered baked set, those entries contribute no
  second unit, and no library source for them is read

#### Scenario: A user library importing the standard library is unresolved without it

- **WHEN** `emit repl --no-prelude` starts against a manifest whose library imports `(scheme base)`
- **THEN** that library is reported as an unresolved import and the session continues, matching what
  `emit run --no-prelude` does with the same manifest

#### Scenario: An unloadable manifest library is still reported at startup

- **WHEN** `emit repl` starts against a manifest naming a library whose source cannot be read or
  does not compile
- **THEN** the failure is reported before the first prompt, as it is today, rather than being
  deferred to the import that would have used it, and the session continues with the remaining
  libraries

### Requirement: A manifest library is initialized when the session first imports it

A manifest library's top-level body — the initialization that gives its definitions their values —
SHALL run when a session **first imports** the library, and SHALL NOT run at session startup. A
library that a session never imports SHALL never be initialized, and SHALL therefore cost the
session no code generation.

An `(import (L))` at the prompt SHALL initialize `L` and every library in `L`'s import closure that
is not yet initialized, in an order in which each library is initialized before any library that
imports it, and SHALL do so **before** `L`'s names enter the session scope. Each library SHALL be
initialized at most once per session, however many forms import it, and however many importing
libraries name it. A library already initialized because an earlier import reached it SHALL NOT be
initialized a second time.

The value a form computes SHALL NOT depend on when initialization happened. A session that imports
a library and uses it SHALL observe exactly the values a session would observe had the library been
initialized at startup, and a program built from the same forms with `emit build` SHALL observe the
same values again, preserving the project's dev→ship fidelity requirement.

Initialization failure SHALL be reported as an error naming the library, at every verbosity, and
the session SHALL continue at the prompt rather than exiting; the names of a library whose
initialization failed SHALL NOT enter the session scope.

#### Scenario: An unimported library is never initialized

- **WHEN** `emit repl` starts against a manifest naming a large library, and the session evaluates
  a form that does not import it
- **THEN** that library's initialization has not run, and the session reaches the prompt without
  generating code for it

#### Scenario: Importing a library initializes it before its names are usable

- **WHEN** a session evaluates `(import (L))` for a manifest library `L` and then calls a procedure
  `L` exports
- **THEN** the call returns the same value it would have returned in a session that initialized `L`
  at startup

#### Scenario: An import initializes the libraries the imported library depends on

- **WHEN** a session imports a manifest library whose own body depends on a second manifest library
  that no form has imported
- **THEN** the second library is initialized first, and the first library's procedures behave as
  they do when both were initialized at startup

#### Scenario: A second import does not re-initialize

- **WHEN** a session imports the same library from two separate forms, and the library's body has
  an observable effect
- **THEN** that effect occurs exactly once

#### Scenario: A failed initialization does not bind the library's names

- **WHEN** a session imports a manifest library whose top-level body raises
- **THEN** the session reports an error naming that library, the library's exported names remain
  unbound, and the session continues accepting forms

#### Scenario: Startup cost does not scale with libraries the session does not use

- **WHEN** `emit repl` starts against a manifest that names a library far larger than the rest, and
  again against the same manifest with that library removed
- **THEN** the two startups cost the same order of time, rather than differing by the cost of
  generating code for the larger library

### Requirement: Deferred initialization is narrated when it happens

Running a manifest library's deferred initialization SHALL be reported on standard error at verbose
verbosity, naming the library, following the project output convention (`docs/OUTPUT.md`): absent
at default and quiet verbosity, and never written to standard output. The narration a session emits
at startup SHALL continue to name every manifest library it registered, so that deferring
initialization does not make the set of available libraries less visible than it is today.

The values, printed results, emitted IR and diagnostics of a session SHALL be unchanged by
deferral, and the stage dumps a session produces under the dump flags SHALL continue to cover the
same units they cover today.

#### Scenario: An initialization at import is verbose-only

- **WHEN** a session started at `EMIT_VERBOSITY=verbose` imports a manifest library, and the same
  session is run again at default verbosity
- **THEN** the verbose run names the initialized library on standard error, the default run does
  not, and the interactive results printed by both are identical

#### Scenario: Startup still names the libraries it registered

- **WHEN** `emit repl` starts at verbose verbosity against a manifest
- **THEN** each manifest library it registered is named on standard error, as it is today, whether
  or not the session goes on to import it

### Requirement: Session startup reports what it registered

Session startup SHALL follow the project output convention (`docs/OUTPUT.md`): the baked members it
registered SHALL be reported on standard error at verbose verbosity, absent at default and quiet
verbosity, and SHALL never be written to standard output. A failure to register or initialize a baked
member SHALL be reported at every verbosity as an error rather than leaving the session silently
without a standard library.

#### Scenario: Registration detail is verbose-only

- **WHEN** a session starts at default verbosity and again at `EMIT_VERBOSITY=verbose`
- **THEN** the verbose run names the registered baked members on standard error while the default run
  does not, and the interactive results printed by both are identical

#### Scenario: A failure to initialize the standard library is loud

- **WHEN** a baked member's registration or initialization fails at session startup
- **THEN** the session reports the failure as an error naming the member, rather than continuing into
  a prompt where standard-library names are unbound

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

### Requirement: Conventional-path libraries are registered on demand

The REPL SHALL NOT enumerate or scan conventional library roots at startup. When an import names a
library not already registered from the baked set or an exact manifest entry, the session SHALL ask
the shared resolver for that name and SHALL register its transitive dependency closure before
initialization and scope merge. Resolution, compilation, cache loading, and registration failures
SHALL be reported at that import, and the session SHALL restore its pre-import compiler state and
continue accepting forms.

Manifest entries SHALL retain eager startup registration and startup diagnostics. Regardless of
registration time, every non-baked library SHALL retain import-time initialization, dependency-first
ordering, at-most-once execution, and merge-after-success semantics.

#### Scenario: Startup does not scan a conventional root

- **WHEN** a library root contains libraries that no prompt imports
- **THEN** REPL startup does not read, compile, cache-load, register, initialize, or report those
  sources

#### Scenario: First import performs the complete registration closure

- **WHEN** a prompt imports conventional library `(a)` and `(a)` imports conventional library `(b)`
- **THEN** the session resolves and registers `(b)` before `(a)`, initializes `(b)` before `(a)`,
  and then commits `(a)`'s exports and macros to the session

#### Scenario: A failed on-demand load leaves the session usable

- **WHEN** a prompt imports a conventional library whose source is unreadable, mismatched, or fails
  to compile
- **THEN** the error names the requested library and source when known, none of its names enter
  scope, and the next valid form evaluates normally

#### Scenario: Manifest startup validation is unchanged

- **WHEN** an exact manifest entry names an unreadable or invalid source
- **THEN** the REPL reports it before the first prompt even if no form would import it

### Requirement: Cached native libraries preserve the persistent REPL model

A REPL library admitted as a cached relocatable native object SHALL occupy the same persistent JIT
symbol namespace and expose the same definitions as that library's full LLVM IR unit. It SHALL
resolve references to other library units and the host runtime, preserve the session's selected JIT
optimization profile, and remain open to references from forms compiled later in the session.

Admitting a native object SHALL NOT initialize its library. The library and its dependency closure
SHALL retain dependency-first, import-time, at-most-once initialization, and its exports SHALL enter
the session scope only after successful initialization. A native object admitted for an exact
manifest entry that is never imported SHALL not be linked or initialized merely because it was
registered at startup.

#### Scenario: A cached library initializes at first import

- **WHEN** a session registers an exact manifest library from a cached native object and later
  imports it
- **THEN** the object is linked into the persistent JIT, its uninitialized dependencies are
  initialized before it, and its exports become usable after its initializer succeeds

#### Scenario: An unimported native library remains unmaterialized

- **WHEN** a session registers a cached native object for a manifest library but never imports that
  library
- **THEN** the object is neither linked nor initialized during the session

#### Scenario: Later forms call symbols from a cached object

- **WHEN** a library is admitted from a cached native object and a later independently compiled REPL
  form calls one of its exports
- **THEN** the call resolves in the shared JIT and produces the same result as when the library was
  admitted from LLVM IR

#### Scenario: Cached and uncached sessions agree

- **WHEN** the same forms and imports run once with no native object and once with a valid native
  object under the same profile
- **THEN** their printed values, effects, diagnostics, initialization counts, and visible bindings
  are identical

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

### Requirement: A group assigns its new procedures before its other definitions run

In one top-level group (a top-level `begin`, or a run of definitions that `load` compiles together),
each name the session did not already bind to a value, defined once in the group by a
`lambda`-valued definition, SHALL be assigned before any other definition in the group runs. A
definition of a name already bound to a value, or of a name defined twice, SHALL keep its
source-order assignment.

#### Scenario: A value definition calls a later procedure

- **WHEN** `(begin (define a (f 1)) (define (f x) (+ x 1)))` is entered at the prompt, then `a`
- **THEN** the final form evaluates to `2`, the value `emit run` gives for the same definitions,
  and no `not a procedure` trap is reported

#### Scenario: A loaded run of definitions behaves the same

- **WHEN** the REPL loads a file containing `(define a (f 1))`, then `(define (f x) (+ x 1))`, then
  `(display a)`
- **THEN** it prints `2`, as `emit run` of that file does

#### Scenario: A lambda bound by a plain define is hoisted too

- **WHEN** `(begin (define a (f 1)) (define f (lambda (x) (* x 10))))` is entered, then `a`
- **THEN** the final form evaluates to `10`

#### Scenario: A redefined procedure still starts from the value it redefines

- **WHEN** `(define (ev) 10)` is entered, then `(begin (define saved ev) (define (ev) 20))`, then
  `(list (saved) (ev))`
- **THEN** the final form evaluates to `(10 20)`, as before this requirement

#### Scenario: A name defined twice keeps source order

- **WHEN** `(begin (define x 1) (define y x) (define x (lambda () 2)))` is entered, then `y`
- **THEN** the final form evaluates to `1`

#### Scenario: A non-lambda forward reference is unchanged

- **WHEN** `(begin (define a b) (define b 1))` is entered at the prompt
- **THEN** the session reports the same result it reported before this requirement

### Requirement: A form's compile cost does not grow with the session's definitions

Compiling one form at the prompt, or one form compiled on its own by `load`, SHALL take time that
does not grow with the number of definitions the session already holds. The form's values,
printed results, diagnostics and emitted IR SHALL be the same as before this requirement was met.

#### Scenario: Late forms cost the same after many definitions

- **WHEN** a session enters a group of 1,000, then 2,000, then 4,000 definitions, and then 200
  definitions each followed by `#t`, one form at a time
- **THEN** the time per late form stays roughly constant across the three session sizes instead
  of growing with the number of prior definitions

#### Scenario: Late forms in a session with macros cost the same after many definitions

- **WHEN** a session enters a group of 1,000, then 4,000 definitions, then 20 `define-syntax`
  forms, and then 200 definitions each followed by `#t`, one form at a time
- **THEN** the time per late form stays roughly constant across the two session sizes

#### Scenario: Referencing early definitions does not grow with the session

- **WHEN** after 1,000, then 4,000 definitions, each late form calls the three oldest
  definitions
- **THEN** the time per late form stays roughly constant across the two session sizes

#### Scenario: A late form still sees every earlier definition

- **WHEN** a session holding 4,000 definitions `g0` to `g3999` enters `(g0 1)` and `(g3999 1)`
- **THEN** they evaluate to `1` and `4000`

#### Scenario: Redefinition after many definitions resolves to the newest

- **WHEN** a session holding 4,000 definitions redefines `g10` as `(define (g10 x) 'new)` and then
  enters `(g10 0)`
- **THEN** the result is `new`, and a procedure compiled before the redefinition that captured the
  previous `g10` still calls the previous definition

#### Scenario: A failed form leaves a large session unchanged

- **WHEN** a session holding 4,000 definitions enters a form that defines `h` and then fails to
  compile, followed by `(g3999 1)` and then a reference to `h`
- **THEN** the failure is reported, `(g3999 1)` evaluates to `4000`, and the reference to `h`
  reports an unbound variable, as if the failed form had never been entered

#### Scenario: Emitted IR is unchanged

- **WHEN** the same session transcript is compiled form by form, and each form's IR module is
  captured, before and after this requirement is met
- **THEN** each form's IR module is byte-identical

### Requirement: The prompt reads each form with the reader from standard input

The REPL SHALL read each form from the standard input port with the same reader that `read` and
`load` use, taking further input only while the form is unfinished. A form SHALL be able to span
any number of lines, and several forms on one line SHALL each be evaluated in order. A reader
directive SHALL apply to the forms after it, as it does on any port. End of input inside a form
SHALL report the unfinished construct and end the session.

#### Scenario: A list typed across lines is evaluated

- **WHEN** a session is given `(display (list 1` and then `2))` on the next line
- **THEN** the form is read across the two lines and evaluated, printing `(1 2)`

#### Scenario: Strings, comments and quoted identifiers span lines

- **WHEN** a session is given, each across two or more lines, a string literal inside `display`, a
  nested block comment followed by `(+ 1 2)`, a `#;` whose datum is on the next line inside
  `(+ 1 #; 99 3)`, and a bar-quoted identifier inside `symbol->string`
- **THEN** each form evaluates as the same text does in a file run with `emit run`

#### Scenario: Multi-byte text before a form does not shorten it

- **WHEN** a session is given a comment containing a multi-byte character and then `(+ 1` and `2)`
  on two lines
- **THEN** the form evaluates to `3`

#### Scenario: Several forms on one line

- **WHEN** a session is given `(+ 1 2) (+ 3 4)` on one line
- **THEN** it prints `3` and then `7`

#### Scenario: A directive applies to later forms

- **WHEN** a session is given `#!fold-case`, then `(define ABC 1)`, then `abc`, each on its own line
- **THEN** the last form evaluates to `1`

#### Scenario: End of input inside a form

- **WHEN** a session's input ends after `(+ 1` with no closing parenthesis
- **THEN** the REPL reports the unterminated list, does not evaluate it, and ends the session

### Requirement: Reading a form at the prompt costs time linear in its length

Reading a form at the prompt SHALL cost time proportional to the form's length, whether the form
is typed or piped. Earlier lines of the form SHALL NOT be scanned again as later lines arrive.

#### Scenario: Doubling a piped form's length doubles its reading time

- **WHEN** a session is given a `begin` of 2,000 one-line definitions and, separately, of 4,000,
  each piped to `emit repl`
- **THEN** the second session takes roughly twice as long as the first rather than four times as
  long, and each takes no more than about the time the same group takes through `load`

### Requirement: Code at the prompt reads the input that follows its form

Input after a form on standard input SHALL be available to the code the form runs, and the REPL
SHALL NOT read beyond the form before running it. When the rest of the form's line holds only
whitespace or a comment, it SHALL be consumed with the form. Forms the code does not read SHALL
still be read and evaluated afterwards. The prompt SHALL be printed only while the REPL waits for a
form.

#### Scenario: A line typed after a reading form goes to the code

- **WHEN** a session is given `(read-line)`, then `hello world`, then `(+ 1 2)`, then `(+ 3 4)`,
  each on its own line
- **THEN** it prints `"hello world"`, then `3`, then `7`

#### Scenario: Text after the form on its line goes to the code

- **WHEN** a session is given `(read-line) tail` on one line
- **THEN** it prints `" tail"`

#### Scenario: A comment after the form is consumed with it

- **WHEN** a session is given `(read-line) ; ask for a name` and then `Ada` on the next line
- **THEN** it prints `"Ada"`

#### Scenario: A datum read at the prompt

- **WHEN** a session is given `(read)`, then `(a b)`, then `(+ 1 2)`, each on its own line
- **THEN** it prints `(a b)` and then `3`

#### Scenario: Waiting code prints no prompt

- **WHEN** a session is given `(read-line)` and then `hello` on the next line
- **THEN** standard error shows the prompt before `(read-line)` and before the form after `hello`,
  and no prompt for the line `(read-line)` itself reads

### Requirement: A read error at the prompt skips the rest of its line

When the reader rejects input at the prompt, the REPL SHALL report the reader's diagnostic, SHALL
discard the rest of the line on which the error was found, and SHALL continue the session with the
next line. Lines of an unfinished form that follow the error SHALL be read as new forms.

#### Scenario: The session continues after a read error

- **WHEN** a session is given `(list 1 #<bar>)` and then `(+ 1 2)`
- **THEN** it reports a read error naming `#<bar>` and then prints `3`

#### Scenario: A stray closing parenthesis is reported

- **WHEN** a session is given `)` and then `(+ 3 4)`
- **THEN** it reports an unexpected `)` and then prints `7`

#### Scenario: Lines after an error inside a form are read afresh

- **WHEN** a session is given `(list 1 #<bar>`, then `  2)`, then `(+ 5 6)`
- **THEN** it reports the read error on the first line, prints `2`, reports an unexpected `)`, and
  prints `11`

### Requirement: A session's memory grows with the code it keeps, not the pages it touches

Each form entered at the prompt SHALL add to the session's memory roughly the size of the code and
data it compiles to, plus fixed bookkeeping, and not a whole memory page per section of its module.
The bound SHALL hold on every supported platform, whatever its page size. A form's values, printed
results, diagnostics, emitted IR and redefinition behavior SHALL be the same as before this
requirement was met.

#### Scenario: Definitions grow memory by a few kilobytes each

- **WHEN** separate `emit repl` sessions each read N one-line definitions `(define (fI x) (+ x I))`
  from standard input, for N of 1,000 and 8,000, and each reports its peak resident memory
- **THEN** the difference in peak resident memory divided by 7,000 is at most 8 KB per definition

#### Scenario: Expressions grow memory by a few kilobytes each

- **WHEN** separate `emit repl` sessions each read N one-line expressions `(+ I 1)` from standard
  input, for N of 1,000 and 8,000, and each reports its peak resident memory
- **THEN** the difference in peak resident memory divided by 7,000 is at most 4 KB per expression

#### Scenario: Code from many forms still runs after it shares memory

- **WHEN** a session holding 4,000 definitions `g0` to `g3999` enters `(g0 1)`, `(g2000 1)` and
  `(g3999 1)`, then redefines `g10` and calls a procedure compiled before the redefinition that
  captured the previous `g10`
- **THEN** the calls evaluate to `1`, `2001` and `4000`, and the captured procedure still calls the
  previous `g10`

#### Scenario: Cached native libraries load alongside packed forms

- **WHEN** a session admits a library from a cached native object after entering 1,000
  definitions, and a later form calls one of its exports
- **THEN** the call returns the same result as in a session that admitted the library from LLVM IR

#### Scenario: Emitted IR is unchanged

- **WHEN** the same session transcript is compiled form by form, and each form's IR module is
  captured, before and after this requirement is met
- **THEN** each form's IR module is byte-identical
