# Proposal

## Why

Emit gives a developer no way to watch a program run: to see which procedures are called, with
what arguments, and what each returns, the only tool today is hand-inserted `display` calls that
must be written, removed, and kept from shipping. Chez Scheme -- Emit's bootstrap host -- has had a
compact, well-understood answer for decades (`trace`, `trace-lambda`, `trace-define`, and the
indented `|(f 5)` / `|2` call tree). The REPL is Emit's primary development loop, and this is the
most basic piece of introspection that loop is missing.

## What Changes

- A new ordinary library, **`(emit trace)`**, written in Scheme and compiled like any other
  library, so a program pays for tracing only when it imports it. It exports:
  - `trace-lambda`, `trace-case-lambda`, `trace-define`, and `trace-let` -- binding forms that
    behave like their untraced counterparts but report each call's arguments and each return's
    values.
  - `trace` and `untrace` -- forms that wrap and unwrap the value of an existing top-level binding
    the current program, library, or REPL session owns, so recursive and caller calls through that
    binding are reported. `(trace)` lists what is traced; `(untrace)` restores everything.
  - `trace-procedure` -- the procedure underneath: wrap any procedure value under a name.
  - `trace-output-port` and `trace-print` -- parameter objects selecting where trace lines go and
    how each datum is rendered.
- Trace output uses Chez's call-tree layout (alternating `|` and space per nesting level, `[n]`
  beyond depth ten) so it is familiar to Scheme programmers, and goes by default to
  **standard error**, Emit's narration stream, leaving standard output to the program's data.
- A traced form means the same thing in `emit repl`, `emit run`, and a built executable: the
  library is shared by every execution path, so a trace developed at the prompt reproduces exactly
  in a shipped binary.
- The REPL's interactive set -- the few names a session has without an import -- gains `trace`
  and `untrace`, so a procedure defined at the prompt can be traced at the next prompt.
- Deliberate, documented differences from Chez: a traced call is not a proper tail call (Emit's
  escape-only continuations give no continuation identity to detect tail position); output is a
  single-line `write`, not a pretty-print; imported and primitive bindings cannot be traced by
  `trace` (their slots belong to another unit) -- `trace-procedure` covers that case.

## Capabilities

### New Capabilities

- `execution-tracing`: the `(emit trace)` library -- traced binding forms, `trace`/`untrace` over
  owned top-level bindings, the trace output format and its port and printer parameters, behavior
  under multiple values, escapes, and errors, and identical behavior across execution paths.

### Modified Capabilities

- `interactive-repl`: the "small set of interactive procedures without an import" requirement
  grows from `load` alone to `load`, `trace`, and `untrace`.

## Impact

- **New code**: `lib/emit/trace.sld`; an entry in `emit-libs.scm`; one row in the REPL's
  interactive-set table in `src/emit.cpp` (`kReplInteractiveSet`).
- **Compiler**: no pass changes are expected. `trace` expands to an ordinary `set!` of a top-level
  binding, which the compiler already supports for session globals and a unit's own definitions
  (issue #5, library-toplevel-set). That assignment withholds the binding's direct-call label, as
  any assignment does; this is the mechanism that makes recursive calls observable, and its
  performance cost applies only to code that traces.
- **Docs**: a tracing section in the user-facing docs; `docs/PROJECTS.md` "REPL-only interactive
  procedures" kept in step with the interactive set.
- **Tests**: a new `test/execution-tracing-tests.sh` suite covering REPL, `emit run`, and
  `emit build`, registered with `tools/test.sh`.
- **Release**: new public library and REPL behavior -- a minor version bump with a `CHANGELOG.md`
  entry.
