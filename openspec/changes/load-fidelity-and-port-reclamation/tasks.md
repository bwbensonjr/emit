# Tasks

Groups 2 through 6 all edit compiler sources (`src/prelude.scm`, `src/repl-core.ss`,
`src/emit.ss`, `src/parse.ss`). Each group lands its own tests. Where a behavior needs the
regenerated native host, the group checks that its new cases **fail** against the current
`build/emit` (0.21.2), which documents the defect. Group 7 is the single `make regen` barrier and
turns those cases green. Do not run `make regen` before every compiler-source edit, including
prelude comments, is final.

## 1. Setup and baselines

- [x] 1.1 Create a branch from `main` and comment on #239, #243, #244, and #262 naming the change
      `load-fidelity-and-port-reclamation`, using the `bwbensonjr` account (check
      `gh auth status`). Verify that each issue shows the comment.
- [x] 1.2 Record the baselines that design "Risks" compares against, on the current
      `build/emit`:
      - REPL `load` wall time for generated files of 1,000 and 2,000 small `define`s, best of
        three.
      - `emit run` time for the same files.
      - Peak RSS, from Python's `resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss` after
        the child exits, for a program that opens, fills with 256 KB, and drops N and 4N string ports.

      Keep the generator and driver scripts in the scratchpad, not the repo. Verify that the
      figures are written down in the change's working notes for 7.4 and 6.5.

## 2. `exact-integer-sqrt` domain check (#239)

- [x] 2.1 In `src/prelude.scm`, guard `exact-integer-sqrt` with `(and (exact-integer? n) (>= n 0))`
      and otherwise raise `error` naming `exact-integer-sqrt` with `n` as irritant (design D7).
      Leave `%isqrt` unchanged. Verify with `bash tools/test.sh units`.
- [x] 2.2 Add cases to `test/numeric-conformance-tests.sh` next to the existing
      `exact-integer-sqrt` checks:
      - guarded `(exact-integer-sqrt -1)`, `(exact-integer-sqrt 2.0)`, and
        `(exact-integer-sqrt 'a)`, each yielding an `error-object?` whose message names the
        procedure;
      - `(exact-integer-sqrt 0)` returns `(0 0)`.

      Verify that the three guarded cases fail against the current `build/emit` and that
      `test/r7rs/exclusions.tsv` needs no change.

## 3. One load prefix per file (#244)

- [x] 3.1 In `src/prelude.scm`, make `%load-check` raise `(error msg)`, with a string first
      argument, so no who-prefix and no path, and leave `%load-reraise` and `%load-file-prefix`
      as the only context source (design D5). Update the comments above both. Verify with
      `bash tools/test.sh units`.
- [x] 3.2 Add exact-text cases to `test/source-load-tests.sh`:
      - REPL `load` of a file whose only form references an undefined helper reports
        `load: bad.scm: ` exactly once;
      - a guarded nested load (`outer.scm` loads `inner.scm`, which fails to compile) yields a
        message beginning `load: outer.scm: load: inner.scm: ` with no repeat;
      - the existing located read-error and runtime-trap expectations in
        `test/runtime-diagnostics-tests.sh` stay byte-identical.

      Verify that the first two fail against the current `build/emit`.

## 4. Group lowering: per-piece locations and carried redefinitions (#243)

- [x] 4.1 In `repl-compile-source-form` (`src/repl-core.ss`), set the lowering location from each
      `%form-location` piece as the group is lowered (design D3). Verify with
      `bash tools/test.sh units` and by inspecting `--dump` output for a two-marker group.
- [x] 4.2 In the same procedure, record each defined name's prior session generation before
      `repl-register-define!`. Prefix the group's IL with a copy from the prior slot into the new
      one for every name that had a prior generation, once per name (design D4). Verify with
      `bash tools/test.sh units`.
