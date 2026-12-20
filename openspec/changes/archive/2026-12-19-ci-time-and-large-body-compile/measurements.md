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

## Baseline on the unmodified compiler (task 5.1)

`bench/measure.sh before build/ctlb/before-prefix/bin/emit build/ctlb/before-emit-boot
build/ctlb/before-src ...`: the 0.23.0 compiler installed from `d0fe462`, its `emit-boot`, and a
worktree at `267a36f` (test and CI edits only, compiler unchanged) for the Chez-hosted pass times.
Fixtures come from `bench/gen.sh` and live in `build/ctlb/`. `bench/alternate.py` runs one warm-up
round, then three rounds that alternate the commands, and reports the median with every sample.
The raw tables are `bench/results/before-*.md`. Most workloads' samples fall within 4% of each
other. A few have one sample up to 14% slow (`macro4000`, `defs4000`, the 2,000-sibling `build`),
which the median absorbs. The Chez pass times agree within 2%.

`emit run`, macro and definitions fixtures (#255's two cases):

| fixture | median | samples |
|---|---:|---|
| `macro2000` | 6.93 s | 6.86 6.93 6.96 |
| `macro4000` | 28.03 s | 28.00 31.40 28.03 |
| `defs2000` | 9.98 s | 9.98 10.03 9.77 |
| `defs4000` | 41.39 s | 41.39 41.27 45.43 |
| `hello.scm` | 0.104 s | 0.110 0.104 0.099 |

Doubling either fixture costs four times as much. The SRFI 64 test group of
`test/expansion-depth-tests.sh`:

| tests | `run` | `build` |
|---:|---:|---:|
| 250 | 0.50 s | 1.64 s |
| 500 | 1.37 s | 3.15 s |
| 1,000 | 7.04 s | 10.51 s |

The `expansion-depth` sibling fixture (N uses at top level and N in a body):

| N | `run` | `repl` | `build` |
|---:|---:|---:|---:|
| 2,000 (the new size) | 11.82 s | 7.64 s | 12.69 s |
| 5,000 (the old size) | 85.29 s | 23.48 s | 85.39 s |

Self-compile (`before-emit-boot --emit < build/embed.scm`): 76.05 s median (76.21, 76.05, 72.59).
This is slower than the ~57 s that `CLAUDE.md` gives because the machine ran other alternated work
at the same time. It is compared only with the after figure taken the same way.

## Profiles (tasks 5.2 and 7.1)

- **Simplify** (Chez, `bench/time-stages.sh`): 0.47 s and 1.89 s for `macro2000` and `macro4000`,
  0.64 s and 2.53 s for `defs2000` and `defs4000`. That is the per-binding scope survey of design
  D4.
- **`emit build` on `group1000`** (`sample` on the native compiler): about 2.9 s in `wait4` on the
  external clang compile and link, about 4.5 s of front-end time dominated by `memq` and list
  primitives, and no LLVM work in the process. Under Chez, `convert-assignments` took 1.308 s on
  `group1000` against 0.171 s on `group500`, growing eightfold per doubling. A timer around each
  procedure put 0.69 s in the topmost `il-refs` call of `classify-letrec`. Admitted (design D5
  outcome).
- **`collect-toplevel`** (Chez): 0.17 s and 0.66 s for the macro fixtures, 0.24 s and 0.95 s for
  the definitions fixtures. `fresh-toplevel-effect` re-scanned every form per expression. Admitted.
- **Expander, definitions path** (Chez source profiler, `compile-profile 'source`): after D4,
  `frontend-expand-forms` took 0.85 s on `defs2000` and 3.34 s on `defs4000`. `syntax-lookup`'s
  loop ran about 100 million times on `defs2000`. The profile led to the body's `environment`,
  which copied every definition onto the enclosing environment on each call, giving each lookup a
  new list to walk. A first fix that only indexed lookups made it slower (4.0 s on `defs2000`),
  because each copy was a new list and the index was rebuilt for every lookup. Keeping the
  environment and consing only new rows onto it brought `defs2000` to 0.34 s. Extending the index
  of a shared tail and the one-pass `duplicate-name?` (16 million `eq?` steps on `defs2000`) brought
  it to 0.17 s. Admitted.
- **Remaining expander growth.** `defs4000` still expands in 0.74 s, 4.3 times `defs2000`. Between
  the two, source-level execution counts grow linearly, allocation is 14 MB and 28 MB, and GC time
  is under 12 ms. The rest is in list primitives that body registration runs once per definition
  (`assq` over `declarations`, `assoc` over `top-targets`, the source alias and target lists, `memp`
  over `registered`). Several lists, not one local cause: out of scope, posted to #255.

## Before and after the Chez-hosted passes

`bench/measure.sh` with `PARTS=chez`, the slowest call of each pass in the run (the program's
own), median of three. Before is the worktree at `267a36f`, after is the working tree with every
compiler edit. Raw tables: `bench/results/{before,after}-chez-passes.md`.

| fixture | collect-toplevel | expand | convert-assignments | simplify |
|---|---|---|---|---|
| `macro2000` | 0.186 → 0.002 s | 0.071 → 0.010 s | 0.001 → 0.001 s | 0.500 → 0.001 s |
| `macro4000` | 0.725 → 0.004 s | 0.104 → 0.010 s | 0.001 → 0.001 s | 1.995 → 0.003 s |
| `defs2000` | 0.246 → 0.001 s | 0.928 → 0.196 s | 0.001 → 0.001 s | 0.673 → 0.003 s |
| `defs4000` | 0.967 → 0.002 s | 3.409 → 0.826 s | 0.002 → 0.002 s | 2.589 → 0.008 s |
| `group500` | 0.000 → 0.000 s | 0.070 → 0.011 s | 0.190 → 0.000 s | 0.001 → 0.001 s |
| `group1000` | 0.001 → 0.000 s | 0.124 → 0.014 s | 1.439 → 0.001 s | 0.002 → 0.001 s |

Every pass but expansion of definitions now grows linearly. `defs4000` expands in 4.2 times the
time of `defs2000`; that remaining scope is on #255 (see Profiles).

## Regeneration and self-compile (task 8.1)

- `make regen` after every compiler edit: exit 0, fixed point reached at iteration 1, 103 s.
  Its first self-compile ran on the 0.23.0 compiler.
- `build/ctlb/before-emit-boot --emit < build/embed.scm` (82.0 s) and the regenerated
  `build/emit-boot --emit < build/embed.scm` (3.0 s) wrote byte-identical output, 7,494,771 bytes.
- `python3 tools/source-fingerprint.py --status`: `matching`.
- A second `make regen` with nothing changed: 27 s, iteration 1 (stage 2 11 s, stage 3 8 s).
  `CLAUDE.md`'s regen budget table said about 4 minutes; it now gives these figures.

## After on the native compiler (task 8.2)

`bench/measure.sh after build/ctlb/after-prefix/bin/emit build/emit-boot . ...`, with the working
tree installed to `build/ctlb/after-prefix` exactly as the baseline's prefix was. Same method as
the baseline. Raw tables: `bench/results/after-*.md`.

| workload | before | after | change |
|---|---:|---:|---:|
| `macro2000`, `run` | 6.93 s | 0.185 s | −97% |
| `macro4000`, `run` | 28.03 s | 0.283 s | −99% |
| `defs2000`, `run` | 9.98 s | 0.635 s | −94% |
| `defs4000`, `run` | 41.39 s | 1.900 s | −95% |
| `hello.scm`, `run` | 0.104 s | 0.098 s | within noise |
| group of 250, `run` | 0.495 s | 0.365 s | −26% |
| group of 500, `run` | 1.369 s | 0.556 s | −59% |
| group of 1,000, `run` | 7.036 s | 1.039 s | −85% |
| group of 250, `build` | 1.644 s | 1.529 s | −7% |
| group of 500, `build` | 3.146 s | 2.356 s | −25% |
| group of 1,000, `build` | 10.510 s | 4.569 s | −57% |
| self-compile | 76.05 s | 2.855 s | −96% |

No workload regressed. The `build` column keeps a roughly linear cost over `run`, the external
clang compile and link.

**`expansion-depth`, reported three ways.** The suite's fixture under each path, median of three:

| | `run` | `repl` | `build` |
|---|---:|---:|---:|
| old size (5,000) on the old compiler | 85.29 s | 23.48 s | 85.39 s |
| old size (5,000) on the new compiler | 0.41 s | 23.88 s | 0.84 s |
| new size (2,000) on the new compiler | 0.21 s | 7.68 s | 0.58 s |

The first two rows separate the faster compiler from the smaller input: at the old size, `run` and
`build` fall by more than 99% on the compiler alone. The REPL does not change, because it
compiles each top-level form on its own and never had the whole-program quadratics. Its cost is
roughly linear in the number of top-level forms, about 4 to 5 ms each, and is now most of what the
suite spends.

## Validation (task 8.4)

After `make regen`, on the working tree with every edit, `--jobs 2`:

| profile | suites | result | wall |
|---|---:|---|---:|
| `bash tools/test.sh full` | 85 | all passed | 720 s (1,418 s serial) |
| `bash tools/test.sh units` | 18 | all passed | 5.9 s |
| `bash tools/test.sh source` | 1 | passed | 32.1 s |
| reference suites from `--classify main`: `self-emission`, `dump-parity`, `render-datum`, `custom-writers-source` | 4 | all passed | 20.7 s |

In `full`, `expansion-depth` passed in 59.5 s, against 102 s for the new size on the old compiler
(task 2.1). The slowest suites are now `complete-upstream-srfi-suites` (182 s),
`import-sets-and-portable-sources` (68 s), and `r7rs-alignment` (61 s). The source check, which
regenerates an isolated snapshot, took about 10 minutes in CI on 0.23.0. Locally it now takes
32 s, because its self-compiles are fast.

## Parallel verification on CI (task 4.2)

Pull request #277, run 50571735043: `verification (source)` and `verification (proof)` both
started at 02:44:14 UTC. The source part's "Verify current source without Chez" step took 53 s,
and the whole job 71 s, against about 10 minutes for the same check on 0.23.0. The proof part
installed Chez and ran units and the independent-host proof at the same time. Each part skipped
the other's steps.
