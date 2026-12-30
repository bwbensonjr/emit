# Design

## Context

See proposal.md for why. This section covers the current mechanism and the prior decisions it
rests on.

**Generations.** Each prompt `define` allocates a new generation symbol `name.gN`
(`repl-env-define!`, `src/parse.ss`), and the session environment maps the name to its newest
generation. The original `interactive-repl` design (archived `2026-07-12-interactive-repl`,
D1) chose this because it gives "later forms see the new binding, already-compiled forms keep the
old" semantics "for free". It rejected a runtime environment array, whole-session recompilation,
and disallowing redefinition. A mutable slot per name, updated in place, was never among the
alternatives. Later changes built on generations without revisiting them:

- **Group carries.** `load-fidelity-and-port-reclamation` D4 copies a redefined name's old value
  into its new generation before a group runs (`repl-group-carries`, `src/repl-core.ss`).
- **Hoisting.** `immutable-literals-and-hot-path-sweep` D8 hoists only names the group does not
  carry.
- **Session index.** `repl-incremental-session-index` D4 and D7 keep shadowed generation rows.
- **Transformer references.** `correct-import-bindings-and-local-macros` keeps old generations
  addressable for definition-site references held by transformers.

**`set!` already updates in place.** Issue #5 made a session global assignable (`assign-global`,
`src/parse.ss`). A REPL form reads a session global with `global-ref` at each call
(`add-execution-tracing` design, lines 21-26), so a `set!` reaches every earlier caller. Measured
on `build/emit` 0.26.3, the #306 program with `set!` in place of the second `define` prints
`(2 2 1 2)` at `-O0` and at `-O2`. The in-place model therefore needs no new runtime or codegen
mechanism: the slot and the load-at-call already exist.

**What must not change.** Cross-unit direct calls rest on a library slot never being written
after its `__init` (`cross-unit-direct-calls` D4, amended by `library-toplevel-set`; restated in
`docs/MODULES.md`). The third leg of that argument is that "a REPL redefinition binds a fresh
*program* global rather than touching the library's slot". That leg must still hold after this
change.

**R7RS.** `docs/r7rs/06-program-structure.md` (lines 612-616) says top-level REPL definitions "are
truly equivalent to assignments, unless the identifier is defined as a syntax keyword".
`docs/r7rs/11-language-changes.md` (lines 177-178) describes redefinition of procedures having
retroactive effect. No earlier design cites either passage.

## Goals / Non-Goals

**Goals:**

- A prompt redefinition of a session-owned name behaves as an assignment to its existing slot.
- The library-slot invariant behind cross-unit direct calls is unchanged.
- Emitted IR for a form that defines a new name, or uses no redefined name, is unchanged.
- Record the evaluation #306 asks for (per-call cost, retained slots, JIT code) with measurements.

**Non-Goals:**

- Forward references at the prompt. They stay an unbound-variable error, as
  `load-fidelity-and-port-reclamation` decided for #243. Follow-up: #311.
- Reclaiming JIT machine code of superseded definitions. Updating a slot does not free the code
  of the procedure it replaces; that is the code-memory question, and it stays as it is.
- The first-definition half of #310 (a first `define` whose initializer traps leaves the name
  reading `0`).
- Changing library bodies or batch programs. Both already treat a name defined twice as one
  variable.

## Decisions

### D1. A redefinition reuses the name's slot

A top-level `define` of a name whose current binding is a session generation stores into that
generation's slot. It does not allocate a new one, so the generation counter, the owned globals,
and the root table stay as they are. The only growth is one environment row per redefinition,
for the expander's renamed target described below; before this change each redefinition added two
rows and a slot.

The decision happens in two places. The binding-aware expander renames a redefined binder to a
fresh target (`%binding.N.f`) and aliases the source name to it, so `src/parse.ss` sees a name the
environment does not know. Before any registration, `src/repl-core.ss` maps each such target to
the session global its source name denotes, using the session's bindings from before the form.
`repl-define-slot!` in `src/parse.ss` then makes the final decision with the D2 test. The same
mapping fixes #312: the initializer of `(define x (+ x 1))` resolves `x` to the renamed target,
which before this change had no slot yet.

- **Rejected: keep generations and also write the old slots.** Each redefinition would add a slot,
  and a later `set!` would update only the newest, so old callers would diverge again.
- **Rejected: an indirection cell per name.** The slot already is that cell: every reference loads
  it at the call.