- [x] 4.3 Settle D4's imported/prelude case. Check what `repl-env-lookup` returns for a prelude
      or imported name, then either copy through that binding's access path or exclude it, and
      state which in a comment at the copy. Verify with a `test/repl-interactive-tests.sh` case
      `(begin (define old-abs abs) (define (abs x) 0))` followed by `(old-abs -3)`, expecting
      `3`.
- [x] 4.4 Add `test/repl-interactive-tests.sh` cases for every scenario in the `interactive-repl`
      delta: a group reads before redefining (`(10 20)`), mutual recursion in a group (`6`),
      redefining a group reaches new definitions (`2`), a name defined twice is one variable
      (`(1 2)`), and earlier forms keep what they captured (`1`). Verify that the first fails
      against the current `build/emit` and the others pass there, pinning the behavior that must
      not move.

## 5. `load` compiles runs of definitions (#243)

- [x] 5.1 Restructure the read loop in `load` (`src/prelude.scm`) per design D1 and D2:
      - collect consecutive forms whose head is `define`, `define-values`, `define-record-type`,
        or `define-syntax`, each with its location marker;
      - flush the pending run as one `(begin M1 F1 ...)` text before any other form, at EOF, and
        before re-raising a read error;
      - clear the running-form marker after a flush that precedes a re-raised read error and after
        the final EOF flush;
      - keep `import` and `define-library` unmarked and alone.

      Update the comment block above `load`. Verify with `bash tools/test.sh units` (the reader
      unit tests `load` the prelude into Chez).
- [x] 5.2 Add `test/source-load-tests.sh` cases for each `source-loading` delta scenario:
      - `fwd.scm` prints `6` under REPL `load` and under `emit run`;
      - an expression between `f` and `g` still reports `g` unbound and runs no later form;
      - a file that loads `helpers.scm` and then defines a user of a helper succeeds;
      - a compile error in a run after `(display "before")` prints `before` and leaves the run's
        first name undefined in the session.

      Verify that the existing redefinition fixture (`redefine-old.scm`/`redefine-new.scm`), the
      include/splice ordering fixture, the reader-error-after-effects fixture, and the escape and
      nested-path fixtures are unchanged. Verify that `fwd.scm` fails against the current
      `build/emit`.
- [x] 5.3 Add a `test/runtime-diagnostics-tests.sh` case: a loaded run of three definitions where
      the procedure on the run's third line fails at run time. Expect `is defined at FILE:LINE`
      to name its own line and the "while evaluating" line to name the calling top-level form.
      Verify that the existing `arity.scm` expectation is byte-identical.
- [ ] 5.4 Document definition runs in the `load` section of `docs/MODULES.md`:
      - what a run is;
      - that mutually recursive definitions load as under `emit run`;
      - that any other form ends a run;
      - that a compile error discards its run;
      - the remaining difference from `emit run` (design Non-Goals: no lambda hoisting).

      Verify that the documented example matches the 5.2 fixture output.

## 6. Reclaim string-port storage (#262)

- [x] 6.1 In `src/runtime/runtime.c`, per design D6:
      - store string-port table entries as `GC_HIDE_POINTER` values with a disappearing link;
      - keep file-port entries strong;
      - move links with `GC_move_disappearing_link` on growth;
      - add the sweep-then-maybe-double free-list reuse in `port_alloc_slot`;
      - add `rt_port_output_storage`;
      - make every handle decode reveal the pointer and resolve it before allocating.

      Rewrite the `port_slot` and `rt_port_close` header comments to describe the new lifetime.
      Verify with `make` and `bash tools/test.sh --suite io-ports-eof-object` and
      `--suite string-port-scaling-p21-native` on the unchanged prelude, which
      shows the runtime is backward compatible with a record that holds no storage reference.
- [x] 6.2 Register `%port-output-storage` beside `%port-open-output-string` in `src/emit.ss` (the
      `%`-op table) and `src/parse.ss` (the primitive list). In `src/prelude.scm`, have
      `open-output-string` store the storage reference in record field 2, and update the port
      layout comment. Verify with `bash tools/test.sh units`.
