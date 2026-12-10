# Tasks

Groups 1 to 4 edit compiler inputs (`bash tools/compiler-inputs.sh --list`). Verify them against
current source with `bash tools/test.sh units` and the Chez driver (`chez --libdirs src --script
src/compile.ss`) while iterating. Group 5 is the single `make regen` barrier crossing. Do not
edit compiler inputs again until group 5's validation has finished. Groups 6 and 7 are
runtime, host, and test work and need no regen unless they reopen a compiler input.

## 1. Top-level form locations (design D3, D4)

- [x] 1.1 Add `toplevel-form-lines` to `src/core.ss` (design D3): a scanner that returns each
  top-level datum's 1-based starting line, and that callers treat as unusable when its count
  differs from `read-all-from-string`'s. Verify with a Chez unit test over a source with a shebang
  line, a `#;` datum comment, a nested block comment, strings and `|...|` symbols containing
  brackets, character literals such as `#\(`, and a form spanning several lines. It must agree
  with the reader's form count on every `demos/*.scm`.
- [x] 1.2 Add the internal `(%form-location <file> <line>)` form. The compile drivers for
  `emit run`, `emit build`, `emit lib`, and standard input insert it before each top-level form.
  The recorded file follows D4: the path as given, library-relative for library units, `<stdin>`
  for standard input, and none for the prelude and baked libraries. Verify with a stage dump
  (`docs/PIPELINE.md` dump levels) of a three-form program showing one marker per form with the
  right lines, identical under the Chez and native drivers.
- [x] 1.3 Make parsing and expansion treat the marker as transparent. It survives `begin` splicing
  and macro-generated top-level forms in sequence position. In a library body it counts as neither
  a definition nor a command. Tree-shaking keeps it only with the form it precedes. Verify that
  `test/library-body-declarations-tests.sh`, `test/aot-tree-shaking-tests.sh`, and
  `test/module-scaffold-baseline.sh` pass under current source, and add a unit test where a
  macro expanding to two `define`s keeps the marker's line for both.

## 2. Procedure names and descriptors (design D1, D2)

