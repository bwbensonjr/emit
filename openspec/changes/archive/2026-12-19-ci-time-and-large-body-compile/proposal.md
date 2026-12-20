# Proposal

## Why

A pull request that changes `VERSION`, which is nearly every non-trivial one, runs the full native
profile on all four CI cells (Ubuntu and macOS, LLVM 22 and 23). On the 0.23.0 pull request each
cell took 25 to 32 minutes. When macOS runners queue, the run took 72 minutes. A few suites carry
most of that time. `expansion-depth` alone is 580 to 710 s per cell, about 20% of the suite time,
and it is slow because it hits #255: compile time that grows faster than the size of one body. The
suites and the compiler defect behind them are cheaper to fix together, and the fix to #255 also
helps every user who compiles a large program.

## What Changes

- **`expansion-depth` is sized by the limit it proves.** It currently uses 5,000 sibling macro
  uses. Twice `*macro-depth-limit*` (2,000 at today's limit of 1,000) still fails without the #227
  fix. The test reads the limit from `src/passes/expand.ss`, so its size follows the limit if the
  limit changes. Every assertion stays: top level, body, the 1,000-test group, every compilation
  path, and both runaway controls.
- **The R7RS surface probe batches by library.** The probe runs one `emit run` per library with
  every name of that library. A failure names the offending identifier. The probe then classifies
  that one name as it does today and retries the rest. This replaces 549 compiler processes with
  about 16 batches plus one retry per keyword or missing name. The probe still runs through
  `emit run`, and its classifications and the ledger check are unchanged. Its worker count follows
  the runner's child-job budget instead of `os.cpu_count()`.
- **Source consistency and independent-host proof run in parallel.** The `verification` job
  becomes a two-part matrix, so `source` (10 minutes) and `units` with `reference` (19 minutes)
  no longer run one after the other. The job id and the required-job aggregation stay the same.
- **The simplify pass stops re-walking a binding's scope** (#255). Every top-level form becomes a
  nested single-binding `let`, and definitions become one large `letrec`. For each binding,
  `sfy-bind` walks the binding's whole scope to count its uses. That is the rest of the program for
  a top-level `let`, and every sibling for a `letrec` binding. Rule 2a then rewrites that scope even
  when the name never occurs there. Both costs are quadratic in the number of top-level forms.
  Instead, the pass builds occurrence summaries bottom-up as it simplifies, reads use counts from
  them, and rewrites only the parts of a scope where the name occurs. The rules, their order, and
  the emitted IL and IR stay identical.
- **Three more #255 causes, found by profiling** (#255). Each fix is local and leaves the IR
  identical (`design.md`, D5 outcome):
  - `convert-assignments` collected every free reference of a `letrec` initializer to test a few
    of them, which made a large SRFI 64 test group grow about eightfold per doubling. It now stops
    at the first unready reference.
  - `collect-toplevel` re-scanned every form to name each top-level effect. It now builds one
    symbol set.
  - The expander copied a body's definitions into a new environment on every call, and
    `syntax-lookup` walked that copy for every identifier. The environment now grows by consing
    onto itself, and long lookups use a cached index of the list that answers as the walk would.
    `duplicate-name?` in `parse.ss` becomes one pass.

  The `emit build` growth on that test group was not a separate cause. Its first, single
  cold-cache reading (12.3 s, 20.4 s, and 40.7 s for 250, 500, and 1,000 tests) did not reproduce
  with a warm-up and alternated runs (1.6 s, 3.1 s, and 10.5 s, against 0.5 s, 1.4 s, and 7.0 s
  under `emit run`). The rest of the gap is the external clang compile and link. Expansion of many
  definitions still grows faster than linearly through per-definition list scans in body
  registration. That remaining scope stays on #255.
- **The CI time is tracked** (#276). A new `performance` issue records the per-cell baseline and keeps the
  work this change does not do. That work is matching `--jobs` to runner cores with longest-first
  scheduling, which needs a measured CI run, and running LLVM 22 on `compat` for release pull
  requests, which reduces coverage and is the requester's decision.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `core-language`: the expansion-depth scenarios state their sibling counts relative to the depth
  limit instead of as a fixed 5,000.
- `compiler-pipeline`: the simplify pass gains a requirement that finding a binding's uses does not
  re-walk its scope, so the pass grows roughly linearly with the number of top-level forms and
  definitions, with output unchanged. A second requirement covers `letrec` classification in
  `convert-assignments` and top-level effect naming in `collect-toplevel`.
- `development-validation`: a scaled regression input is sized by the bound it proves, and the
  independent CI proofs run concurrently.

## Impact

- **Compiler:** `src/passes/simplify.ss`, `src/passes/convert-assignments.ss`,
  `src/passes/expand.ss`, and `src/parse.ss`; `src/chez-host.ss` gains the three hash-table
  procedures the Chez host lacked. This is a compiler-source change. It needs `make regen`,
  the full native, source, units, and reference suites, and a patch `VERSION` bump (0.23.0 to
  0.23.1) with a `CHANGELOG.md` section.
- **Tests and tooling:** `test/expansion-depth-tests.sh`, `tools/r7rs-surface-probe.py`,
  `docs/VALIDATION-COVERAGE.md`, and `docs/MODULES.md` where they describe the changed suites.
- **CI:** `.github/workflows/compatibility.yml` (the `verification` matrix), with
  `test/verification-setup-tests.py` and the CI policy tests updated if they pin the job layout.
- **Records:** `docs/PERFORMANCE.md` P28 and P24, issues #255 and #276, and a
  `measurements.md` in this change.
- **Users:** large programs compile faster, and output does not change.
