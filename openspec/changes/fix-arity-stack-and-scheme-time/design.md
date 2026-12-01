# Design

## Context

See proposal.md for the motivation. These facts about the current tree shape the approach.

- **The calling convention can already carry more than K arguments.** Every Scheme function is
  `fastcc i64 (self, argc, a0 … a{K-1}, ptr overflow)` (`aot-codegen`).
  - Callers already spill arguments past `K` into a GC-allocated vector: `emit-spill` →
    `rt_alloc_words` in `emit-app`, `emit-direct-app`, and `emit-apply`, `src/emit.ss:1226-1358`.
  - `rt_build_rest` already reads `overflow[i - K]` for indices past `K`
    (`src/runtime/runtime.c:715`).
  - Only the callee prologue (`emit-code-entry`, `src/emit.ss:1601`) is missing: it binds fixed
    parameter `i` to `%a<i>`, which only exists for `i < K`. `repl-check-arity`
    (`src/emit.ss:1812`) rejects those definitions before they get that far.
  - Whole programs never hit this, because their `K` is the program's own maximum
    (`max-arity`).
- **Frames are 64 bytes, and the stack is fixed.** Measured on 0.14.0, macOS arm64, `emit build`:
  - `(build n)`, a `cons`-per-frame non-tail recursion, reaches depth ~129,900 at an 8 MB stack
    and ~1,047,600 at 64 MB. That is linear, at 64 bytes per frame.
  - Scheme runs on the process main thread, in `main` in `src/runtime/runtime.c` for
    executables and in `src/emit.cpp` for the host. Nothing detects overflow, so it ends as
    SIGSEGV, exit 139.
  - On macOS the main thread's stack follows `ulimit -s`, whose hard limit is 64 MB, unless the
    executable is linked with `-Wl,-stack_size`. That works: a 256 MB link-time size ran a
    2,000,000-deep C recursion with no `ulimit` change. `ld` caps it at 512 MB on arm64.
  - On Linux the main thread's stack follows `RLIMIT_STACK` (8 MB by default), and glibc honors
    no executable-embedded size for it.
- **libgc is built threaded** (`src/emit.cpp:4096`), so a GC-registered thread created with
  `GC_pthread_create` is supported on every platform we ship.
- **Adding an internal `%`-op takes one regen when the compiler's own source never calls it**
  (`docs/PRIMITIVES.md`, "Adding a permanently-internal `%`-op"):
  - the runtime C function, the prim-table entry, and `declare` in `src/emit.ss`;
  - the name in `*prims*` in `src/parse.ss`;
  - expected IR drift of one `declare` line per module.
  - Only `lib/scheme/time.sld` calls the clock ops, and it is compiled by the regenerated compiler.
- **Standard output is C stdio.** The stdout sink writes to `FILE *stdout`, which is buffered;
  `sink_stdout` is at `src/runtime/runtime.c:1825`.

## Goals / Non-Goals

**Goals:**

- No new allocation or instructions on calls of up to 8 arguments. The overflow path costs only
  procedures that need it.
- One stack policy for every execution path, so the depth a program reaches under `emit run` is
  the depth its executable reaches.
- A diagnosable, signal-free exit on stack exhaustion that keeps the output the program already
  wrote.

**Non-Goals:**

- **A catchable stack-overflow condition.** A handler cannot run on an exhausted stack. Unwinding
  out of a fault inside libgc's allocator would also leave its lock held.
- **Keeping an `emit repl` session alive after an overflow.** It ends with the diagnostic, for the
  same lock reason. Follow-up if wanted.
- **Segmented or growable stacks,** and continuation-safe stack copying.
- **Rewriting every per-element-recursive prelude procedure.** `map`, `%mapn`, `filter` and
  others stay recursive and are covered by the larger stack. Only the two #216 names change.
- **Removing the SRFI 132 port's arity and recursion workarounds.** They are recorded in its
  pinned patch. A later change can drop them and re-pin.
- **Changing `repl-arity` itself.** Raising `K` would widen every call in every library.

## Decisions

### D1. Fixed parameters past K bind from `overflow` in the callee prologue

`emit-code-entry` maps fixed parameter `i < K` to `%a<i>` as today. For `i ≥ K` it emits a
`getelementptr i64, ptr %overflow, i64 (i-K)` plus a `load` in the entry block, after the arity
check, and binds the parameter to that temp. `repl-check-arity` and its three call sites are
deleted.

The entry arity check already guarantees `argc == f`, so `overflow` is non-null and has at least
`f - K` words whenever a load runs. Loads happen once at entry, before any call, so a later tail
call that reuses the slots cannot clobber them. The overflow vector is heap memory and outlives
the caller's frame.

