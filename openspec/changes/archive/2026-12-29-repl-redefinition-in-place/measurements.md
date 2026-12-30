# Measurements

## Environment

- **Base revision:** `5dfda26` (main, Emit 0.26.3). `build/emit` matches the recorded source
  fingerprint (`python3 tools/source-fingerprint.py --status` reports `matching`).
- **Machine:** Apple M3, 8 cores, macOS 26.6.2.
- **Toolchain:** Homebrew LLVM 23.1.4, bdw-gc 8.2.12.

## 1.1 The #306 program on every path (base)

Command: `bench/redef-fidelity.sh build/emit`, run from the repository root.

| path | profile | result |
|---|---|---|
| typed form by form | `-O0` | `(1 2 1 1)` |
| typed, `set!` in place of the second `define` | `-O0` | `(2 2 1 2)` |
| `load` | `-O0` | `(2 2 1 2)` |
| `emit run` | `-O0` | `(2 2 1 2)` |
| typed form by form | `-O2` | `(1 2 1 1)` |
| typed, `set!` in place of the second `define` | `-O2` | `(2 2 1 2)` |
| `load` | `-O2` | `(2 2 1 2)` |
| `emit run` | `-O2` | `(2 2 1 2)` |
| `emit build` | release | `(2 2 1 2)` |

Only definitions typed form by form disagree, at both profiles. `set!` already reaches the
earlier caller and the macro, so the slot is loaded at each call at `-O2` too.

## 1.2 Cost of repeated redefinition (base)

Command: `bench/redef-cost.sh build/emit 3`, run from the repository root. Each session defines
`f` and `(define (caller) (f))`, redefines `f` N times, then calls `caller` 1,000,000 times.
Seconds, RSS, and ns per call are medians of 3 runs. Slots come from one `--dump` run; JIT bytes
come from one `EMIT_VERBOSITY=verbose` run.

| N | session s | peak RSS MB | generation slots | ns per call | JIT code bytes | JIT data bytes | `caller` returns |
|---|---|---|---|---|---|---|---|
| 1,000 | 1.983 | 81.6 | 1,006 | 8 | 372,172 | 236,720 | 0 |
| 4,000 | 10.594 | 91.3 | 4,006 | 7 | 780,172 | 692,720 | 0 |

Per redefinition, from the difference between the two sizes (3,000 redefinitions):

- **Time:** about 2.9 ms per redefinition form. This is the cost of compiling and materializing a
  form, and it grows with session size (2.0 ms average at 1,000, 2.6 ms at 4,000).
- **Slots:** one new generation slot per redefinition.
- **JIT code (r-x):** 136 bytes. That is the redefinition's own procedure, which neither model
  reclaims.
- **JIT data (rw-):** 152 bytes, which includes the new slot.
- **RSS:** about 3.2 KB.
- **Per call:** 7 to 8 ns for the `spin` iteration that calls `caller`, which calls `f` through its
  slot. `caller` returns `0` because it still calls the first `f`.

## 1.3 Inventory of the old contract

"Flips" means the case calls through a name compiled before a redefinition, or names a generation
the in-place rule no longer allocates. "Holds" means it saves a value, shadows an import, or runs as
a batch program, so the expected value stays the same.

### Tests

