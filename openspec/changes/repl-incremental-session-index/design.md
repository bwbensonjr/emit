# Design

## Context

The motivation and baseline are in proposal.md. The prior partial fix and its profiles are in
`openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`,
sections "#270: admitted" and "#270: late forms after a large group".

**Session state is a set of lists.** `src/repl-core.ss` keeps the session in plain lists:
`*repl-env*` slot 0 (name to generation symbol, newest first), `*repl-own-names*`,
`*repl-owned-globals*`, `*repl-known*`, `*repl-source-names*`, `*repl-source-aliases*`,
`*repl-own-macros*` and `*repl-macro-env*`. Two properties of these lists matter here:

- **Recovery is free.** `compile-one-form` snapshots the list heads and its `guard` reassigns them
  on failure. Nothing is mutated in place, except `*repl-env*`'s slots, which the snapshot
  captures.
- **The state rides one vector across host calls.** The assembled compiler is one
  `@scheme_entry`, so its globals are re-created on every host call. `repl-save-state!` and
  `repl-restore-state!` carry the session through `repl-state-set!` and `repl-state-ref`
  (27 slots). Any cache that must survive to the next form has to ride that vector too. That
  includes the expander's own `syntax-lookup-indexes` (`src/passes/expand.ss:801`), which is
  lost on every host call today.

**Per-form work that scales with the session**, for one form that is not a group. All of it is
found by reading the code and agrees with the 2026-12-20 profile, which is dominated by
`%ht-assoc` and table building. Task 1 attributes the time.

| step | where | cost per form |
|---|---|---|
| `repl-session-bindings`, called twice (splicing check and compile) | `repl-core.ss:658` | builds 3 tables and maps every alias |
| `reserve-data!` over bindings, known and macro-env | `expand.ss:2009-2012` | a hash insert per symbol in the session |
| `env (append bindings macro-rows)`, then indexed on first lookup | `expand.ss:2032`, `:799-846` | copies and reindexes the session environment |
| `filter` with nothing to remove over own-macros, own-names and env | `repl-core.ss:316-322` | copies three session lists |
| `union` onto known and source-names | `repl-core.ss:310`, `:323` | rebuilds both lists and `memq`s each new name |
| `repl-note-defines!`: `memq`, `cons` onto known even if present, `prune-shadowed-macros` twice | `repl-core.ss:122` | O(session) per defined name; known grows with every redefinition |
| `repl-merge-source-aliases!` | `repl-core.ss:650` | filters the whole alias list |
| owned-globals loop over all own names, with tables built per form | `repl-core.ss:381` | O(session) |
| `prior = (map cdr env)` and `(diff defd prior)` | `repl-core.ss:330`, `emit.ss:2440` | copies the env, and `memq` per slot |

## Goals / Non-Goals

**Goals:**

- Remove the definition-count term from per-form cost. Acceptance is in D9.
- Byte-identical emitted IR for REPL transcripts and for the self-compile, with unchanged
  diagnostics and recovery.
- Batch paths (`emit run`, `emit build`, `emit lib`) unchanged in behavior and cost.
- #280 and its siblings fixed so that the check is deterministic, with a test that fails
  deterministically before the fix.

**Non-Goals:**

- Costs proportional to the session's imports, such as the `(scheme base)` rows. The requirement
  is about definitions. Such costs are kept but recorded.
- #282 (quadratic multi-line input), the per-host-call re-creation of the compiler's globals, and
  JIT per-module cost.
- A new general-purpose persistent data structure in the compiler source.

## Decisions

### D1. Profile and count before changing code

