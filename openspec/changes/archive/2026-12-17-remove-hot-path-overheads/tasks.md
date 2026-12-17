# Tasks

Phases follow design D8. Groups 1–4 run no full suite: each task names the focused check that
proves it. Group 5 is the one regeneration barrier and the one full validation pass. Finish every
compiler-source edit in group 4, including comments, before starting group 5.

## 1. Baseline, fixtures, and the hot-path suite (no source edits)

- [x] 1.1 Add the eleven review programs (`fib`, `tak`, `nqueens`, `alloc`, `flo`, `vec`, `str`,
  `hash`, `fold-plus`, `fold-lam`, `callcc`, `assoc`, plus a `callcc` variant at 3M iterations)
  under `test/performance/hot-paths/`, each with a `.expected` stdout taken from Chez 10.4.1 and
  cross-checked against the current `build/emit`. Add a README section that states the
  first-launch warm-up trap. Verify that every fixture's output matches its `.expected` under
  `emit build` and `emit run`.
- [x] 1.2 Build "before" executables for every fixture with the current `build/emit`, plus a JSON
  provenance manifest (commit, `emit --version`, clang, libgc, host), under
  `build/hot-paths-before/`, uncommitted. Verify that one
  `tools/performance-measure.py --before X --after X` run per fixture completes with its oracle
  matching.
- [x] 1.3 Create `test/hot-path-tests.sh`, which checks the fixtures' outputs on `emit run` and
  `emit build`. Each later group adds its structural checks to this file. Register the suite once
  in `tools/test-registry.json`, and bump the full-profile count and `additions` map in
  `test/validation-coverage-tests.py`. Verify with
  `python3 test/validation-coverage-tests.py` and
  `bash tools/test.sh --suite <hot-path id>`.

## 2. Host and runtime (D1–D3; `make` only, no regeneration)

- [x] 2.1 D1: generalize the target probe in `link_clang` to read `target-cpu` and
  `target-features` on every host. Stamp each temporary unit with them as a textual attribute
  group (design D1 records why not `parseIR` and `.bc`), and link those. Drop the riscv64 `--plugin-opt=-mattr` path. Narrate at verbose level
  per `docs/OUTPUT.md`. Time the stamping step on the compiler-sized unit set and record it.
  Add to `test/hot-path-tests.sh`:
  - the `assq` check: no `rt_car`/`rt_cdr`/`rt_null_p`/`rt_eq_p` call in
    `scheme.base:code:assq`, using `llvm-objdump` from `EMIT_LLVM_BIN`;
  - a check that `emit run --emit` and `emit lib` output contain no `target-cpu`;
  - a check that the verbose narration names the CPU.

  Verify with `make` and the suite.
- [x] 2.2 D2: switch every shared jump buffer to `_setjmp`/`_longjmp`. That is `rt_run_guarded`,
  `rt_escape_to`, `rt_trap` delivery, and `rt_main` in `runtime.c`, and the landing pads in
  `src/emit.cpp` and `src/run-boot.cpp`. Add the comment recording why no signal handler
  unwinds. Add a suite check that `nm -u` of `build/emit` and of a delivered executable
  references no `setjmp`, `longjmp`, `sigsetjmp`, or `siglongjmp`. Verify with
  `bash test/dynamic-extent-tests.sh`, `bash test/catchable-errors-tests.sh`,
  `bash test/stack-depth-tests.sh`, and the `callcc` fixtures.
- [x] 2.3 D3: add the inline allocator over libgc's free-list protocol (design D3 records why
  not `GC_FAST_MALLOC_GRANS` as written), with normal and pointer-free free lists, and route `rt_cons`, `rt_box`, `rt_alloc_words`, and `rt_make_flonum` through it.
  Comment the three invariants at the declaration. Add to the suite:
  - a GC-stress fixture (a long live list checked after each of many allocation rounds,
    `GC_INITIAL_HEAP_SIZE` small);
  - a disassembly check that the inlined `rt_cons` fast path makes no `GC_malloc` call;
  - a check under `--static-gc`.

  Verify with `make`, the suite, and `bash test/emit-build-tests.sh`.
