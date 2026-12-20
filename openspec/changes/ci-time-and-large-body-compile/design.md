# Design

## Context

See `proposal.md` for motivation. Evidence gathered while drafting:

- **CI baseline.** In run 50353437774 (0.23.0, full mode), every cell ran 85 suites with
  `--jobs 2`. Serial suite time was 2,896 s, 3,468 s, 3,638 s, and 3,631 s, and wall time was close
  to half of each. The runner submits suites in registry order. The `verification` job ran
  `source` for 10 minutes, then `units` and `reference` for 19.
- **`expansion-depth`, local timings** (M3, LLVM 23.1.4, warm cache). Each N means N sibling uses
  at top level plus N in a body:

  | N | run | REPL | build |
  |---|---|---|---|
  | 1,000 | 3.3 s | 4.5 s | 4.2 s |
  | 2,000 | 11.5 s | 7.6 s | 13.4 s |
  | 5,000 | 85.8 s | 24.0 s | 87.8 s |

  The 1,000-test SRFI 64 group took 7.0 s under `run`, 2.1 s in the REPL, and 40.7 s under
  `build` (250 and 500 tests: 12.3 s and 20.4 s under `build`).
- **The R7RS probe.** It checks 549 names in 16 libraries, one `emit run` each, at
  `os.cpu_count()` workers: 36 s wall and 257 s CPU here. A batch of bound names compiles in about
  0.1 s. A batch containing a keyword or unbound name fails, and the error names the first one
  (`expand: syntax identifier used as a value if`).
- **Simplify's input shape** (`--dump`, after `convert-assignments`). Every top-level form becomes
  one single-binding `let` nested in the previous one, either `toplevel-effect.N` bound to a
  `%form-location` primcall or the form's value. Definitions become one `letrec` innermost. The
  earlier #255 profile described top-level expressions as bindings of one `letrec`. That holds for
  definitions, not for the nested-`let` chain that every program has.
- **Prior art.** The method for checking that IR is unchanged comes from
  `archive/2026-12-18-immutable-literals-and-hot-path-sweep` (`measurements.md`, section 10.3).
  That change also set the D13 gate, which admits a fix only after a profile names a local cause.
  Host-neutral eq hash tables (`make-eq-hash-table`, `hash-table-ref/default`, `hash-table-set!`)
  exist on both compiler hosts.

## Goals / Non-Goals

**Goals:**

- Byte-identical IR from the simplify change, on every input, under both compiler hosts.
- Every assertion of `expansion-depth` and `r7rs-surface` kept, with each size or method change
  reported as what it is.
- One `make regen`, after all compiler-source edits.

**Non-Goals:**

- Changing `--jobs`, suite order, or which cells run which profile. Those stay on the new CI-time
  issue.
- New simplify rules or any change to inlining decisions.
- LLVM-side changes to how one large function is optimized, such as splitting functions or
  choosing optimization levels by size. These change codegen, so they fail the gate below.

## Decisions

### D1. `expansion-depth` reads the limit and uses twice it

The script reads `(define *macro-depth-limit* N)` from `src/passes/expand.ss` and fails if the
line is missing or not a positive integer. It then uses `SIBLINGS = 2 * N`. The group stays at
1,000 tests: P28 names the SRFI 152 group, about 750 tests, as the realistic workload, so that size
is not arbitrary. The final narration line states the limit and the sizes used.

*Alternative:* a fixed 1,500. It is cheaper, but it silently stops proving anything if the limit is
raised.

### D2. The surface probe batches per library, with an error-driven fallback

For each library the probe writes `(define %probe (list n1 n2 ...))` over the names it has not yet
classified and runs it through `emit run`:

- Exit 0 means every name in the batch is `bound`.
- An `unresolved import` error means the library itself is missing (`no-lib`).
- An error naming one of the batch's names: that name goes through the existing per-name
  `probe_one`, unchanged, which returns `bound` for a keyword and `missing` for an unbound name.
  Then the batch reruns without it.
- Any other failure: per-name probing for every name left in that library.

The result is the same table of classifications, compared with the ledger as today. Worker count
is `EMIT_JOBS` when set (the runner sets it to its child budget, default 1), otherwise
`os.cpu_count()`, so standalone use stays fast. A `--per-name` flag keeps the old method for
diagnosis and for the equivalence check in the tasks.

*Alternatives:* bisecting a failed batch costs about k log n compiles for k keywords, which is
worse than error-driven removal for `(scheme base)`. A REPL session per library would continue
past errors, but the ledger requirement specifies probing through `emit run`.

### D3. `verification` becomes a two-part matrix

`strategy.matrix.part: [source, proof]` keeps the job id `verification`. `needs.verification` and
`ci-policy.py aggregate` therefore keep working, since a matrix result fails when any part fails.
Each part restores the LLVM 23 toolchain:

- The `source` part runs `tools/test.sh source` when `source` is selected.
- The `proof` part installs Chez and runs units and reference as today.

A part the plan does not select runs no proof steps. Artifacts become `compiler-verification-source`
and `compiler-verification-proof`.

