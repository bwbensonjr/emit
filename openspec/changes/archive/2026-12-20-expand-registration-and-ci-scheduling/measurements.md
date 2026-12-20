# Measurements

Evidence for `expand-registration-and-ci-scheduling`, recorded under
`docs/PERFORMANCE-EVALUATION.md`.

## Setup

- **Revision:** `274a42c` (0.23.1, `main` at branch point), with the edits named in each section.
- **Machine:** Apple M3 (8 cores), macOS 26.6.2, arm64.
- **Toolchain:** Homebrew LLVM 23.1.4, bdw-gc 8.2.12, Chez Scheme 10.4.1.
- **Before compiler:** `274a42c` installed with `make install PREFIX=build/ersc/before-prefix`
  (`emit 0.23.1 (LLVM 23.1.4)`), its `emit-boot` copied to `build/ersc/before-emit-boot`, and a
  worktree of `274a42c` at `build/ersc/before-src` for the Chez-hosted runs.
- **Bench scripts:** the archived ones in
  `openspec/changes/archive/2026-12-19-ci-time-and-large-body-compile/bench/`, used in place.
  Fixtures are its `gen.sh` output in `build/ctlb/`.

## Baseline on the unmodified compiler (task 1.1)

### Expansion under Chez

`time-stages.sh` on `before-src`, the slowest `frontend-expand-forms` call of each run (the
program's own), warm library cache, three runs:

| fixture | runs (s) | median |
|---|---|---:|
| `defs2000` | 0.167 0.162 0.181 | 0.167 s |
| `defs4000` | 0.659 0.676 0.665 | 0.665 s |

Ratio `defs4000`/`defs2000`: **3.98**. Every other front-end pass is under 10 ms on both.

### Source profile

`compile-profile 'source` over the whole driver, with `assq`, `assoc`, `memq`, `member` and `memp`
rebound to wrappers that add the number of list elements each call walked while the program's
own `frontend-expand-forms` runs. The script is this change's `bench/profile-expand.sh`.

List elements walked during the program's expansion:

| primitive | `defs2000` | `defs4000` | ratio | D1 structure |
|---|---:|---:|---:|---|
| `assq` | 34,187,984 | 136,368,984 | 3.99 | `declarations` (`declared-head`, `register!`, pending loop); `source-aliases` |
| `memp` | 4,000,000 | 16,000,000 | 4.00 | `registered` (`register!`) |
| `memq` | 2,209,309 | 8,418,309 | 3.81 | `source-targets`, `private-targets` |
| `assoc` | 1,999,000 | 7,998,000 | 4.00 | `top-targets` (`top-target`) |
| `member` | 0 | 0 | | |
| total | 42,396,293 | 168,785,293 | 3.98 | |

Execution counts grouped by line in `src/passes/expand.ss`: the only line whose count grows
faster than linearly is line 1606, the predicate of `register!`'s `memp` over `registered`
(24,381,684 against 96,401,684). The other scans call primitives, which the source profiler does
not instrument, so they appear only in the step counts above.

**Which D1 scans the profile names:** `declarations`, `registered`, `top-targets`,
`source-aliases`, `source-targets` and `private-targets` all walk quadratically many elements.
The `group` duplicate checks are not exercised by these fixtures: a program's top level is
neither a library body (`(pair? unit)`) nor an internal body, so neither check runs. They are
changed for internal bodies and libraries by the same reasoning, and covered by the tests of 2.1.

### Native

`alternate.py`, one warm-up then three alternated rounds, `before-prefix/bin/emit run` with
`--manifest emit-libs.scm --no-manifest-chain -L lib`:

| fixture | median | samples |
|---|---:|---|
| `defs2000` | 0.565 s | 0.581 0.560 0.565 |
| `defs4000` | 1.749 s | 1.749 1.657 1.795 |
| `macro4000` | 0.268 s | 0.270 0.268 0.267 |
| `hello.scm` | 0.089 s | 0.091 0.089 0.089 |

Native ratio `defs4000`/`defs2000`: **3.10**. Self-compile, `before-emit-boot --emit <
build/embed.scm`, one run: **2.90 s**.

## CI baseline (task 1.2)

Run 50572681964, the 0.23.1 release pull request, profile `full` in every cell, from the
`emit-native-*.json` report in each `compatibility-*` artifact. Serial is the sum of the suites'
`seconds`; test is the report's `test_seconds`; wall is the job's start to completion from the
Actions API.

| cell | jobs | suites | serial | test | wall |
|---|---:|---:|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 2 | 85 | 3,149 s | 1,577.5 s | 27 m 04 s |
| `ubuntu-24.04`/LLVM 23 | 2 | 85 | 1,960 s | 982.6 s | 16 m 58 s |
| `macos-15`/LLVM 22 | 2 | 85 | 2,431 s | 1,220.3 s | 21 m 19 s |
| `macos-15`/LLVM 23 | 2 | 85 | 2,230 s | 1,118.7 s | 19 m 38 s |

In every cell the test time is within 0.5% of half the serial time.

Top ten suites by `seconds`:

- **Ubuntu/22:** `complete-upstream-srfi-suites` 449, `installed-layout-libraries-support-files`
  162, `expansion-depth` 153, `r7rs-alignment` 150, `native-object-cache` 134, `hot-path` 110,
  `srfi-152` 109, `pitch-facing-r7rs-prerequisites` 105, `program-toplevel-order-native` 86,
  `release-version-identity` 79.
- **Ubuntu/23:** `complete-upstream-srfi-suites` 303, `r7rs-alignment` 98,
  `installed-layout-libraries-support-files` 96, `expansion-depth` 95, `native-object-cache` 79,
  `hot-path` 69, `srfi-152` 66, `pitch-facing-r7rs-prerequisites` 62,
  `program-toplevel-order-native` 55, `explicit-artifact-reuse` 47.
- **macOS/22:** `complete-upstream-srfi-suites` 316, `installed-layout-libraries-support-files`
  140, `r7rs-alignment` 113, `native-object-cache` 104, `expansion-depth` 93, `hot-path` 77,
  `srfi-152` 77, `pitch-facing-r7rs-prerequisites` 67, `program-toplevel-order-native` 64,
  `release-version-identity` 58.
- **macOS/23:** `complete-upstream-srfi-suites` 311, `installed-layout-libraries-support-files`
  120, `native-object-cache` 103, `r7rs-alignment` 80, `pitch-facing-r7rs-prerequisites` 73,
  `expansion-depth` 67, `installed-srfi-sources` 66, `explicit-artifact-reuse` 60,
  `program-toplevel-order-native` 56, `native-build-configuration` 55.

## Expansion after the edit (task 2.6)

The working tree after tasks 2.2 to 2.5, same method as 1.1.

| fixture | runs (s) | median | before |
|---|---|---:|---:|
| `defs2000` | 0.019 0.016 0.016 | 0.016 s | 0.167 s |
| `defs4000` | 0.031 0.031 0.032 | 0.031 s | 0.665 s |

Ratio `defs4000`/`defs2000`: **1.94**, against 3.98 before and the goal of at most about 2.3.

List elements walked during the program's expansion:

| primitive | `defs2000` | `defs4000` | ratio |
|---|---:|---:|---:|
| `assq` | 166,984 | 326,984 | 1.96 |
| `memq` | 210,309 | 420,309 | 2.00 |
| `assoc`, `memp`, `member` | 0 | 0 | |
| total | 377,293 | 747,293 | 1.98 |

No line of `src/passes/expand.ss` has an execution count that grows more than 2.2 times between
the two fixtures. Nothing remains in #255's definitions case for this pass, so no task was added.

## IR identity (task 2.7)

The archived `bench/ir-identity.sh build/ersc/before-src . build/ersc/ir-identity`: before is the
0.23.1 worktree, after is the edited working tree, both under Chez.

- **92 of 94 programs identical, 0 different, 2 failed on both sides.** The corpus is the
  import-free demos, the macro, definition, sibling and internal-definition fixtures at 500 and
  2,000, and through the `-o` path the importing demos and the SRFI 64 groups of 250 and 1,000.
- **The two failures** are `demo-qq-nested` and `demo-qq-splice`. Both sides stop with the same
  message, `Exception in lower: unbound variable with irritant scheme.base:list`. The `--emit-ir`
  filter resolves no imports, and quasiquote lowers to `(scheme base)`'s `list`. This is a limit
  of the harness, not of this change.

## Regeneration and self-compile (task 2.8)

- The expander edit and its tests are commit `cd02096`. `make regen` then exited 0 in 30 s, with
  the fixed point reached at iteration 1, and regenerated `bootstrap/embed.ll`, `embed-repl.ll`
  and `schemec.ll`.
- `build/ersc/before-emit-boot --emit < build/embed.scm` (0.23.1) and the regenerated
  `build/emit-boot --emit < build/embed.scm` wrote byte-identical output, 7,501,704 bytes.
- `python3 tools/source-fingerprint.py --status`: `matching`.

## Compiler acceptance (task 2.9)

At `7ef8d85` (expander edit and regenerated bootstrap), with the runner edits of group 3
uncommitted in the working tree:

| check | result |
|---|---|
| `bash tools/test.sh full --jobs 6` | 85/85 passed, 360.5 s wall, 2,099 s serial, feedback `current-source-regenerated` |
| `bash tools/test.sh units` | 18/18 passed |
| targeted reference (`--classify 274a42c`): `self-emission`, `dump-parity`, `render-datum`, `custom-writers-source` | 4/4 passed |
| `bash tools/test.sh source` | 1/1 passed |
| `python3 tools/source-fingerprint.py --status` | `matching` |

The `full` run was also the first local use of longest-first order: the runner reported
`schedule longest first from tools/test-durations.json [85 recorded, 0 unrecorded first]`.

## Native after the change (task 2.10)

`alternate.py`, one warm-up round, then three rounds alternating every command:
`build/ersc/before-prefix` (0.23.1) against `build/ersc/after-prefix` (`7ef8d85` installed the
same way), `emit run` with the same options as 1.1, and each compiler's `emit-boot` for the
self-compile of the new `build/embed.scm`.

| workload | 0.23.1 median | after median | 0.23.1 samples | after samples |
|---|---:|---:|---|---|
| `defs2000` | 0.611 s | 0.364 s | 0.607 0.611 0.620 | 0.364 0.361 0.364 |
| `defs4000` | 2.038 s | 0.792 s | 1.866 2.213 2.038 | 0.792 0.789 0.806 |
| `macro4000` | 0.279 s | 0.275 s | 0.279 0.280 0.277 | 0.279 0.275 0.275 |
| `hello.scm` | 0.096 s | 0.096 s | 0.096 0.100 0.096 | 0.096 0.095 0.096 |
| self-compile | 2.865 s | 2.833 s | 2.903 2.835 2.865 | 2.833 2.887 2.828 |

- **Native `defs4000`/`defs2000`:** 3.34 before, **2.18** after.
- **No slowdown:** `hello.scm`, `macro4000` and the self-compile are within noise of 0.23.1.
- **`CLAUDE.md`:** the self-compile figure (~3 s) does not move, so its regen budget is unchanged.

## CI at the new worker counts (task 4.3)

Run 50633083492, draft pull request #279 at `c32fd11` (the merge of `1899436`, 0.23.2), against
the 1.2 baseline, run 50572681964 (0.23.1 release pull request, 2 workers, registry order). Both
are release pull requests, so every cell ran profile `full` with 85 suites, including Ubuntu on
LLVM 22: coverage is the same. All four cells passed, and no suite failed or was cancelled. The
suites have no per-suite deadline of their own; the job limit is 360 minutes.

| cell | jobs | serial | test | wall | baseline serial | baseline test | baseline wall |
|---|---:|---:|---:|---:|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 4 | 4,959 s | 1,240.4 s | 21 m 26 s | 3,149 s | 1,577.5 s | 27 m 04 s |
| `ubuntu-24.04`/LLVM 23 | 4 | 4,907 s | 1,227.4 s | 21 m 12 s | 1,960 s | 982.6 s | 16 m 58 s |
| `macos-15`/LLVM 22 | 3 | 2,887 s | 963.4 s | 17 m 08 s | 2,431 s | 1,220.3 s | 21 m 19 s |
| `macos-15`/LLVM 23 | 3 | 2,726 s | 909.4 s | 16 m 20 s | 2,230 s | 1,118.7 s | 19 m 38 s |

The longest suite, `complete-upstream-srfi-suites`, took 747 and 810 s on Ubuntu (449 and 303 s
before) and 382 and 406 s on macOS. Because it started first, each cell's test time is close to
serial time divided by the worker count.

**Faster execution, separately from coverage:**

- **macOS at 3 workers:** serial time rose 19 and 22% through contention, and test time fell 21
  and 19%. A clear gain in both cells.
- **Ubuntu at 4 workers:** serial time rose to about 4,900 s in both cells, about 2.5 times the
  LLVM 23 baseline. Each suite ran about 2.5 times slower, so four workers did about 1.6 suites'
  work at once, where two did 2.0. The runner's 4 vCPUs behave like about two cores for this
  work. Test time fell 21% on LLVM 22 (1,577 -> 1,240 s), whose baseline serial time of 3,149 s
  now looks like a slow runner: at 4 workers both LLVM versions take the same serial time. It
  rose 25% on LLVM 23 (983 -> 1,227 s).
- **The run's critical path,** the slowest native cell, fell from 27 m 04 s to 21 m 26 s. That
  is only because the 0.23.1 Ubuntu/LLVM 22 cell was slow. On the LLVM 23 evidence, 4 workers on
  Ubuntu is slower than 2.

**Decision (2026-12-20).** All four cells passed, so 4 workers on Ubuntu met the adoption
gate. But the Ubuntu/LLVM 23 cell was slower than at 2 workers, so Ubuntu moves to 3 workers for a
second measured run. Ubuntu keeps 3 if both its cells beat the 2-worker baseline, and falls back
to 2 otherwise. macOS keeps 3. The spec and design follow the count that run settles.

### Second run: Ubuntu at 3 workers

Run 50635752636, #279 at `07fca05` (the merge of `11d6135`): profile `full`, 85 suites, every
cell passed, no suite failed or was cancelled.

| cell | jobs | serial | test | wall | 2-worker baseline test |
|---|---:|---:|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 3 | 3,143 s | 1,047.9 s | 18 m 06 s | 1,577.5 s |
| `ubuntu-24.04`/LLVM 23 | 3 | 3,188 s | 1,063.0 s | 18 m 23 s | 982.6 s |
| `macos-15`/LLVM 22 | 3 | 2,931 s | 977.8 s | 17 m 09 s | 1,220.3 s |
| `macos-15`/LLVM 23 | 3 | 2,804 s | 935.4 s | 16 m 32 s | 1,118.7 s |

`complete-upstream-srfi-suites` took 465 and 516 s on Ubuntu and 356 and 373 s on macOS.

**Interim decision.** Under the rule recorded above, Ubuntu/LLVM 23 at 3 workers (1,063 s) does not
beat its 2-worker baseline (983 s), so Ubuntu fell back to 2 workers. macOS keeps 3: in two runs
its test time fell from 1,220 and 1,119 s to between 909 and 978 s, about 20%. The spec, design,
proposal, `docs/DEVELOPMENT.md` and `CHANGELOG.md` were changed to say 3 on macOS and 2 on Ubuntu,
and the adoption rule to require a gain on every cell of a runner, not only a pass. The third run
below reversed the Ubuntu decision.

**Noise.** Single Ubuntu runs disagree. The 2-worker baselines of the two LLVM versions differed
by 61% in serial time (3,149 against 1,960 s) on the same suites, while at 3 workers both took
about 3,150 to 3,190 s. That fits Ubuntu/LLVM 22's baseline having run on a slow runner, and
it makes a single comparison weak evidence in either direction. 3 workers might still pay on
Ubuntu, but this evidence does not show it, so the conservative count stands. A later change can
remeasure it with several runs per count.

### Third run: Ubuntu back at 2 workers

Run 50638229914, #279 at `2d68e49`: profile `full`, 85 suites, every cell passed, no suite failed
or was cancelled. Unlike the baseline, these 2-worker cells started suites longest first; at 2
workers that changes little, since test time was half the serial time in both orders.

| cell | jobs | serial | test | wall |
|---|---:|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 2 | 2,540 s | 1,282.5 s | 21 m 48 s |
| `ubuntu-24.04`/LLVM 23 | 2 | 3,069 s | 1,549.8 s | 26 m 22 s |
| `macos-15`/LLVM 22 | 3 | 2,692 s | 912.2 s | 15 m 54 s |
| `macos-15`/LLVM 23 | 3 | 3,072 s | 1,041.3 s | 18 m 08 s |

`complete-upstream-srfi-suites` took 363 and 443 s on Ubuntu and 365 and 378 s on macOS.

Ubuntu/LLVM 23 at 2 workers took 1,550 s here against 983 s in the baseline, with the same worker
count and nearly the same order: a 58% spread from the runner alone. Mean test time per Ubuntu
cell:

| cell | 2 workers (2 runs) | 3 workers (1 run) | change |
|---|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 1,430.0 s (1,577.5, 1,282.5) | 1,047.9 s | -27% |
| `ubuntu-24.04`/LLVM 23 | 1,266.2 s (982.6, 1,549.8) | 1,063.0 s | -16% |

**Final decision (2026-12-20).** Single Ubuntu runs are too noisy to compare one against one, so
the rule compares each cell's mean test time across runs. At 3 workers both Ubuntu cells beat
their 2-worker means, and Ubuntu runs 3. macOS keeps 3: its three runs at 3 workers averaged
951 and 962 s, against 1,220 and 1,119 s at 2 (-22% and -14%). The spec, design, proposal,
`docs/DEVELOPMENT.md`, `CHANGELOG.md` and P24 say 3 on both runners. 3 on Ubuntu rested on one run
at that count when decided; the fourth run below is the second.

### Fourth run: confirmation at 3 workers

Run 50645581794, #279 at `60e9a51`: profile `full`, 85 suites, every cell passed, no suite failed
or was cancelled.

| cell | jobs | serial | test | wall |
|---|---:|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 3 | 3,913 s | 1,320.3 s | 22 m 28 s |
| `ubuntu-24.04`/LLVM 23 | 3 | 2,493 s | 839.9 s | 14 m 33 s |
| `macos-15`/LLVM 22 | 3 | 3,200 s | 1,088.8 s | 19 m 05 s |
| `macos-15`/LLVM 23 | 3 | 2,649 s | 899.3 s | 15 m 40 s |

`complete-upstream-srfi-suites` took 579 and 411 s on Ubuntu and 446 and 420 s on macOS. The two
Ubuntu cells' serial times differ by 57% on the same suites, the same runner spread seen before.

Mean test time per cell over every run on this change:

| cell | 2 workers | 3 workers | change |
|---|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 1,430.0 s (2 runs) | 1,184.1 s (2 runs) | -17% |
| `ubuntu-24.04`/LLVM 23 | 1,266.2 s (2 runs) | 951.5 s (2 runs) | -25% |
| `macos-15`/LLVM 22 | 1,220.3 s (1 run) | 985.6 s (4 runs) | -19% |
| `macos-15`/LLVM 23 | 1,118.7 s (1 run) | 946.3 s (4 runs) | -15% |

The decision stands: 3 workers on both runners. Every cell's mean is lower at 3 than at 2.

## Issue keywords (task 5.2)

- **#255: `Fixes #255`.** Expanding many definitions grows roughly linearly: a ratio of 1.94
  under Chez (task 2.6) and 2.18 for native `emit run` (task 2.10), against 3.98 and 3.34. No
  part of #255's definitions or macro cases remains.
- **#276: `Fixes #276`.** Its remaining items are closed. Longest-first scheduling is in.
  The worker counts are measured and decided: 3 on both runners; 4 on Ubuntu was slower than 2
  (task 4.3). macOS runner queueing is GitHub capacity, recorded as external. Full LLVM 22
  regression on ordinary pull requests was declined.
