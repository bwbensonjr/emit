# Proposal

## Why

The `ci-time-and-large-body-compile` change (0.23.1) left one item open on each of its two issues.

- **#255:** expanding many definitions still grows faster than linearly. Under Chez, expanding
  `defs4000` takes about 4.2 times as long as `defs2000` (0.83 s against 0.20 s). Natively, `emit run`
  takes 1.90 s against 0.64 s. Execution counts and allocation now grow linearly. The remaining time
  is in list scans that body registration in `src/passes/expand.ss` repeats once per definition.
- **#276:** every native CI cell still runs its suites on 2 workers, in registry order. The standard
  runners have more cores than that: 4 vCPUs on `ubuntu-24.04` and 3 cores on `macos-15` for a
  public repository. On the 0.23.1 release pull request (run 50572681964), each cell's test phase
  took almost exactly its serial time divided by two: 1,577 s of 3,149 s on Ubuntu with LLVM 22,
  and 983 s of 1,960 s on Ubuntu with LLVM 23. One suite, `complete-upstream-srfi-suites`, takes
  300 to 450 s. Once there are more workers, starting that suite late would set the cell's finish
  time.

## What Changes

- **Expander body registration** uses tables for its membership and lookup questions. The lists
  stay where their order reaches output. The changed structures are:
  - `declarations` (an `assq` in `declared-head` and `register!`);
  - `registered` (a `memp` in `register!`);
  - `top-targets` (an `assoc` in `top-target`);
  - `source-aliases`, `source-targets` and `private-targets` (an `assq` or `memq` in
    `note-top-target!`);
  - the duplicate-definition checks that walk a body's `group` with `memp`.

  The emitted IR stays byte-identical on the IR-identity corpus and the self-compile.
- **The native test runner schedules suites longest first.** It uses expected durations checked in
  beside the suite registry, and a suite with no recorded duration goes first. Which suites run, and
  their results, are unchanged. Only the start order changes.
- **CI sizes each native cell's worker count to its runner.** The plan was 4 workers on Ubuntu and
  3 on macOS. Each child still gets `EMIT_JOBS=1`. A count is kept only if a measured CI run passes
  on every cell without new timeouts and is faster. Measured outcome: macOS uses 3 workers, and
  Ubuntu stays at 2, because neither 4 nor 3 beat 2 on its LLVM 23 cell.
- **No coverage changes.** Release pull requests keep the full native profile in all four cells, so
  the tag can still reuse their result. Ordinary pull requests keep LLVM 22 on `compat`. macOS
  runner queueing is GitHub capacity and stays out of scope; it is recorded as external on #276.
- **Version bump:** the compiler edit takes a patch bump to 0.23.2 with a `CHANGELOG.md` section.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `compiler-pipeline`: the requirement "Front-end passes do not rescan a large body per binding or
  form" extends to expander body registration. It gains a scenario requiring that expanding many
  definitions grows roughly linearly.
- `development-validation`: a new requirement that native suites run on as many workers as the
  runner supports, scheduled longest first from recorded durations, with the same suites and
  outcomes as before.

## Impact

- **Compiler source:** `src/passes/expand.ss` (`frontend-expand-forms`, `body`). It is in the flat
  core, so the change crosses the `make regen` barrier and regenerates `bootstrap/embed.ll`,
  `embed-repl.ll` and `schemec.ll`.
- **Validation tooling:**
  - `tools/test-runner.py` (submission order);
  - a durations file beside `tools/test-registry.json`;
  - `tools/ci-check.sh` and `.github/workflows/compatibility.yml` (the worker count per cell);
  - the runner's tests and `test/validation-coverage-tests.py` where they pin these.
- **Documentation:**
  - `docs/PERFORMANCE.md` (P28 status, P24 CI paragraph);
  - `docs/DEVELOPMENT.md` (the default concurrency text);
  - `VERSION` and `CHANGELOG.md`.
- **Issues:** the pull request says `Fixes #255` if expanding definitions grows roughly linearly,
  otherwise `Part of #255`. It says `Fixes #276`: the remaining items are scheduling and worker
  count, done here; queueing, which is out of scope; and LLVM 22 on release pull requests, which was
  declined.
- **No change** to the language, the CLI, the runtime, the installed payload's behavior, or which
  suites run on which cell.
