# Measurements

## Environment

- Base revision: `e4b1d54` (main, 0.23.2). Planning commit `72ef715` on
  `perf/repl-incremental-session-index` contains no source edits.
- Machine: Apple M3, 8 cores, macOS 26.6.2.
- Toolchain: LLVM 23.1.4 (Homebrew), Apple clang 21, Chez Scheme 10.4.1.
- Baseline binary: `build/isi/emit-0.23.2`, a copy of `build/emit` built from `e4b1d54`. It is
  run from the repository root, so the standard library resolves.

## 1.1 Baseline: late forms against session size

`bench/measure-late.sh build/isi/emit-0.23.2 3`. Each figure is the median of 3. The group of N
prior definitions is `load`ed (`bench/gen-late.py N M GROUP_FILE`). Per late form =
(session - group alone) / 400. Peak RSS is from `/usr/bin/time -l` for the session run.

| prior definitions | group alone (s) | session (s) | per late form (ms) | peak RSS (MB) |
|---:|---:|---:|---:|---:|
| 0 | 0.24 | 1.50 | 3.1 | 122 |
| 1,000 | 0.59 | 3.51 | 7.3 | 199 |
| 2,000 | 1.11 | 5.83 | 11.8 | 309 |
| 4,000 | 2.75 | 11.36 | 21.5 | 507 |

The slope is about 4.6 ms per 1,000 prior definitions, and the 4,000/1,000 ratio is 2.9. This
matches the 2026-12-20 planning check (7.2 ms at 1,000 and 20.4 ms at 4,000) within noise.

Peak RSS also grows with the session: 75 to 100 MB more per 1,000 definitions. This is not part
of D9's gate, but it is recorded so the after-run can show whether the per-form rebuilds were
the source.

### Profile

`sample` for 8 s during the late phase at N = 4,000 (`gen-late.py 4000 600`). Of 6,661
main-thread samples, 6,118 are under the compiler's entry (`call-with-current-continuation` is
the `guard` in `compile-one-form`). Inclusive counts, counted once per stack:

| function | samples | note |
|---|---:|---|
| hash-table primitives (`%ht-assoc` 1,564, `hash-table-set!` 656, `%ht-identity?` 596, `%ht-index` 359, `%ht-hash` 287, `%ht-key=?` 270, `hash-table-ref/default` 259) | about 3,000 by leaf | about half of the compiler's time; the per-form table builds |
| `rt_alloc_refill`, `rt_cons` | 812, 749 | allocation: list copies and table buckets |
| JIT symbol lookup and materialization (`LLJIT::lookup`) | 453 | host side; per form, not expected to depend on session size |
| `assq` | 209 | |
| `filter` | 191 | the no-op filters in `repl-compile-source-form` (D3) |
| `walk`, `reserve!` | 185, 54 | `reserve-data!` in `frontend-expand-forms` (D5) |

Tail calls flatten the stacks, so the profile cannot say which caller builds each table. That
attribution comes from the Chez counts in 1.2. Compiled labels were mapped to procedure names
through the `@.proc.N` constant each body references in `bootstrap/embed-repl.ll`.

## 1.2 Step attribution under Chez

`chez --script bench/count-steps.ss N 100`. The harness starts the session the way the REPL
host does (mode 1, `(init-session *baked-library-source*)`, so `(scheme base)` is imported
implicitly) and registers the baked set. It then compiles a group of N definitions as one form,
followed by 100 definitions each followed by `#t`. During those 200 late forms it wraps every
step in design.md's Context table, plus the expander's top-level helpers. For each step it
reports exclusive time, and the list elements (`filter`, `memq`, `assq`, `append`) and table
operations done while that step was innermost. Chez is about 4 times faster than the native
compiler on this path, but it scales the same way:

| prior definitions | 0 | 1,000 | 2,000 | 4,000 |
|---|---:|---:|---:|---:|
| ms per late form (Chez) | 0.47 | 1.80 | 3.60 | 6.81 |

The first run of this harness started its session in `--no-prelude` mode
(`(init-session "")`). That leaves the implicit base off and hid one cost, so it was re-run
in the host's mode. The figures here are from the re-run.

Per late form, N = 0 against N = 4,000. Steps under 0.01 ms in both runs are omitted.

