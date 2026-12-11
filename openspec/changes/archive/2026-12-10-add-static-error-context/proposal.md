# Proposal

## Why

When a program fails, Emit names neither the procedure involved nor where it is in the source.
An arity error reads `arity error: expected 3 argument(s), got 2` in `emit run`, in a REPL
`load`, and in a built executable alike, so the only way to find the fault is to bisect the
program by hand. Every piece of information needed to do better, except a backtrace, is already
known at compile time and is thrown away.

## What Changes

- A procedure bound by a definition, `letrec`, named `let`, or internal definition carries its
  source name into its compiled code as a static constant. An arity error names the callee:
  `f: arity error: expected 3 argument(s), got 2`.
- The compiler records the line of the top-level form each procedure was defined in, for source
  read from a file, so a diagnostic can say where the callee is defined (`f` at `day-06.scm:3`).
- A program records, as it runs, which top-level form is executing. An uncaught runtime error
  reports that form's file and line in `emit run`, `load` in `emit repl`, and a built executable,
  as one context line after the message.
- The line is approximate by design: the line of the top-level form containing the code, not of
  the exact subexpression or call site.
- **BREAKING** (message text only): the message of an arity-error condition gains a leading
  procedure name when the callee is named. A `guard` handler that matches the exact message
  string changes; the condition's kind and irritants do not.
- An uncaught error is reported exactly once. Today the runtime prints the message to stderr and
  then the host prints it again (`emit run: trap: <msg>`, or the REPL's `!trap: <msg>`). After this
  change the runtime prints only when no host will catch the error, as in a built executable. When
  a host catches the error, the host prints the one report.
- **BREAKING** (output only): `emit run` no longer prints the `emit run: trap: ` line. Its stderr
  for an uncaught error is the bare message plus context lines, byte-identical to the built
  executable's. The exit status stays non-zero. The REPL keeps its `!trap: <msg>` result line and
  drops the duplicate copy on stderr.
- No runtime cost on calls that succeed. The added data is one string per named procedure and
  one store per top-level form.

## Non-goals

- Backtraces, or naming the procedure in which a primitive such as `car` failed. That needs
  dynamic information (frame-pointer walking plus per-unit address tables, registered by the JIT
  as well) and is left to a follow-on change.
- Positions finer than a top-level form: call sites, nested subexpressions, positions through
  macro expansion.
- Changing the REPL's `!trap:` result-line format or the compile-time `error:` reports.

## Capabilities

### New Capabilities

- `runtime-diagnostics`: what an uncaught runtime error reports and how often. It covers the
  procedure's name, its defining form's location, the executing top-level form's location, and a
  single report per error, consistently across `emit run`, `emit repl` (including `load`), and
  built executables.

### Modified Capabilities

(none: no existing requirement fixes the text of an arity error or the shape of a trap report)

## Impact

- Compiler: `src/passes/lower.ss` (names and lines for code labels), `src/emit.ss`
  (`emit-arity-check`, name and location constants, the per-form line store), the reader driver
  that produces top-level forms (`rd-all` in `src/prelude.scm` and its Chez counterpart in
  `src/compile.ss`), and the expander/parser if the form line must be threaded through them.
- Runtime: `src/runtime/runtime.c` (`rt_arity_error` signature, a current-form location cell, the
  uncaught-error report in `rt_raise` and `rt_trap_deliver`, which now prints only when no host
  catches the error); `src/emit.cpp` (the `emit run` report loses its prefix, and the REPL trap
  report adds context lines).
- Tests: any suite that merges stderr into stdout and expects the duplicated message, or the
  `emit run: trap:` line, is updated. No spec currently pins either.
- The emitted IR of every unit changes, including the compiler's own, so this is a `make regen`
  barrier crossing. Cross-path byte-identity (Chez vs native) and artifact-cache determinism must
  hold: recorded paths are the ones given on the command line or library-relative, never
  absolute.
- Binary size: measured before and after on a representative executable and on `build/emit`.