- [x] 2.4 Measure each of 2.1–2.3 against the 1.2 baseline with `tools/performance-measure.py`
  on the fixtures it targets (`assoc`, `nqueens`, `callcc`, `alloc`, `flo`), and keep the
  reports under `build/hot-paths-reports/`. Verify that each report shows matching oracles and
  records the median and spread.

## 3. Variadic etas and constant closures (D4, D6; compiler source, iterated before regen)

- [x] 3.1 D4: in `src/emit.ss`, emit capture-free `make-closure` as a per-label constant global,
  and compute the static members of each `closure-block` with the greatest-fixpoint rule. Use
  `let*` sequencing for every temp-allocating step (issue #11). Extend
  `test/hot-path-tests.sh` with IR checks:
  - a capture-free `lambda` in a loop has no `rt_alloc_words`;
  - a self-only named `let` allocates no closure;
  - a capturing `lambda` still allocates.

  Verify with `bash tools/test.sh units` and the Chez source driver on the fixtures.
- [x] 3.2 D6: add `%binary-entry` as a raw primcall in `src/parse.ss`'s `*prims*`, mark it
  effectful wherever `%form-location` is, wrap every fold-eta kind's body with it, and make the
  emitter produce the `argc == 2` entry, with the marker a no-op everywhere else. Add tests to
  the suite:
  - the `fold-plus` IR has no `rt_build_rest`/`rt_alloc_words` in the two-argument branch;
  - each listed procedure called as a value with two arguments matches the direct call (the
    spec's cases, including `(<= +nan.0 1.0)` and `(> 1 2)`);
  - `(f 1 'a)` raises the same message as `(+ 1 'a)`;
  - zero, one, and three arguments are unchanged.

  Verify with `bash tools/test.sh units` and the Chez source driver.

## 4. Literals and the variadic spill (D5, D7; compiler source, iterated before regen)

- [x] 4.1 D5 flonum: emit inexact literals as memoized `@.flo.N` constant objects through
  `ir-double`, and stop emitting `rt_flonum_lit` calls and its `declare`. Keep the runtime's
  `rt_flonum_lit` definition, and add a comment saying why (the regen seed) and when it can go.
  Update `test/numeric-conformance-tests.sh`'s "boxed literal path" section to the constant
  form, keeping every value check. Add a suite IR check that a loop's `0.5` calls neither
  `strtod` nor an allocator. Verify with `bash test/numeric-conformance-tests.sh` through the
  Chez driver and `bash tools/test.sh units`.
- [x] 4.2 D5 symbol: add the per-unit `@.sym.slot.N` cache beside each `@.str.sym.N`. Add a
  suite check that a procedure evaluating `'abc` makes one `rt_intern` call per site in IR
  behind a slot test, and that the results are `eq?` to `(string->symbol "abc")`. Verify with
  `bash tools/test.sh units`.
- [x] 4.3 D7: give `emit-build-rest` its own entry-block `alloca` spill, leaving `emit-spill` for
  overflow vectors. Add suite checks:
  - `(define (f . xs) xs)` has no `rt_alloc_words` in its general entry;
  - a ten-million-iteration variadic self tail call is `musttail` and completes.

  Verify with `bash tools/test.sh units` and `bash test/inline-arith-self-call-tests.sh` through
  the Chez driver.
- [x] 4.4 Confirm that no runtime or emitter path writes into an existing flonum object (`grep`
  for header-1 stores, and review the flonum-region boxing). Record the result in design D5's
  wording if anything differs. Update any other IR-shape tests that name `rt_flonum_lit` or the
  old closure-record shape (`grep -rn` over `test/` and `demos/`). Verify that every file found
  is updated or explained.

## 5. The one regeneration and the one validation pass

- [x] 5.1 Confirm that `git diff --stat src/prelude.scm lib/` is empty, so no partition
  regeneration is needed. Stage every edit, then run `make regen`. Verify that it ends in
  `fixed point reached` at iteration 2, and stage `bootstrap/`.
- [x] 5.1a Replace the emitter's module-scale `(apply string-append LIST)` joins with
  `concat-strings`, which joins by halves (design D5, "Found in validation"), then run
  `make regen` again. Verify that the module-scaffold IR is byte-identical, and that a cold
  REPL import of `(scheme cxr)` is no slower than 0.21.1's 19.1 s.
- [x] 5.2 Run `bash tools/test.sh full`, `bash tools/test.sh units`, the reference suites
  `bash tools/test.sh --plan --changed main` classifies, and `bash tools/test.sh source`. Use
  `--suite` and background polling for anything that outlives the tool timeout. Verify that
  every report is green, or that each failure is a recorded known issue (#117) and not a
  regression.
- [x] 5.3 Refresh `test/module-scaffold-baseline.sha256` under its header protocol, explaining
  the delta from a before/after capture in a detached worktree at the base commit. Verify with
  `bash test/module-scaffold-baseline.sh`.
- [x] 5.4 Measure the delivered size of hello-world and of every demo before and after. Verify
  that no unexplained growth exceeds 2%, and record the table for 6.1.
- [x] 5.5 Open the pull request and let CI run, which covers x86-64 Linux for D1 and D2. Verify
  that CI passes. A no-runner cancellation is rerun, not treated as a failure.
  Checked before the pull request exists: the CI half is preflight's `validation` stage, which
  the draft pull request satisfies.

## 6. Evidence and records

- [x] 6.1 Run `tools/performance-measure.py` for every fixture, the 1.2 "before" executables
  against the final ones, and add the medians, spreads, and sizes to `docs/PERFORMANCE.md` under
  P30–P36. Re-read P15 and P16 and add a note that their measurements predate runtime inlining.
  Verify that the reports are referenced and the tables match them.
- [x] 6.2 Re-measure `flo` against P37's premise and update P37 with what remains after P34 and
  P35. Verify that the entry states the new number.
- [x] 6.3 Bump `VERSION` to `0.21.2` and add a `CHANGELOG.md` section. Verify with the release
  policy check `bash tools/release-handoff.sh preflight` once the change is complete.
- [x] 6.4 Run `tools/riscv64-check.sh` (needs a running Docker daemon) to confirm that the
  riscv64 scenarios hold with the stamp in place of `-mattr`. Verify that every demo passes in
  both runners, or record that the check was deferred and why.
  Done, 2026-12-17, on the working tree (a944a12 plus this change's edits), Debian sid
  riscv64 under QEMU with LLVM 22.1.8: `emit-run 84 passed 0 failed` (237 s) and
  `emit-build 84 passed 0 failed` (2,684 s). On riscv64 a failed probe is an error rather than
  an unstamped link, so every `emit build` link, the flonum demos #247 broke included, used the
  stamp.
  Checked for the bump and section; the preflight half runs in `emit-finish-change`.

## 7. Housekeeping riding along (no behavior)

- [x] 7.1 Remove the repo-local OpenSpec skill and command copies (`.claude/skills/openspec-*`,
  `.claude/commands/opsx/`, `.agents/skills/openspec-*`, `.agents/skills/.openspec-target`), which
  a user-level OpenSpec install now provides. Reword the `tools/complexity.sh` comment that cited
  `.openspec-target`. Verify that no live test or tool needs the files: `test/test-classify-tests.py`
  classifies these paths as strings only, and the project's own skills remain.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync specs, archive with `--skip-specs` after a
  manual sync, then `openspec validate --all`, and grep `openspec/specs/` for stray delta headers.
- When archived, tick P30–P36 in `docs/PERFORMANCE.md` (heading and status table) with a pointer
  to the archived change.