| step | excl ms (0) | excl ms (4,000) | list elements (0 / 4,000) | table ops (0 / 4,000) | per prior definition |
|---|---:|---:|---:|---:|---|
| `frontend-expand-forms`, own work | 0.325 | 3.161 | 7,288 / 101,288 | 14,348 / 110,349 | 24 table ops: `reserve-data!` over bindings, known and macro-env; 23.5 elements: `macro-rows`' `assq` into bindings, once per macro (D5) |
| `repl-env-first-table` (2.5 calls/form) | 0.046 | 1.232 | 0 / 0 | 2,160 / 42,160 | 10 table ops: rebuilt per call (D2) |
| `repl-session-bindings` (1.5 calls/form) | 0.010 | 0.781 | 629 / 18,629 | 299 / 24,299 | 4.5 elements, 6 table ops (D4) |
| `repl-eq-set` (4 calls/form) | 0.007 | 0.601 | 0 / 0 | 200 / 16,200 | 4 table ops (D2) |
| `repl-compile-source-form`, own work | 0.015 | 0.429 | 942 / 16,942 | 153 / 12,153 | 4 elements (the `macros` filters), 3 table ops (owned loop) (D3) |
| `syntax-lookup-index!` (0.5 calls/form) | 0.018 | 0.301 | 0 / 0 | 327 / 4,327 | 1 table op: the appended environment re-indexed (D5) |
| `union` (7 calls/form) | 0.004 | 0.083 | 25 / 2,025 | 0 | 0.5 elements (D3) |
| `repl-merge-source-aliases!` | 0.001 | 0.064 | 75 / 6,075 | 0 | 1.5 elements (D4) |
| `emit-repl-module` | 0.015 | 0.058 | 13 / 13 | 0 | `diff` against `prior`: 1 element (D6) |
| `import-tables->bindings` (1.5 calls/form) | 0.021 | 0.048 | 1,077 / 1,077 | 0 | flat: the import views |
| `repl-source-splicing-form` | 0.000 | 0.013 | 132 / 2,132 | 0 | 0.5 elements (via bindings) |
| `repl-note-defines!` | 0.000 | 0.012 | 25 / 2,025 | 0 | 0.5 elements (D3) |
| `diff` (2.5 calls/form) | 0.001 | 0.008 | 220 / 4,220 | 0 | 1 element (D6) |

**Every step that scales with definitions is in the Context table.** None was found outside
it. `compiler-builtin-bindings`, `import-tables->bindings`, `contextualize-macro-entry`,
`serialize-transformer-context`, `source-syntax`, `syntax-lookup`, `repl-lcode` and
`repl-finalize-transformer-globals!` are flat across N.

**D5's open question is decided: `initial-macros` and `macro-rows` stay per form.** Their helpers
(`contextualize-macro-entry`, `serialize-transformer-context`) do not grow with definitions;
they are proportional to the session's macros, which come from imports (22 with `(scheme base)`).
One lookup inside `macro-rows` does grow: `(assq (car m) bindings)` runs once per macro and walks
past every session row before reaching the import rows, which is 23.5 list elements per prior
definition. D5 already answers it from the prepared index. The other scaling part of
`frontend-expand-forms` is the reservation walk, plus the environment index rebuilt because
`(append bindings macro-rows)` makes a new list on every form.

The N = 0 column is the import-proportional floor. `frontend-expand-forms` does about 14,000
table operations per form reserving `(scheme base)`'s bindings and macros alone. A prepared scope
(D5) removes that floor too.

## 1.3 Inventory: session list writers, ordered consumers, and two costs the benchmark missed

### Writers

