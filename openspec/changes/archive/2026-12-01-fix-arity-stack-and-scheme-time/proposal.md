## Why

Porting SRFI 132 (#213) turned up three limits that ordinary portable R7RS code runs into:

- A procedure with more than 8 fixed parameters compiles in a program but not in a library (#215).
- Non-tail recursion a little over 100,000 frames deep kills the process with SIGSEGV and no diagnostic (#216). That depth is reached by the prelude's own `append`, `list-copy` and `map` on long lists.
- `(scheme time)`, one of the R7RS-small standard libraries, is missing (#217).

The 0.14.0 SRFI 132 port contains workarounds for all three. Each is a correctness or conformance gap rather than a performance one, and each blocks unmodified portable code.

## What Changes

- **Any fixed arity in a library (#215).** Library and REPL code keeps its pinned closure arity `K` = 8, but fixed parameters past the eighth are read from the existing `overflow` vector instead of being rejected. The caller side already passes extra arguments that way, so only the callee prologue changes. The `definition arity exceeds REPL max (8)` error is removed. Calls with nine or more arguments allocate their overflow vector, as calls to variadic procedures already do.
- **A deep, diagnosed stack (#216).**
  - Standalone executables and the `emit` host (`emit run`, `emit repl`, `emit build`'s compiler) run Scheme code on a dedicated thread with a large stack. The default is 1 GiB of address space, committed only as it is used. `EMIT_STACK_SIZE` (megabytes) can override it in both places, so dev and ship behave the same.
  - Measured on 0.14.0, a non-tail frame is 64 bytes. The 8 MB default stack therefore holds about 130,000 frames, and 1 GiB holds about 16 million.
  - If the stack is exhausted anyway, the process prints `stack overflow` and fails the way an uncaught runtime trap does, instead of dying with SIGSEGV.
- **Iterative `append` and `list-copy` (#216).** The two prelude procedures named in #216 build their results front to back with no per-element recursion. Results are unchanged, including sharing of `append`'s last argument and `list-copy`'s handling of improper tails.
- **`(scheme time)` (#217).** A new ordinary library, imported explicitly and not baked, exports `current-second`, `current-jiffy` and `jiffies-per-second`.
  - `current-jiffy` reads a monotonic clock with nanosecond jiffies.
  - `current-second` reads POSIX wall-clock time as a flonum.
  - Two new internal `%`-ops back the library.
  - The test-only `(scheme time)` stub used by the SRFI 132 upstream test split is removed.
- **Docs:** remove the two library limits from the docs, and fix the stale "Input operations require an explicit port" line in `docs/PROJECTS.md` (left over from 0.14.0).
- **Version:** 0.14.0 -> 0.15.0 (minor: new standard library).

## Capabilities

### New Capabilities

- `time-library`: the R7RS-small `(scheme time)` library: its exports, the clocks behind them, and the same behaviour on every execution path.

### Modified Capabilities

- `aot-codegen`: the argc + overflow calling convention also carries fixed parameters past the pinned arity `K`.
- `module-system`: a library procedure accepts any number of fixed parameters on every execution path.
- `core-language`: non-tail recursion is bounded only by a large configurable stack, exhausting it is reported as a diagnostic instead of a crash, and `append` and `list-copy` run in bounded stack.

## Impact

- **Compiler (a `make regen` barrier):**
  - `src/emit.ss`: the callee prologue binds fixed parameters at index `K` and above from `overflow`; `repl-check-arity` is removed; the two clock ops are added to the prim table and `declare` lines.
  - `src/parse.ss`: the two clock ops are added to `*prims*`.
  - `src/prelude.scm`: `append` and `list-copy`.
  - Then the generated `lib/scheme/*.sld`, `bootstrap/*.ll`, and the module-scaffold IR baseline, which drifts by the new `declare` lines and the prelude edits.
- **Runtime:** `src/runtime/runtime.c` gains the big-stack thread around the standalone `main` (including the `RT_FILTER_MAIN` filter used by `schemec`), the guard-page overflow handler, `rt_current_jiffy` and `rt_current_second`.
- **Host:** `src/emit.cpp` runs its command dispatch on the same kind of thread. It needs a plain `make`, not regen.
- **Libraries:** `lib/scheme/time.sld` is new and gets an `emit-libs.scm` entry. It is installed by the existing `SLDS` wildcard.
- **Tests:**
  - New suites for library arity, deep recursion and overflow diagnostics, and `(scheme time)`, registered in `tools/test-registry.json` with the coverage counts updated.
  - `test/snow/srfi-132-split.py` and `test/srfi-upstream-tests.sh` drop the time stub.
- **Unchanged:**
  - The calling convention for calls with up to 8 arguments, so no allocation is added to them.
  - Tail calls (`musttail`).
  - The SRFI 132 port's own workarounds, which stay because they still match its pinned patch. Removing them is left as follow-up.
- **Closes:** #215, #216, #217.