`emit-build-rest` is unchanged: `rt_build_rest(argc, f, K, …)` already reads indices past `K`
from `overflow`.

The minimum-arity entry (P9) needs nothing new. For a variadic procedure with `f > K` fixed
parameters, it reads overflow exactly the same way.

`compute-flonum-params` and the self-call machinery key on parameter names, not on `%a` operands,
so they see an ordinary environment binding.

- *Alternative: raise `repl-arity`.* Every call in every library would pass more padded slots.
  Calls past the register budget then go to the stack, and the 9-parameter case reappears at the
  new limit.
- *Alternative: a better diagnostic only (the issue's fallback).* It keeps the dev-to-ship
  asymmetry the module system is meant to remove.

### D2. Scheme runs on a dedicated large-stack thread, created by the runtime

`runtime.c` gains `rt_run_on_big_stack(int (*body)(int, char **), int argc, char **argv)`:

1. Read `EMIT_STACK_SIZE`, a positive integer number of megabytes. If it is unset, use 1024
   (1 GiB).
2. Create a joinable thread with `GC_pthread_create` and that stack size.
3. Run `body` on it, join it, and return its status.

The standalone `main`, including the `RT_FILTER_MAIN` variant that `schemec` uses, becomes:
`GC_INIT()`, then `rt_run_on_big_stack(real_main, …)`. `src/emit.cpp`'s `main` does the same
around its whole command dispatch, so the compiler, the JIT program and the REPL share one
thread.

- Because `rt_trap`, the guard checkpoints and the raiser state are all set and used on that one
  thread, their single-threaded assumptions hold.
- An invalid `EMIT_STACK_SIZE` is reported and exits 2 before any thread is created.
- If `pthread_create` fails for a valid size (strict overcommit, `ulimit -v`), the runtime prints
  a one-line warning on stderr and runs `body` on the main thread at the platform's stack size.
  A program never fails to start because of the reservation. One fallback, not a ladder of
  retries: the case is rare, and the warning names the variable to lower.
- **Why 1 GiB:** at 64 bytes per frame that is about 16M frames, well past the 1M-element inputs
  the SRFI 132 tests and #216 use. The space is reserved, not committed: neither macOS nor
  Linux touches thread-stack pages until they are used.
- **Why an environment variable:** the stack must match on both sides of dev to ship, and a
  delivered executable has no other channel. The same variable is read by the same function on
  both paths.
- *Alternative: a link-time stack size (`-Wl,-stack_size`).* It works on macOS, up to 512 MB
  (Context), and would be a one-flag change for executables and the `emit` binary there. But Linux
  has no equivalent for the main thread, so Linux would still need a thread or a
  `setrlimit`-and-re-exec. That gives two mechanisms, and a stack size that differs by platform.
  One thread on every platform keeps a single code path and a single default.
- *Alternative: a per-call stack-limit check in every prologue.* It would cost every call and
  defeat the allocation-free hot path.

### D3. Overflow is caught by a guard page and reported from an alternate signal stack

The thread's stack keeps the default pthread guard page. Before running `body`, the thread installs
a per-thread `sigaltstack` (`SIGSTKSZ`) and a `SIGSEGV`/`SIGBUS` handler
(`SA_ONSTACK | SA_SIGINFO`).

If the fault address lies within one page of the stack's low end (the guard page, or the page
just below it), the handler:

1. writes `emit: stack overflow (stack size N MB; set EMIT_STACK_SIZE to raise it)` to fd 2
   with `write(2)`;
2. makes a best-effort `fflush(stdout)` (stdio locks are recursive on the faulting thread);
3. calls `_exit(1)`.

Any other fault is re-raised under the previously installed handler, chaining to libgc's or the
default one. That keeps real crashes visible as crashes.

- Using exit status 1 matches an uncaught runtime trap on both `emit run` and executables.
- *Alternative: `siglongjmp` into the existing trap path.* That would make overflow a normal trap,
  and would even let the REPL continue. But overflow frequently happens inside `GC_malloc`, and
  jumping out of it leaves the threaded allocator's lock held, so the next allocation deadlocks.
  Rejected for now (see Non-Goals).

### D4. `append` and `list-copy` build front to back with `set-cdr!` on fresh pairs

`%append2` and `list-copy` keep a head sentinel and a tail cursor. They copy each element into a
new pair, attach it with `set-cdr!`, and finally attach the last argument or the improper tail.
The mutated pairs are created by the procedure itself and never escape before the result is
returned, so the mutation is unobservable, including to `eq?`.

`append`'s variadic driver becomes a loop from the right over the argument list, so `apply`
recursion no longer grows with the number of arguments either.

