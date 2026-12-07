# Tasks

## 1. The wrapper and its output (design D2, D5, D6)

- [x] 1.1 Create `lib/emit/trace.sld` defining `(emit trace)`, importing `(scheme base)` and
  `(scheme write)`, with `trace-output-port` (default `#f`, converter accepting `#f` or a textual
  output port) and `trace-print` (default `write`, converter requiring a procedure); add
  `(library (emit trace) (source "lib/emit/trace.sld"))` to `emit-libs.scm`. Verify with
  `emit run` on a program that imports `(emit trace)` and evaluates `(trace-print)`, and confirm
  `bash tools/compiler-inputs.sh --list` does not list the new file, so no regen is needed.
- [x] 1.2 Implement the private depth variable, the prefix renderer (alternating `|`/space up to
  depth 10, `[d]` beyond), and the whole-line writer that renders into a string port, then writes,
  newlines, and flushes to `(trace-output-port)` or the current error port. Verify with a test
  program that prints the prefixes for depths 1, 2, 3, 10, 11, and 12 against the spec values.
- [x] 1.3 Implement and export `trace-procedure`: check its argument is a procedure, return a
  variadic wrapper that writes the call line, runs the call under `dynamic-wind` and
  `call-with-values`, writes the return line for one, several, or zero values, and returns all of
  them. Verify with the spec scenarios "A single call and return", "Arguments and results are
  written, not displayed", "Two values", "No values", and "An arity error still shows the call".
- [x] 1.4 Create `test/execution-tracing-tests.sh` (following `test/custom-writers-tests.sh`:
  `tools/log.sh` narration, temp dir, `EMIT_TEST_KEEP`), with expected trace text compared
  byte-for-byte against stderr; cover tasks 1.2 and 1.3 plus "Standard output carries only
  program data", "Trace output can be captured" (string port, nothing on stderr), parameterizing
  `current-error-port`, "Output survives a crash", "The default renders with write", "A custom
  printer abbreviates values", and "Cyclic data do not hang the tracer". Register the suite in
  `tools/test-registry.json` and verify `bash tools/test.sh --suite <id>` passes.

## 2. Depth under escapes and tail calls (design D2, D3)

- [x] 2.1 Add tests for "An escape skips the return line" (escape continuation captured outside
  two nested traced calls) and "A guarded error restores depth" (`guard` around a raising traced
  call, followed by another traced call), and verify they pass in the suite.
- [x] 2.2 Add a test pinning "A traced loop nests" and one showing that an untraced tail-recursive
  helper called from a traced procedure still runs a long loop (for example 10,000,000 iterations)
  without exhausting the stack. Verify both pass.

## 3. Traced binding forms

- [x] 3.1 Implement and export `trace-lambda`, `trace-case-lambda`, `trace-let`, and
  `trace-define` (both the `(name . formals)` and the `name expr` shapes) as `syntax-rules` macros
  over `trace-procedure`. Verify with the spec scenarios "Recursive calls indent",
  "trace-case-lambda dispatches on arity", "trace-define defines a procedure", "trace-define names
  an existing procedure value", "Untraced calls do not count toward depth", and the depth-12
  scenario, added to the suite.
- [x] 3.2 Add a test library under the suite's temp dir that exports a `trace-define`d procedure
  and a program that imports and calls it; verify the call is traced ("trace-define works in a
  library") under both `emit run` and `emit build`.

## 4. trace and untrace (design D4)

- [x] 4.1 Implement the private registry (`name`, getter, setter, original, wrapper), its pruning
  rule, and the exported `trace` and `untrace` macros that pass quoted names with getter and setter
  closures to it. Verify with the spec scenarios "Tracing a definition traces its recursion",
  "Callers compiled earlier see the trace", "Tracing twice does not double the output", "A
  non-procedure is refused", "untrace stops the output", "untrace with no names restores
  everything", "A reassigned binding is no longer traced", and "A previously captured traced value
  stays traced", in an `emit run` program.
- [x] 4.2 Verify that `trace` reaches every call through the binding on each compilation path, one
  test each: a batch program's recursive top-level procedure; a library that `trace`s its own
  internal recursive procedure; a program importing a procedure whose library `trace`s it in its
  body (the direct-call label must be withheld); and REPL recursion after `(trace f)` in a later
  form. If any path bypasses the slot, open a GitHub issue with the reproduction and stop to
  reconcile the design before continuing.
- [x] 4.3 Add tests for "An imported procedure is refused" (compile-time error naming
  `list-tail`, program does not run; in the REPL, the error is reported and the next form still
  evaluates) and "trace-procedure wraps any procedure value". Verify they pass.

## 5. REPL interactive set (design D7)

- [x] 5.1 Add the row `{"(emit trace)", "(import (only (emit trace) trace untrace))"}` to
  `kReplInteractiveSet` in `src/emit.cpp` and rebuild with `make`. Verify with REPL tests for
  "trace works at the prompt without an import", the updated "Only the declared procedures are
  added" (`trace-lambda` and `trace-procedure` unbound), "An explicit import of (emit trace) adds
  the rest of the library", and `--no-prelude` leaving `trace` unbound, plus the existing
  interactive-set tests still passing.
- [x] 5.2 Measure `emit repl` startup to the first prompt before and after 5.1, with a cold and a
  warm `EMIT_CACHE`, and record the numbers in the suite's narration or the PR description. If the
  cold-cache cost is material, stop and decide with the user between baking the library and a lazy
  import before continuing.
- [x] 5.3 Update `docs/PROJECTS.md` "REPL-only interactive procedures" with a `trace`/`untrace` row
  and a short transcript; verify the transcript by running it in `emit repl`.

## 6. Documentation and fidelity

- [x] 6.1 Add a tracing section to the user documentation (in `docs/PROJECTS.md` near "The
  development loop", or a new `docs/TRACING.md` linked from it): the forms, the output format, the
  parameters, and the documented differences from Chez (no tail calls through traced procedures,
  single-line `write`, owned bindings only, the actual depth in `[d]`, the REPL redefinition
  caveat). Verify every example in it by running it.
- [x] 6.2 Add the fidelity test: one traced program run with `emit run`, built with `emit build`
  and executed, and fed form by form to `emit repl`; verify the stderr streams of the two batch
  paths and their stdout streams are byte-identical, and the REPL's trace lines match.
- [x] 6.3 Verify "An untraced program does not carry the library": build a program that does not
  import `(emit trace)` and confirm its executable contains none of the library's symbols.

## 7. Release and integration

- [x] 7.1 Bump `VERSION` to the next minor (new public library and REPL behavior) and add a
  matching `CHANGELOG.md` section describing `(emit trace)` and the interactive-set addition.
- [x] 7.2 Run `make format` on `lib/emit/trace.sld` and `make format-check`, then the classified
  checks for a host and library change: `bash tools/test.sh dev --changed main`, the new suite, and
  the existing interactive-REPL and custom-writers suites. Run `openspec validate
  add-execution-tracing --strict`. Verify all pass.

## Workflow follow-up

- Finish the change with the `emit-finish-change` skill: sync the delta specs, archive, and open
  the pull request through `tools/release-handoff.sh`.
