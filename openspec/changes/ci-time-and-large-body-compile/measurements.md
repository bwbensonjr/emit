# Measurements

Evidence for `ci-time-and-large-body-compile`, recorded under `docs/PERFORMANCE-EVALUATION.md`.

## Setup

- **Revision:** `d0fe462` (0.23.0, `main` at branch point), with the edits named in each section.
- **Machine:** Apple M3 (8 cores), macOS 26.6.2, arm64.
- **Toolchain:** Homebrew LLVM 23.1.4, bdw-gc 8.2.12, Chez Scheme 10.4.1.
- **CI baseline:** run 50353437774 (0.23.0 release pull request, full mode), from the
  `emit-native-*.json` reports in its `compatibility-*` artifacts. Summarized on #276.

## R7RS surface probe (task 3.2)

`tools/r7rs-surface-probe.py`, 549 names in 16 libraries, `build/emit` at `d0fe462`, one run of
each, `/usr/bin/time -p`:

| method | workers | compiles | real | user | sys |
|---|---:|---:|---:|---:|---:|
| per name (before) | 8 | 549 | 36.58 s | 261.37 s | 15.88 s |
| batched by library | 8 | 141 | 10.79 s | 29.78 s | 3.68 s |
| batched by library | 1 (`EMIT_JOBS=1`, the CI child budget) | 141 | 19.91 s | 19.88 s | |

Both methods produced the same per-name classification for all 549 names (`EMIT_VERBOSITY=verbose`
lines, sorted and diffed) and the same report table. On the two negative fixtures of
`test/r7rs-surface-tests.sh`, `--library complex` with the `complex` row removed and
`--library file` with a stale `delete-file` row, both methods exit 1 with identical `[FAIL]`
lines.

This is the same coverage with fewer compiles: every name is still probed through `emit run`,
and a name the batch cannot settle goes through the unchanged per-name probe. In CI the suite took
200 to 250 s per cell under the old method, with its own `os.cpu_count()` workers competing with the
runner's other suite. The batched probe follows the runner's `EMIT_JOBS` budget.
