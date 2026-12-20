# Design

## Context

The motivation is in proposal.md. The evidence for both parts comes from the
`ci-time-and-large-body-compile` change. See
`openspec/changes/archive/2026-12-19-ci-time-and-large-body-compile/measurements.md` and its
design D5 outcome. Its bench scripts are in that archive's `bench/` directory.

**Expander.** `body` in `src/passes/expand.ss` registers each definition of a body through
`register!`, and `declared-head` answers each form's head. For every definition, the following
calls walk a list that grows with the body:

| structure | kind | scan | where | order reaches output |
|---|---|---|---|---|
| `declarations` | `(form . head)` | `assq` | `declared-head`, `register!`, pending loop | no, only looked up |
| `registered` | `(form . row)` | `memp` on the form | `register!` (both binding arms) | yes, through `(reverse registered)` in `compile-declarations!` and `public-macros` |
| `top-targets` | `(key . target)` | `assoc` | `top-target` | no, only looked up |
| `source-aliases` | `(name . target)` | `assq` | `note-top-target!` | yes, in the expansion result |
| `source-targets`, `private-targets` | targets | `memq` | `note-top-target!` | yes, in the expansion result |
| `group` | binding rows | `memp` on `syntax-binding-key` | duplicate checks in `register!`: a library's top level, and internal bodies | yes; it is the environment |

Each list gains an entry only when the same scan has just answered "absent". So the keys are
unique, and the first match a scan would find is the only match.

**CI.** `tools/ci-check.sh` runs `tools/test.sh PROFILE --jobs "${EMIT_TEST_JOBS:-2}"`.
`tools/test-runner.py` submits suites to a thread pool in registry order and sorts the report back
into registry order. Each suite runs in its own copy of an immutable seed, and its child commands
get `EMIT_JOBS=1` (`EMIT_TEST_CHILD_JOBS`). Run 50572681964 recorded every suite's `seconds` in
each cell's `emit-native-*.json`.

## Goals / Non-Goals

**Goals:**

- Expanding `defs4000` takes about twice as long as `defs2000` under Chez. Native `emit run`
  scales the same way.
- Byte-identical IR on the IR-identity corpus and the self-compile, and the same error messages.
- Shorter test time in each native cell at the same coverage, measured on CI.

**Non-Goals:**

- The REPL's per-form compile cost on the `expansion-depth` fixture. It is linear, and #276
  records it as the suite's remaining time.
- Any change to which suites run where, to release-PR coverage, or to the reuse rules.
- macOS runner queueing.
- Larger GitHub runners or paid runner types.

## Decisions

### D1. Tables beside the lists, and tables instead of the lists that are only looked up

- **`declarations` and `top-targets` become tables.** Nothing iterates them. `declarations`
  becomes an eq table from form to head. `top-targets` becomes an equal table (`make-hash-table`)
  from syntax key to target, because `assoc` compares keys with `equal?`.
- **Lists whose order reaches output stay, with an eq set beside each:**
  - `registered`: a set of forms already registered;
  - `source-aliases`: a set of alias names;
  - `source-targets` and `private-targets`: a set each.

  Every `set!` that adds to one of these lists also adds to its set, and every membership test
  reads the set.
- **`group` gets an equal table from binding key to the kinds bound to it in this body,** a list of
  at most `macro` and `runtime`. Both places that cons a row onto `group` record the row's
  `syntax-binding-key` and kind.
  - The library check asks whether the key has a kind other than the current one.
  - The internal check asks whether the key is present at all.

  The error calls stay as they are, so messages do not change.
- **Why this is exact:** keys are unique by construction (see Context), so a table answers every
  question the scan answered. Both tables and sets are local to one `frontend-expand-forms` or one
  `body` call, like the lists, so no state leaks between bodies.
- **Alternatives considered:**
  - Keep every list and add a table beside each, even the ones only looked up. It is simpler to
    review, but two structures would need to stay in step where one suffices.
  - Index lists lazily after a threshold, as `syntax-lookup` does. Those lists are shared and
    never mutated, so a cache keyed by the list is sound there. These are private, mutable
    accumulators, so maintaining the table directly is simpler and exact.
- **The `known` list in `top-target`:** its `memq` is linear per definition, so it does not make
  the pass quadratic. It changes only if the after-profile shows it.

### D2. Measure before and after, and stop at linear

- **Measure the hot spots first.** Before editing, profile `defs2000` and `defs4000` on current
  `main` with the archived `bench/time-stages.sh` (`frontend-expand-forms`) and
  `compile-profile 'source`. This confirms which of these scans dominate today.
- **Re-measure after the edit.** The goal is met when the `defs4000`/`defs2000` expansion ratio is
  at most about 2.3.
- **If it is still higher,** profile once more. Fix a remaining cause only if it is local and
  output-identical; otherwise record it, and the pull request says `Part of #255`.
- **Native timings:** after regeneration, take the median of three, alternating with 0.23.1, for
  `defs2000`, `defs4000`, `macro4000`, `hello` and the self-compile.
- **Bench scripts:** reuse the archived scripts in place. Copy one into this change's `bench/` only
  if it must change.