Before any edit, run the issue's fixture (`gen-late.py N 200 GROUP_FILE`, checked into this
change's `bench/`) at N = 0, 1,000, 2,000 and 4,000. The group of prior definitions is `load`ed,
because piping it costs 13 of 15.8 s at N = 4,000 (#282), and noise in that would swamp the
per-form figure. Also take one `sample` of the late phase at 4,000.
Under Chez, count calls and elements walked for each step in the Context table, as #255's change
did. Record in `measurements.md`: each step's share, plus any step not in the table. A step
outside the table is either added to this change, if it scales with definitions, or recorded as
out of scope. This keeps the edit list driven by evidence. The 0.23.0 change found its second
loop only by profiling after its first fix.

### D2. The lists stay the state of record; tables are caches keyed by list identity

Each table records the list head it was built from. When a table is used, it compares that head
with the list's current head:

- **The same list:** use the table.
- **The current list reaches the recorded head by walking from its front:** the list only grew at
  the front. Add just the new prefix to the table and record the new head. For a first-entry
  table, which answers as `assq` would, a newer entry overwrites.
- **Otherwise:** the list was restored after a failed form, filtered, or replaced by an import.
  Rebuild the table from the list, once.

This is the rule `syntax-lookup-index!` already uses for the expander's environments
(`expand.ss:791-846`), applied to session lists. It is chosen because recovery stays exactly what
it is: the `guard` restores list heads, and a restored head is a tail of what the cache covers,
not an extension, so the cache rebuilds itself. A failed form costs one O(session) rebuild. A
successful one costs O(what it adds).

The caches live in one session-index record held in a new state-vector slot. They are saved and
restored with the rest of the state, and they are not part of `compile-one-form`'s snapshot.

Alternatives considered:

- **An undo journal on mutable tables.** Every mutation would have to go through the journal, and
  a missed one would corrupt the session silently, on the error path that tests exercise least.
  Rejected.
- **Persistent maps** (a balanced tree or a HAMT in the compiler source). These give snapshots for
  free, but they cost O(log n) per operation, need a symbol ordering or a hash trie, and add a
  data structure to a codebase that values small and clear. Rejected.
- **Copy the tables per form.** That is today's cost.

### D3. Session lists grow at the front, and no-op copies are skipped

D2 only pays off if successful forms keep list identity. So the steps that copy lists stop doing
so when there is nothing to change:

- **The three `filter`s by `macros`** run only when the form defined a macro.
- **`prune-shadowed-macros`** returns its input unchanged when nothing matched, so the list stays
  the same object. This edit is in `expand.ss` and shared with batch. Contents are equal, so
  output is unchanged.
- **`union` onto `*repl-known*` and `*repl-source-names*`** becomes "cons each new member that the
  table says is absent". `repl-note-defines!` stops consing a name that is already present. These
  two lists are used only as sets (membership and reservation). The order change is verified, not
  assumed: see D8.
- **Lists whose order reaches output** keep their order. Task 1 records which lists those are.

### D4. Session bindings are kept, not recomputed

`repl-session-bindings` becomes a maintained list:

- **Source alias rows.** One row is prepended for each source alias a form defines or redefines.
  A newer row shadows an older row for the same key, and every consumer reads first-row-wins
  (expander lookup, `assq`, reservation).
- **A tail of import rows, builtin rows and the `%form-location` row.** It is rebuilt only when
  the import views change.

`repl-merge-source-aliases!` stops filtering the whole alias list. A redefined alias leaves a
shadowed older row in place instead of being removed, so redefinition at the prompt, a common
edit loop, stays O(form) rather than O(session). Before relying on this, task 1 checks every
consumer that enumerates the aliases or bindings in order instead of looking them up. A consumer
for which a shadowed duplicate would change output gets a first-entry view from the index.

### D5. The expander accepts a prepared scope

`frontend-expand-forms` gains an optional final argument: a prepared scope that carries the
session's reserved-symbol set and the combined environment with its index. When it is present,
the expander:

- tests reservation against the base set and a per-form set, instead of calling `reserve-data!`
  over the session's bindings, known names and macros;
- uses the prepared environment instead of `(append bindings macro-rows)`, seeding the lookup
  index from the scope instead of rebuilding it.

The REPL maintains the scope through D2. When the argument is absent (every batch caller), the
code path is the current one. The work that depends on the session's macros, not its definitions
(`initial-macros` and `macro-rows`), is left per form unless task 1 measures it as significant.
If it is significant, it moves into the scope too, refreshed only when the macro environment
changes.

Alternative considered: pass the REPL's tables as globals the expander reads. That couples the
shared expander to REPL state invisibly, and would make the batch path's behavior depend on
leftover REPL globals under Chez. Rejected.

### D6. `emit-repl-module` takes a membership test for prior slots

`prior` stops being `(map cdr env)`. The REPL passes a predicate backed by the index's set of
generation symbols. `(diff defd prior)` becomes a filter of `defd` by that predicate, which costs
O(slots the form defines). The `opt` argument keeps accepting a list, so no other caller changes.

### D7. Recovery and redefinition need no new mechanism

Under D2 a failed form costs one cache rebuild and changes nothing else. The `guard` in
`compile-one-form` and the state-vector restore are unchanged apart from the new slot. Redefinition
allocates a new generation in `*repl-env*`, as today. The first-entry table sees the newer entry
first, so references resolve to it, and code already compiled keeps the symbol it captured.

### D8. Correctness is checked against the rebuilt answer, under Chez

A source-units test, `test/repl-session-index-tests.ss`, follows the
`test/artifact-cache-core-tests.ss` pattern of loading `repl-core.ss` under Chez. It drives a
transcript through the compile entry: definitions, redefinitions, a `define-syntax` that shadows
a definition and one that is shadowed by one, `define-record-type`, an import, a failed form in
the middle, and a group. After every form it rebuilds each table from the lists and compares it
with the cache: same keys, same first entries. It also compares the maintained bindings with
`repl-session-bindings`' current derivation, one first row per key. The check exists only in the
test, so the shipped compiler does not carry it.

Byte identity is checked separately. `emit repl` has no `--emit`, so a Chez harness,
`bench/repl-ir-identity.sh`, drives the compile entry over a transcript corpus and writes the IR
text each form returns. It runs once against a `git worktree` of the base commit and once against
the edited source, and the outputs are compared form by form. The corpus is the existing REPL
suites' inputs plus the D8 transcript. Then `make regen`, the self-compile and the source check confirm that the
compiler's own IR is unchanged apart from the edited functions. Each of those is its own task.

### D9. Acceptance

- **Measurement:** `gen-late.py N 200 GROUP_FILE` (group `load`ed) at N = 1,000, 2,000 and 4,000, median of 3 alternated runs
  against the 0.23.2 build.
- **Accept** if per-late-form cost at 4,000 is within 1.25 times the cost at 1,000. Today the
  ratio is 2.9, and the slope is about 4.0 ms per 1,000 definitions.
- **Record** the cost at N = 0 before and after, which is expected to fall as well.
- **If the gate is missed,** profile the remainder. If the remaining cost is in a non-goal
  (imports, JIT), record it with its profile and accept. If it is in a definition-proportional
  step, fix it in this change.
- **Write-up:** results in `measurements.md` and a new `docs/PERFORMANCE.md` entry, P38.

### D10. #280: readers consume their whole input

`tools/changelog-section.awk` replaces `exit` with a `done` flag. It stops printing at the next
heading and reads to end of input. The output and the exit status are unchanged, and every
caller, piped or not, is fixed by the one edit.

The release tools that run under `pipefail` (`tools/release-*.sh`) are then searched for any
other pipeline whose reader can exit before end of input and whose writer can produce more than a
pipe buffer. Each one found is changed to read everything (`grep … > /dev/null` instead of
`grep -q`) or to read a captured value. Known instances:

- `archived_in_head` (`tools/release-handoff.sh:267`): `git ls-tree | grep -q`. The listing is
  already 10.7 KB and grows with every archived change.
- The submodule check (`tools/release-source.sh:28`): `git ls-tree -r | grep -q`. Here a SIGPIPE
  would hide a submodule, which is the case the check exists to catch.

Pipelines whose writer is a `printf` of a short variable, and readers that are not under
`pipefail`, are left alone. The audit lists them in `measurements.md`.

**Tests** become deterministic by making the input large:

- `test/release-tag-tests.sh` checks a commit whose `CHANGELOG.md` is about 1 MB with the target
  section first. It must fail before the awk edit, on every run, and pass after.
- `test/release-handoff-tests.sh` gains the same for `archived_in_head`, with a large archive
  listing.

Alternative considered: write `git show` to a temporary file in `release-tag.sh`, as
`release-source.sh` does. That fixes one caller and leaves the awk script a trap for the next.
It would still be correct, but it is not chosen as the fix.

## Risks / Trade-offs

- **A path that rebuilds a list silently disables the cache.** If an edit is missed and a list is
  copied, the result is still correct but slow again. → D9's measurement catches it. Task 1's
  inventory names every list writer, and the D8 test can count rebuilds on successful forms and
  require zero.
- **A set list whose order mattered after all** (`*repl-known*`, `*repl-source-names*`). → D8's
  per-form IR comparison and the regen fixed point would show it. If either differs, that list
  keeps its order and gains an index beside it instead.
- **Shadowed alias rows reach an enumerating consumer** (D4). → Task 1 audits the consumers. The
  D8 consistency test compares first-row views. A transcript that redefines an alias is in the IR
  corpus.
- **The expander's new argument diverges batch from REPL.** → The absent-argument path is the
  current code. The batch IR-identity corpus and the self-compile prove that it is unchanged.
- **Memory.** The caches hold one table per session list for the life of the session. This is
  linear in the session, as the lists already are. Peak RSS is recorded in D9's runs.
- **The new state-vector slot drifts from the save and restore code.** → Both are edited
  together, and the D8 test drives a save and restore between every form.

## Migration Plan

None for users. There is no format, flag or artifact change. The state vector's shape is
internal to one process. The change rolls back cleanly by reverting the pull request, followed by
`make regen`.

## Open Questions

- Whether `initial-macros` and `macro-rows` (D5) need to move into the prepared scope depends on
  their measured share. Task 1 decides it, and the specs and tasks are the same either way.
