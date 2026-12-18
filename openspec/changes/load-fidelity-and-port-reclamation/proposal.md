# Proposal

## Why

The usual development loop is: edit a file, `(load "x.scm")` in the REPL, then repeat. That loop
breaks Emit's dev→ship promise today. A file whose top-level procedures call each other runs
under `emit run`, but `load` rejects it with `unbound variable` (#243). A failed load names its
file twice (#244). And every string output port a session opens, including the one `load` opens
for each form it renders, is kept until the process exits (#262). One more prelude defect has a
trivial fix that needs the same compiler regeneration and full validation run, so it rides along:
`exact-integer-sqrt` returns nonsense instead of an error for a negative or inexact argument
(#239).

## What Changes

- **`load` compiles each run of consecutive definitions as one unit (#243).** It reads ahead
  while the forms are definitions (`define`, `define-values`, `define-record-type`,
  `define-syntax`) and compiles each maximal run together, the way a top-level `begin` is already
  compiled. Procedures in one run can refer to each other in either order, so mutually recursive
  files load as they run under `emit run`. Every other form (expressions, `import`,
  `define-library`, splicing forms, user-defined defining macros) is still compiled and run on its
  own, in file order. So a `load` of a helper file still takes effect before the next form is
  compiled. Each piece keeps its own source line for diagnostics. A reader error still lets the
  forms read before it run first. A compile error in a run stops the load before any form in
  that run runs.
- **A redefinition inside a group sees the value it is redefining (#243).** When a group
  (a top-level `begin`, or a run of definitions from `load`) redefines a name the session already
  has, the new definition starts out holding the previous value until its own `define` runs. So
  `(define saved f) (define (f) 20)` saves the old `f`, as the same two forms do one at a time at
  the prompt. Today, in a group, `saved` gets an uninitialized slot and calling it traps. Without
  this rule, grouping would break the existing redefinition scenario in the `source-loading`
  spec, so this rule is what makes the #243 fix safe. The prompt keeps compiling one form at a
  time and still rejects a forward reference.
- **A failed load names each file once (#244).** `%load-check` stops adding a `load: <path>:`
  prefix, and `%load-reraise` becomes the only place that adds it. A failure in a nested load
  reads `load: outer.scm: load: inner.scm: <message>`: each file appears once, from the outermost
  file down to the one that failed.
- **An unreachable string output port's buffer is reclaimed (#262).** The port record holds a
  reference to the port's runtime storage that the collector can see. The runtime table that maps
  handles to storage no longer keeps that storage alive, and handles whose storage was collected
  are reused. `get-output-string` after `close-port` keeps working for as long as the port is
  reachable. File ports are unchanged.
- **`exact-integer-sqrt` checks its argument (#239).** Anything other than an exact nonnegative
  integer raises a catchable error that names `exact-integer-sqrt`, instead of returning values
  such as `(-1 -2)` or `(1.0 1.0)`.

No change is **BREAKING** for a program that works today. A file that loaded before still loads
the same way. Three observable differences are intended:

- A group that read a redefined name now sees its previous value instead of trapping.
- A compile error in a later definition of a run now prevents the earlier definitions in that run
  from running. `emit run` already behaves this way for a whole program.
- An out-of-domain `exact-integer-sqrt` call now raises an error.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `source-loading`: Loaded definitions are compiled in runs, so definitions in one run can refer
  to each other. Failure reporting names each file once. The completed-effects rule now accounts
  for a compile error inside a run.
- `interactive-repl`: A new requirement for a top-level group: a redefinition inside the group
  starts from the value it redefines, and the group's definitions can refer to each other in
  either order. The per-form forward-reference rule is unchanged, since a group is one form.
- `io-ports`: An unreachable string output port's storage is reclaimed, replacing the clause that
  allowed it to be kept until the process exits.
- `core-language`: `exact-integer-sqrt` signals a catchable error outside its domain.

## Impact

- **Compiler source (crosses the `make regen` barrier):**
  - `src/prelude.scm`: `load`, `%load-check`, `%load-reraise`, the string-port constructor and
    record layout comment, and `exact-integer-sqrt`.
  - `src/repl-core.ss`: group lowering. It tracks each piece's location and carries a
    redefinition's previous value into the new slot.
  - `src/emit.ss` and `src/parse.ss`: one new primitive that exposes a string port's storage
    reference.
  - The generated `lib/scheme/base.sld` and the other partition members, regenerated from the
    prelude.
- **Runtime:** `src/runtime/runtime.c`. The port table holds string-port storage weakly through
  collector disappearing links, moves those links when the table grows, and reuses cleared
  handles. No change to AOT binary dependencies.
- **Tests:**
  - `test/source-load-tests.sh`: mutual recursion, exact message text, nested message, run
    boundaries, redefinition across reloads.
  - `test/runtime-diagnostics-tests.sh`: per-piece locations inside a run.
  - `test/io-ports-tests.sh` and a retention shape check beside
    `test/string-port-scaling-tests.sh`.
  - `test/numeric-conformance-tests.sh`.
- **Docs:** `docs/PERFORMANCE.md` P22 marked resolved. The `load` documentation describes
  definition runs.
- **Release:** a minor bump (0.21.2 → 0.22.0), since `load` and REPL group behavior change.
- **Issues:** fixes #239, #243, #244, and #262.