| list | writers (all in `src/repl-core.ss` unless noted) | grows at the front? |
|---|---|---|
| `*repl-env*` slot 0 | `repl-env-define!` and `unit-env-define!` (`parse.ss:859`, `:868`); the owned-globals loop (`:390`); the `macros` filter (`:320`); `repl-install-import-views!` (`:703`, replaced); the guard restore (`:210`) | yes, except the filter (copies on every form, D3) and an import (replaced) |
| `*repl-own-names*` | `repl-note-defines!` (`:126`, cons after `memq`); the `macros` filter (`:318`); restore; `init-session` | yes, except the filter |
| `*repl-owned-globals*` | the owned-globals loop (`:384`); restore; `init-session` | yes |
| `*repl-known*` | `repl-note-defines!` (`:127`, conses even when present); `repl-note-syntax!` (`:96`); `union` (`:323`, rebuilds); `repl-install-import-views!` (`:705`, replaced); restore; `init-session` | no: `union` copies on every form, and duplicates accumulate (D3) |
| `*repl-source-names*` | `union` (`:309`, rebuilds); `repl-note-syntax!` (`:91`); prelude load (`:532`); restore | no: `union` copies on every form (D3) |
| `*repl-source-aliases*` | `repl-merge-source-aliases!` (`:651`, prepend plus a whole-list filter); restore | no: the filter copies on every definition (D4) |
| `*repl-own-macros*`, `*repl-macro-env*` | the `macros` filters (`:313-317`); `repl-finalize-transformer-globals!` (`:478`, `:488`, `map` on every form); `repl-note-defines!` (`prune-shadowed-macros`); `repl-note-syntax!`; import install; restore | no: rebuilt on every form by `repl-finalize-transformer-globals!` |

### Consumers that walk a list in order

- **The owned-globals loop** walks `*repl-own-names*` in order and conses onto
  `*repl-owned-globals*` and env slot 0. Making it incremental changes the order of entries it
  adds only when one form defines several names. Both lists are read only by membership (the
  owned set, the `prior` set and first-entry lookups, whose keys are unique), so the order
  cannot reach IL or IR. The D8 IR harness checks this.
- **`repl-session-bindings`** walks `*repl-source-aliases*` in order to build the binding rows.
  Every consumer of those rows reads the first row per key or uses them as a set:
  - `assq` in `repl-source-splicing-form` and `repl-group-carries`, and in the expander's
    `(assq (car m) bindings)`;
  - the expander's lookup index, which keeps the first row per key;
  - `reserve-data!`, which is a set;
  - `serialize-transformer-context`, whose captured context is later read through
    `syntax-lookup` (first row) and deduplicated in `transformer-free-bindings`.

  A shadowed older row is therefore invisible to every consumer, which is what D4 relies on.
  It does enlarge a macro's captured context by the shadowed rows.
- **`*repl-known*` and `*repl-source-names*`** are read only for membership: `memq` in
  `top-target`, `reserve-data!`, and `repl-eq-set`. Their order cannot reach output (D3).

### Costs the benchmark missed

1. **`repl-env-lookup`** (`parse.ss:851`) is an `assq` over env slot 0 for every global a form
   references. The benchmark's late forms reference no earlier definitions. It is microseconds
   per lookup today, but it grows with the session. It moves to D2's first-entry cache.
2. **Session macros.** `reserve-data!` walks every session macro's captured context, as
   described below.

Both are now shapes of `bench/measure-late.sh` (`LATE_SHAPE=refs`: each late form calls `g0`,
`g1` and `g2`, the oldest definitions; `LATE_SHAPE=macros`: 20 `define-syntax` forms after the
group). The 0.23.2 baseline per late form, natively, median of 3, with peak RSS:

| prior definitions | plain | refs | macros |
|---:|---:|---:|---:|
| 1,000 | 7.3 ms (199 MB) | 7.8 ms (196 MB) | 80.3 ms (242 MB) |
| 4,000 | 21.5 ms (507 MB) | 21.6 ms (514 MB) | 433.4 ms (579 MB) |
| ratio 4,000 / 1,000 | 2.9 | 2.8 | 5.4 |

A first single-run measurement gave 7.0 and 20.6 ms for refs and 102.9 and 458.4 ms for macros.
The medians above replace it. Natively, the references add little next to the per-form table
rebuilds. Under Chez they are a separate O(session) term per reference, so the shape stays.

   Under Chez (`count-steps.ss N 50 20`), at 4,000 definitions, 207.3 ms per form, of which:
   - `frontend-expand-forms` is 195.6 ms, doing 3.3 million table operations per form. Each
     session macro's context is a serialized copy of the whole session's bindings at the
     time it was defined, and `reserve-data!` walks every one of them on every form. That is
     O(macros x session) per form.
   - `repl-session-bindings` walks 140,000 elements, because it filters aliases with an
     `assq` of `*repl-own-macros*` for each alias.
   - `repl-finalize-transformer-globals!` takes 1.5 ms. It re-maps every session macro and
     `memq`s `*repl-own-names*` for each context row, on every form. Only macros the current
     form defined can hold rows of the current unit, so it can be skipped when the form
     defined none.

   These belong to D5 (the reserved set is maintained as macros enter, not re-walked), D4
   (the bindings are maintained) and D3 (skip finalization). Their acceptance is added to D9.