- [x] 2.1 In `src/passes/lower.ss`, derive the source name for each code label lowered from a
  top-level `global-set!` initializer, a closure or `letrec` block, and a known local procedure.
  Strip only rename's exact suffix form, so a user name such as `foo.min` survives. Record the
  current marker's file and line as the definition location. Verify with unit tests covering a
  top-level `define`, an internal `define` (it gets its enclosing top-level form's line), a named
  `let`, `foo.min`, and an anonymous `lambda` (no name).
- [x] 2.2 In `src/emit.ss`, emit one private constant descriptor `{name, file, line}` per named
  code block, deduplicating the file string per unit. Pass it, or `null` for an anonymous
  procedure, as a third argument from `emit-arity-check` to `rt_arity_error`, and update its
  `declare`. Change `rt_arity_error` in `src/runtime/runtime.c` in the same commit to format
  `<name>: arity error: ...` and record the descriptor in `rt_trap_callee`. If the message would
  overrun `rt_trap_msg`, truncate the name, never the counts. Verify by building an `apply`-based
  arity failure through the Chez driver: the message reads `f: arity error: expected 3
  argument(s), got 2`, and a 200-character name still ends in `got 2`.
- [x] 2.3 Confirm that a procedure traced with `(emit trace)` reports its traced name, or the
  untraced procedure's message, in an arity error, as the execution-tracing spec's "same arity
  error" requires. Verify by extending `test/execution-tracing-tests.sh`'s arity scenario.

## 3. The current-form cell (design D3)

- [x] 3.1 Lower each `%form-location` marker in `src/emit.ss` to a store of a pointer to a static
  `{file, line}` constant into a runtime cell, `rt_current_form`, declared in
  `src/runtime/runtime.c`. A program unit's prompt-typed REPL forms carry no marker and store
  null. Verify with an IR dump showing exactly one store per top-level form, and none inside
  procedure bodies.

## 4. load carries locations (design D5)

- [x] 4.1 In `load` (`src/prelude.scm`), compute each form's starting line from the port's buffer
  index before each `read`, skipping inter-form whitespace and comments, and prefix the rendered
  text with the `%form-location` marker for the loaded path and that line, wrapped with the form
  in one `begin`. Bind `%form-location` in REPL sessions so the marker resolves. Use only
  primitives the current bootstrap has, so `lib/scheme/load.sld` stays seed-compatible (no
  explicit save and restore of the cell; the outer file's next marker restores it, per design D5). Verify
  with a Chez unit test that the line computation gives the right lines for a three-form file
  with comments between forms. The end-to-end `load` scenarios are verified natively in task 7.1.

## 5. Regenerate and validate the compiler (the barrier)

- [x] 5.1 Run `make regen` once, after groups 1 to 4 are complete. Expect convergence at fixed-point
  iteration 2, about 5 self-compiles. Verify that `python3 tools/source-fingerprint.py --status`
  reports matching digests.
- [x] 5.2 Run `bash tools/test.sh full`, `bash tools/test.sh units`, `bash tools/test.sh source`,
  and the targeted reference suites the change classifies. Record the results in the change
  directory, and treat timeouts as unfinished, not passed.
- [x] 5.3 Measure binary size and call cost. Compare `build/emit` and a small `emit build`
  executable before and after, and time a call-heavy benchmark within one top-level form (spec:
  "A hot loop is unaffected"). Record the numbers in `measurements.md` in the change directory.

## 6. One report per uncaught error (design D6)

- [x] 6.1 Add `rt_report_uncaught(FILE *)` to `src/runtime/runtime.c`. It writes the message and
  the context lines derived from `rt_trap_callee` and `rt_current_form`. Move the printing in
  `rt_raise` and in the `rt_trap_deliver` fall-through behind `rt_trap == NULL`, so only the
  hostless path prints, through that function. Guard the callee line against a stale callee by
  matching it in the message (design D6, cell lifetime). Verify with an `emit build` executable: an uncaught `car`
  error and an arity error each print the message once, followed by the expected context lines.
- [x] 6.2 In `src/emit.cpp`, replace `emit run`'s `emit run: trap: ` line with a call to
  `rt_report_uncaught(stderr)`, keeping the non-zero exit status. In `run_thunk`'s two trap
  branches, print `!trap: <msg>` followed by the context lines on stdout. Verify that `emit run
  b.scm` and `./b` write byte-identical stderr, and that a REPL arity error yields one `!trap:`
  line and nothing on stderr.
- [x] 6.3 Audit every `rt_trap` setter in `src/emit.cpp` and `src/run-boot.cpp` (22 sites today).
  Confirm that each catch branch reports, so the ownership rule silences no error. The
  compile-time `error: compiler trap:` and `error: library init trap:` reports must remain as the
  single line. Verify by forcing a compiler trap and a library-initialization trap and checking
  that each prints exactly one line.
- [x] 6.4 Audit the suites that merge stderr into stdout or match trap text (start with
  `grep -rln '2>&1' test/*.sh` intersected with suites that exercise errors). Update any
  expectation of the duplicated copy. Verify that `bash tools/test.sh full` passes.

## 7. The runtime-diagnostics suite and documentation

- [x] 7.1 Create `test/runtime-diagnostics-tests.sh`, following `test/execution-tracing-tests.sh`
  (`tools/log.sh` narration, temp dir, `EMIT_TEST_KEEP`), with byte-exact expectations covering
  every scenario in `specs/runtime-diagnostics/spec.md` across `emit run`, `emit build`, and
  `emit repl` with `load`. Register it in `tools/test-registry.json`, pin it in
  `test/validation-coverage-tests.py`, and verify that `bash tools/test.sh --suite
  runtime-diagnostics` and `python3 test/validation-coverage-tests.py` pass.
- [x] 7.2 Add a "When a program fails" section to `docs/PROJECTS.md` (the user guide;
  `docs/DEVELOPMENT.md` is about developing the compiler). Show the message and
  context lines on each path, explain that lines are those of the enclosing top-level form, and
  say that backtraces are not provided. Update the error-path wording in `docs/PRIMITIVES.md`
  (runtime arity errors) and `docs/PROJECTS.md` (trap isolation). Verify that each documented
  example's output matches a run of it.
- [x] 7.3 Bump `VERSION` by a minor version and add the matching `CHANGELOG.md` section. Name both
  breaking output changes: the `<name>: ` prefix on arity-error messages, and `emit run` dropping
  `emit run: trap:` and the duplicate stderr copy. Verify that the release preflight
  (`tools/release-handoff.sh preflight`) accepts the bump.

## Workflow follow-up

- Finish the change with the `emit-finish-change` skill: sync specs, archive, and open the pull
  request.
- Open a follow-on exploration for dynamic diagnostics: frame-pointer backtraces with per-unit code
  address tables, using the D2 descriptor as each table row.
