# Design

## Context

See `proposal.md` for motivation and `specs/execution-tracing/spec.md` for the observable
contract. This section records the facts about Emit that shape the approach.

**Chez's model** (`s/trace.ss`, `s/syntax.ss`, `csug/debug.stex` in the Chez tree). Every traced
form reduces to one runtime procedure, `$trace-closure name proc`, which returns a variadic
wrapper. `trace-lambda`, `trace-case-lambda`, `trace-let`, and `trace-define` are macros over it;
`trace` reads a top-level variable's value with `top-level-value`, wraps it, stores the wrapper back
with `set-top-level-value!`, and records `(id old new)` in a list so `untrace` can restore it and
`(trace)` can list it, pruning entries whose binding no longer holds `new`. The wrapper keeps the
depth in a `fluid-let` variable, prints through the `trace-print` and `trace-output-port`
parameters, and uses `call/1cc` to compare its continuation with the one saved by the enclosing
traced call: when they are equal, the call is in tail position, so it prints the call line without
nesting or printing a return line, which keeps traced loops in constant space.

**What Emit has that this rests on.**

- *Top-level assignment.* `assign-global` in `src/parse.ss` already accepts `(set! name e)` for a
  REPL session global (`name.gN`) and for a unit's own top-level definition, recording the latter
  as assigned so its direct-call label is withheld from the export table. It rejects imported
  bindings and primitives at compile time. A REPL form reads a session global with `global-ref` at
  call time, so a definition's own recursive call and every caller compiled in an earlier form see
  a later `set!` of the slot.
- *Library-exported macros* may reference the library's private bindings (`docs/MODULES.md`), so
  `trace`'s expansion can call private registry procedures.
- *Escape-only continuations* (`dynamic-extent` spec): continuations are valid only within their
  dynamic extent and have no cheap identity test. `dynamic-wind` after thunks run on every escape
  and on unwinding by `raise` through `guard`.
- *Multiple values*, `make-parameter`/`parameterize`, string output ports, `write` with cycle
  labels and custom record writers.
- *No pretty printer* for user programs; `write` renders on one line.
- *The REPL interactive set* is a table of import declarations, `kReplInteractiveSet` in
  `src/emit.cpp`, run at startup; a library that cannot be resolved produces a warning and the
  session continues.
- `lib/emit/*.sld` outside the baked set (for example `(emit write)`) is **not** a compiler input
  listed by `tools/compiler-inputs.sh --list`, so adding such a library does not cross the
  `make regen` barrier.

## Goals / Non-Goals

**Goals:**

- Everything in Scheme, in one ordinary library, with no compiler pass, runtime C, or bootstrap
  change.
- One wrapper procedure that every traced form reduces to, so there is one place that defines
  the output format.
- Byte-identical trace output across `emit repl`, `emit run`, and `emit build`.

**Non-Goals:**

- Tracing imported bindings or primitives with `trace` (they belong to another unit; see D4).
- Proper tail calls through traced procedures (see D3).
- `trace-do`, `trace-define-syntax`, and expansion tracing -- `emit --dump` already shows what the
  expander produces.
- A pretty printer, value truncation, or column limits -- `trace-print` is the hook for those.
- A command-line switch such as `emit run --trace NAME` that traces without editing source; it
  would need compiler instrumentation and is a separate proposal if wanted.
- Breakpoints, stepping, an inspector, or a stack backtrace.

## Decisions

### D1. A library, not compiler instrumentation

Tracing lives in `lib/emit/trace.sld` as Scheme: `trace-procedure` builds the wrapper and the
binding forms are `syntax-rules` macros over it, exactly Chez's layering.

*Alternatives.* (a) A compiler pass or `--trace` option that wraps named definitions during
lowering: it would trace without source edits, but it touches the compiler core, so every
iteration crosses `make regen`, and it would make traced and untraced builds of the same source
differ in a way the source does not show. (b) A runtime hook in the C call path: it could see
every call, including primitives, but it puts a test on every indirect call in every program and
cannot render Scheme values without calling back into Scheme.

The library choice is what makes the dev-to-ship property free: the REPL, `emit run`, and
`emit build` all compile and link the same `.sld`, so a trace written at the prompt prints the same
lines from a shipped binary. It also keeps binary size honest -- a program that does not import
`(emit trace)` links none of it.