## 1.4 The IR-identity harness

`bench/repl-ir-identity.sh BEFORE AFTER OUT` compiles a corpus form by form under Chez, in the
REPL host's session mode, on each side, and compares the IR modules. The corpus has 85
transcripts and 360 forms: `bench/transcripts/session-features.scm`, the three `gen-late.py`
shapes at 300 definitions (plain, refs, and macros with 20 macros), and every import-free demo.

- `e4b1d54` against itself: 85 identical, 0 different, in about 14 s.
- `e4b1d54` against a copy whose `emit.ss` writes `external  global` with two spaces: 27
  identical, 58 different, exit status 1.

319 forms compile, 29 define syntax, 4 import, and 8 fail on both sides. Three of the failures
are the transcript's intended ones. Two demos call hash primitives that the REPL base does not
export. One demo refers forward across top-level forms, which a REPL form cannot do.

## 2. Release checks read their whole input (#280)

**2.1.** `test/release-tag-tests.sh` gained a case: a 0.13.0 section first in a changelog of
about 1 MB, accepted 20 times. On the unmodified awk it failed on the first iteration with
`missing or empty CHANGELOG.md section for 0.13.0`.

**2.2.** `tools/changelog-section.awk` now sets a flag at the next `## ` heading and keeps
reading, instead of `exit`. The concurrent reproduction from #280 (40 subshells of 10 runs each
over `git show HEAD:CHANGELOG.md`):

| awk | `0 0` | `141 0` |
|---|---:|---:|
| `HEAD` | 399 | 1 |
| edited | 400 | 0 |

**2.3.** Every pipeline in `tools/release-*.sh` whose reader can stop before the end of its
input, all of them under `set -euo pipefail`:

| site | reader | outcome |
|---|---|---|
| `release-handoff.sh` `archived_in_head` | `grep -q` over `git ls-tree` of the archive | fixed: `grep > /dev/null`. The new 2,000-directory case in `test/release-handoff-tests.sh` failed before with `stage=archive status=fail` and passes after |
| `release-handoff.sh` `follow_channel` (homebrew) | `printf \| grep -qF` over the tap formula | fixed: here-strings, no pipe |
| `release-handoff.sh` bootstrap check | `git status --porcelain \| head -n1`, assigned | fixed: `sed -n 1p`. An assignment, so a SIGPIPE status would end the script under `set -e` |
| `release-handoff.sh` `follow` tag lookup (2) | `git ls-remote \| awk \| head -n1`, assigned | fixed: `awk 'NR == 1 { print $1 }'`, for the same reason |
| `release-source.sh` submodule check | `grep -q '^160000 '` over `git ls-tree -r` | fixed: `grep > /dev/null` |
| `release-handoff.sh` tasks summary | `... \| head -n 8` | left alone: a command substitution passed as an argument; nothing reads its status |
| `release-handoff.sh` specs `review=` and `conflict=` | `sed <<< \| head` | left alone: the same, and its input is a here-string |

`release-check.sh`, `release-publish.sh` and `release-tag.sh` have no other such pipeline;
`release-check.sh` and `release-source.sh` give the awk a file, not a pipe.

After the edits, `test/release-handoff-tests.sh` (48 checks), `test/release-tag-tests.sh` (40)
and `test/release-source-tests.sh` (19) pass. They are not registry suites: the compatibility
and channels workflows run them directly, so they were run the same way.

## 3. Session index

**The index.** `src/util.scm` has a generic list index (`make-list-index`, `list-index-table`,
`list-index-cons-new`): a table beside a list that grows at the front, extended when the list
extends the one it was built from and rebuilt otherwise. `*repl-env*` gains a third slot holding
the first-entry index of its alist, so `repl-env-lookup` answers from a table, and the index lasts
as long as the environment, including in a library unit's environment. The session's four
member sets (source names, own names, owned globals, known names) are in `*repl-index*`, state
slot 27.

**The consistency test** (`test/repl-session-index-tests.ss`, units suite
`repl-session-index-chez`) runs a 50-form transcript. After every form it asks each index for its
table, as the compiler would, and compares it with a derivation from the list: 451 checks.