- [x] 6.3 Add `test/io-ports-tests.sh` cases for the two survival scenarios: a closed but reachable
      port keeps `"kept"` across allocation-heavy churn, and a `parameterize`d current-output
      string port keeps every `display` across churn. Verify that both pass against the current
      `build/emit` (they pin behavior that must not move).
- [x] 6.4 Add a retention shape check, `test/string-port-retention-tests.sh`, in the style of
      `test/string-port-scaling-tests.sh` (ratios, best of three). It compares peak child RSS
      across N and 4N dropped 256 KB ports with a bound well under 4x. Register it in
      `tools/test-registry.json` beside `string-port-scaling-p21-native`, and pin the new suite in
      `test/validation-coverage-tests.py`. Verify that it fails against the current `build/emit`.
- [ ] 6.5 Update `docs/PERFORMANCE.md` P22:
      - mark it resolved by this change, with the 1.2 baseline;
      - record the post-change figure, filled in at 7.4;
      - replace the "MAY retain" rationale with the D6 mechanism.

      Verify that the P22 entry links #262 and the change.

## 7. Regeneration and full validation

- [x] 7.1 Confirm that every compiler-source edit from groups 2 to 6 is final. Run
      `bash tools/gen-scheme-base.sh` before regen, and commit the source edits, generated `.sld`
      files, and tests. Verify that `test/scheme-base-gen-check.sh` passes and that the generated
      `lib/scheme/base.sld` diff is limited to `exact-integer-sqrt` and `open-output-string`, and
      the `(scheme load)` member's diff to `load`, `%load-check`, and its helpers.
- [ ] 7.2 Run `make regen` and expect `fixed point reached [iter 2 ...]`. If pass 1 fails on
      `%port-output-storage`, follow design Risks: land the runtime and primitive registration
      first, regen, then the prelude use, and regen again. Verify that
      `python3 tools/source-fingerprint.py --status` reports a match.
- [ ] 7.3 Run `bash tools/test.sh full`, `bash tools/test.sh units`, the classified targeted
      reference suites, and `bash tools/test.sh source`. Verify:
      - every case from 2.2, 3.2, 4.4, 5.2, 5.3, 6.3, and 6.4 passes;
      - nothing else regressed (record known #117 lli failures as such).

      Refresh `test/module-scaffold-baseline.sha256` per its header protocol only if emitted IR
      moved, and explain the delta.
- [ ] 7.4 Re-run the 1.2 measurements on the regenerated build. Verify:
      - REPL `load` of the 1,000- and 2,000-definition files is within a small factor of the
        baseline and of `emit run`, or a comment on #255 records the gap;
      - the retention RSS ratio is flat;
      - `test/string-port-scaling-tests.sh` still passes.

      Fill in the P22 post-change figure.
- [ ] 7.5 Run `make format-check`. Verify that it is clean, and that any reformat landed as its
      own commit before regen rather than interleaved with one.

## 8. Release

- [ ] 8.1 Bump `VERSION` to `0.22.0` and add a `CHANGELOG.md` section covering:
      - definition runs in `load` (`Fixes #243`);
      - the group redefinition rule;
      - the single load prefix (`Fixes #244`);
      - string-port reclamation (`Fixes #262`);
      - the `exact-integer-sqrt` error (`Fixes #239`);
      - the three intended behavior differences from the proposal.

      Verify that `tools/release-handoff.sh preflight load-fidelity-and-port-reclamation` accepts
      the version and changelog pair.
- [x] 8.2 Open a GitHub issue for the remaining `load` versus `emit run` gap from design
      Non-Goals: a group does not hoist lambda-valued definitions, and calling an uninitialized
      group slot reports "not a procedure: got a fixnum". Include a reproduction. Verify that
      the issue exists, and reference it from `docs/MODULES.md` (5.4).

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync specs, archive, and open the pull request
  with `tools/release-handoff.sh pr`. Merging the reviewed pull request releases 0.22.0.