*Alternative:* two separately named jobs. That needs changes to `required_jobs`, the reuse rules,
and their tests for no gain.

### D4. Simplify builds occurrence summaries bottom-up

`sfy` returns each simplified node together with an **occurrence summary**: for each name free in
the node, how many times it occurs, broken down by kind (`ref` or call with N arguments). Summaries
are mutable eq tables, each owned by exactly one node result. A node's summary merges its children
smaller-into-larger and removes the names its binder binds, which is how shadowing is respected.

`sfy-bind` keeps three things for a group:

- one summary per source: each kept or pending right-hand side, plus the body;
- a group total `T`, built over the same sources the old code surveyed (siblings and body for
  `letrec`, the body only for `let`);
- the binding's own right-hand-side summary.

The old code's two lists then become constant-time lookups:

- `uses(x)` is `T[x]` minus own-rhs occurrences of `x` for `letrec`, and the body summary of `x`
  for `let`.
- `self(x)` is the own-rhs summary of `x`.

The rules need only the count and, when the count is one, the kind. The updates are:

- **Rule 3 (drop).** Subtract the dropped right-hand side's summary from `T`. Each node is
  subtracted at most once per round.
- **Rule 2a (propagate).** Rewrite only the sources whose summary contains `x`, then delete `x`
  from those summaries and from `T`. An unused constant, such as most `toplevel-effect` values,
  rewrites nothing.
- **Rule 1 (inline).** Rewrite the one source holding the call. Its summary gains the lambda
  body's summary minus the parameters, which the new `let` binds, and loses the one occurrence of
  `x`. `T` loses `x`. This is what keeps the self-reference case exact: if `f`'s body moves into
  `g`'s right-hand side and calls `g`, `g`'s own summary now contains `g`.

Rewriting a source in which `x` does not occur produces an equal tree. Restricting rewrites
therefore changes no output, only the copying. Each round still runs `sfy` to the same fixed
point, so the round count and the result are unchanged.

*Alternatives:*

- **One walk per group.** This would fix the `letrec` of definitions, but each nested top-level
  `let` is its own group, so the dominant chain stays quadratic.
- **One global table per round.** This relies on renamed binders being unique and would need
  "inside own rhs" flags updated as bodies move. It is more fragile, and staleness within a round
  would change decisions.

### D5. The two conditional causes pass the same gate

Before regeneration, each conditional cause is profiled on the unmodified native compiler and,
under Chez, with full stacks:

- the expander `assq` on `defs2000`, re-measured after D4, since the `%form-location` chain is
  part of that case;
- the `emit build` growth on the 1,000-test group, with `--dump` stage timing and `sample` to split
  Emit's passes from LLVM optimization and object emission.

A fix is admitted only if one local cause in Emit's code is named, the fix is local, and the
IR-identity check passes. Otherwise the profile goes on #255, or on a new issue if the cause is
distinct, and this change says "Part of #255".

### D6. Evidence separates smaller inputs from faster compilation

`measurements.md` follows `docs/PERFORMANCE-EVALUATION.md`, with alternated runs and raw samples.
It reports `expansion-depth` three ways:

- the old size on the old compiler;
- the old size on the new compiler, which is the compiler effect;
- the new size on the new compiler, which is the size effect.

The probe is reported both ways, batched and per-name. The `verification` split is reported as
critical-path time, not as test time.

### D7. Order of work

1. File the CI-time issue and link it here.
2. Test and CI edits (D1, D2, D3), in their own commit. They need no regeneration.
3. Baselines and profiles on the unmodified compiler.
4. Every compiler-source edit (D4, plus anything D5 admits), each checked under Chez for identical
   IR.
5. One `make regen`, then the full, source, units, and classified reference suites.
6. `VERSION` 0.23.1 and its `CHANGELOG.md` section.

## Risks / Trade-offs

- [Summary bookkeeping misses an update and changes an inlining decision] → The IR-identity
  corpus compiles every demo, the fixtures, and the compiler's own assembled source with the old
  and new compiler under Chez, and diffs the output. Regeneration must then converge.
- [Summaries cost more allocation than they save on small programs] → Alternated timings of
  `hello.scm` and a self-compile are in `measurements.md`. A regression in either blocks D4.
- [Batch fallback misclassifies a name whose error text is unusual] → An unrecognized error falls
  back to per-name probing for the whole library. The equivalence task compares batched and
  per-name output on the current tree and on both negative fixtures.
- [Shrinking `expansion-depth` looks like removing a slow test] → The size is derived from the
  limit and still exceeds it (the `development-validation` delta). The coverage documentation
  states both sizes.
- [The matrix split doubles toolchain restore] → About 15 s of runner time. The repository is
  public, so minutes are not billed.
- macOS runner queueing is unaffected; it stays on the CI-time issue.

## Migration Plan

Nothing to migrate: emitted output is unchanged. Rollback is reverting the pull request. The test
and CI commit can be reverted independently of the compiler commit.

## Open Questions

- Whether the `emit build` growth turns out to be a separate cause from #255 is decided by the D5
  profile. Either outcome fits the tasks below.