### D2. One wrapper, depth restored by `dynamic-wind`

The wrapper is a variadic closure. It computes depth `d` as the current depth plus one and runs the
call inside `dynamic-wind`, whose before thunk sets the depth to `d` and whose after thunk restores
the saved depth. Inside, it writes the call line, calls the procedure with `apply` under
`call-with-values`, writes the return line from the list of values (one value, several, or
`*** no values ***`), and returns the values with `apply values`.

The depth is a private top-level variable, not a parameter object: Emit is single-threaded, so a
`fluid-let`-style variable restored by `dynamic-wind` has the semantics Chez gets from its
thread-local `fluid-let`, without a parameter lookup on every line. `dynamic-wind`, not a plain
`set!` pair, is what restores the depth after an escape or a `raise` caught by an outer `guard`
(spec: "Calls that exit non-locally restore the depth"). Because escapes do not re-enter, the
before thunk runs exactly once.

*Alternative.* `parameterize` on a depth parameter: equivalent semantics, but it adds a converter
call and a parameter lookup per line for no observable gain.

### D3. Traced calls are not tail calls

Chez detects tail position by comparing `call/1cc` continuations. Emit's escape-only continuations
offer no comparable identity, and the wrapper must regain control after the call to print the
return line and run the after thunk, so a traced call is never a proper tail call: each call in a
traced loop nests one level deeper. This is an observable difference from Chez, pinned by the spec
scenario "A traced loop nests", so no one mistakes it for a bug.

The consequence is bounded: only traced calls lose tail position; calls the traced body makes to
untraced procedures keep theirs. Emit runs non-tail recursion on a large stack (core-language
"Non-tail recursion runs on a large stack"), and a loop deep enough to exhaust it would print an
unreadable trace anyway. The `[d]` depth notation keeps the indentation bounded at 10 columns.

*Alternative considered and deferred.* A runtime primitive that exposes a frame identity would let
the wrapper detect "called in tail position of the enclosing traced call" as Chez does. It is a
runtime and codegen change with LLVM `musttail` interactions, and it is worth doing only if traced
loops prove to be a real need.

### D4. `trace` is `set!` through closures, with a runtime registry

`(trace f g)` expands to a call that passes, for each name, the quoted name, a getter
`(lambda () f)`, and a setter `(lambda (v) (set! f v))` to a private procedure. That procedure
checks the current value is a procedure, wraps it with `trace-procedure` unless the registry
already holds an entry for this name whose wrapper is the current value, stores the wrapper with
the setter, and records `(name getter setter original wrapper)`. `(trace)` prunes entries whose
getter no longer returns their wrapper and lists the rest; `(untrace f)` and `(untrace)` restore
originals through the stored setters, so even the no-argument form needs no reflection on the
top-level environment.

Using an ordinary `set!` is what lets the existing compiler decide what may be traced:
- a REPL session global is assignable, and `global-ref` makes earlier callers and the procedure's
  own recursion see the wrapper;
- a unit's own definition is assignable; the assignment is recorded, withholding its direct-call
  label, so callers in this unit and in importers go through the slot and are traced;