- *Alternative: `reverse` then rebuild.* No mutation, but it allocates twice, and `append` is hot
  in the compiler's own self-compile.
- Because the compiler itself calls `append` heavily, a regen self-compile time from before and
  after this change is part of validation.

### D5. `(scheme time)` is an ordinary library over two internal ops

`rt_current_jiffy` returns `clock_gettime(CLOCK_MONOTONIC)` as nanoseconds, boxed through the
runtime's exact-integer constructor:

- it is a fixnum (below 2^60) for about 36 years of uptime;
- overflow follows the existing diagnostic rules;
- `jiffies-per-second` is the constant `1000000000` in Scheme.

`rt_current_second` returns `CLOCK_REALTIME` as a flonum.

They are internal ops `%current-jiffy` and `%current-second`, registered in the prim table,
`declare`, and `*prims*` (Context). There is no `*integrable*` entry, so the plain names exist only
through the library.

`lib/scheme/time.sld` imports `(scheme base)` and defines the three procedures. It gets an
`emit-libs.scm` entry next to `(scheme process-context)`.

- `CLOCK_MONOTONIC` is used rather than `CLOCK_UPTIME_RAW`/`mach_absolute_time`: it is POSIX,
  present on macOS 10.12+ and Linux, and on macOS its nanosecond values are already scaled.
- *Alternative: integrable plain names in `(scheme base)`.* R7RS puts these in `(scheme time)`,
  and the project keeps non-base libraries explicit.

### D6. Tests

- **`test/library-arity-tests.sh`:**
  - 9-, 10- and 12-parameter library procedures on run, REPL and build;
  - direct, `apply`, and first-class calls;
  - a fixed-plus-rest tail-call case;
  - wrong-count arity errors;
  - an IR check that ≤ 8-argument calls pass `ptr null`.
- **`test/stack-depth-tests.sh`:**
  - 1M-deep `build` on all three paths at the default stack;
  - the `EMIT_STACK_SIZE` override, small and large, and invalid values;
  - unbounded recursion: exit 1, the stderr diagnostic, stdout preserved, and `guard` not
    catching it;
  - REPL overflow;
  - `append` and `list-copy` at 1M under `EMIT_STACK_SIZE=8`.

  Memory use is not asserted: stack pages are committed only when touched on every supported
  platform, and a peak-RSS check is hard to make reliable across macOS, Linux and containers.
- **`test/time-library-tests.sh`:** the `time-library` scenarios on run, REPL and build, plus
  an installed-prefix case in `test/srfi-install-tests.sh`'s pattern.
- The new suites are registered in `tools/test-registry.json` (the category for `--changed`
  selection), and the coverage count is updated in `test/validation-coverage-tests.py` and
  `docs/VALIDATION-COVERAGE.md`.

## Risks / Trade-offs

- [Some platforms refuse a 1 GiB thread reservation: strict overcommit, `ulimit -v`] → D2's
  main-thread fallback with a warning naming `EMIT_STACK_SIZE`. The 16 MB setting in tests shows
  smaller sizes still diagnose correctly.
- [The GC scans a deep live stack on every collection, so a million-deep recursion that keeps
  allocating does more scanning] → Scanning covers only the used part, not the reservation. This
  is the same cost Chez has, and a deep recursion is measured once in `test/stack-depth-tests.sh`.
  Any slowdown that shows up goes in `docs/PERFORMANCE.md`.
- [The signal handler must coexist with libgc's own SIGSEGV/SIGBUS use: incremental mode, stack
  probing in `GC_INIT`] → It is installed after `GC_INIT` on the Scheme thread and chains to the
  previous action for faults outside the guard range.
- [LLVM ORC or other host code assumes the main thread] → LLJIT compiles in-place on the calling
  thread by default. The run, REPL and cache suites are the check, and if any host component
  needs the main thread, D2 confines the big-stack thread to the code that runs Scheme.
- [Prelude edits and the new `declare` lines drift every module's IR] → Regenerate the
  module-scaffold baseline with the classified before/after protocol in that script's header,
  using a worktree build of `main`.
- [Calls of nine or more arguments to library procedures now allocate an overflow vector] → This
  is the cost variadic calls already pay, and only those procedures pay it. It is recorded as a
  `docs/PERFORMANCE.md` note rather than optimized.

## Migration Plan

There is nothing to migrate: every program that compiled before still compiles and behaves the
same, except that it can recurse deeper.

1. Make the compiler-source edits: `src/emit.ss`, `src/parse.ss`, `src/prelude.scm`.
2. Run `chez --script tools/gen-scheme-base.ss`.
3. Run `make regen`, which is expected to converge at iteration 2.
4. Make the runtime and host edits with `make`, then run the full suites.

Rollback is reverting the merge.