### D2. Ownership uses the test `set!` already uses

A name is session-owned exactly when `set!` of it would be admitted as a session-global
assignment: its binding is a runtime binding whose symbol is a session generation (`n.gN`). Every
other case allocates a new generation, as today:

- an imported or prelude binding;
- a primitive;
- a name currently bound as a macro;
- a name with no binding.

This keeps the library-slot invariant without restating it. The first `define` of `abs` creates
`abs.g0`, and the library's `abs` slot is never written. Later definitions of `abs` update
`abs.g0`. A name rebound as a macro loses its environment row, so defining it as a variable again
starts a new generation, and forms compiled before the macro keep the old slot.

- **Rejected: a separate predicate.** Two tests for the same question could drift, and a
  disagreement would allow a store into a slot `set!` refuses.

### D3. Lambda and value timing stays as it is

A `lambda` definition is still visible to its own body, and a value definition still reads the
previous value in its initializer (`(define x (+ x 1))`). With one slot both hold trivially: the
initializer runs before the store. A side effect follows: an initializer that traps leaves the
previous value in place, which fixes the redefinition half of #310.

### D4. Groups carry only what they do not own

A group's session-owned redefinitions need no carry, because the slot already holds the value the
name had before the group. `repl-group-carries` keeps producing carries for names whose prior
binding is imported or primitive, the case `load-fidelity-and-port-reclamation` D4 already singled
out.

`repl-group-carries` still lists a session-owned name with its prior value; the group leaves out
only the store, which would copy the slot into itself. Because the name stays in the carry list,
the hoisting rule of `immutable-literals-and-hot-path-sweep` D8, which hoists only uncarried
names, keeps a redefinition of a session-owned name in its source position.

### D5. Definition-site references follow the slot

A transformer's definition-site reference to a session-owned name names that name's generation
symbol, which D1 leaves unchanged, so the macro observes the new value. This matches a batch
program, where the macro and the procedure share one top-level variable. The machinery that keeps
old generations addressable stays: it still serves names that are rebound as macros or that start
a new generation under D2.

### D6. No backend change

A redefining form stores into a global declared `external` in its module, the IR shape a `set!` of
a session global produces today. The `prior` slot table in `repl-compile-source-form` already
classifies that symbol as emitted earlier. `emit-repl-module`, the JIT optimization profile, and
the runtime are unchanged.

### D7. Documentation follows the contract

These documents state the old contract and are updated:

- `docs/TRACING.md`: the redefinition caveat; `trace` itself does not change.
- `docs/PROJECTS.md`: "shadows the earlier one for subsequent forms".
- `docs/MODULES.md`: the REPL rows and the direct-call invariant wording.
- `openspec/explorations/namespace-model.md`: its generation description.

Historical entries in `docs/PERFORMANCE.md` stay as written; a new entry records this change's
measurements.

## Risks / Trade-offs

- **[A test or document still assumes the old contract]** → Search the test tree for redefinition
  cases that call an earlier-compiled procedure. Run every REPL, source-loading, tracing, and
  memory suite, and flip only the cases whose expected value is the contract itself.
  `group-earlier-forms-keep-capture` is the known one. Tests that save a value
  (`global-roots-tests.sh`, `repl-memory-tests.sh`) must keep their old expectations.
- **[A store reaches a library slot]** → D2 reuses `set!`'s admission test. The existing
  `cross-unit-direct-call-tests.sh` regression stays, and a new case redefines an imported name
  twice and checks that a procedure compiled before the first shadow still calls the library.
- **[A group that traps part-way leaves some names updated]** → An earlier caller now observes
  the stores that ran before the trap. A loaded file behaves the same way in Chez. The behavior is
  documented, not prevented.
- **[The session index mishandles a form that adds no environment row]** → A form that only
  redefines already adds nothing, as with `set!` today. A session-index test covers a long run of
  redefinitions of one name.
- **[Incompatible for users who relied on the old contract]** → To keep a previous version
  explicitly, save it as a value (`(define old-f f)`) or give the new definition another name. The
  CHANGELOG says so.

## Migration Plan

This is a compiler-source change. Edit `src/parse.ss` and `src/repl-core.ss`, then run
`make regen`, the full native regression, the source units, the classified reference suites, and
`bash tools/test.sh source`. The release is `0.27.0`. Rollback is a revert followed by `make
regen`; no data or artifact format changes.
