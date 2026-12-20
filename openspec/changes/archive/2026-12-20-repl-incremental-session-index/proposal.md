# Proposal

## Why

- **#270:** a REPL form's compile cost still grows with the number of definitions in the session.
  The 0.23.0 change `immutable-literals-and-hot-path-sweep` replaced list searches with eq tables,
  but it rebuilds those tables from the session lists on every form. Measured 2026-12-20 on
  macOS arm64 with `build/emit` 0.23.2, over a group of N definitions followed by 200 definitions
  each followed by `#t`:

  | prior definitions | 0 | 1,000 | 2,000 | 4,000 |
  |---|---:|---:|---:|---:|
  | per late form | 3.2 ms | 6.7 ms | 10.7 ms | 19.4 ms |

  That is about 4 ms more per form for every 1,000 definitions, so a long session or a large
  interleaved `load` is still quadratic overall. A `sample` of the late forms at 4,000 definitions
  is dominated by hash-table work (`%ht-assoc`, `%ht-hash`, `rt_hash_table_spine`): the per-form
  rebuild itself.
- **#280:** `tools/release-tag.sh check` fails at random. `git show` dies of SIGPIPE when
  `tools/changelog-section.awk` exits at the next heading, and `pipefail` turns that into
  "missing or empty CHANGELOG.md section". This check runs in the policy job, in the tagging plan
  after a merge, and in the `emit-finish-change` preflight. On #279 it failed two of four
  preflight runs, and this change's own handoff runs it too.

They share one pull request because #270 edits `src/repl-core.ss` and `src/passes/expand.ss`.
Those are compiler inputs, so the change owes `make regen`, the full native profile, source units
and the source check. #280 rides along at no extra validation cost.

## What Changes

- **A session index that persists across forms.** The REPL keeps the tables it now rebuilds per
  form. That covers the source and own name sets, the owned-globals set, the environment's
  first-entry table, the expander's reserved-symbol set, and the indexed source environment. They
  persist across forms and grow only by what each form adds. The session lists stay the state of
  record. Each table records the list it was built from, so a list that was restored after a
  failed form, or replaced by an import, is noticed and the table is rebuilt once.
- **Session lists grow at the front.** A per-form step that copies a whole list (`filter` with
  nothing to remove, `union` onto a set, `map cdr` of the environment, `diff` against it) is
  skipped when it has nothing to do, or is replaced by an operation proportional to the form.
  Where a list's order reaches the IL or IR, it is kept.
- **The expander accepts the session's prepared scope.** `frontend-expand-forms` reserves every
  symbol of the session's bindings, known names and macros, and rebuilds and reindexes its
  environment list, on every form. The REPL will pass the prepared scope instead. Batch callers
  pass nothing and behave exactly as before.
- **No change to what a session does.** Values, printed results, diagnostics and emitted IR are
  unchanged. A failed form still leaves the session as if it had never been entered.
- **Release checks read their whole input.** `tools/changelog-section.awk` stops printing at the
  next heading but keeps reading to end of input, which fixes every caller at once. The other
  release-tool pipelines that run under `pipefail` and feed an early-exiting reader are fixed the
  same way. One example is `archived_in_head` in `tools/release-handoff.sh`, which pipes
  `git ls-tree` into `grep -q`. Its listing is already 10.7 KB, close to the pipe buffer.
- **Version:** both items are fixes, so this is a patch bump to 0.23.3 with a `CHANGELOG.md`
  section.

## Out of scope

- **#282 and #283**, found while profiling #270. #282: a multi-line form piped to the prompt costs
  time quadratic in its line count, because the completeness probe rescans the buffer after every
  line. #283: the standard input port reads all of stdin on its first read. Both come from the
  input model, a port being one whole string. They are fixed by the next change, a reader over a
  refillable buffer. The agreed sequence and design notes are in
  `openspec/explorations/reader-input-on-demand.md`. This change's benchmark `load`s its group
  of prior definitions, so #282 does not distort the per-form figures.
- The constant per-form cost at an empty session (3.2 ms), apart from what the index removes.
- The JIT's per-module cost, and RSS growth from retaining each form's module.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `interactive-repl`: adds a requirement that a form's compile cost does not grow with the
  number of definitions in the session, with unchanged results, IR, and failed-form recovery.
- `source-releases`: adds a requirement that the release version checks read their whole input,
  so their answer does not depend on input size or pipe timing.

## Impact

- **Compiler source** (assembly inputs, so `make regen` is owed): `src/repl-core.ss`
  (session state, `repl-session-bindings`, `repl-compile-source-form`, state save/restore,
  snapshot/guard), `src/passes/expand.ss` (`frontend-expand-forms` gains an optional prepared
  scope), and possibly `src/emit.ss` (`emit-repl-module`'s `diff` against `prior`) and
  `src/util.scm`.
- **Release tooling:** `tools/changelog-section.awk`, `tools/release-tag.sh`,
  `tools/release-handoff.sh`, `tools/release-source.sh`. New cases go in
  `test/release-tag-tests.sh` and `test/release-handoff-tests.sh`.
- **Tests:** REPL transcript tests for unchanged behavior and recovery, a consistency check that
  the index answers as the rebuilt lists would, and a scaling measurement recorded in the change's
  `measurements.md` and in `docs/PERFORMANCE.md`.
- **Issues:** `Fixes #270`, `Fixes #280`. #282 is referenced but stays open.
