# Tasks

## 1. Compiler-source edits (before the regen barrier)

- [x] 1.1 In `src/emit.ss`, bind fixed parameters at index `K` and above from `%overflow` in `emit-code-entry` (design D1), and delete `repl-check-arity` and its three call sites. Verify that `bash tools/test.sh units` passes, and that a Chez-source compile of a 9-parameter library to IR shows the overflow `getelementptr`/`load` in the entry block after the arity check.
- [x] 1.2 Add `%current-jiffy` and `%current-second` (design D5): the `rt_current_jiffy` and `rt_current_second` C functions in `src/runtime/runtime.c`, their prim-table entries and `declare` lines in `src/emit.ss`, and the names in `*prims*` in `src/parse.ss`. Add no `*integrable*` entry and no compiler call site. Verify with `bash tools/test.sh units` and a successful `make`.
- [x] 1.3 Rewrite `%append2`, the `append` driver, and `list-copy` in `src/prelude.scm` to build front to back with `set-cdr!` on fresh pairs (design D4), with every comment final before regen. Verify that `bash tools/test.sh units` passes and that the Chez-source path gives the D4 sharing and improper-tail results.
- [x] 1.4 Run `chez --script tools/gen-scheme-base.ss`. Verify that `test/scheme-base-gen-check.sh` passes and that only the expected `append` and `list-copy` regions of the generated `.sld` files changed.

## 2. Regenerate and classify

- [x] 2.1 Run `make regen` to convergence, which is expected at iteration 2. Record the self-compile times and compare them with the 0.14.0 figures in CLAUDE.md, using a same-input `emit build` timing against a `main` worktree build to separate a compiler slowdown from machine load. Verify that `python3 tools/source-fingerprint.py --status` matches and `bash tools/test.sh source` passes.
- [x] 2.2 Capture before/after demo IR from a detached `main` worktree. Classify the drift in `test/module-scaffold-baseline.sh`'s header (the new `declare` lines, the prelude `append`/`list-copy` bodies, renumbering), then regenerate `test/module-scaffold-baseline.sha256`. Verify that the suite passes and that no program-module drift is outside the classification.

## 3. Library arity (#215)

- [x] 3.1 Add `test/library-arity-tests.sh` and register it in `tools/test-registry.json`. It covers 9-, 10- and 12-parameter library procedures on run, REPL and build; direct, `apply` and first-class calls; the fixed-plus-rest tail-call case; and arity errors at 8 and 10 arguments. It also checks the IR: calls with 8 or fewer arguments pass `ptr null`. Verify that it passes, and that its IR check fails when given a call that passes an overflow vector (the negative control the script runs).
- [x] 3.2 Document that libraries accept any arity: add a short note to `docs/MODULES.md` that library procedures accept any fixed arity (no doc states the old limit today), add a `docs/PERFORMANCE.md` note on overflow allocation for calls of nine or more arguments to library procedures, and cross-check the archived interactive-repl design reference. Verify with `grep -rn "exceeds REPL max" src docs`, which must print only the historical note in `docs/MODULES.md`.

## 4. Large stack and overflow diagnostics (#216)

- [x] 4.1 In `src/runtime/runtime.c`, implement `rt_run_on_big_stack` (design D2): `EMIT_STACK_SIZE` parsing (a positive number of megabytes) with an invalid-value exit before Scheme runs, `GC_pthread_create` with a 1024 MB default, and the single main-thread fallback with a warning. Wrap the standalone `main` and the `RT_FILTER_MAIN` main. Verify that an executable built from the #216 `build` program prints `1000000` at the default 8 MB shell limit, and that `EMIT_STACK_SIZE=bogus` exits non-zero with a message.
- [x] 4.2 Add the alternate-stack overflow handler over the default guard page (design D3), with chaining for faults outside the guard range. Verify that unbounded recursion exits 1, not 139, that stderr contains `stack overflow`, and that earlier stdout output is present, on macOS arm64 and in a Linux container or CI cell.
- [x] 4.3 Run `src/emit.cpp`'s command dispatch through `rt_run_on_big_stack`, so that `emit run`, `emit repl`, and the compiler use the same stack policy. Verify that the 1M-deep program prints `1000000` under `emit run` and `emit repl`, and that the existing run, REPL and cache suites pass (`bash tools/test.sh dev --changed main`).
- [x] 4.4 Add `test/stack-depth-tests.sh` and register it. It covers every `core-language` scenario in this change: the default depth on three paths, `EMIT_STACK_SIZE=16` and `2048`, invalid values, unbounded recursion with preserved stdout, `guard` not catching it, REPL overflow, and 1M-element `append`/`list-copy` plus sharing and edge cases under `EMIT_STACK_SIZE=8`. Verify that it passes on macOS, and in CI on Linux.
- [x] 4.5 Document the stack. `docs/PRIMITIVES.md` or `docs/OUTPUT.md` gets the runtime-limits section: default size, `EMIT_STACK_SIZE`, the overflow diagnostic and exit status, and that it is not catchable. `docs/PROJECTS.md` gets the user-facing note. Verify that the documented `EMIT_STACK_SIZE` example runs as written.

## 5. `(scheme time)` (#217)

- [x] 5.1 Add `lib/scheme/time.sld` (design D5) and its `emit-libs.scm` entry. Verify that `emit run` of a program importing it prints an exact `(current-jiffy)` and an inexact `(current-second)`.
- [x] 5.2 Add `test/time-library-tests.sh` and register it, covering the `time-library` scenarios on run, REPL and build: unbound without the import, monotonic reads, elapsed jiffies against `current-second`, agreement with `date +%s`, and an environment-free built executable. Add the installed-prefix import to `test/srfi-install-tests.sh`, or the equivalent installed-library check. Verify that both pass.
- [x] 5.3 Remove the `(scheme time)` stub from `test/snow/srfi-132-split.py` and the related comment in `test/srfi-upstream-tests.sh`. Update `test/snow/README.md`. Verify that `test/srfi-upstream-tests.sh` still passes for srfi-132 on every path, against the real library.
- [x] 5.4 Document the library. In `docs/PROJECTS.md`, drop `(scheme time)` and `(scheme load)` (which exists) from the absent-libraries list, and replace the stale "Input operations require an explicit port" sentence with the 0.14.0 optional-port behavior. Note POSIX-versus-TAI for `current-second` wherever the library is documented. Verify by reading the rendered section, and with `grep -n "scheme time" docs/PROJECTS.md`.

## 6. Release metadata and integration

- [x] 6.1 Bump `VERSION` to 0.15.0 and add the `CHANGELOG.md` 0.15.0 section covering #215, #216 and #217. Update the validation-coverage count in `test/validation-coverage-tests.py` and `docs/VALIDATION-COVERAGE.md` for the three new suites. Verify that `python3 test/validation-coverage-tests.py` passes.
- [x] 6.2 Run `bash tools/test.sh full`, `bash tools/test.sh units`, `bash tools/test.sh source`, `test/srfi-132-tests.sh`, `test/io-ports-tests.sh`, and `make format-check`. Verify that all of them pass, and record their results for the pull request.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: preflight, spec sync, archive, commits, and the pull request, using `Fixes #215`, `Fixes #216` and `Fixes #217`.
- After the merge, follow the 0.15.0 release through tag, source release and channels.
- Consider a follow-up change that drops the SRFI 132 port's arity and recursion workarounds and re-pins its patch.