### D3. Longest-first order from a checked-in durations file

- **The file:** `tools/test-durations.json` maps suite id to expected seconds.
- **Where the numbers come from:** a new `tools/test-durations.py` writes it from one or more
  `emit-native-*.json` reports, taking each suite's largest `seconds` across the reports given.
  The first version comes from the four cells of run 50572681964.
- **How the runner uses it:** it sorts the selected suites before submitting them.
  - Suites with no recorded duration come first.
  - The rest go in descending duration.
  - Ties keep registry order.

  The report is still sorted back into registry order.
- **Effect on results:** a missing or stale file changes only the order, never the selection or
  the results. A malformed file is an error, so a broken file cannot pass unnoticed.
- **Alternatives considered:**
  - **A field in `tools/test-registry.json`.** The registry is the coverage record that
    `test/validation-coverage-tests.py` checks. Timing churn would show up in coverage diffs.
  - **Durations from the previous CI run's artifact.** That needs cross-run state and network
    access, and local runs would order differently from CI.
  - **Shortest-first, or no change.** At two workers the packing is already nearly perfect: test
    time is half the serial time in every cell. But at four workers a 300 to 450 s suite started
    last would set the finish time, so longest-first is what lets more workers pay off.

### D4. Worker count per runner, set in the workflow

- **Where it is set:** the native matrix gains an `include` that sets `jobs` per runner, and
  the build step exports `EMIT_TEST_JOBS` from it. The plan was 4 for `ubuntu-24.04` and 3 for
  `macos-15`. The measured outcome is 3 for both runners (see Outcome).
- **What stays:** `tools/ci-check.sh` keeps its default of 2 for any other caller. Child commands
  keep `EMIT_JOBS=1`, so the core count bounds total concurrency.
- **Why explicit values:** fixed counts in the workflow are visible in review and match the
  runner specification. Reading `nproc` or `sysctl hw.ncpu` at run time could pick up a different
  runner image's count without anyone seeing it. The report already records `jobs`.
- **Expected effect:**

  | cell | serial | lower bound | test now |
  |---|---:|---:|---:|
  | `ubuntu-24.04`/LLVM 23 | 1,960 s | max(490, 303) s | 983 s |
  | `ubuntu-24.04`/LLVM 22 | 3,149 s | 787 s | 1,577 s |
  | `macos-15`/LLVM 23 | 2,230 s | 743 s | 1,119 s |

  The lower bound is the larger of serial time divided by the worker count and the longest suite.
  Contention will raise the serial time somewhat, so CI decides the actual figure.
- **Adoption gate:** the counts are kept only after one CI run on the draft pull request passes in
  all four cells with no suite timeout. If a platform fails for resource reasons, it falls back to
  the largest count that passes, and the decision is recorded in measurements.
- **Outcome:** every run passed, but passing was not enough on Ubuntu.
  - At 4 workers each Ubuntu suite ran about 2.5 times slower, and the LLVM 23 cell's test time
    rose from 983 to 1,227 s (run 50633083492).
  - At 3 it was 1,063 s (run 50635752636), and Ubuntu briefly fell back to 2.
  - A second run at 2 workers (run 50638229914) took 1,282 and 1,550 s on Ubuntu, so the
    983 s baseline was a fast runner. Single Ubuntu runs differ by up to 60% at the same count.
  - The gate therefore compares each cell's mean test time across runs. Over two runs at 3
    workers both Ubuntu cells beat their 2-worker means (1,184 against 1,430 s, and 951 against
    1,266 s), so Ubuntu runs 3. macOS at 3 cut mean test time by 19 and 15% over four runs, so it
    keeps 3. The runs are in `measurements.md`.

## Risks / Trade-offs

- **Hidden interference between suites.** More concurrent suites could expose interference that
  two workers never did. → Each suite already runs in its own workspace copy. Failures in the
  measured run are investigated rather than retried away. A platform whose cause is not found
  falls back to fewer workers.
- **Memory on macOS runners (7 GB).** → 3 workers, each child capped at one job. Watch the measured
  run's failures and duration, and fall back to 2 on macOS, which still gains from longest-first.
- **Stale durations.** → They affect order only. Regenerate the file when a suite's cost changes
  by a large factor; `docs/DEVELOPMENT.md` documents the command.
- **A table answering differently from the scan.** → Keys are unique by construction. Expander
  tests cover duplicate definitions, a define/define-syntax conflict in a library, and record
  types. The IR-identity corpus and self-compile must stay byte-identical.
- **The hash table in the native compiler.** → `make-hash-table` and eq tables are already used in
  this file by `syntax-lookup` and `reserve!`, so they need no new prelude or host support.

## Migration Plan

- **Order of work:**
  1. Edit the expander as its own commit, then `make regen`, the full native profile, units,
     targeted reference suites, and `source`.
  2. The CI and runner edits are separate commits; they touch no compiler input.
  3. The draft pull request's CI run is the measurement for D4.
- **Rollback:** revert the commit concerned, or lower a worker count in the workflow.

## Open Questions

None.