- On the unmodified tree, with the reference compared with itself, it passed. A fake index that
  dropped one row of any view failed 38 or 39 checks.
- Two injected index bugs: never rebuilding fails 58 checks. An extension that keeps an older
  first entry passed at first, because across forms the REPL never enters an environment key
  twice: the reserved set moves a second redefinition of `g10` to `%binding.1.g10`. A key
  repeats only within one front, when a group defines a name twice. With such groups added to
  the transcript, the bug fails 6 checks.
- Every compile-time error in the transcript is raised by the expander, before any index sees
  the form, so it rebuilds nothing. A failure after the form's definitions are noted is what
  leaves restored lists that are tails of what the indexes cover. The test injects one, by
  making `emit-repl-module` raise, and requires a rebuild after it, with `x` keeping its
  generation through a failed group that redefines it.
- Rebuilds on successful forms: none, except the import (2). Under Chez, `filter` returns its
  input when it removes nothing, so a `define-syntax` keeps list identity too. Emit's own
  `filter` copies, so natively such a form rebuilds once.

**Identity.**

- `bench/repl-ir-identity.sh e4b1d54 .`: 85 transcripts, 369 forms, all identical. The corpus now
  includes second redefinitions and groups defining a name twice.
- The archived batch harness (`2026-12-19-ci-time-and-large-body-compile/bench/ir-identity.sh`),
  run now because `prune-shadowed-macros` and `repl-env-lookup` are shared with the batch paths:
  92 of 94 identical, 0 different, and the same 2 failing on both sides as that change recorded
  (`demo-qq-nested`, `demo-qq-splice`). Its first run found 5 programs failing on the edited side:
  `core.ss` built a unit's import environment as a two-slot vector by hand, with no index slot.
  Both such sites, that one and one in `test/import-target-boundary-tests.ss`, now use
  `make-repl-env-from`.
- `bash tools/test.sh units`: 19 of 19 suites pass.

## 4. Bindings, expander scope and prior slots

**What changed.**

- **D4.** The alias merge only prepends. The session scope (`*repl-index*` slot 4) keeps the
  bindings as each alias's rows in front of a tail of import, builtin and `%form-location` rows.
  It is extended by the aliases a form adds and rebuilt after an import or a failed form.
- **D5.** The REPL passes `frontend-expand-forms` a prepared scope with these parts:
  - a reserved base, which counts each symbol's occurrences in the newest alias rows, the tail,
    the known names and the macro environment;
  - a known-name test and an `assq` of the bindings, both answered from indexes;
  - the set of superseded rows, which contexts leave out;
  - the environment with its lookup index, reused while the form's macro rows come from the
    same entries.
- **D6.** `emit-repl-module` takes a predicate for the prior slots, backed by a `cdr` index of
  the environment.
- **Also:**
  - The scope syncs at the end of each compiled form, so a form pays for the rows it added.
  - The splicing check and the group carries look up bindings through the index.
  - `repl-finalize-transformer-globals!` keeps an entry that has no row to resolve as the same
    object.

**A consumer that shadowed rows would have changed.** A transformer's context is a copy of the
environment when the macro is defined. Today it holds no alias row a redefinition replaced. With
D4's shadowed rows it would, and the old generation's symbols would enter the reserved set
through the macro environment. That could change a generated name only for a contrived source
name such as `x.g5`, but exactness was the requirement. So under a scope the expander drops
superseded rows when capturing a context (design D5). Defining a macro already costs a copy of
the environment.

**4.4: the recount under Chez**, `count-steps.ss`, ms per late form:

| prior definitions | 0 | 1,000 | 2,000 | 4,000 |
|---|---:|---:|---:|---:|
| plain, before (host mode, section 1.2) | 0.47 | 1.80 | 3.60 | 6.81 |
| plain, after | 0.03 | 0.03 | 0.04 | 0.04 |
| 20 macros, before | | | | 207.29 |
| 20 macros, after | | 0.04 | | 0.06 |

Every step's list elements per late form are flat in N: `frontend-expand-forms` 100 (163 with
macros) and `repl-compile-source-form` 220. Table operations grow in two steps, and neither is a
per-form term:

- `list-index-table`, from 11 to 65 per form. The first late form extends the member indexes
  past the group's 4,000 names, and the 200-form average spreads that over every form.
- `syntax-env-index`, 172 per form with macros. The form after the last `define-syntax` builds
  the environment's index again, once, because the macro rows changed.

The N = 0 floor fell from 0.47 to 0.03 ms. The `(scheme base)` rows are no longer reserved
again on every form.

**Checks:**

- `test/repl-session-index-tests.ss`: 560 checks.
  - After every form it compares the maintained bindings (first row per key) with the old
    derivation.
  - It compares the reserved base (symbols counted above zero) with what `reserve-data!` over
    the derived bindings, known names and macro environment collects.
  - It compares the prior-slot index with the environment's values.
- Mutation, with no subtraction when a row is superseded: 43 checks fail.
- Mutation, with no subtraction when a macro entry leaves: no check fails. In a session, an
  entry leaves only through finalization, which replaces it with an equal copy, or through an
  import or a failed form, which rebuild. So no reachable symbol depends on it.
- `bench/repl-ir-identity.sh`: 372 forms, all identical. The corpus now includes assigning an
  existing global, the path `prior` exists for.
- The archived batch harness: 92 of 94 identical, 0 different.
- `bash tools/test.sh units`: 19 of 19. `make format` changed nothing.

## 5. Regeneration and compiler acceptance

- Compiler edits committed alone (`73175cb`). `make regen` reached its fixed point at
  iteration 1 in 24 s; `bootstrap/` committed alone (`517d287`).
  `python3 tools/source-fingerprint.py --status` reports `matching`.
- `bash tools/test.sh full`: 85 of 85 suites, 711 s.
- `bash tools/test.sh reference --changed e4b1d54`: the 33 classified suites, all passed, 523 s.
- `bash tools/test.sh source`: passed, 32 s.
- `bash tools/test.sh units`: 19 of 19 (section 4).
- 5.3: `test/repl-host-tests.sh` gained `large-session`, which loads 4,000 definitions and checks
  `(g0 1)` = 1, `(g3999 1)` = 4000, `g10` redefined to `new` while a caller compiled before
  keeps the old one (10), and a failed form that defined `h` before failing: the failure is
  reported, `(g3999 1)` still answers 4000, and `h` is unbound. It passes on the regenerated
  build, with the suite's other 7 cases.

## 6.1 After: late forms against session size, natively

`bench/measure-late.sh BUILD 3 0 1000 2000 4000` for each shape, the regenerated build
(`build/isi/emit-0.23.3-dev`, from `517d287`) run first and 0.23.2 after it, on the same machine
as section 1.1. Median of 3; per late form = (session - group alone) / 400 forms. The macros
shape's 0.23.2 row is the section 1.3 baseline (same script, same day), not re-run.

| shape | build | 0 | 1,000 | 2,000 | 4,000 | 4,000 / 1,000 |
|---|---|---:|---:|---:|---:|---:|
| plain | 0.23.2 | 3.1 ms | 7.3 ms | 11.3 ms | 20.2 ms | 2.8 |
| plain | after | 1.4 ms | 1.5 ms | 1.5 ms | 1.5 ms | **1.0** |
| refs | 0.23.2 | 1.7 ms | 7.6 ms | 12.1 ms | 20.8 ms | 2.7 |
| refs | after | 0.7 ms | 1.9 ms | 2.0 ms | 2.0 ms | **1.05** |
| macros | 0.23.2 | | 80.3 ms | | 433.4 ms | 5.4 |
| macros | after | 1.5 ms | 1.4 ms | 1.5 ms | 1.3 ms | **0.93** |

**D9's gate is met for all three shapes.** At 4,000 definitions a late form is 13 times faster
plain, 10 times with references, and 330 times with 20 session macros. The N = 0 cost fell too,
3.1 to 1.4 ms, since `(scheme base)`'s rows are no longer reserved again on every form. (The
refs shape at N = 0 refers to `g0`, which does not exist there, so its forms fail early; that
column is not comparable with the others.)

Peak RSS is unchanged within noise: 525 MB against 508 MB at 4,000 plain (+3%), the tables the
session now keeps. The group itself (`group alone`) compiles in 2.37 s instead of 2.65 s.

A whole session of 4,000 loaded definitions and 400 late forms now takes 3.0 s instead of
10.8 s.