| file | case | verdict |
|---|---|---|
| `test/repl-interactive-tests.sh` | `group-earlier-forms-keep-capture` (`(h)` gives `1`) | flips to `2` |
| `test/repl-host-tests.sh` | `large-session`: `(call-g10)` after redefining `g10` gives `10` | flips to `new` |
| `test/repl-frontend.ss` | 2: second `(define y 2)` resolves to `y.g1` | flips to `y.g0` |
| `test/repl-frontend.ss` | 5: `(define w (+ w 1))` stores `w.g1` reading `w.g0` | flips to storing `w.g0` |
| `test/repl-session-index-tests.ss` | `g10` and `f` redefinitions, compared index against reference | holds (status only); recheck after 2.1 |
| `test/repl-interactive-tests.sh` | `redefinition`, `set-then-redefine`, `group-reads-before-redefining`, `group-redefinition-reaches-new-definitions`, `group-defined-twice-is-one-variable`, `group-carries-imported-binding` | holds |
| `test/repl-batch-tests.sh`, `test/repl-host-tests.sh` | `redefinition` (`(+ y y)` gives `4`) | holds |
| `test/global-roots-tests.sh` | `call-old` captures `g10` with `let` | holds |
| `test/repl-memory-tests.sh` | `old-g10` saved as a value | holds |
| `test/jit-optimization-tests.sh` | `old` saved as a value, `-O1` and `-O2` | holds |
| `test/cross-unit-direct-call-tests.sh` | `use-car` keeps the library `car` after one shadow | holds |
| `test/source-load-tests.sh` | `saved-proc` across reloads gives `(10 20)` | holds |
| `test/repl-import-bindings-tests.ss` | library and macro replacement, local precedence | holds |
| `test/toplevel-order-tests.sh`, `test/repl-frontend.ss` program cases | batch redefinition | holds |

### Documents

| file | passage | verdict |
|---|---|---|
| `openspec/specs/interactive-repl/spec.md` | redefinition, JIT optimization, group requirements | changed by this change's delta |
| `openspec/specs/source-loading/spec.md` | "prospective REPL rules" | changed by this change's delta |
| `docs/TRACING.md` | a later `define` "creates a new binding that is not traced" | flips (task 4.7) |
| `docs/PROJECTS.md` | "shadows the earlier one for subsequent forms" | flips (task 2.4) |
| `docs/MODULES.md` | direct-call invariant: "a REPL redefinition binds a fresh program global" | reword for imported names (task 2.4) |
| `docs/MODULES.md` | a run's redefinition "starts out holding the old value" | holds |
| `openspec/explorations/namespace-model.md` | generations, "earlier-compiled forms keep the symbol they captured" | flips (task 2.4) |
| `docs/PERFORMANCE.md` | P-entries citing redefinition | historical; left as written |

## 1.4 IR identity harness (base against base)

The harness and its support files (`repl-ir-identity.sh`, `repl-ir-dump.ss`, `gen-late.py`,
`transcripts/session-features.scm`) are copied from the archived
`2026-12-20-repl-incremental-session-index` change. This change adds
`transcripts/redefinition.scm`, which covers the #306 program, a value redefinition, a shadowed and
redefined import, group redefinitions, a name rebound from a macro to a variable, a record type
defined twice, and `set!` followed by `define`.

Command: `bash bench/repl-ir-identity.sh 5dfda26 5dfda26 OUT`.

- **Result:** 86 transcripts, 398 forms: 86 identical, 0 different.
- **Statuses in `redefinition.scm`:** every form is `ok` or `syntax`, except form 9,
  `(define x (+ x 1))` after `(define x 1)`. It fails with `unbound variable %binding.0.x`. That is
  an existing bug, filed as #312: the expander renames the binder, and the initializer resolves to
  the renamed target before the REPL has registered it. The in-place mapping (design D1) is
  expected to fix it.

## 2.3 IR identity, base against the edited tree

Command: `bash bench/repl-ir-identity.sh 5dfda26 . OUT`, after groups 2.1 and 2.2.

- **Result:** 86 transcripts, 398 forms: 84 identical, 2 different (`redefinition.scm` and
  `session-features.scm`).
- **Raw differences** include renumbering: later forms use lower generation numbers (`p.g5`
  becomes `p.g3`) because redefinitions no longer allocate slots. Every entry thunk after form 9
  of `redefinition.scm` is one number higher, because that form now compiles.