- an imported binding or primitive is a compile-time error already ("cannot assign to an imported
  binding"), which is the right answer -- that slot belongs to another unit, and rebinding it here
  could invalidate a direct-call label this unit never saw.

*Alternatives.* (a) Chez's `set-top-level-value!`: Emit has no reflective top-level environment
in built executables (`eval` is refused there), and adding one would break the
separate-compilation model. (b) Expanding `trace` to a `define` that shadows the name: in the REPL
it would create a new generation, so the procedure's own recursion -- compiled against the old
generation -- would not be traced, which defeats the main use. `trace-procedure` remains the
explicit route for shadowing an imported procedure, with that limitation visible in the source.

The cost of D4 lands only on code that traces: a `(trace f)` anywhere in a unit makes `f` assigned
in that unit, so its calls become indirect. That is the mechanism, not a side effect.

### D5. Output: a whole line at a time, to standard error, flushed

Each line is rendered into a string output port -- prefix, then for a call line `(`, the name, and
each argument through `trace-print` separated by spaces, then `)`; for a return line each value
through `trace-print` -- and then written to the target port with one `write-string`, a newline,
and `flush-output-port`. The target is `(trace-output-port)` or, when that is `#f`, the
`(current-error-port)` of that moment.

- *Standard error* because trace lines are narration about the run, which is what Emit sends to
  stderr (`docs/OUTPUT.md`); standard output stays the program's data, so tracing a pipeline
  stage does not corrupt its output. Chez uses the console port; Emit's split is the better fit.
- *`#f` as the default* rather than capturing the error port when the library initializes, so
  `(parameterize ((current-error-port sp)) ...)` also redirects tracing, and tests can capture it.
- *Whole-line rendering* keeps a line intact even if `trace-print` raises partway, and *flushing*
  puts the call line on the terminal before the body runs, so the last line before a crash shows
  the call that crashed.
- *Trace output ignores `EMIT_VERBOSITY`.* That variable governs what tools say about themselves;
  trace lines are output the program asked for, and silencing them by environment would make a
  traced program behave differently from its source.

### D6. Chez's line format, with the depth shown honestly

The prefix is Chez's alternating `|`/space pattern, and beyond depth ten Chez's bracketed number --
except that Emit prints the actual depth, where Chez prints one less. Keeping the format means
Chez users read Emit traces without a lesson; the bracket fix costs nothing because no tool parses
these lines yet.

### D7. `trace` and `untrace` join the REPL interactive set

One row, `{"(emit trace)", "(import (only (emit trace) trace untrace))"}`, in
`kReplInteractiveSet`. Only the two names typed at a prompt are added; the binding forms are
source-level tools a program imports explicitly. `docs/PROJECTS.md` "REPL-only interactive
procedures" gains the matching table row. The existing fallback -- warn and continue when the
library is unavailable -- covers sessions whose providers lack it.

## Risks / Trade-offs

- [A unit-internal or REPL call to a top-level procedure might be compiled as a direct call that
  bypasses the slot, so recursion would not be traced] → D4 rests on assignment disabling every
  direct-call path, which the code comments in `src/parse.ss` and `src/core.ss` state. Tests pin it
  per path: REPL recursion, batch recursion, a library's internal recursion, and an importer's call
  into a library that traces its own export. A failure is a compiler bug to file as an issue, not a
  reason to change the design.
- [Startup cost: the interactive set now resolves `(emit trace)`, which is not baked, at every
  session start] → it is small and cached by the artifact cache after the first compile. Measure
  session startup before and after, with a cold and a warm cache, and record the numbers in the
  change's validation notes. If the cold cost is material, bake the library or make the interactive
  import lazy -- either keeps the spec. *Measured 2026-12-07 (M-series laptop, `-O1`, three runs
  each):* with the rest of the cache warm, a session reaches its first form in 0.257 s without the
  import, 0.275 s with `(emit trace)` cached (+18 ms), and 0.317 s when `(emit trace)` itself is
  cold (+60 ms, once). The library adds about 100 KB to the cache. Judged not material; the row
  stays.
- [Trace lines on stderr and REPL results on stdout may interleave oddly on a terminal] → each
  trace line is flushed before the body runs and the REPL prints its result after the form
  returns, so the order on a shared terminal is call lines, return lines, result.
- [A redefined REPL name] → after `(trace f)` and a new `(define (f) ...)`, the old generation
  still holds its wrapper, so `(trace)` may list `f` though the current `f` is untraced. Document it
  alongside Chez's equivalent caveat; re-running `(trace f)` traces the new definition.
- [Huge or deep arguments make long lines] → `trace-print` lets the user substitute an
  abbreviating printer; cycles are safe because the default is `write`.
- [Wrapper arity] → the wrapper is variadic, so anything that inspects a procedure's arity would
  see a different arity for a traced procedure. Emit exposes no arity introspection today; if it
  gains one, the wrapper should forward it.

## Migration Plan

Purely additive: a new library and two new names in REPL sessions. A session that already defines
`trace` or `untrace` keeps its own, because a session definition replaces an interactive-set
import. Rollback is removing the library, its manifest entry, and the interactive-set row.

## Open Questions

- Whether a later change should add a command-line way to trace without editing source
  (`emit run --trace NAME`). It would be a compiler-side feature layered on `trace-procedure` and
  does not affect this design.
