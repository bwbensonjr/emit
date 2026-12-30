# Tasks

## 1. Baselines and inventory (no edits)

- [x] 1.1 On the unmodified tree, write `measurements.md` with the revision, machine, and
  toolchain. Record the #306 program's result typed form by form, with `set!` in place of the
  second `define`, through `load`, `emit run`, and `emit build`, at `-O0` and `-O2`. Verify the
  figures reproduce the context in design.md: `(1 2 1 1)` typed form by form, `(2 2 1 2)`
  everywhere else
- [x] 1.2 Measure the evaluation #306 asks for, on the unmodified tree, as separate figures. Use
  sessions that redefine one procedure 1,000 and 4,000 times, then call a caller compiled before
  the first redefinition 1,000,000 times. Record: the session's global slot count (from `--dump`
  or the emitted modules), peak RSS, the time per redefinition form, and the time per call. Keep
  JIT code memory as its own line. Verify each figure is a median of 3 runs and names its command
- [x] 1.3 Inventory every test and document that states or pins the old contract. Grep `test/`,
  `docs/`, `openspec/specs/`, and `openspec/explorations/` for redefinitions followed by a call
  through a procedure compiled earlier. Classify each case as "flips" (it calls through a name) or
  "holds" (it saves a value). Verify `group-earlier-forms-keep-capture` is listed as flipping, and
  the `global-roots-tests.sh` and `repl-memory-tests.sh` captures as holding
- [x] 1.4 Copy `bench/repl-ir-identity.sh` from the archived
  `2026-12-20-repl-incremental-session-index` change into this change's `bench/`, and run it
  with the base commit as both sides over a transcript
  that defines new names, redefines names, and shadows an imported name. Verify every form is
  reported identical, so the harness is ready to separate expected IR changes from unexpected ones
  after group 2

## 2. A redefinition reuses its slot (design D1 to D3, D5)

- [x] 2.1 In `src/parse.ss`, make a prompt `define` of a name whose current binding is a session
  generation return that generation's symbol rather than allocating one. Use the binding test
  `assign-global` applies (design D2), shared rather than copied. Keep `lambda`-before and
  value-after registration timing. In `src/repl-core.ss`, map an expander-renamed target to its
  source name's session global before registration (design D1). Verify
  `bash tools/test.sh units` passes
- [x] 2.2 Add source-unit cases, run under Chez, for each new `interactive-repl` scenario that a
  single-form session reaches. Values need the native JIT, so each case asserts the slots a form
  defines, declares, and stores into; group 4 checks the values natively:
  - the #306 program's redefinition stores into the global `run` and the macro reference;
  - an imported name, shadowed and then redefined, stores into its session global, never the
    library's;
  - `(define x (car '()))` after `(define x 1)` stores into `x`'s existing global, and
    `(define x (+ x 1))` compiles (#312);
  - a name rebound as a macro and then defined again starts a new generation;
  - a long run of redefinitions of one name allocates no generation.

  The cases are `test/repl-redefinition-tests.ss`, registered as units suite
  `repl-redefinition-chez`. Verify they fail on the base commit and pass with 2.1
- [x] 2.3 Run `bench/repl-ir-identity.sh` from the base commit against the edited tree over the
  1.4 transcript. Verify the only forms whose IR differs are redefinitions of session-owned names,
  and that each of them stores into the existing global instead of defining a new one
- [x] 2.4 Update `docs/PROJECTS.md`, the REPL and direct-call invariant wording in
  `docs/MODULES.md`, and the generation description in `openspec/explorations/namespace-model.md`
  to the in-place rule. Verify a grep of those files for "subsequent forms", "fresh generation",
  and "fresh program global" finds no sentence that still states the old contract for
  session-owned names

## 3. Groups carry only what they do not own (design D4)

- [x] 3.1 In `src/repl-core.ss`, register a group's session-owned names without new generations,
  and emit carries only for imported and primitive prior bindings: a session-owned name's carry
  would store its slot into itself, so it is left out. The carry list still marks the name as
  already bound, so `repl-group-order` keeps its definition in source order. Verify
  `bash tools/test.sh units` passes
- [x] 3.2 Add or flip source-unit cases for the group scenarios in the `interactive-repl` delta.
  `(begin (define (g) 2))` after `h` must give `2`; reading before redefining must give
  `(10 20)`; a carried imported name must give `(3 0)`; a value definition calling a later
  procedure in the group must still give `2`. Verify each passes under Chez

## 4. Regenerate and accept natively

- [x] 4.1 Run `make regen` after groups 2 and 3 are complete. Then run
  `bash tools/test.sh full`, `bash tools/test.sh units`, the classified targeted reference suites,
  and `bash tools/test.sh source`. Verify all pass and record each suite's result and duration in
  `measurements.md`
- [x] 4.2 In `test/repl-interactive-tests.sh` (the Chez driver, reference profile), flip
  `group-earlier-forms-keep-capture` to `2`. In it and in `test/repl-host-tests.sh` (the native
  host, full profile), add cases for:
  - the #306 program typed form by form;
  - an imported name shadowed and then redefined;
  - a redefinition whose initializer traps;
  - a value redefinition that reads the value it replaces (#312).

  Flip the host's `large-session` caller to `new`. Verify both suites pass and each new case
  gives the old answer on the installed 0.26.3
- [x] 4.3 Add a fidelity check (`redefinition-fidelity` in `test/repl-host-tests.sh`) that runs the
  #306 program four ways: typed form by form, through `load`, with `emit run`, and as an
  `emit build` executable. Verify all four print `(2 2 1 2)`
- [x] 4.4 In `test/jit-optimization-tests.sh`, extend the redefinition case at `-O1` and `-O2` so
  a caller compiled before the redefinition is also called. Verify it gives the unoptimized result
- [x] 4.5 In `test/cross-unit-direct-call-tests.sh`, add a case that redefines a `(scheme base)`
  export twice at the prompt. Verify a procedure compiled before the first redefinition still
  calls the library's binding, so no store reached a library slot
- [x] 4.6 In `test/source-load-tests.sh`, add the reload scenario from the `source-loading` delta:
  a second file redefines `g`, and `f` from the first file observes it. Verify it passes, and
  that `Redefinition across reloads keeps the earlier value` still gives `(10 20)`
- [x] 4.7 Add a tracing case: `(trace f)`, then a new `(define (f) ...)`, then a call through an
  earlier caller. Verify the call prints no trace lines, and update the redefinition note in
  `docs/TRACING.md` to describe that behavior

## 5. Evaluation record and release

- [x] 5.1 Repeat 1.2's measurements on the regenerated build. Record before and after side by side
  in `measurements.md`, and add an entry to `docs/PERFORMANCE.md` with the per-call cost, slots
  and RSS retained per redefinition, and the JIT code note. Verify per-call time is unchanged
  within noise and slot count no longer grows with redefinitions
- [x] 5.2 Set `VERSION` to `0.27.0` and add its `CHANGELOG.md` section. Name the incompatible
  REPL change, how to keep a previous version explicitly (`(define old-f f)`), the #310 half it
  fixes, and the scratch-file cleanup. Verify `tools/release-handoff.sh preflight` accepts the
  version and section
- [x] 5.3 Run `openspec validate repl-redefinition-in-place --strict` and
  `openspec validate --all`. Verify both pass

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync the specs, archive into the same pull request
  with `Fixes #306` and `Refs #310`, and hand off with `tools/release-handoff.sh`.
- After merge, add a comment to #310 that names the remaining first-definition half.