- **Normalized comparison.** Dropping the `%binding.N.` prefix, the `.gN` suffix, the `rtd.N`
  number, and the `__repl_N` thunk number leaves these differences, all expected:
  - Each redefinition of a session-owned name declares the existing global `external` instead of
    defining a new one. This covers `step`, `k`, `q`, `x`, `f`, `g10`, the session `abs` on its
    second definition, and the four user names of the record type defined twice.
  - A form that uses a redefined name declares one global for it instead of two (form 6 of
    `redefinition.scm`, which had declared both `step.g0` and `%binding.0.step.g3`).
  - Form 9 of `redefinition.scm` (`(define x (+ x 1))`, #312) compiles where it failed before.
  - The first definition of an imported name (`abs`) still defines a new session global, and no
    form declares or stores into `scheme.base:abs` except references compiled before the shadow.
- **No other form differs** after normalization, including first definitions, macros,
  imports, and expressions.

## 4.1 Validation of the regenerated tree

`make regen` ran after groups 2 and 3, finished in 25 s, and converged at fixed-point iteration 1.
Each profile then ran on its own, so no two overlapped, on the same arm64 laptop as above. The
classifier (`python3 tools/test-classify.py 555ca9a`) names units, source, and the reference
suites `self-emission`, `dump-parity`, `render-datum`, and `custom-writers-source`.
`render-datum` belongs to the units profile. `repl-interactive-repl-native` was added because
this change edits its script.

| Check | Result | Elapsed |
|---|---|---|
| `bash tools/test.sh full` | 89/89 suites passed, labeled current-source-regenerated | 720.4 s |
| `bash tools/test.sh units` | 23/23 suites passed, including the new `repl-redefinition-chez` | 8.3 s |
| `bash tools/test.sh source` | `source-consistency` passed | 33.9 s |
| `--suite self-emission` | passed | 16.2 s |
| `--suite dump-parity` | passed | 19.1 s |
| `--suite custom-writers-source` | passed | 13.2 s |
| `--suite repl-interactive-repl-native` | passed | 47.3 s |

## 5.1 Cost of repeated redefinition, before and after

Command: `bench/redef-cost.sh build/emit RUNS` on the regenerated build. "Before" is section 1.2
(3 runs). "After" was run twice, with 3 and with 5 runs.

| N | build | session s | peak RSS MB | generation slots | ns per call | JIT code bytes | JIT data bytes | `caller` sum |
|---|---|---|---|---|---|---|---|---|
| 1,000 | before | 1.983 | 81.6 | 1,006 | 8 | 372,172 | 236,720 | 0 |
| 1,000 | after, 3 runs | 1.973 | 81.7 | 6 | 7 | 380,172 | 228,720 | 1,000,000,000 |
| 1,000 | after, 5 runs | 2.157 | 79.9 | 6 | 8 | 380,172 | 228,720 | 1,000,000,000 |
| 4,000 | before | 10.594 | 91.3 | 4,006 | 7 | 780,172 | 692,720 | 0 |
| 4,000 | after, 3 runs | 10.512 | 84.4 | 6 | 9 | 812,172 | 660,720 | 4,000,000,000 |
| 4,000 | after, 5 runs | 10.734 | 83.9 | 6 | 8 | 812,172 | 660,720 | 4,000,000,000 |

- **Semantics:** `caller`, compiled before the first redefinition, now calls the newest `f`, so
  its sum over 1,000,000 calls is N times 1,000,000 rather than 0.
- **Slots:** 6 at any N, where before there was one per redefinition.
- **RSS per redefinition:** between 0.9 KB (3 runs) and 1.3 KB (5 runs), against 3.2 KB before.
- **Per call:** 7 to 9 ns. The 5-run medians are 8 ns at both sizes, so the cost is unchanged
  within noise.
- **Time per redefinition form:** about 2.85 ms, unchanged.
- **JIT code and data per redefinition:** about 144 bytes each, unchanged. Each form still
  materializes its own module, and nothing reclaims a superseded procedure's code.

Recorded as P44 in `docs/PERFORMANCE.md`.
