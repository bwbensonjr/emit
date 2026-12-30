# Performance & Size Backlog

This document records Emit's performance measurements, design decisions, and outcomes.
[Open performance issues](https://github.com/bwbensonjr/emit/issues?q=is%3Aissue+is%3Aopen+label%3Aperformance)
track current work on speed, memory, binary size, and build or validation cost. The P
identifiers still identify the original findings. Status descriptions and estimates in the
historical entries reflect the work and measurements recorded at the time.

Binary size and cleanliness are first-class design concerns. See [the project instructions](../CLAUDE.md).

## Status at a glance

Use the [open performance issue list](https://github.com/bwbensonjr/emit/issues?q=is%3Aissue+is%3Aopen+label%3Aperformance)
for current status. The notes below preserve the original sequencing decisions.

**Suggested sequencing:** P2 first (self-contained; deletes code as well as speeding things
up), then P1 (serves the flagship size goal, but carries a design decision — see its note),
with P3 folding into P1's link rework. P4 waits for a workload that actually random-indexes
strings; it is the highest cost and lowest present value. P5 stands alone and has the broadest
speed value (it touches every numeric-heavy and call-heavy program); its two halves — inline
fixnum arithmetic and direct known-calls — are independent and can land separately. P6 follows
P5 and overlaps it: P6-A is the first *optimizing* pass in the Scheme core (it removes work
rather than translating it), while P6-B unblocks LLVM's own inliner and so partly subsumes
P5's deferred B-general. P7 is P6's natural successor and should follow it: P6 taught the
compiler to inline and fold, and P7 removes the boxes that hide bindings from it.

**Sequencing correction (2026-08-13).** The paragraph above is historical — P1, P2, P4–P7 have
landed — and its one live claim, "P3 folding into P1's link rework", did not survive: P1 landed as
Scheme-level tree-shaking rather than a link rework, so there is no link rework for P3 to fold
into. More importantly **P3 was re-measured and is now the highest-value open item on cycle time**,
not the lowest: its recorded 0.12s is stale by more than an order of magnitude, and the cost it
names is ~74% of the default test suite's wall clock. See P3 for the measurements.

**Cycle time, as it now decomposes** (all measured 2026-08-13; see each item). For the test suites
and the REPL, P3 is essentially the whole story. For `emit build` specifically:

| | share of a 2.95 s `emit build` |
|---|---|
| **P3** — baked-set recompile | 58% |
| **P8** — unshaken library IR through `-flto` | ~23% |
| **P11** — `runtime.c` recompile | 5% |

So the order is **P3, then P8, then stop**: P8 turns out to be a build-speed item as well as the
size item it was filed as, and P11 is 5% bought with an install-contract change — its own
"revisit once measured" test, now taken, says no. Of the remaining open items P9/P12/P13/P14 are
the speed of what gets compiled rather than the speed of compiling it. **P10 has since landed**
(`import-dag-tree-shaking`), which closed the last open size item: a minimal executable went
110,472 → 52,152 B, −52.8%.
Separately, the redundant self-compile in `tools/regen.sh`'s fixed point (issue #99) is ~2–3
minutes of every `make regen` and is not an entry here — it is a build-script defect with no
trade-off to weigh.

---

## P1 — Dead-code elimination for library units

**Status:** ☑ done (change: `aot-release-profile`)

**Outcome.** The AOT ship path (the "release profile") now tree-shakes unreachable library
bindings under the closed-world assumption, and compiles the linked module at `-O2` instead of
`-O0`. A `car`-only program dropped from **125 KB → 40 KB (−68%)** (0 `(scheme base)` exports
reached); a `map`-using program is similarly small and grows with the reachable set. Two findings
shaped the fix: (1) the shipped binary was linked at clang's default `-O0`, so it was *slower and
larger than the JIT* — turning on `-O2` alone is ~14% smaller and faster; (2) plain
`internalize + globaldce` removes **0 of 249** functions, because the prelude `__init` eagerly
`make-closure`s every binding and `rt_root`s it (so nothing looks dead). The resolution: a
Scheme-level, root-set-driven reachability pass recompiles each prunable unit emitting only the
reachable bindings + a pruned `__init` (`compile-library*` in `src/core.ss`), which the AOT driver
(`build-modular-artifacts*` in `src/compile.ss`) links — keeping the AOT path clang-only. The
dev/REPL/JIT execution path keeps the full cached units (open world). See `aot-release-profile` and the
original analysis below.

**Symptom (original).** Every AOT binary links the *entire* `(scheme base)` unit — all 196 defined
functions (`bootstrap/scheme.base.ll`) — even a program that calls only `car`. The same is
true for any user library: the whole unit ships whether or not the program references it.
This works directly against the "small, clean, self-contained executables" design goal.

**Cause.**
- The emitter gives every `scheme.base:*` (and every user-library) function **external
  linkage** (`src/emit.ss` — contrast `__apply0` at `src/emit.ss:324`, which the emitter
  *does* mark `internal`). External symbols are globally visible, so the linker must assume
  something outside the module might reference them and cannot drop them.
- The AOT link (`link-modular-aot`, `src/compile.ss:468`) passes no
  `-flto` / `-dead_strip` / `--gc-sections` / `opt -internalize -globaldce`. Nothing prunes
  the graph even if linkage allowed it.

Result: DCE is not merely absent — the linkage choice actively **blocks** the linker from
doing it.

**Possible fix.** LLVM-native and already half-scaffolded:
1. Mark library functions `internal` (the emitter already knows how — see `__apply0`), or
   emit them `external` and internalize at link with a keep-list = program entry + `rt_*`.
2. Run `opt -internalize -globaldce` on the already-merged module. The JIT and bitcode
   backends *already* `llvm-link` the unit set into one module (`src/compile.ss` JIT/bitcode
   paths), so the merge point where globaldce is cheap already exists; AOT would need the
   same merge (or `-flto`).

**Design decision to settle first — DCE vs. dev→ship fidelity.** In the REPL you cannot
strip "unused" prelude functions, because you do not know what the user will type next. So
DCE must be an **AOT ship-time-only transform**, not part of the shared compiler core. That
is consistent with the size-is-a-shipping-concern framing, but it means the "one compiler
core" rule (`CLAUDE.md`) needs an explicit, documented carve-out: identical IR on every
path, plus a link-time pruning pass only on the `--backend aot` path. Decide and record this
in the change's design before implementing.

**OpenSpec change:** `aot-release-profile` (implemented). Chose Scheme-level tree-shaking
(recompile each prunable unit to a reachability keep-set) over LLVM `internalize`/`globaldce`
— the latter removes nothing here because eager `__init` + `rt_root` keep every binding live —
plus `-O2` at the AOT link. AOT stays clang-only; the dev/REPL/JIT execution path keeps full units.

---

## P2 — Immediate (non-heap) characters

**Status:** ☑ done (change: `immediate-characters`)

**Symptom.** Every character is a heap allocation. `string-ref`, the reader, and
`integer->char` all call `rt_make_char`, which allocates a 2-word object (or interns) per
character. Two permanent, `GC_MALLOC_UNCOLLECTABLE` intern tables sit resident for the whole
process just to make `eq?`/`eqv?` hold on characters.

**Cause.** All 8 primary tags are spent (`src/runtime/runtime.c:37-50`), so characters were
placed under the extended-heap tag (`TAG_EXT`, tag 7) as `{ HDR_CHAR, codepoint }`
(`src/runtime/runtime.c:230`). To preserve `eq?`/`eqv?` by identity, chars are interned via a
Latin-1 array (`char_latin1[256]`) plus a growable linear-scan astral table
(`src/runtime/runtime.c:240-278`) — ~40 lines of machinery whose only job is to fake the
identity that an immediate representation would give for free.

**Possible fix.** Encode the codepoint directly in the tagged word (no heap, no intern
tables). Since the primary tags are full, this needs a **secondary immediate encoding**
carved from the boolean/nil tag space (tag `001`/`010` use only a handful of their 2^61
payload values). One shape:

```
  [ payload : 56 | subtype : 5 | 001 ]
    subtype 0 → boolean (#f / #t)
    subtype 1 → char    (payload = Unicode codepoint)
    subtype 2 → unspecified      ┐ room to grow — future
    subtype 3 → eof-object       ┘ immediates cost nothing
```

Done this way it also future-proofs the immediate space for the unspecified value,
`eof-object`, and similar singletons.

**Follow-through.** Subtype 2 was subsequently spent on the unspecified value (change:
`unspecified-value`; see [`return-values.md`](return-values.md)) — the sketch above is updated to
match what shipped, which swapped the two speculative slots. `eof-object` still has subtype 3.

**Cost / risk.** The tag scheme is "shared verbatim with the LLVM IR emitter", so three
places must agree: `src/runtime/runtime.c` (tag/predicate/`make_char`/`eq` logic),
`src/emit.ss` (inline tag checks + char-literal emission), and the value printer. Bounded and
highly testable; deletes the intern machinery on the way through (cleanup + speed together).

**OpenSpec change:** `immediate-characters` (implemented). The boolean tag `001` became a
misc-immediate family with a 5-bit subtype: subtype 0 = boolean (`#f`=1, `#t`=257), subtype 1
= character (codepoint in bits 8+), subtypes 2/3 reserved for `eof-object`/unspecified. The
Latin-1 + astral intern tables and the `HDR_CHAR` heap layout were removed; character
literals now emit an inline immediate constant instead of an `rt_make_char` call.

---

## P3 — The Chez-free paths recompile the standard library at every invocation

**Status:** ☑ done for the baked standard library (change: `baked-set-artifact-cache`), and the
user-library half has since landed too (change: `chez-free-unit-pipeline`); only the `.bc`/`.o`
half remains open, and it is re-rated under **P23**, which owns what is left of REPL startup. See
"Outcome" immediately below, then the 2026-08-13 re-measurement that re-rated this item low →
high, then the 2026-09-10 one that records the outcome and hands the residue to P23, and the
original entry, whose framing was "mostly done", after that.

### Outcome (change: `baked-set-artifact-cache`)

The baked standard library is now compiled once and reused by every later process. The measured
result, same machine and session, best of five on a trivial `(display 1)`:

| | before | warm cache | delta |
|---|---|---|---|
| `emit run` | 1.70 s | **0.44 s** | **−74%** |
| `emit run --emit` (compile only, no JIT) | 1.45 s | **0.14 s** | **−90%** |
| `emit run --no-prelude` (the floor) | 0.06 s | 0.07 s | unchanged |

And on the loop the item was really about — `./run-all-tests.sh`, **1605 s → 459 s (−71%)**, 29
suites passing:

| suite | before | after |
|---|---|---|
| R7RS numeric conformance | 277 s | 65 s |
| R7RS library partition | 169 s | 52 s |
| demo values (`emit run`) | 160 s | 40 s |
| module-scaffold byte-identity | 125 s | 14 s |
| io ports + eof object | 83 s | 23 s |
| indexed access bounds | 79 s | 20 s |
| **comparable subtotal** | **1605 s** | **420 s (−74%)** |

That −74% subtotal is worth pausing on: it is the *same* 74% this entry predicted as the fixed
cost's share of the suite, arrived at independently. The prediction and the outcome agree, which is
the strongest evidence available that the cost was diagnosed correctly rather than merely correlated
with something.

**What was taken, and what was not.** Caching the **IR text** was enough, as predicted — the
`--emit` row shows the Scheme-level compile essentially eliminated. The `.bc`/`.o` precompilation the
original entry proposed was *not* taken and remains open: the residue at 0.44 s against a 0.07 s
floor is the ~0.30 s LLVM parse + JIT of 953 KB of IR, which is the half a bitcode layer would
attack. **User-library caching was also deferred**, deliberately: it needs each `.sld`'s include
closure to key on, and the Chez-free include reader has no tracker for it (only `src/compile.ss`
does), which is a new subsystem for roughly a tenth of the win. So this item is ticked for the baked
set and its residue is two named, measured pieces rather than an implied remainder.

**The design decisions worth carrying forward** (full text in the archived change):

- The key is a digest of **the running executable**, not of the compiler sources. The Chez driver
  hashes sources and says why — "the compiler runs as interpreted source, so hashing them IS the
  running compiler's identity" — and that reasoning *inverts* for a compiled binary whose sources may
  not exist in an install.
- One cache location for a checkout and an install alike, so no code path exists only for installed
  users; `installed-emit-completeness`'s no-shipped-artifacts contract is untouched, because a
  locally derived, keyed, regenerable cache puts nothing on the install surface.
- Every failure path — no location, stale, corrupt, unwritable, raced — compiles from source and
  succeeds, so no path gained a failure mode.

**The one regression it caused, and the lesson.** `--dump-all` prints `(scheme base)`'s per-define
stage headers, and those exist only *while* the set is compiling: with a warm cache it printed **0**
instead of 1776. Values, emitted IR and diagnostics were all byte-identical, so every purpose-built
cache test passed and only the pre-existing `test/dump-stages-tests.sh` caught it. A request to
observe the compile now bypasses the cache. The generalizable lesson is that the property to test is
not "the answer is the same" but "**every observable** is the same" — a cache preserves the first
while quietly breaking the second, and an observability flag is exactly what it breaks.

### Re-measured (2026-08-13) — the recorded 0.12s is stale by ~14x

**Symptom.** Every `emit run`, `emit build`, and `emit lib` process recompiles the whole standard
library from source before it does anything else. On a trivial `(display 1)`, best of five,
arm64 darwin, `HEAD` = 31cec6a:

| invocation | wall |
|---|---|
| `emit run FILE` | **1.80 s** |
| `emit run --emit FILE` (compile to IR only, no JIT) | 1.50 s |
| `emit run --no-prelude FILE` | **0.08 s** |
| `emit run --emit --no-prelude FILE` | 0.07 s |
| `emit repl`, one form, repo cwd | 1.95 s |
| `emit repl --no-prelude`, one form, repo cwd | 1.65 s |

So the fixed overhead is **~1.72 s per process**, and the `--emit` row splits it:

- **~1.43 s** — the *Scheme-level* compile of the baked-in `*prelude-source*` (118,054 B of
  `src/prelude.scm`) to IR text;
- **~0.30 s** — LLVM parse + JIT of the 953,428 B of IR that produces.

That the compile half is 5x the JIT half is the useful part: **caching the IR text alone recovers
83% of the cost**, with no `.bc`/`.o` and no LLVM-side work at all. The `.bc`/`.o` idea the original
entry proposes attacks the 0.30 s and can wait.

**Cause — there is no artifact cache on the Chez-free paths at all.** The cache the original entry
describes (`artifacts-fresh?` + `build/lib/*.{ll,exports,stamp}`) belongs to the *Chez driver*,
`src/compile.ss`. The shipped binary has none:

- `seed_session` → `register_baked_set` (`src/emit.cpp`) drives mode 8, which is
  `run-register-baked-set` (`src/repl-core.ss`) → `compile-baked-set` (`src/core.ss`) — a full
  compile of every baked member, on every process start;
- `preload_user_libraries` (`src/emit.cpp`) recompiles **every user `.sld` in the program's import
  closure** from source too, via mode 4 (`repl-load-library-text`), at every invocation.

**What is actually missing is one mode.** The hard part is already built and is *half*-built in the
right direction: an export table is a plain readable datum —

```
((mylib) ((greet . "mylib:greet")) ((greet "mylib:code:greet" 0)))
```

— and `emit lib` (mode 11) already **writes** it Chez-free (`src/emit.cpp:1602-1636`). Nothing ever
**reads** one back. There is no mode that registers a unit into the session from a prebuilt `.ll` +
`.exports` pair without compiling it. Add that, key it on the stamp `artifact-compiler-stamp`
already defines (for the baked set the key is simpler still — the prelude source is *baked into the
binary*, so the binary's own identity is the key), and all three paths plus user-library preloading
collect the win from one change.

**Cost to the test loop, measured.** `./run-all-tests.sh` at this commit: 28 suites, **1605 s**, 0
failed. Per-suite wall clock against the number of `emit` processes each suite spawns:

| suite | wall | procs | per proc |
|---|---|---|---|
| R7RS numeric conformance | 277 s | 118 | 2.35 s |
| R7RS library partition | 169 s | — | — |
| demo values (`emit run`) | 160 s | 72 | 2.22 s |
| module-scaffold byte-identity | 125 s | 80 | 1.56 s |
| io ports + eof object | 83 s | 41 | 2.02 s |
| indexed access bounds | 79 s | 13 | 6.1 s |
| R7RS-small (sections only) | 62 s | 21 | 2.95 s |
| catchable errors + kinds | 50 s | 24 | 2.08 s |
| module `emit run` command | 47 s | 18 | 2.6 s |
| dynamic extent (call/cc) | 43 s | 21 | 2.05 s |
| module vertical-slice (REPL) | 40 s | 14 | 2.9 s |

The per-proc column is the finding: almost every suite sits at **~2.0–2.4 s per process against a
1.80 s fixed cost**, i.e. the suites spend most of their time re-deriving the same standard library
rather than testing anything. Over the 431 processes that can be counted exactly — 1017 s of the
1605 s — the fixed cost is **431 x 1.75 s ≈ 754 s, or 74%**. Extrapolated across the rest, roughly
**19–20 minutes of the 26m45s**.

The two ends of the table bracket it. `module-scaffold byte-identity` is ~96% fixed cost: it
compiles all 80 demos through `emit run --emit` and does essentially no other work.
`indexed access bounds`, at 6.1 s/proc, is one of the few suites where the program under test
actually dominates.

**Why it grew.** Nothing regressed; the standard library got bigger, and this cost is linear in its
source size. It is the same mechanism P8 records for binary size — every `(scheme base)` addition
lands on it — with the clock as the axis instead of bytes. `scheme-io-library`, `numeric-conformance`,
`reader-lexical-conformance` and `catchable-errors-with-kinds` have each added to it since the 0.12 s
figure was taken.

**the REPL, measured across all four combinations.** An earlier revision of this entry reported
an anomaly here — a 0.01 s start that still resolved a `(scheme base)` procedure — and asked whether
the linked-in unit was reusable or whether that path was a dev→ship fidelity gap. **That was a
conflation of two different invocations**: the 0.01 s came from a `--no-prelude` run and the working
`map` from a separate run without it. Measured properly, in one pass:

| case | time | `map` bound? |
|---|---|---|
| `emit repl`, manifest, prelude | 2.05 s | yes |
| `emit repl`, manifest, `--no-prelude` | 1.69 s | **no** |
| `emit repl`, no manifest, prelude | 1.87 s | yes |
| `emit repl`, no manifest, `--no-prelude` | 0.05 s | no |

No case both starts instantly and has a standard library, so there is **no** anomaly, **no** cheap
reuse-the-linked-unit win, and **no** fidelity hazard: the REPL bakes from `*prelude-source*` like
the `emit run` command (~1.9 s), which is consistent and correct. The `--no-prelude` floor being 1.65–1.69 s
rather than 0.05 s is not the prelude at all, which is what misled the first reading.

It is instead **a separate defect, worth fixing on its own**: `emit repl --no-prelude` with a
manifest present spends ~1.69 s compiling `(scheme base)` from the manifest and then does not bind
it — ~1.6 s of pure waste against the 0.05 s floor, and arguably contrary to `compiler-embedding`'s
existing `--no-prelude` parity requirement ("the entry SHALL … emit no `(scheme base)` IR"). Filed as
GitHub issue #101 and not folded into this item, since it is a flag-semantics bug rather than a
caching one.

The lesson is worth keeping, because it is cheap to repeat: two measurements taken under different
flags are not two measurements of the same thing, and a surprising number is more often a mismatched
pair than a real discovery.

**Value:** high — ~74% of the default test suite, ~1.4 s off every `emit run`/`build`/`lib`, and the
most visible latency in the REPL, which `CLAUDE.md` names the primary development loop. **Cost:**
med — one new core mode plus a cache-key decision and a writable cache location for an installed
`emit`; the export-table format and the stamp both already exist.

**OpenSpec change:** _none yet._

### Re-measured again (2026-09-10) — the cache landed, and what is left is not compilation

Three statements above are now stale, all in the direction of the cache having worked. Measured on
the same machine, `HEAD` = a68046e, warm cache, best of five:

| case | 2026-08-13 | now |
|---|---|---|
| `emit repl`, manifest, prelude | 2.05 s | 2.21 s |
| `emit repl`, manifest, `--no-prelude` | 1.69 s | **0.07 s** |
| `emit repl`, no manifest, prelude | 1.87 s | **0.34 s** |
| `emit repl`, no manifest, `--no-prelude` | 0.05 s | 0.01 s |

- **The `--no-prelude` defect this section filed as issue #101 is fixed** — closed 2026-08-14 by
  `6a235ce` ("one seeding path, cached user libraries, a shaking `emit build` command"), and confirmed here
  at 0.07 s against the 1.69 s the issue recorded. The REPL no longer loads `(scheme base)` from
  the manifest, and the eight manifest libraries that import it now report themselves as not
  loaded rather than being compiled and discarded.
- **"User-library caching was also deferred"** (in Outcome, above) no longer holds either:
  `chez-free-unit-pipeline` gave the preload the same cache, and a warm session reuses a
  `unit-*.ll` for every manifest library.
- **The prelude-from-source cost is gone from the REPL.** The 1.87 → 0.34 s row is the whole
  of it; a warm REPL start now reads `baked-v2-*.ll` instead of compiling `*prelude-source*`.

What the row-1 2.21 s is made of has therefore changed character completely: it is **no longer
compilation at all**, but LLVM materialization of already-cached IR, and 1.82 s of it is one
manifest library the session never imports. That is a different defect with a different fix, so it
is filed as **P23** rather than reopening this item. The `.bc`/`.o` half this entry deferred as
worth "only 0.30 s" is also re-rated there: it is now the larger share of what remains after P23's
first fix.

### Original entry (framing superseded by the re-measurement above)

**Note — the README's "separate/precompiled prelude" bullet is partly stale.** `(scheme
base)` (and every user library) **already** compiles to a *separate, cached* `.ll` unit with
freshness-based reuse: `build-modular-artifacts` builds each unit once and
`artifacts-fresh?` reuses it when the source has not changed
(`src/compile.ss:391-461`). So "separate prelude" is done.

Freshness now also keys on **compiler identity** (change: `artifact-compiler-stamp`): each unit
carries a `.stamp` sidecar (version + content hash of the compiler sources + host target
header), and a stamp mismatch forces recompilation. Any future precompiled `.bc`/`.o` prelude
units must key on the same stamp so a compiler change never links a stale precompiled unit.

**Symptom (remaining).** Each build still re-assembles the unit `.ll` (text LLVM IR) to
bitcode/object at link time; there is no committed precompiled `.bc`/`.o` for the stable
`(scheme base)`. Minor build-time cost, repeated on every link.

**Possible fix.** Precompile stable library units to `.bc`/`.o` and link the object rather
than re-assembling the `.ll`.

**Measured, and now paid by every path** (change: `baked-set-on-every-door`). A JIT execution path does not
even reach the cached-`.ll` path: it compiles the baked set from the baked-in `*prelude-source*` at
every start. That is the whole of `emit repl`'s startup latency —

```
emit repl, one trivial form, best of five:   0.84s   prelude enabled
                                             0.72s   --no-prelude
```

— so ~0.12s is the session and the rest is the standard library being recompiled from source, every
time. Before this change the REPL paid it in a different form (compiling `base.sld` + `internal.sld`
read from the manifest, measured at 0.83s — a wash), *except* in a directory whose manifest did not
name them, where it paid nothing because it silently had no standard library at all. Fixing that made
the cost universal and therefore worth caching: a precompiled baked set would cut a REPL start to
roughly its `--no-prelude` floor, which is the most visible latency in the primary development loop.

**Correction (2026-08-13).** Two things above do not survive re-measurement. First, "~0.12s is the
session and the rest is the standard library" reads the 0.84/0.72 pair backwards: 0.12 s is the
*prelude delta*, and 0.72 s — now 1.65 s — is the `--no-prelude` floor, i.e. whatever the REPL
does regardless. So on the REPL the baked set was never "the whole of startup latency"; the
four-case table in the re-measurement above shows where that floor actually comes from (the
manifest-driven `(scheme base)` load, which `--no-prelude` does not skip).
Second, "a precompiled baked set would cut a REPL start to roughly its `--no-prelude` floor" is true
and no longer interesting, because that floor is itself ~1.65 s. The measurement that *does* hold,
and that this item now turns on, is the **run** path's: 1.80 s against a 0.08 s `--no-prelude` floor.

**Interaction with P1 (`aot-release-profile`).** P1 landed via Scheme-level tree-shaking, which
recompiles a *program-specific pruned* unit on the AOT ship path (it does **not** reuse the cached
full `.ll` there). So a precompiled/cached `.bc` for the full `(scheme base)` still helps the
**dev/REPL/JIT** path (which links the full unit), but the AOT path emits a per-program pruned
unit. If AOT build time ever matters, cache the pruned unit keyed by its (root-set → keep-set)
mapping rather than precompiling the full unit for AOT.

---

## P4 — O(n) codepoint string indexing

**Status:** ☑ done (change: `codepoint-string-indexing`)

**Symptom.** `string-ref` at index _i_ costs O(_i_): a loop nested over `string-ref` is
O(n²). This is inherent to the current storage decision (design D1: UTF-8 bytes,
codepoint-indexed API).

**Cause.** `utf8_offset` walks from byte 0 counting codepoints to reach the requested index
(`src/runtime/runtime.c:321`), used by `rt_string_ref` (`:338`) and `substring` (`:344`).

**Mitigating context.** Sequential iteration (a cursor advancing one codepoint at a time) is
already O(1) per step — only *random* indexing in a loop is pathological, which is rare in
practice. The compiler's own reader/parser iterate sequentially. So the present value of
fixing this is low until a workload appears that random-indexes large strings.

**Possible fixes** (a representation/design decision — revisits D1):
- Leave storage as-is; document and prefer the O(1) forward-iteration idiom.
- Add a codepoint→byte breadcrumb/index cache on large strings (amortize repeated indexing).
- Switch to a fixed-width representation (e.g. Latin-1/UTF-32 hybrid à la CPython/Racket) —
  O(1) index at a memory cost; touches `string-set!`, `substring`, `equal?`, and storage.

**OpenSpec change:** `codepoint-string-indexing` (implemented). Chose the middle path — kept
UTF-8 storage and added, to the string header, a stored codepoint length plus a lazily-built
fixed-stride (32) codepoint→byte breadcrumb index. `string-length` is now O(1); an all-ASCII
string (byte length == codepoint length) indexes in O(1) since codepoint index == byte offset;
a multi-byte string builds the breadcrumb on first random access, turning an indexed traversal
from O(n²) into O(n). `string-set!` drops the stale index. The change is confined to
`src/runtime/runtime.c` — the emitter still lowers a literal to one `rt_make_string(ptr, i64)`
call, so no IR or committed bootstrap regeneration was needed (self-hosting fixed point holds).
The fixed-width rewrite was rejected as too heavy for a rare-in-practice case, against the
small-clean-binary goal.

---

## P5 — Arithmetic and call overhead (Ackermann benchmark)

**Status:** ☑ done — A + B-self (change: `inline-fixnum-arith-and-self-calls`), then B-general,
then the cross-unit half (change: `cross-unit-direct-calls`).

**Result (A + B-self).** Inline fixnum arithmetic + direct self-calls cut Ackermann wall time
under `emit run` by ~35–40%:

| call | before | after |
|------|--------|-------|
| `(ack 3 10)` | 0.74 s | 0.70 s |
| `(ack 3 11)` | 1.51 s | 0.96 s |
| `(ack 3 12)` | 5.15 s | 3.20 s |

Cost: the committed binaries grew ~4% (the runner 772 KB → 805 KB) from the per-op fixnum
guard/diamond; B-self's removal of closure-load chains offsets part of it. The regen fixed point
still converges (iter 2) and all backends stay byte-identical.

**Workload.** Ackermann is a near-pure probe of two costs — non-tail recursion and small-
integer arithmetic — with almost no allocation, so it isolates codegen quality for calls and
fixnum ops:

```scheme
(define (ack m n)
  (cond
   ((= m 0) (+ n 1))
   ((= n 0) (ack (- m 1) 1))
   (else (ack (- m 1) (ack m (- n 1))))))
(ack 3 12)   ; => 32765
```

**Symptom.** Measured under `emit run` (in-process JIT — the shipped runner):

| call | result | wall time |
|------|--------|-----------|
| `(ack 3 10)` | 8189 | ~0.5 s |
| `(ack 3 11)` | 16381 | ~1.5 s |
| `(ack 3 12)` | 32765 | ~5.8 s |

Clean ~4× per increment of `n`, i.e. time is linear in the (very large) call count with no
super-linear cliff. Tail calls are **already** optimized — the two tail self-calls emit
`musttail` and the stack stays bounded — so the entire cost is *per-activation*: the body is
nothing but `= + -` and self-calls, and every one of those is an opaque runtime call. ~5.8 s
for a function this small is far off a native or mature-Scheme baseline; the gap is codegen
quality, not algorithm.

**Cause** (read from the emitted IR of `ack`, `code_11`, via `emit run --emit`):

1. **Integer arithmetic and comparison compile to out-of-line runtime calls.** `+ - * = <`
   … map through `prim-table` (`src/emit.ss:142`) and `emit-primcall` (`src/emit.ss:313`) to a
   `call @rt_add` / `@rt_sub` / `@rt_num_eq`. In `ack`'s body that is **six** runtime calls
   per activation (2× `rt_num_eq`, 3× `rt_sub`, 1× `rt_add`), each performing tag/overflow
   dispatch internally and each **opaque to LLVM** — it cannot fold, hoist, or CSE across
   them. Fixnums are tagged `value << 3` immediates (the literal `1` appears in the IR as the
   operand `8`, `0` as `0`), so the overwhelmingly-common both-operands-fixnum case is really
   just one native `add`/`sub`/`icmp` plus an overflow check — but that fast path is never
   emitted inline.

2. **Self-calls go indirect through the closure.** Each recursive call reloads the code
   pointer from the closure environment — `and self, -8; getelementptr; load; load; inttoptr`
   — and issues an indirect `call fastcc %reg` (`finish-call`, `src/emit.ss:393-402`;
   code-pointer load, `src/emit.ss:384`). The self-reference is a stable captured value (it is
   loaded from `%self`, not a mutable global lookup), so for a self-recursive function a direct
   `call fastcc @code_11` would be semantically identical, cheaper, and — most importantly —
   would let LLVM inline and optimize across activations. The indirect call blocks all
   interprocedural optimization.

3. **Per-call arity guard.** Every entry runs `icmp eq argc, 2` → `rt_arity_error` branch
   before the body. For calls whose arity is statically known (all self-calls here), this guard
   is dead work on the hot path.

**Possible fix** (two independent halves, ordered by value):

- **A — inline fixnum fast-paths for the hot numeric primitives** (`+ - * = < > <= >=`). Emit
  an inline "both operands fixnum?" tag test → native `add`/`sub`/`icmp` (with an overflow
  guard for `+ - *`), falling back to the existing `rt_*` call only on the slow
  (non-fixnum / overflow / bignum) path. `rt_*` stays the slow path, so numeric semantics are
  unchanged; the win is that the common case becomes a handful of native instructions the
  optimizer can see through. Broadest value — every numeric-heavy program benefits.

- **B — direct-call statically-known functions and drop the redundant arity check.** Recognize
  a self / known-top-level callee at a call site and emit `call fastcc @code_N` in place of the
  closure-load + indirect call, skipping the `argc` guard when the arity is statically known.
  The clearly-safe subset is the **self-call** (the captured self-reference cannot change under
  a running activation); general top-level direct-calls must respect REPL redefinition (see the
  dev→ship caveat below). Unlocks LLVM inlining of small self-recursive leaves.

- **C — (follow-on)** once calls are direct, the fixed-arity zero-padding of unused register
  args (`i64 0` for `a2..a7` on every 2-arg call) becomes visible to LLVM and largely
  optimizable; revisit only if it still shows up in profiles.

**Cost / risk.** A and B both live in the **shared emitter** (`src/emit.ss`), so the REPL and
the AOT path get them identically — this is codegen *quality*, not a second compilation path,
so the one-compiler-core / dev→ship-fidelity rule (`CLAUDE.md`) is preserved. Both are
well-contained and highly testable: every existing demo must produce identical values, only
faster, and Ackermann timings give a direct before/after metric. Two correctness hazards to
respect: (A) the inline fixnum path must match `rt_*` exactly; (B) direct-call must fall back to
the indirect path for anything not provably a fixed procedure — in particular a REPL
redefinition of a top-level name must still be observed by *future* calls, so general (non-self)
direct-calls need the same dev→ship carve-out reasoning as P1.

**Decisions taken (in exploration).** Part A uses the **tag-checked seam (A2)**, not
unconditional inline: the inline fast path is guarded by a fixnum-tag test and delegates to
`rt_*` for non-fixnum operands, keeping numeric semantics single-sourced in the runtime so a
future flonum/bignum change (deferred, `core-language` spec line 236) lands only in `rt_*`. The
first change is scoped to **A + B-self** (self-calls only — no dev→ship tension, since the
self-reference is already captured/stable). **B-general** (direct calls to *other* known
top-levels) is **deferred**: it breaks REPL redefinition and needs the P1-style AOT-ship-time
carve-out, so it may ride with P1's link rework.

**OpenSpec change:** `inline-fixnum-arith-and-self-calls` (A + B-self; implemented). B-general
remains unscheduled, and it may compose with `aot-release-profile`'s closed-world AOT path
(direct calls to immutable known top-levels are safe under the same closed-world assumption).

**B-general re-measured after P6-B.** P6-B was expected to have absorbed much of this item. It has
not, and the reason is structural: P6-B lets LLVM devirtualize a call only when the closure was
allocated in the *same function*, because it works by forwarding the code-pointer store to the
load. A call to a captured sibling loads its callee from `%self`'s environment, where there is no
such store, and comes out of `-O2` with the whole chain intact:

```llvm
%t23 = and i64 %self, -8          ; still there after -O2
%t25 = getelementptr i64, ptr %t24, i64 2
%t26 = load i64, ptr %t25         ; the sibling's closure
%t29 = load i64, ptr %t28         ; its code pointer
%t31 = musttail call fastcc i64 %t30(...)
```

Scale, in the compiler's own module (the largest real program here) after `-O2`: **2786 indirect
call sites versus 79 direct**. Classified by how the callee is obtained — 415 from a closure
environment (captured siblings, which B-general can take with no closed-world assumption), 808
from a module-level global (cross-unit, which need the AOT carve-out), 1563 unclassified or
genuinely higher-order.

Value, measured directly rather than inferred: hand-patching one call site from the indirect
sequence to `call fastcc @code_N` — exactly what B-general would emit — on a 60-million-call probe
took it from **0.06s to 0.02s** (best-of-5, identical results). The direct call is what lets LLVM
inline the callee, so most of that is the inlining it unlocks. This is a call-dominated
microbenchmark and an upper bound; code doing real work per call will see less.

The **development path gets nothing from P6-B** — it runs no IR passes at all — so B-general's value there
is undiminished, and unlike P6-B it would help both paths.

Verdict: still worth scheduling.

**Result (B-general).** Implemented. A call whose operator is a closure-block binding now goes
straight to its code label, passing the callee's own closure as `self` instead of loading a code
pointer out of it — the `and`/`inttoptr`/`load`/`inttoptr` chain disappears, and the constant
argc lets LLVM fold the callee's arity check and inline it.

It needs **no closed-world carve-out**, which is what made it landable at last. The rule keys on a
closure-block binding, and the REPL never produces one: there a top-level name lowers to
`(global-ref …)`, so redefinition keeps working untouched. The dev→ship tension that deferred this
item for so long simply does not arise for this subset.

The one structural cost is in `lower`: a group's code labels must be allocated *before* any body
is lowered, so mutually recursive siblings can see each other's labels. That renumbers labels
globally, so emitted IR changes broadly even where call shapes do not.

Measured against the prediction above, which called for 0.06s → 0.02s on the 60-million-call
probe: **exactly that, 0.06s → 0.02s**, matching the hand-patched bound. Ackermann is unchanged,
as expected — it is self-recursive and already had B-self.

| | before | after |
|---|---|---|
| compiler module, emitted | ~all indirect | 1020 direct / 710 indirect |
| compiler module, after `-O2` | 79 direct / 2786 indirect | **755 direct / 2073 indirect** |
| committed IR | — | `schemec.ll` −3.3%, `embed-repl.ll` −3.5% |

24 of 77 demos' IR changed and **none grew** (`records` −7.4%, `fold-boundary` −4.7%, `toplevel`
−3.3%, `case-cxr` −2.4%); all 77 values identical. `build/emit` is flat (+0.04%).

**The cross-unit half, investigated.** 808 of the surviving sites call a `(scheme base)` global.
Making those direct turns out to be a different and larger problem than the intra-unit half, and
the measurements invert the obvious expectation. On a 30-million-call probe against
`scheme.base:zero?`, hand-patching the call site to `call fastcc @"scheme.base:code_N"`:

| | no LTO | with `-flto` |
|---|--------|--------------|
| indirect (today) | 0.06s | 0.06s |
| direct call | 0.06s | **0.01s** |

**Neither piece is worth anything on its own.** The direct call alone saves only the
code-pointer load, which is L1-resident behind a perfectly-predicted branch — no measurable win.
LTO alone does nothing either, because the callee is a *runtime heap closure*: LLVM cannot
devirtualize a value that `__init` allocated, no matter how much of the program it can see. Only
together — a direct call LLVM can then inline across units — do they pay, and then by 6×.

So this is a three-part change, not one:

1. **Stable code-label naming for library exports.** The blocker. AOT tree-shaking recompiles
   each unit per program, and labels come from the shared gensym counter, so they *renumber*:
   `zero?` is `scheme.base:code_168` in the committed unit and `scheme.base:code_216` in a pruned
   one. A program cannot name a callee whose label depends on a pruning decision driven by that
   same program. Labels for lambda-valued exports would have to be derived from the binding name
   instead of the counter — which renames every emitted label in every unit.
2. **Export interface.** The `.exports` table carries only `(external . mangled-symbol)`; it
   would need the code label and arity. No linkage change is needed — library code labels are
   already external, which is why the hand-patched probe linked; an earlier draft of this note
   claimed otherwise and was wrong.
3. **`-flto` on the AOT link**, without which parts 1 and 2 buy nothing.

Plus the closed-world reasoning this item was always going to need. Worth doing for a 6× on
library-call-heavy code, but it is an artifact-format and link-strategy change, not an emitter
tweak — it wants its own OpenSpec change.

**Result (cross-unit half).** Implemented, as the three parts above, and the probe landed on its
prediction: **0.07s → 0.01s**, a 7× on the 30-million-call probe (the proposal said 6×). The 2×2
was re-measured end to end on the real tree-shaken artifact set rather than a hand-patch, and it
reproduces exactly — neither piece is worth anything alone:

| | `-O2` | `-O2 -flto` |
|---|---|---|
| indirect (before) | 0.07s | 0.07s |
| direct call (after) | 0.07s | **0.01s** |

Delivered through the AOT path — pre-change (indirect, `-O2`) versus post-change (direct,
`-O2 -flto`), both tree-shaken, values byte-identical:

| | before | after |
|---|---|---|
| compiler module, emitted | 1020 direct / 1975 indirect | **1455 direct / 1713 indirect** |
| compiler module, after `-O2` | 755 / 2073 | **1275 / 1723** |
| cross-unit sites converted | — | **401 of 872** |
| delivered binary, 6 demos | 375,632 B | **234,416 B (−37.6%)** |

**What did not convert in that increment, and why.** All 471 then-remaining cross-unit indirect
sites called one of eight **variadic** exports — `map` (193), `list` (84), `append` (78), `error`
(68), `for-each` (41), `string`, `char=?`, `vector`. The call interface then omitted labels for
rest-parameter procedures because the design assumed a direct caller would have to reproduce the
callee's rest-list protocol. 104 of `(scheme base)`'s 120 exports were fixed-arity and carried a
label. Extending this to variadic callees was the obvious next increment and the other half of the
872 sites.

**Follow-through:** P9 later established that the shared closure ABI already carries `argc`, the
positional slots, and overflow on a direct call, so reproducing the protocol at the caller was not
necessary. Change `cross-unit-variadic-direct-calls` publishes the missing minimum-arity descriptor
and reuses the callee's existing rest-building prologue.

**LTO is a large size win and an occasional speed loss.** Enabling `-flto` on the AOT link cuts
the delivered binary by **−38%** across a spread of demos (57,984 → 34,768 on `ackermann`;
−30.8% on the largest, `read-all`) and by −5.0% on the biggest program in the tree, the compiler
itself. Link wall time is flat-to-faster on small programs (0.20s → 0.13s on `ackermann`) and
+15% on the compiler (1.19s → 1.37s). But it is **not** universally a speed win: on a loop
dominated by `assq` over a 200-element list, LTO costs **~9%** (1.96s → 2.13s), and the 2×2
attributes that entirely to LTO — the pre-change and post-change IR regress identically, and it
persists when `runtime.c` is kept out of the LTO set, so it is cross-unit inlining of a large
library procedure into a hot loop, not `rt_*` inlining. Ackermann and a string/number-heavy loop
are flat. The setting is kept: the target workload gains 7×, size (a first-class concern here)
improves by a third, and the one regression is a single-digit percentage on a shape where the
callee body, not the call, is the cost.

**Does LTO pay for itself independently?** (Design open question.) No, on speed: LTO alone leaves
the probe at 0.07s and costs the `assq` loop 9%. It pays independently on **size**, which is why
it is not being split out into its own backlog item — the size win arrives with this change and
would be double-counted.

**The immutability argument, settled.** The lowering assumes a library global is assigned once by
its unit's `__init` and never reassigned, and that turned out to hold on **both** paths, so there
is no AOT-only carve-out and the program module stays byte-identical across paths. Three
independent reasons, all checked: a unit's globals are stored only by its own per-define
`__init_N` thunks; `set!` on a unit's own top-level binding, or on an imported one, is a
*compile error* on every path that produces a `global-set!` into a unit's slot (issue #5 made a
REPL **session** global assignable and deliberately stopped there); and a REPL redefinition
allocates a fresh **program** global `x.gN` rather than touching the library's slot, so
previously-compiled code keeps the binding it captured. A future library-*reload* feature would
invalidate the third reason and must revisit this.

**The overflow guard, completed (change: `fixnum-overflow-trap`).** Option A above specified the
inline path as a tag test → native `add`/`sub`/`icmp` *"with an overflow guard for `+ - *`"*,
falling back to `rt_*` on the *"non-fixnum / overflow / bignum"* path. What shipped was the tag
guard alone, so the A2 seam routed on tag but **not** on overflow: a both-fixnum operation that
overflowed never reached the runtime and silently wrapped past 2^60. That is now closed — the
fast arm runs `@llvm.{sadd,ssub,smul}.with.overflow.i64` on the tagged words (a tagged fixnum is
`value<<3`, so an i64 overflow of the tagged result is *exactly* the fixnum-range condition — no
extra arithmetic) and branches on the overflow bit into the **same** `rt_*` call the tag test
uses. Slow blocks are shared, not cloned.

Measured against `HEAD` in a worktree, same toolchain, arm64:

| | before | after | delta |
|---|---|---|---|
| `build/emit` `__text` | 722 772 B | 726 560 B | **+0.52%** |
| `build/schemec` `__text` | 358 304 B | 360 252 B | **+0.54%** |
| delivered `ackermann` exe | 34 856 B | 34 936 B | **+0.23%** |
| `(ack 3 13)`, AOT, min of 7 | 9.35 s | 9.94 s | **+6.3%** |
| `(ack 3 13)`, AOT, median of 7 | 9.78 s | 10.09 s | **+3.2%** |
| `(ack 3 10)`, `emit run`, min of 3 | 0.61 s | 0.62 s | ~noise |

The size cost is an order of magnitude smaller than the original guard diamond's ~4%, because the
branch merges into a slow block that already existed. The runtime cost is real but is measured on
the deliberate worst case: Ackermann is a near-pure probe of small-integer arithmetic and calls
with almost no allocation, so ~+4–6% there is the ceiling, not the typical figure — the whole demo
suite shows no measurable change. Correctness bought at a few percent on the most arithmetic-bound
program we have is the right trade, and the branch is predicted-not-taken, so the cost is mostly
the extra instruction rather than a misprediction.

Worth revisiting only if a numeric workload becomes size- or speed-critical; the obvious lever is
teaching the emitter to skip the check where a result is provably in range (e.g. both operands
already range-narrowed), which the current `simplify` pass has no type information to do.

**OpenSpec change:** `cross-unit-direct-calls` (implemented); overflow guard completed by
`fixnum-overflow-trap`.

---

## P6 — No optimizer pass: known-call inlining and constant folding

**Status:** ☑ done — A (change: `simplify-known-calls`) and B, below

**Result (A).** The `simplify` pass (`src/passes/simplify.ss`, between `convert-assignments` and
`convert-closures`) inlines a singly-referenced lambda binding into its one call site, propagates
immediate constants, folds `%+ %- %* %= %<` over them, and drops the bindings left unreferenced.
`demos/square.scm` now reaches `convert-closures` as `(const 1156)` — the closure record, the
indirect call and the multiply are all gone before the emitter runs, on **every** path rather than
only under the ship path's `-O2`.

Measured over the 72-demo suite (before = `build/emit` relinked from the previous committed IR):
62 demos byte-identical, 10 changed, **every one smaller**, none larger. Program-module IR:

| demo | before | after | |
|------|--------|-------|---|
| `nary-arith` | 15542 | 10007 | −35.6% |
| `nary-compare` | 23876 | 17441 | −27.0% |
| `internal-define` | 18656 | 14648 | −21.5% |
| `derived` | 20950 | 17432 | −16.8% |
| `square` | 10558 | 9517 | −9.9% |
| `counter` | 12430 | 11725 | −5.7% |
| `fact`, `mandelbrot`, … | — | — | 0% (recursive / multi-use; nothing to inline) |

All 72 demos' stdout is byte-identical, the regen fixed point converges (iter 1), and all three
backends stay byte-identical to each other.

**Cost.** The committed compiler IR grew 2451232 → 2690633 bytes and `build/emit` 1112 KB →
1164 KB (+4.7%). That is **the pass's own code**, not a regression: compiling the *same* source
with the new compiler gives 2451232 → 2424494 (−1.1%, 650 → 635 functions). The compiler contains
the pass; user binaries do not, so user programs pay nothing for it and collect the shrink.

**Reach, and the follow-up that widened it.** The inlining rule needs a binding group, and
`build-program` (`src/parse.ss`) originally emitted a `letrec` only when *every* top-level define
had a lambda initializer; one non-lambda define sent the whole program down the `let` + `set!`
path, where the names are boxed and nothing is inlinable. The compiler's own source was in exactly
that shape, so it got no top-level inlining from its own pass.

That was subsequently fixed: `build-program` now boxes only the defines that need a mutable
location and letrec-binds the lambda-initialized rest, nested so that the functions' bodies still
see the boxed names and the boxed initializers still see the functions. Its prerequisite was a
crash — `set!` on a `letrec`-bound name compiled to `unbox`/`set-box!` against a binder that was
never boxed (issue #8) — since the widening moves more names onto that path.

**Result of the widening.** 9 of 75 demos' IR changed, every one smaller (program module: `records`
21333 → 16548, −22.4%; `mandelbrot` 34896 → 29871, −14.4%), none larger, all 75 stdout-identical.
The compiler's own IR shrank 10.3% and `build/emit` 4.7%, which more than repays the 4.7% the pass
itself cost: `build/emit` is now marginally **smaller than before this whole item began**, while
every compiled program gets the optimization.

Still out of reach: library units and the REPL, whose top-level defines are persistent globals
rather than a binding group — `simplify` runs over all 120 of `(scheme base)`'s defines and
rewrites none. Folding and dead-binding removal still apply to local `let`s everywhere.

**Workload.** `demos/square.scm` — the smallest program in which the gap is visible end to end:

```scheme
(define (square n)
  (* n n))
(square 34)
```

**Symptom.** Nothing about this program is computed at compile time. `emit run --dump` shows the
final IL still carrying the whole apparatus:

```
;; ==== after lower ====
(program ((code "code_2" cp.3 (n.1) #f (primcall %* (local n.1) (local n.1))))
  (closure-block ((square.0 "code_2" ())) (app (local square.0) ((const 34)))))
```

and the emitted `scheme_entry` allocates a one-word closure on the heap, stores the code pointer,
tags it, masks it back off, reloads the code pointer, and issues an **indirect** call — to compute
`34 × 34`. The multiply itself then runs the full inline-fixnum guard diamond from P5 at runtime.
A whole-program constant is being recomputed on every execution, through a heap allocation and an
opaque indirect call.

This generalizes well past constant folding: *any* call to a lambda that is bound once, never
assigned, and referenced only in operator position pays for a closure record and an indirect call
that the compiler has enough information to remove.

**Cause — two independent ones, one per path.**

1. **There is no optimizing pass in the Scheme core.** The ladder is `expand` →
   `recognize-let` → `convert-assignments` → `convert-closures` → `lower-program`
   (`src/core.ss:62-67`, and again at `:286-289` / `:441-444`). Every one of those is a
   *translation*: they change representation and none removes work. So no pass is in a position
   to notice that `square.0` has exactly one reference, that the reference is an operator, or
   that its argument is a constant.

   The machinery is half-present. `recognize-let` (`src/passes/recognize-let.ss:23`) already
   performs precisely this beta-reduction —

   ```scheme
   [(call (lambda ,params ,body) . ,args)  =>  (let ([p a] ...) body)]
   ```

   — but only when the lambda is *syntactically* in operator position. The `square` case is one
   hop removed: `collect-toplevel` wraps the file in a `letrec`, so the operator is a name bound
   to a lambda rather than the lambda itself.

2. **LLVM cannot recover it on either path.**
   - The **development path** (`emit run`, REPL) builds a plain `LLJITBuilder()` with no IR transform
     layer (`src/emit.cpp:404`, `:608`). There are no IR passes at all — no inlining, no
     constant folding, nothing. Whatever the Scheme core emits is what runs.
   - The **shipping path** links at `-O2` (`src/compile.ss:232`, `src/emit.cpp:747`), and `-O2`
     still does not fold this. Measured by extracting the program unit from `emit run --emit`
     and running `opt -O2`: the allocation, the store, the masked reload and the indirect call
     all survive verbatim.

     The blocker is a *single instruction*. A closure is allocated by `emit-alloc-closure`
     (`src/emit.ss:669`) via `rt_alloc_words`, which is an opaque external returning `i64`; the
     call path then re-derives the base by masking the tagged word (`emit-load-code`,
     `src/emit.ss:707-714` — `and i64 %fop, -8`). LLVM cannot prove the allocator's result is
     8-aligned, hence cannot prove the masked pointer is the one it just stored through, hence
     cannot forward the store to the load, hence cannot devirtualize, hence cannot inline. One
     unprovable alignment fact blocks the entire chain.

**Possible fix** (two independent halves; A is the one that serves the design goals, B is the
cheap one):

- **A — a `simplify` pass in the shared core.** Three rules, all standard:
  1. *Inline a known, singly-referenced lambda binding.* If a `letrec`/`let` binder's RHS is a
     `lambda`, the bound name occurs exactly once, that occurrence is the operator of a `call`,
     and the arity matches, substitute the lambda in and drop the binding. Self-recursive
     functions exclude themselves automatically — their own body pushes the occurrence count
     above one. The single-use restriction means no code duplication, so this cannot grow the
     binary.
  2. *Constant-propagate and fold.* `(let ((n (const 34))) (primcall %* n n))` →
     `(primcall %* (const 34) (const 34))` → `(const 1156)`. Substituting a `const` is
     unconditionally safe: no duplicated work, no effects, no size growth.
  3. *Drop dead bindings.* Without this the arithmetic folds but the closure is still allocated
     and rooted — worth nothing on the size axis.

  **Placement: after `convert-assignments`, before `convert-closures`.** At that point `set!`
  is gone (assigned variables are already boxed into `primcall box`/`unbox`), so every remaining
  variable is immutable and *both* substitution rules are valid with no assignment analysis at
  all. Earlier in the ladder each rule would have to consult `find-assigned` for itself. The
  pass forms the `let` itself rather than depending on a second `recognize-let` run.

- **B — make the closure representation legible to LLVM.** Emit an alignment fact for the
  allocator's result so the untag mask folds away. An `llvm.assume` on the *integer* (not on the
  `inttoptr` result — an `align` operand bundle on the pointer does **not** propagate to the
  integer's known-bits; measured) is enough:

  ```llvm
  %al1 = and i64 %raw, 7
  %al2 = icmp eq i64 %al1, 0
  call void @llvm.assume(i1 %al2)
  ```

  With that one addition, `opt -O2` on the unmodified `square` unit collapses `scheme_entry` to
  `ret i64 9248` (= `1156 << 3`) — it forwards the store, devirtualizes, inlines `code_2`, folds
  the fixnum tag check, and folds the multiply. Because it is stated at the allocation site it
  applies to every masked untag, not just this call site: `emit-load-code` (`:710`), `load-free`
  (`:353`), `unbox-flonum` (`:499`).

- **B2 — (follow-on, unmeasured)** even after B, the now-dead allocation survives: LLVM will not
  delete `rt_alloc_words` + its store without `noalias`/allocator attributes, and `noalias`
  cannot be applied to an `i64` return (`opt` rejects it outright — verified). Deleting dead
  allocations would mean changing `rt_alloc_words` to return `ptr`, which touches every emitted
  allocation site. Only worth it if allocation removal shows up as a real win.

**Why A is not redundant with B.** B helps only the **ship** path, because the development path runs no
IR passes at all — so B alone would mean a constant folded in the shipped binary and recomputed
in the REPL, which is exactly the kind of dev→ship divergence `CLAUDE.md` rules out (values stay
identical, but the performance characteristics diverge, and `--dump` stops describing what
actually runs). A lands in the shared core, so both paths get it, and A additionally removes the
allocation that B leaves behind. B remains worth doing on its own merits: it unblocks LLVM's
inliner for *every* known-callee call site on the ship path, which is a large part of what P5's
deferred B-general was after — reached through LLVM instead of through the emitter.

**Cost / risk.** A is a new pass file plus one line in each of the three compile ladders in
`src/core.ss`; it is pure IL→IL and directly unit-testable against dumped IL, and the whole demo
suite must produce identical values. Two hazards to respect:

- **Fold only within the target's fixnum range.** `rt_mul` is `FIX(UNFIX(a) * UNFIX(b))`
  (`src/runtime/runtime.c:190-194`) — silent wraparound, no overflow check and no bignum. The
  compiler is self-hosting, so a compile-time fold runs on the *host's* arithmetic, and the host
  (Chez when bootstrapping, emit itself thereafter) has different overflow behavior. Folding
  must be refused unless the result is representable as a 61-bit target fixnum, or
  `(* 2000000000 2000000000)` will compile to a different answer than it computes. The same
  restriction applies to any primitive folded.
- **Self-hosting fixed point.** A changes emitted IR for the compiler's own sources, so `make
  regen` must be re-run and reconverge, and the committed `bootstrap/*.ll` will change. Expect
  the compiler's own binaries to *shrink* (dead closures removed), which is the size half of this
  item.

**Result (B).** `rt_alloc_words` now returns a **pointer declared `align 8`** rather than an
`i64`. That single fact is what LLVM was missing: tagging needs the low three bits of a fresh
object to be zero, and without it the optimizer could not prove that masking a tagged closure
recovers the pointer it was built from — so it could not forward the code-pointer store to the
load, could not devirtualize, and could not inline. Every call through a just-allocated closure
stayed indirect at `-O2`.

Indirect calls surviving `-O2` in the program module: `derived` 4 → **0**, `mandelbrot` 3 → 1,
`counter` 2 → 1, `case-cxr` 11 → 10. On a two-call probe, the first call is devirtualized,
inlined, and constant-folded outright — `(sq 3)` becomes the literal `72`.

It also costs nothing: instruction count at a closure allocation is unchanged (a `ptrtoint`
replaces an `inttoptr`), and `emit-spill` drops its conversion entirely, so the committed IR
*shrank* (`embed-repl.ll` −2062, `schemec.ll` −1862, `scheme.base.ll` −524). All 77 demos' IR
changed — the declaration is in every module — and none grew; all 77 values are unchanged.

The `llvm.assume` sketched below was measured to work equally well and was **rejected**: at 847
allocation sites it would have added ~2,500 lines of IR and left the development path, which runs no IR
passes, carrying dead instructions. Stating the fact in the declaration costs nothing anywhere.
`noalias` was also measured and buys nothing here — it does not let LLVM delete a dead
allocation, which would need allocator attributes and is the unmeasured B2 note below.

**OpenSpec change:** `simplify-known-calls` (A; implemented). Two decisions were forced during
implementation and are recorded in its design: folding is confined to a conservative ±(2^30 − 1)
window rather than an exact fixnum-boundary test (the exact version could not survive self-hosting
— `encode-const` cannot represent the boundary literals, so the guard silently disabled all
folding in the shipped compiler; filed as issue #7), and constant propagation is
restricted to immediates so a string or pair literal is never duplicated into two objects.

The window was briefly clamped to ±(2^28 − 1) and is now back at ±(2^30 − 1). The original value
bounded the *arithmetic* correctly but not the *encoding*: `encode-const` mis-emitted any literal
at or above 2^57, so a folded result in [2^57, 2^60) came out wrong on the self-hosted path
(issue #7). That shipped briefly as a value-changing regression — `(* 1073741823 1073741823)`
printed correctly before the pass and wrongly after. Fixing #7 (encode-const now multiplies in
decimal on the digit string, where nothing can overflow) removed the tighter ceiling and let the
window return to the arithmetic one. `demos/fold-boundary.scm` pins fold-equals-runtime at the
window edge and `demos/fixnum-literals.scm` pins literal round-tripping across the top of the
fixnum range, both on every path.

The lesson generalizes past this pass: *what the arithmetic can compute* and *what the emitter can
write down* are two different ceilings, and anything that manufactures a constant at compile time
is bounded by the lower one.

B landed separately (see **Result (B)** above), as an allocator-declaration change rather than the
per-site `llvm.assume` originally sketched.

**Correction.** This entry first claimed B unblocked LLVM for "many known-closure calls" and so
subsumed much of P5's deferred B-general. That was measured afterwards and is **wrong**. B only
helps where the closure is allocated in the *same function* as the call, because the win comes
from forwarding the code-pointer store to the load. A call to a captured sibling — the dominant
shape in real code — loads its callee out of `%self`'s environment, where there is no store to
forward, and survives `-O2` completely untouched. See P5's B-general note for the numbers.

---

## P7 — Boxing driven by desugaring rather than by mutation

**Status:** ☑ done

**Outcome.** `build-program` no longer decides storage. It hands the whole define group over as
one `letrec` — legal since issue #9 made non-lambda initializers work, and already `letrec*`
because such bindings are filled in binding order — and `convert-assignments` splits it three
ways on the alpha-renamed IL, where a `set!` the program wrote is distinguishable from one a
desugaring invented: unassigned lambdas stay a closure block, an unassigned non-lambda whose
initializer needs nothing from the group but an earlier plain binding becomes an ordinary nested
`let`, and only the remainder is boxed. A name defined twice keeps the old `let` + `set!` shape,
because the renamer resolves a duplicated `letrec` binder to the first binding while top-level
redefinition is last-wins.

Across the 77-demo suite, box operations fell **144 → 58 (−60%)**. `toplevel`, `mandelbrot`,
`records`, `read-all` and `internal-define` dropped to **zero** `box`/`unbox`/`set-box!` calls;
`counter`, whose subject is `set!` on a captured variable, correctly kept all of its. 12 demos'
IR changed, **none grew** (`internal-define` −9.6%, `toplevel` −3.3%, `read-all` −3.1%), and all
77 stdout-identical. The headline case now folds outright:

```scheme
(define n 1) (define (f) n) (display (f))
;; ==== after simplify ====      (was: box + set-box! + unbox)
(primcall %display (const 1))
```

The compiler's own binaries grew ~1.6%, which decomposes the same way P6's did: compiling the
*same* source with the new compiler is −9,736 bytes, and the rest is the classifier's own code.
As predicted below, the compiler's top-level state (`counter`, `*code-defs*`, `sym-table`) is
genuinely assigned and rightly stays boxed, so it is not the population this helps — user
programs are.

**Original analysis follows.**

**Symptom.** A binding the program never mutates is still given a heap box, a `set-box!`, and
an `unbox` on every read. The clearest case is a plain top-level constant:

```scheme
(define n 1)
(define (f) n)
(display (f))
```

```
;; ==== after simplify ====
(let ((n.0 (primcall box (const ()))))
  (seq (primcall set-box! n.0 (const 1))
    (primcall %display (primcall unbox n.0))))
```

A heap allocation and two runtime box operations, for a program whose answer is the constant
`1`. Write the same program so no `set!` is synthesized and the whole thing folds:

```scheme
(let ((n 1)) (letrec ((f (lambda () n))) (display (f))))
;; ==== after simplify ====
(primcall %display (const 1))
```

Residual boxes in demos with non-lambda top-level defines — `read-all` 4, `records` 3,
`toplevel` 2, `mandelbrot` 2 — are almost all of this kind, not real mutation.

**Cause.** Boxing is decided by `find-assigned` (`src/passes/convert-assignments.ss`), which
is correct: it reports every `set!` in the term. The imprecision is upstream — **the `set!` is
synthesized by the desugaring, not written by the user.** `build-program` (`src/parse.ss`)
gives a non-lambda top-level define its `letrec*` semantics by binding the name to `'()` and
assigning it:

```
;; ==== after collect-toplevel ====
(let ((n (quote ()))) (letrec ((f (lambda () n))) (set! n 1) (display (f))))
```

So `n` is boxed because the desugaring made it mutable, not because the program did. The same
mechanism appears in `convert-assignments`'s `letrec` clause, which boxes **every** non-lambda
`letrec` binding (change: issue #9) — deliberately conservative, and the identical
over-approximation:

```scheme
(letrec ((sq (lambda (n) (* n n)))) (let ((base 34)) (sq base)))  ; => (const 1156)
(letrec* ((sq (lambda (n) (* n n))) (base 34)) (sq base))         ; => box + unbox survive
```

A box is opaque to everything downstream: `simplify` cannot inline, fold, or drop through one
(P6), and the value is re-read from the heap on every reference. So this costs on both axes,
and it costs most on exactly the small constants a program is most likely to define.

**Possible fix.** A binding needs a location only if something can observe it changing. Neither
desugaring needs to assign when neither condition holds:

1. the program never `set!`s the name itself, **and**
2. its initializer does not reference a name bound *later* in the same group (no forward
   reference), so its value is available when the binding is created.

Bindings meeting both can be emitted as ordinary nested `let` bindings — nested, not parallel,
so a later initializer can still read an earlier one and `letrec*` order is preserved. Only
genuinely assigned or forward-referencing bindings keep the `'()`-box. The two sites are
independent and can land separately:

- `build-program` (`src/parse.ss`) for top-level defines, and
- the `letrec` clause of `convert-assignments` for `letrec` / `letrec*` groups.

The forward-reference test is a small analysis over the group's initializers, on the same
alpha-renamed IL both sites already have.

**Cost / risk.** Contained, but it moves a *semantic* decision, so the hazards are worth naming.
A binding wrongly judged un-forward-referencing would read an uninitialized name — today that
yields `'()`, which is at least defined; a plain `let` would be a scope error caught at compile
time, so the failure mode is loud rather than silent. Mutual recursion through a non-lambda
initializer must stay boxed. The demo suite's values must be unchanged (this may not alter a
single program's result), and the change touches the shape every program compiles to, so it
wants the same before/after IR capture P6's items used. Expect the compiler's own binaries to
shrink again: its top-level state (`counter`, `*code-defs*`, `sym-table`) is exactly the
population this affects, though most of that *is* genuinely assigned and will rightly stay boxed.

**Related.** This is the residue of P6: P6 taught the compiler to inline and fold, and the boxes
left by desugaring are what still hides bindings from it. It also sharpens a rule worth applying
to the rest of the R7RS surface — derived forms are macros here, and an expansion that
introduces `set!` silently opts every binding it touches out of inlining, folding, and direct
calls. The textbook `letrec*` expansion (`(let ((v '())) (set! v i) ...)`) measures ~3.5% larger
IR, twice the `unbox` count, and loses P5's direct self-call entirely, where an expansion onto
`letrec` is byte-identical to the built-in form.

**OpenSpec change:** none — landed directly, as a follow-on to P6 with the same
before/after IR capture discipline.

---

## P8 — The `emit build` path does not tree-shake

**Status:** ☑ done (change: `chez-free-unit-pipeline`, 2026-08-13).

**Outcome, measured on `hello.scm` (arm64 darwin, same machine, idle, best of 3):**

| | before | after |
|---|---|---|
| delivered executable | 212,232 B | **93,656 B** (−56%) |
| the Chez AOT path, same program | 93,656 B | 93,656 B |
| rebuild of an **unchanged** program | 0.732 s | **0.611 s** (−16%) |
| build of a **changed** program (baked set warm) | ~0.73 s | ~0.90 s (+23%) |
| fully cold cache | 1.902 s | 2.054 s (+8%) |
| `(scheme base)` unit IR into the link | 592,048 B | 5,820 B |

The size claim of this entry is now **exactly** met: the two shipping paths deliver the same bytes for
the same program, so a delivered executable no longer depends on which path built it.

The time rows need reading carefully, and an earlier draft of this note got them wrong by measuring
a warm shake entry and calling it cold. A shake **is** a recompile of the unit, so a program whose
IR has changed pays for one; only a rebuild of an unchanged program is served from the cache. The
honest summary is: **56% smaller always, 16% faster when you rebuild without editing, ~0.17 s slower
when you do edit.** For the path whose product is a standalone executable that is the right side of
the trade, and it is the trade the design chose deliberately (D9) rather than one it stumbled into.

The shake reuses `compile-library*` (no second implementation; its root-extraction helpers moved
from `src/compile.ss` into the shared core so the two paths cannot drift), and each pruned unit is
stored as its own artifact-cache entry keyed by the program that produced it — which is what keeps
P3's saving intact instead of spending it here. Verified across the whole demo corpus: 80 programs,
each built shaken and compared against `emit run`'s unshaken result, 80 agreeing.

**What it does NOT fix, and where that now lives.** The prunability rule — a unit another unit
imports must stay whole — bounds the win to programs whose direct imports are their only importers.
`hello.scm` is that shape; a program importing a user library that imports `(scheme base)` gets
212,296 B, and the **Chez path gives 212,304 B for the same program**, so this is the shake's own
limit rather than a path gap. That limit is [P10](#p10--a-library-another-unit-imports-is-never-tree-shaken-the-substrate-ships-whole),
which this change makes reachable on a second path: P10 is now the largest remaining size lever on
both ship paths, and it is what a user-library program needs before it sees any of this.

**OpenSpec change:** `chez-free-unit-pipeline`.

---

### The entry as it stood (kept for the reasoning and the measurements)

**Symptom.** P1 gave the AOT ship path a root-set-driven shake, but it lives in the *Chez*
driver (`build-modular-artifacts*` in `src/compile.ss`). The Chez-free `emit build` path links
the whole committed `(scheme base)` instead, so the two ship paths differ by ~3× on the same
program. Measured on `hello.scm` (2026-08-01, during `scheme-io-library`):

| path | hello.scm | shaken? |
|---|---|---|
| `chez compile.ss` (AOT release profile) | **34,720 B** | ☑ 0 exports reached |
| `emit build` | **134,248 B** | ☐ links all of `(scheme base)` |

**Why it matters more now.** `scheme-io-library` was the first change in a while to *grow*
`(scheme base)` — by 82 KB of IR (+25%). The shake absorbed it completely on the AOT path
(**+120 B, +0.35%** on `hello.scm`), while the unshaken path paid the full **+20,352 B
(+17.9%)**. That asymmetry is the whole finding: the size of a standalone binary is currently a
function of *which path built it*, and only one path honours the "small, clean, self-contained
executables" goal. Every future `(scheme base)` addition widens the gap on the wrong path.

**Confirmed again, and quantified, by `numeric-conformance` (2026-08-03).** That change adds
~40 R7RS §6.2 procedures to the prelude and 17 internal `%`-op primitives. Measured on one
program (`fib`, which references *none* of them), same source at three commits, both paths:

| commit | `chez compile.ss` (shaken) | `emit build` (unshaken) |
|---|---|---|
| `5d38be0` (before the change) | 34,968 B | 134,408 B |
| `ed75577` (+17 C primitives, no Scheme yet) | 34,968 B | 134,824 B |
| after the §6.2 inventory (+40 procedures) | **34,968 B** | **154,216 B** |

The shaken path is **byte-identical across all three** — the shake is not merely absorbing the
growth, it is removing 100% of it — while the unshaken path grew **+19,808 B (+14.7%)**. The
middle row isolates a second, smaller effect worth knowing: 17 new `rt_*` C functions cost only
**+416 B** in an `emit build` executable (LTO drops the unreferenced ones) but **+17,744 B
(+3.2%)** in `build/schemec`, which links `runtime.c` without `-ffunction-sections`/
`--gc-sections`. The `declare` header is also emitted unconditionally for the whole prim table
(+34 lines per demo IR here), so prim-table growth is paid by every module regardless of use.

Two consequences for sequencing. First, P8 is now the single largest lever on the flagship
size goal and its cost rises with every prelude addition — this change alone raised the
path gap from ~100 KB to ~119 KB. Second, a future change that curates `(scheme base)`'s export
surface (GitHub issue #29) does **not** substitute for P8: the shake already achieves the ideal
here, so the problem is entirely the path that lacks it, not the size of the library.

**Cause.** The shake is a Scheme-level pass over library units that the Chez driver runs before
linking; the `emit build` verb emits the program IR in-process and forks `clang` over the
committed unit IR without that step. Nothing about the pass is Chez-specific — it is
`compile-library*` in `src/core.ss`, which the embedded compiler already contains — it simply
is not wired into the Chez-free path's build sequence.

**Fix sketch.** Have `emit build` call the same `compile-library*` reachability pass on each
linked unit, driven by the program's root set, and link the pruned IR instead of the committed
`bootstrap/scheme.base.ll`. The dev/REPL/JIT execution path keeps the full units (open world), exactly as
today. The likely subtlety is that `emit build` links a *committed* artifact rather than one it
compiled, so it needs the unit's export table to compute reachability — which
`build/lib/*.exports` already carries.

**It is also the second-largest lever on `emit build` latency, which this entry did not know**
(measured 2026-08-13 while re-measuring P3). `emit build` on a trivial program takes 2.95 s, and
the unshaken library IR is a large share of it — LTO time scales with IR volume, so shipping
~950 KB of unit IR into the link costs time as well as bytes:

| component of `emit build`, trivial program | cost | share |
|---|---|---|
| total | **2.95 s** | |
| baked-set recompile (P3) | ~1.72 s | 58% |
| clang: LTO + link over 953 KB of unit IR | ~1.07 s | 36% |
| — of which the floor at minimal IR | ~0.39 s | |
| — **so attributable to the unshaken `(scheme base)`** | **~0.68 s** | **23%** |
| clang: `runtime.c` → bitcode (P11) | ~0.16 s | 5% |

Derived from `emit build --no-prelude`, which finishes in **0.62 s** and produces a working
34,776 B executable against the full build's 212,192 B. The 0.68 s is inference from that
subtraction rather than a direct measurement of a shaken link on this path — the path cannot
shake yet, which is the item — but the mechanism (less IR through `-flto`) is not in doubt, and
the byte figures bound it.

So P8 is a **size *and* build-speed** item, and after P3 it is the largest remaining one on this
path. That also settles its ordering against P11: P8 is worth ~4x P11 here and carries no install-
contract risk.

**Value:** med–high — it serves the flagship standalone-executable size goal, it is the difference
between 34 KB and 134 KB on a hello-world, and it is ~23% of `emit build`'s wall clock. **Cost:**
med — the pass exists and is tested; this is wiring plus a root-set plumbing decision.

**OpenSpec change:** `chez-free-unit-pipeline` (see the outcome above).

---

## P9 — An optional argument costs every call site its cross-unit direct call

**Status:** ☑ done (changes: `cross-unit-variadic-direct-calls`, archived 2026-08-24;
follow-up `variadic-min-arity-fast-entry`)

**Initial outcome.** Immutable variadic exports published `(name label minimum-arity rest)`, and an
imported call with at least that many statically counted arguments uses the existing direct
`known-app` ABI. The closure is still loaded and passed as `self`; only the callable check and
code-pointer load chain disappear. Existing three-field fixed rows are byte-identical and remain
readable, and assigned exports still publish no label.

The initial code-shape result was broad and clean: an 80-demo before/after capture converted 97 sites in 40
demos, all 40 changed files became smaller (−7,772 B total), and the other 40 were byte-identical.
But the original performance hypothesis did **not** survive measurement. Six alternating pairs of
the preserved indirect executable and regenerated direct executable both had a **0.40 s median**
(best 0.39 s; raw ranges 0.39–0.42 and 0.39–0.40 respectively), while both printed `19888890`.
The observed median delta is 0% at 0.01-second timer resolution.

So the first change fixed the cross-unit metadata/lowering gap, but did not recover the historical
0.32 -> 0.39 s optional-argument regression. The corrected remaining cost is the variadic callee
prologue: at that point, even with no optional arguments it spilled the positional slots and called
`rt_build_rest`. That function allocates no pairs for an empty rest list, but the spill and
out-of-line call remained. Avoiding that cost required a specialized fixed-arity entry/prologue
or an equivalent body entry, a separate optimization from the original direct-call work.

**Follow-up outcome.** `variadic-min-arity-fast-entry` delivered that specialization. Every
variadic body now has its ordinary checked closure entry and a same-ABI minimum entry. A statically
known call with exactly the minimum argument count targets its encoded `min-entry:$...` label,
which binds the rest parameter directly to `()` and omits the arity check, positional spill, and `rt_build_rest`; calls above the
minimum, first-class calls, and `apply` keep the ordinary entry. The closure continues to point at
the ordinary entry and is passed as `self` to either label, preserving captures and `musttail`.
Encoding the complete ordinary label (`$` as `$d`, `:` as `$c`) prevents a legal binding such as
`foo.min` from aliasing the compiler-generated entry.

Ten alternating source-driver final-representation pairs measured **0.38 s before vs. 0.35 s
after** at the median, a **7.89% improvement**; the required post-regeneration confirmation measured
**0.40 s before vs. 0.38 s after** across another ten alternating pairs, **5.00%**, meeting the
change's at-least-5% retention gate at 0.01-second resolution. Both executables printed `19888890`.
The converged compiler's delivered executable grew from 70,600 B to 70,688 B (**+88 B, +0.125%**;
the source-driver build was +80 B). Raw 80-demo IR grew from 82,577,977 B to 89,326,012 B
(**+6,748,035 B, +8.17%**) because every variadic body is duplicated, but tree shaking and LTO
reduce that cached-artifact cost to the small standalone delta. This trade-off is accepted for the
measured hot-path improvement and negligible delivered-binary growth.

**Original symptom.** Giving a prelude procedure an optional argument turned *every* call to it, at every
arity, from a direct cross-unit call into an indirect call through the closure. Found while
implementing `numeric-conformance`: R7RS requires `(number->string z [radix])`, so
`number->string` gained a rest parameter, and `demos/exact-range.scm` — the only demo that calls
it — was the single demo whose program-module IR changed shape rather than just gaining declares:

```llvm
;; before: a direct call to the callee's code label (change: cross-unit-direct-calls)
%t3 = call fastcc i64 @"scheme.base:code:number->string"(i64 %t2, i64 1, i64 %a0, ...)

;; after: load the closure, load its code pointer, call through it
%t3 = and i64 %t2, -8
%t4 = inttoptr i64 %t3 to ptr
%t5 = load i64, ptr %t4
%t6 = inttoptr i64 %t5 to ptr
%t7 = call fastcc i64 %t6(i64 %t2, i64 1, i64 %a0, ...)
```

**Measured cost.** A 3,000,000-iteration loop whose body is
`(string-length (number->string i))`, built with `emit build`, same source both sides:

| | best of 3 |
|---|---|
| `number->string` fixed-arity (direct call) | **0.32 s** |
| `number->string` with a rest parameter (indirect) | **0.39 s** |

**+22%** on a call-dominated loop, about 23 ns per call. It applies to `max` as well (also newly
variadic) and to any future prelude procedure that acquires an optional argument. It matters
most for `number->string` specifically because the *compiler itself* calls it for every integer
it emits.

**Corrected cause.** The export call interface recorded only exact fixed arity, so the importer had
no stable label or minimum-arity shape for a variadic binding. The calling convention was not the
barrier originally described: direct calls already pass `self`, `argc`, positional slots, and the
overflow pointer, and the variadic callee already builds its own rest list from those operands.
The missing information was solely in the cross-unit descriptor and its arity matcher.

**Fix delivered.** Variadic call rows carry an explicit `rest` marker and minimum arity; importing
calls are direct when their static argument count is at least that minimum. The follow-up appends an
optional encoded minimum label: exact-minimum calls use its empty-rest prologue, while larger calls reuse the
ordinary rest-building prologue. Neither path needs a caller-built list or a new calling convention.

**Value:** low for the first change alone, whose measured delta was 0%; med after the follow-up's
5.00% regenerated confirmation (7.89% in the source-driver gate). The first change also removes 97
indirect-call sequences from the demo corpus
and makes the cross-unit call graph explicit. **Cost:** med — the metadata and lowering changes
reuse the existing ABI, but the fast entry duplicates variadic bodies in raw IR and the compiler
regeneration and cross-path compatibility matrix dominate the work.

**OpenSpec change:** `cross-unit-variadic-direct-calls` (implemented; archived at
`openspec/changes/archive/2026-08-24-cross-unit-variadic-direct-calls`). It was deliberately not
bundled into `numeric-conformance`: that change was about the accepted language, while this codegen
improvement applies to every variadic callee. Follow-up: `variadic-min-arity-fast-entry`.

---

## P10 — A library another unit imports is never tree-shaken (the substrate ships whole)

**Status:** ☑ done (change: `import-dag-tree-shaking`)

**Outcome.** Root sets now propagate **backward through the import DAG**. Both shipping paths shake the
closure in reverse topological order, accumulating each finalized unit's IR into the text the next
unit's roots are read out of — so a unit is shaken against what its importers *retained*, and the
"imported by another unit" exemption is gone. Measured on `(display (car (list 1 2)))`:

| | before | after |
|---|---|---|
| delivered binary | 110,472 B | **52,152 B** (−52.8%) |
| `emit.internal:*` symbols in it | 161 | **1** (`__inited`) |
| reader (`rd-*`) bindings | 55 | **0** |
| substrate IR linked | 348,536 B | **5,965 B** |

The substrate prunes to an empty `__init` — zero bindings — because a `(scheme base)` shaken to
`list` references none of it, and the substrate's 88 body forms contain no top-level command to seed
`cmd-roots`. both paths deliver byte-identical binaries, which is the cross-path requirement holding
at the new size rather than the old one.

The mechanism cost nothing new: roots were already derived by *searching emitted IR text* for
mangled symbols, so "seed a unit with what its importers still reference" is the same search over a
longer string. `program-root-internals` needed no change to its body at all — only to what callers
pass it.

**Note on the figures below: they were stale by roughly 2x, in the direction that understated the
case.** The entry recorded 338,670 B for `scheme.base.ll` and 170,716 B / 114 defines for
`emit.internal.ll`; at implementation time they were 592,185 B and 348,536 B / 174 defines. Both
libraries had roughly doubled since the entry was written.

**A related idea, measured and declined.** Issue #104 proposed shaking a *delivered* library
(`emit lib`) to its own exported interface, using the same machinery with the export list as the
root set. Measured before building: it removes **0%** of `(emit internal)` (174 of 174 defines
kept), **0%** of `(scheme read)`, and **0.45%** of `(scheme base)` (487 of 491). Every internal
helper in these libraries is reached by something exported, which is what a well-kept library looks
like — exactly what #104 predicted. Declined, not deferred. One finding survived it: the pruned path
is not byte-identical to the unpruned path even when it prunes nothing (`(emit internal)` came out
15 bytes *larger*), so shaking `emit lib` by default would have broken the `emit-cli` byte-identity
guarantee for every library, including the ones with nothing to lose.

---

**Symptom (original).** P1's dead-code elimination prunes a library unit to the bindings the program
actually reaches, and it works: a program whose whole body is `(display (car (list 1 2)))` links a
`(scheme base)` pruned from **338,670 B / ~200 defines down to 6,847 B / 4 defines**.

But it prunes only a unit that **no other unit imports**. `build-modular-artifacts*`
(`src/compile.ss`) says so in its own comment — *"A unit is prunable only if NO OTHER unit in the
closure imports it (else that importer — kept full — could reference a dropped binding); this keeps
the first cut sound without full backward DAG propagation."* Sound, and until `scheme-base-partition`
it cost nothing, because no shipped library imported another.

Now one does. `(scheme base)` imports `(emit internal)`, so the substrate is unprunable **by
construction** and ships whole:

```
                        committed        linked into `(display (car (list 1 2)))`
scheme.base.ll           338,670 B   ->    6,847 B   pruned to 4 defines
emit.internal.ll         170,716 B   ->  170,716 B   NOT pruned, all 114 defines
```

That same 57,480-byte executable links **32 `emit.internal:rd-*` reader symbols** against **3
`scheme.base:*` symbols** — it carries the entire in-language reader and the port representation to
call `car`. Binary size is a stated design goal (`CLAUDE.md`: "small, clean, self-contained native
executables"), and this is now the single largest unreachable payload in a minimal binary.

**Cause.** The root set is computed from the **program** text only (`program-root-internals`). A
library's exports reached solely by *another library* are invisible to it, so the conservative answer
is to keep any imported-by-a-unit library whole. Note the guard was also latently broken until this
change — it compared library names, which are lists, with `memq` — so the substrate was briefly
pruned and the fixed point failed to link; the fix made the guard fire, which is what surfaces the
size cost.

**Fix sketch.** Propagate roots backward through the import DAG instead of giving up: shake in
reverse topological order, and seed each unit's root set with the program's roots **plus** every one
of its exports that a kept binding in an already-shaken importer still references. `(scheme base)`
pruned to 4 defines references almost nothing in the substrate, so a program calling only `car`
should keep ~0 reader bindings. The machinery all exists — `compile-library*` already takes
`keep-roots`, and the export tables already record what each unit references; what is missing is the
ordering and the per-unit root union.

**Value:** high — it is the difference between ~170 KB of dead IR in every AOT binary and near zero,
on the axis the project treats as a defining goal. **Cost:** med — one pass ordering change plus a
root-union step; no new representation, and the closed-world assumption is unchanged.

**Interaction with P8.** P8 notes the Chez-free `emit build` path does not tree-shake at all. Fixing
P8 without P10 would give that path the same blind spot; fixing P10 first means both paths inherit
the better root computation.

**OpenSpec change:** `import-dag-tree-shaking` (implemented) — the fix sketch above is what was
built, including its prediction that "a program calling only `car` should keep ~0 reader bindings";
the measured answer was exactly 0. Surfaced by `scheme-base-partition` (archived
`2026-08-04-scheme-base-partition`), which introduced the first library-importing-a-library in the
shipped set and so made a dormant limitation load-bearing.

---

## P11 — Every `emit build` recompiles the C runtime from source

**Status:** ☐ not started (deliberately deferred; see "Why it is not scheduled")

**Symptom.** `emit build` hands `src/runtime/runtime.c` — a ~91 KB C file — to clang on the link
line of *every* delivered executable, alongside the unit `.ll` files. Nothing about it varies with
the program being built, so the same translation unit is compiled again for every build, on every
machine, forever. With `-flto` and `-O2` the compile is not free.

**Cause.** The link line is assembled in `link_clang` (`src/emit.cpp`) from `tc.cc`, the unit `.ll`
files, and the runtime **source**. Shipping source rather than an object is a deliberate property of
the install contract, not an oversight — see below.

**Possible fix.** Ship a prebuilt `runtime.o` (or a `libemitrt.a`) beside the binary and link that
instead, falling back to the source when the object is absent or does not match the target. This
would drop one C compile from every delivered build.

**Why it is not scheduled.** The install contract deliberately excludes compiled artifacts. The
`install` target's own note explains it for the library sources — shipping compiled artifacts
"would put artifact staleness on the install surface" — and the same argument holds harder for the
runtime: an installed `runtime.o` is stale relative to a `runtime.c` edit, is target- and
ABI-specific in a way source is not, and would have to be validated against the linking clang's
target before it could be trusted. `installed-emit-completeness` made `emit build` work from an
install by shipping `src/runtime/runtime.c` at its repo-relative subpath under
`<prefix>/share/emit/`, and recorded this speed idea here rather than taking it, because the
correctness question (does the path work at all when installed?) and the speed question (how fast
does it work?) have different answers and different risks.

Worth revisiting once there is a measurement: how much of `emit build`'s wall clock is the runtime
compile, as against the LTO link of the units? If it is a small fraction, the staleness surface buys
nothing.

**Measured (2026-08-13), and the answer is: a small fraction. Do not schedule this.** Compiling
`src/runtime/runtime.c` with the flags `link_clang` uses (`-O2 -flto -c`, `src/emit.cpp:1403-1426`)
takes **0.16 s**, best of three, against `emit build`'s **2.95 s** on a trivial program:

| component of `emit build`, trivial program | cost | share |
|---|---|---|
| baked-set recompile (P3) | ~1.72 s | 58% |
| clang: LTO + link over 953 KB of unit IR (P8) | ~1.07 s | 36% |
| **clang: `runtime.c` → bitcode (this item)** | **~0.16 s** | **5%** |

So this is **5% now, and ~13% once P3 removes the 1.72 s** — against an install-contract change the
`installed-emit-completeness` reasoning above rejects. By this entry's own stated test, the
staleness surface buys nothing.

There is a mechanical reason the ceiling is this low, worth recording so the question is not
re-opened: under `-flto`, `-c` on `runtime.c` only emits **bitcode**. The optimization and codegen
that would dominate a non-LTO build happen at link time instead, over the whole module set, and a
cached `runtime.o` does not avoid any of it. Caching the C compile can therefore never recover more
than the 0.16 s, no matter how large `runtime.c` grows.

**What to do instead.** The link is 36% and P8 is ~23% of it, so **P8 is worth ~4x this item on the
same path** and carries no contract risk. P3 is worth ~11x. Both should land first, and either may
change this denominator enough to make the question moot.

**If it is ever revisited, the framing should change.** This entry proposes *shipping* a prebuilt
object, which is what draws the install-contract objection. P3 is building a derived-artifact cache
(local, keyed on compiler + target identity, regenerable, falling back to source on a miss) — and a
cached `runtime.o` in *that* is not an install-surface change at all: nothing extra is shipped and
nothing can go stale undetected. Framed that way this becomes a small second consumer of P3's cache
rather than a contract change, i.e. much cheaper than the "med contract risk" below — still only
worth 0.16 s, but for nearly nothing.

**Value:** low — 5% of `emit build` (~13% after P3), and hard-capped at 0.16 s by the `-flto`
argument above. **Cost:** low to implement, med in contract risk as framed here — low if it rides
P3's cache instead.

**OpenSpec change:** none, and none warranted. Recorded by `installed-emit-completeness` as an
explicit non-goal; the measurement it asked for was taken 2026-08-13 and confirms the deferral.

---

## P12 — The reader classifier chain remains expensive after per-module JIT optimization

**Related performance issue** [#263](https://github.com/bwbensonjr/emit/issues/263).

**Status:** ☑ first-character rejection done (`immutable-literals-and-hot-path-sweep`, design D9); the
single-pass classifier stays unbuilt (**re-measured and re-scoped again** by
`jit-dev-optimization-profile`; the safe backend slice recovered none of this path)

**2026-08-20 re-measurement.** The new JIT profiles run LLVM's standard pipeline separately over
every admitted module.  On the generated 200,000-token corpus, median guest execution was
3.645 s at O0, 3.651 s at O1, and 3.635 s at O2, versus 2.93 s for the delivered `-O2 -flto`
executable.  O1 therefore recovers **0%** of this item and the JIT remains about 25% slower before
startup.  P13 is complete—the path now optimizes—but its open-world per-module boundary prevents
the cross-unit/closed-world work that makes the calls free under AOT.  This item remains the
reader-specific debt; its Scheme-level sketches below are again the available fixes unless a
separately designed safe cross-module JIT strategy lands first.

**Symptom.** On `emit run`, reading a token-dense source is **~17% slower** than before
`reader-lexical-conformance` (+20% of wall clock, but part of that is a bigger substrate to JIT —
see the table). On the delivered `emit build` binary, it is **not slower at all**.
Measured with `read-all-from-string` over `tools/gen-reader-bench.ss`'s output (200k tokens in 25k
forms, 1,939,560 B: 50k symbols, 50k integers, 50k decimals, 50k strings), five interleaved runs per
binary on an otherwise idle machine, the pre-change tree in a detached-HEAD worktree (b102070)
against the post-change one (9a84ca2):

| path | before | after | delta |
|---|---|---|---|
| `emit run`, total wall clock | 3.72 s | 4.47 s | +20.2% |
| — of which fixed compile + JIT | 0.61 s | 0.83 s | +0.22 s |
| — **the read itself** | 3.11 s | 3.64 s | **+17%** |
| `emit build` binary (AOT, `-O2 -flto`) | 2.84 s | 2.84 s | **none** |
| Chez-hosted (min of 20) | 33.0 ms | 36.5 ms | +10.6% |

The fixed row matters and is easy to miss: `emit run` JIT-compiles the baked set before it runs
anything, and `reader-lexical-conformance` grew `(emit internal)` from 170,716 to 289,754 B, so
**0.22 s of the 0.75 s total delta is not reading at all** — it is compiling a larger substrate.
Measured as the wall clock of `emit run` over a one-line program on each binary. Subtracting it is
what turns a headline +20% into the +17% that is actually attributable to the token path.

**Cause.** `rd-atom` used to be one `cond` over three classifiers. It is now a call into
`rd-number`, which calls `rd-body-number`, which calls the same three classifiers plus
`rd-exactness-apply`, and on failure `rd-rational-body?`. The grammar genuinely grew — R7RS 6.2.5
prefixes and 6.2.3 rational syntax have to be *asked about* somewhere — but what the measurement
shows is the per-call overhead that P5 names, multiplied by the number of tokens: each of those
procedures is a real call with a real frame, and the classifiers themselves are character loops
written in Scheme.

**What the earlier re-measurement changed** (`reader-token-path`, which set out to fix this and did not).
The original entry recorded the `emit run` number alone and read it as a property of the reader. It
is a property of the reader *and the path*. At that time `emit run` built a plain
`LLJITBuilder().create()` with no IR optimization pipeline; the AOT link passes `-O2 -flto`
(`src/emit.cpp:2322,2330`, `ship-opt`/`ship-lto` at `src/compile.ss:320,330`). Where an optimizer runs, the
extra calls can cost nothing measurable. The new evidence sharpens that statement: AOT LTO removes
the cost, but the safe per-module JIT pipeline does not. Which cross-unit or closed-world decision
matters is still inference and is not claimed as more.

Three consequences, and they are why this is still ☐ rather than in progress:

1. **The old justification inverted.** This entry used to argue urgency from "the reader is on the
   compiler's own hot path — it reads its own source". But the compiler *is* an AOT `-O2 -flto`
   binary, so its own reads are on the **unaffected** path. The cost lands on `emit run` and the
   REPL: a dev-loop cost, not a ship cost, and not a self-hosting cost.
2. **The fix below would hand-fold what `-O2` already folds** — and would cost
   `reader-lexical-conformance` design D3 its by-construction guarantee that `rd-atom` and
   `string->number` accept the same tokens (they hold it today by being the same call), replacing it
   with a corpus test. Real complexity, for a benefit confined to the path whose safe backend
   profile still does not remove this call chain.
3. **P13 was the right next experiment, not the fix.** It is now complete and improves a
   whole-program call-heavy workload, but recovered none of this item. Fixing this item still
   recovers only the reader, which is why its value remains low.

**Possible fixes**, in increasing order of ambition — again the live sketches now that P13's safe
slice was taken and did not move the measurement:

- Classify from the token's FIRST character before calling anything: a token starting with a
  character that is not a digit, sign, or dot cannot be any kind of number, which is most tokens in
  real source. One comparison in place of the whole chain.
- Fold the classifier chain into one pass over the token, deciding integer / decimal / non-finite /
  rational / symbol in a single traversal instead of up to four.
- Have `rd-token-end` return what it already learned. It walks every character of the token looking
  for a delimiter; it could report "saw only digits" / "saw a dot" / "saw a slash" for free, and the
  classifiers would become tests on that answer rather than re-traversals.

Note also what is *not* the cause, measured: ordering the rational scan after the classifiers rather
than before is provably redundant work removed, and is worth ~10% under Chez while sitting inside
the noise on the self-hosted path. That null result is the original evidence that the cost is
structural rather than in any one scan.

**Reproducing it.** `tools/gen-reader-bench.ss` writes the input (fixed-seed, byte-identical across
runs and machines); build a program that calls `read-all-from-string` over stdin and time it both
ways. The generator exists because this entry's first numbers cited a "1.6 MB" file that no longer
existed — a described benchmark is not a reproducible one, and re-deriving it from the description
produced the same token count in a different number of bytes, which is why the figures above are not
comparable to the ones this entry carried before.

**Value:** low — a constant factor on the development path only, with no effect on the delivered binary, on
emitted code, or on binary size. (Was "low–med", on the belief that it touched every compile.)
**Cost:** med — the fixes touch the classifiers `string->number` shares with the reader, so the
shared-grammar property (`reader-lexical-conformance` design D3) has to survive whatever is done,
and every one of them forces a `make regen`.

**OpenSpec change:** none scheduled. Measured and recorded by `reader-lexical-conformance` (task 9.4);
re-measured, re-scoped, and given a generator by `reader-token-path`, which dropped it from its own
scope on the strength of the numbers above; measured again by `jit-dev-optimization-profile`.


**First-character rejection landed (2026-12-18, `immutable-literals-and-hot-path-sweep`, design D9).** `rd-number`
returns #f before any classifier when an unprefixed radix-10 token starts with a character other
than a digit, `+`, `-`, or `.`, which no number can. The same 200,000-token corpus, before and after
alternated, 5 runs: `emit run -O0` 0.287 -> 0.192 s, `-O2` 0.280 -> 0.181 s, AOT 0.117 -> 0.087 s
(the after figures also carry the change's static literals). A 59-token differential over every
number shape and every peculiar identifier gives the same `string->number` and `read` results
before and after. The single-pass classifier and the `rd-token-end` summary are not done; they
would now speed only tokens that start like a number. Numbers in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

---

## P13 — JIT/REPL backend optimization profiles

**Status:** ☑ done (change: `jit-dev-optimization-profile`)

**Outcome.** `emit run` and `emit repl` now install one shared ORC transform before admitting any
module.  `-O0` is the identity path, `-O1` and `-O2` use LLVM's standard per-module pipelines, and
O1 is the default.  Baked libraries, manifest libraries, whole programs, and separate REPL forms
all pass through the transform without merging or internalization, preserving the REPL's open
world.  Verbose narration separates Scheme compile/cache, LLVM transform, remaining
materialization, and guest execution time.  Compiler IR, `--dump`, `--emit`, bootstrap IR, and the
AOT path are unchanged.

**Measured result.** Three interleaved warm-cache samples on LLVM 22.1.4 show O1 adds about 57 ms
of transform work to a run (about 70 ms to the measured first-form REPL session).  Whole-program
Ackermann guest execution improves from 2.85 s to 2.51 s, about 12%, making O1 the useful knee;
O2 adds another ~35 ms without improving that workload.  Tiny and allocation-heavy programs do
not recoup the fixed optimization cost.  In a six-form Ackermann session, O1 changes five calls
from 1.011 s to 0.978 s while total session time rises from 1.37 s to 1.44 s.

**Limit found by doing it.** The original entry incorrectly described a merged module.  The host
admits separate library/program/form modules, and external definitions must remain visible to
future forms.  Consequently the safe standard per-module pipeline recovers none of P12: the reader
guest remains about 3.65 s at every JIT level versus 2.93 s under AOT `-O2 -flto`.  That is no
longer a missing-pipeline bug, so this entry is complete; the remaining reader-specific debt stays
in P12.  Cross-module JIT optimization would be a different design involving symbol lifecycle and
open-world semantics, not unfinished work hidden under this checkbox.

**OpenSpec change:** `jit-dev-optimization-profile` (implemented).  Full commands, component
timings, raw samples, and the compiler-IR byte-identity hash are in the change's
`measurements.md`.

---

## P14 — An aggregate constant is rebuilt at every evaluation

**Related performance issue** [#253](https://github.com/bwbensonjr/emit/issues/253).

**Kind:** speed + size · **Value:** low–med · **Cost:** med · **OpenSpec changes:** `immutable-literals-and-hot-path-sweep` (constant vectors and bytevectors), `reduce-startup-literal-and-tensor-costs` (owned pair graphs).

Standalone programs, `emit run`, and loaded library instances now lazily construct each
reached pair-containing graph once. For 100,000 evaluations of a four-pair site the
allocation probe counted four pair constructors instead of 400,000; the small standalone
executable grew by 8 bytes with Mach-O zero-fill storage. Incremental prompt code still
constructs pair graphs on each evaluation. See the [quoted-pair measurements](../openspec/changes/archive/2026-12-29-reduce-startup-literal-and-tensor-costs/measurements.md#quoted-pair-ownership-and-lowering)
for collector ownership, teardown, and lowering measurements. The original observations
below describe the earlier implementation.

A quoted **pair, vector, or bytevector** is not a constant in the emitted code — it is a
*constructor call sequence* that runs every time control reaches it. `encode-const`
(`src/emit.ss`) materializes each one at run time: a pair via `rt_cons`, and, since change
`reader-datum-parity`, a vector via `rt_make_vector` plus one `rt_vector_set` per element (a
bytevector likewise). So

```scheme
(define (f) '#(1 2 3))
```

allocates a fresh 3-element vector and stores three elements on **every call**, and the same
literal inside a loop allocates once per iteration. The pair case has always behaved this way;
the vector case simply makes it more visible, because an n-element vector costs n+1 calls
rather than the one `rt_cons` a small list needs.

Two independent halves, worth separating:

**A. Hoist to a one-time initializer.** A quoted constant is immutable in R7RS, so it may be
built once into a module-level slot and referenced thereafter. That converts n+1 calls per
evaluation into n+1 calls per *program*, and turns the constant into a single load. The
question it raises is where the slot lives and how it interacts with the per-unit `__init`
ordering the module system already has.

**B. Emit an all-immediate aggregate as a static global.** When every element is an immediate
(fixnum, character, boolean, `()`), the whole vector or bytevector can be a `@.vec.lit.N`
global with a static initializer and no run-time construction at all — the treatment strings
already get through `emit-cstring-global`. This does **not** generalize: a symbol element needs
`rt_intern`, and a nested pair needs `rt_cons`, so the clause would carry two paths, which is
why `reader-datum-parity` (design D1) deliberately took the uniform one first. A bytevector is
the case that gains most, since its elements are *always* immediates.

B is the cheaper and more contained of the two, and it subsumes A for the literals most likely
to be hot (`'#u8(...)` tables, small numeric vectors). A is the general answer and should
follow P6's constant-folding work rather than precede it.

Found while implementing `reader-datum-parity` (issue #64): the vector clause was written to
mirror the existing pair clause, and mirroring it inherited this cost.


**Half B landed for vectors and bytevectors (2026-12-18, `immutable-literals-and-hot-path-sweep`, design D3).**
A quoted bytevector is a static `{ i64 65537, n, ptr }` object, and a quoted vector whose
elements are all immediates, flonums, strings, bytevectors, or such vectors (cycles included) is
one static `[n+2 x i64]` array. Both carry the immutable header flag, and a store into either is
reported. A vector holding a symbol or a pair is still built at run time, then frozen. A
20-million-call loop returning `'#(1 2 3)` went from 0.247 s to 0.023 s. The `(scheme char)` unit
shrank from 3,197,108 to 2,933,297 bytes of IR and its cold import from 4.05 s to 2.26 s. Six of
its fixnum tables are now static; the case-mapping tables (pairs) and the general-category table
(symbols) are still built at load, and their 18,325 construction calls are what remains of this
entry. Pairs (half A) are unchanged. Numbers in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

---

## P15 — Indexed-access bounds checks: measured, and free

**Status:** ☑ measured, no action needed (change: `checked-indexed-access`)

This entry exists to record a **measurement, not a debt**. Change `checked-indexed-access` made every
indexed accessor bounds-checked (`vector-ref`/`vector-set!`, `bytevector-u8-ref`/`-set!`,
`string-ref`/`string-set!`, `substring`, the internal record accessors, plus a non-negative size test
in `make-vector`/`make-bytevector`/`make-string`). Those accessors are on the compiler's hottest
paths — `src/parse.ss` keeps its environments in vectors and the reader runs on `string-ref` — so
design D7 required the cost to be measured rather than assumed, and required the result to be
recorded *whether or not it showed a cost*. A recorded "no measurable cost" is what stops the
question being re-litigated at every review.

**Result: no measurable cost.** The median difference is **+0.01%** on a 162-second workload, which
is roughly two orders of magnitude smaller than the run-to-run noise.

**Method.** The workload is `emit-boot --emit < build/embed.scm`: the compiler compiling **itself**
(434 KB of Scheme), which is the inner step `make regen` iterates to a fixed point. Two `emit-boot`
binaries were linked from the *same* committed IR, differing only in `runtime-host.o` (guarded vs
unguarded), so nothing but the C runtime varied — and both were confirmed to emit **byte-identical
IR** (3,836,487 bytes), without which the two arms would not be the same compiler. Runs were
interleaved A/B/A/B so thermal drift and background load hit both arms equally.

| arm | n | min | median | mean | max | stdev |
|-----|---|-----|--------|------|-----|-------|
| checks OFF | 5 | 159.083s | 161.926s | 163.648s | 168.700s | 4.151 |
| checks ON  | 5 | 159.317s | 161.945s | 162.520s | 167.448s | 3.072 |

Median delta **+0.020s (+0.01%)**. Paired deltas: −1.252, −2.608, +3.913, −5.389, −0.304 — they
straddle zero, and the mean paired delta is *negative* (−1.128s), which is noise rather than a
speedup. Within-arm spread is 9.617s (OFF) and 8.131s (ON): the noise floor is ~5%, so this method
could not have resolved an effect smaller than that, and the effect is well inside it.

**Why it is free.** Each check is a compare against a word the accessor already loads to find its
data (`vec_len`, `bv_len`, `str_cplen` all live in the object header), and a correctly-predicted
branch that never fires. Preferring the paired inner-loop measurement over two whole-`regen`
wall-clocks was deliberate: regen buries the compile in clang/LLVM link time and yields one sample
per arm, where this yields five paired samples of the code actually affected.

**Consequence for the deferred work.** Design D7 named the remedy order if a cost appeared — elide
where the emitter can prove the index in range, records first (design D6), then constant indices.
None of it was filed, because there is no cost to recover. The record accessors are the one place a
future optimizer *could* elide provably (the frontend derives every field index as a compile-time
constant from the record definition, `src/parse.ss:529`), but at +0.01% it would be optimizing
nothing. Note that records gained a field-count header word in this change — they had no length to
check against — so the record path costs one word per instance, not per access; that is a size note,
not a speed one.

---

## P16 — Argument type checks: free in time, +2.5% in size, and the size is where the choice is

**Status:** ☑ measured (change: `checked-primitive-arguments`)

A **measurement, not a debt**, in the shape P15 set. Change `checked-primitive-arguments` made every
primitive that dereferences an argument tag-check it first (`car`/`cdr`, the vector/string/bytevector
accessors, the string family, the box/record/hash-table/mv/error-object accessors, and the new
`set-car!`/`set-cdr!`), and made the **operator of an indirect call** tag-checked where its code
pointer is loaded. `car` is the hottest primitive in the compiler's own sources, so design D11
required the cost to be measured rather than assumed, and required it recorded either way.

**Result: no measurable time cost, and a real size cost that is not evenly distributed.**

### Time — no measurable cost

Workload: `emit-boot --emit < build/embed.scm`, the compiler compiling **itself** (454 KB of Scheme),
the inner step `make regen` iterates. Both arms were given the **same input** so only the compiler
differs, and runs were interleaved before/after so drift hit both equally.

| arm | n | min | median | mean | max | stdev |
|-----|---|-----|--------|------|-----|-------|
| checks OFF | 5 | 171.858s | 174.241s | 174.198s | 175.743s | 1.450 |
| checks ON  | 5 | 169.734s | 174.887s | 172.977s | 175.398s | 2.946 |

Median delta **+0.646s (+0.37%)**. Paired deltas: −0.655, −4.507, −2.081, +0.458, +0.677 — they
straddle zero and the mean paired delta is **negative** (−1.222s), which is noise, not a speedup.
Within-arm spread is 2.2% and 3.2%, so this method could not resolve an effect below ~3%, and the
effect is well inside it.

**Why it is free.** Each check is a compare on a value already in a register, followed by a
correctly-predicted branch that never fires, and the link is `-flto` (`src/emit.cpp`) so `rt_car` and
friends inline into their callers and repeated tests on the same value fold. The one guard that is
*not* free by that argument is the indirect-call check, which is a real call site per indirect call —
and it too disappears into the noise here.

### Size — +2.5%, concentrated where it is least welcome

| artifact | before | after | delta |
|---|---|---|---|
| `bootstrap/embed.ll` | 3,222,332 | 3,307,527 | +2.64% |
| `bootstrap/scheme.base.ll` | 568,023 | 583,077 | +2.65% |
| `bootstrap/schemec.ll` | 2,974,902 | 3,057,825 | +2.79% |
| IR the compiler emits for itself | 4,096,699 | 4,200,563 | +2.54% |
| `build/emit` | 1,630,104 | 1,663,480 | +2.05% |
| **a delivered hello-world executable** | **194,272** | **210,936** | **+8.58%** |

The last row is the one that matters. Standalone executables are a stated design goal, and a shaken
hello-world is small enough that a fixed overhead weighs disproportionately: +16,664 bytes on a
194 KB binary. Two contributions, and they separate cleanly:

- **the indirect-call guard** — 39,351 `call void @rt_check_callable` across the 80 demos, one per
  indirect call site (measured in the `module-scaffold-baseline` re-record). This is emitted code,
  so it scales with the program;
- **the runtime's own growth** — `rt_type_name`'s dispatch plus one guard per accessor, compiled into
  every executable whether or not a program can reach them, since `runtime.c` is linked whole with no
  `-ffunction-sections`/`--gc-sections` (the same effect P8 and the numeric-conformance group-4 note
  record for the `rt_*` declare header).

**The remedy order, if this is ever worth paying down**, is the one design D11 named, and it is *not*
an unsafe mode — a guarantee that depends on how the program was built is not one:

1. **Emitter-side elision of the indirect-call guard.** `emit-app`/`emit-apply` already know when the
   operator is a statically-known closure (`self-app`/`known-app` skip the guard entirely today). The
   remaining sites are genuinely dynamic, but a simple type/flow pass would prove many of them —
   a variable bound to a `lambda` and never assigned, for instance.
2. **Emitter-side elision of accessor guards** where the argument is provably of the right type: a
   freshly allocated `cons` reaching `car`, the compiler's own `%record-ref` call sites.
3. **`-ffunction-sections`/`--gc-sections` on the runtime link**, which would shrink every delivered
   executable and is independent of this change — it also reclaims the numeric-conformance group-4
   cost. Probably the cheapest of the three and the widest in effect.

Nothing is filed as a follow-on: +8.58% on a hello-world is worth recording and watching, not worth
contorting a memory-safety guarantee for. Item 3 is the one to reach for first if binary size becomes
pressing, since it is not specific to this change at all.

---

## P17 — Writable artifact cache size

**Related performance issue** [#256](https://github.com/bwbensonjr/emit/issues/256).

**Status:** resolved in `fix-validation-and-release-reporting` (0.26.2).

**Symptom.** Nothing ever removes a cache entry. Measured on a developer machine after a single
`./run-all-tests.sh` plus a day's iteration: **398 files, 7.2 MB** in `~/Library/Caches/emit`.

Growth has two shapes, and only one of them is bounded:

| entry kind | size | how many | bounded by |
|---|---|---|---|
| `baked-` | ~1 MB | one per compiler binary | how often you rebuild `emit` |
| `unit-` | 8-40 KB | one per (library, compiler) | your libraries |
| `shake-` | 5-8 KB | one per (**program**, library, compiler) | the programs you build |
| `native-baked-` | 345-365 KB per profile | one set per compiler and JIT signature | compilers and profiles |
| `native-unit-` | 3 KB for `(mylib)`, 1.49 MB for `(scheme char)` per profile | one per full library unit and JIT signature | libraries and profiles |

The `baked-` entries dominate the bytes and are the ones a developer accumulates fastest —
every `make regen` or relink produces a new binary digest and orphans the last ~1 MB entry.
The `shake-` entries are the ones that grow without limit in principle, but they are small: 48
of them here total under 400 KB.

The native tier adds target- and profile-specific growth. The acceptance matrix produced 54 native
files totaling 7,688,572 bytes across nine isolated caches: three profiles each for the baked set,
`(mylib)`, and `(scheme char)`. Objects dominate that number; metadata and last-written stamps are
small. The Unicode table unit is the outlier at about 1.49 MB per profile.

**Current baseline.** On macOS 26.6.2 arm64 with LLVM 23.1.4 and libgc 8.2.12, build
`5ed345df` with `make emit`, copy the executable beside it, and append one newline byte to the
copy to give it a distinct identity. Give both binaries the same empty `EMIT_CACHE` and set
`EMIT_SHARED_CACHE` to the empty string. For each binary in first, second, first order, run
`test/modules/prog-mylib.scm` with `emit run -O0` and `emit run -O1`, then build and run it with
`emit build`. Use `--manifest test/modules/emit-libs.scm` for both commands. All invocations
produced `142`. The repeated first binary reported portable, native, and pruned-entry reuse.

| Cache files | First binary | After second binary | First binary again |
| --- | ---: | ---: | ---: |
| Baked portable | 3 / 1,718,143 bytes | 6 / 3,436,286 bytes | 6 / 3,436,286 bytes |
| Full user portable | 6 / 14,507 bytes | 12 / 29,014 bytes | 12 / 29,014 bytes |
| Pruned portable | 13 / 82,436 bytes | 26 / 164,872 bytes | 26 / 164,872 bytes |
| Native | 16 / 1,124,054 bytes | 32 / 2,248,108 bytes | 32 / 2,248,108 bytes |

**Eviction.** The 256 MiB budget counts the larger of logical size and 4 KiB per recognized file.
Oldest publication first preserves reuse across identities while the entries fit and requires
no writes on cache hits. With two compilers populating a cache seeded with 400 MiB of sparse
fixture payloads, the pressure test removed six files from the two oldest groups, reclaiming
209,715,200 logical bytes. The pruning pass reported 213,742,784 bytes charged, including new
publications observed at that point. Both invocations produced the same output. The sparse test
measures logical retention under pressure and does not estimate a startup speedup or physical
disk blocks released. Reproduce it with `bash tools/test.sh --suite artifact-cache-baked-set`.

---

## P18 — Graph-aware constant lowering has a quadratic identity memo

**Related performance issue** [#261](https://github.com/bwbensonjr/emit/issues/261).

**Status:** ☑ done (`immutable-literals-and-hot-path-sweep`, design D5; measured during `r7rs-cyclic-datum-round-trip`)

**Symptom.** `encode-const` now preserves labelled sharing and cycles by memoizing each heap
object's identity before recursively lowering its edges. The portable memo in `src/emit.ss` is an
association list searched with `assq`, so lowering a single very large tree-shaped quoted datum is
quadratic in its number of heap objects even though the emitted IR is linear.

**Measurement.** On 2026-08-19, warmed Chez-hosted `--emit-ir` runs over one ordinary quoted list
of repeated fixnums took 0.56s at 4,000 elements, 0.92s at 16,000, and 4.34s at 64,000. Startup and
the rest of the pipeline dominate the two smaller cases; the 64,000-element case exposes the
quadratic tail. The normal cyclic-datum source fixture compiled and linked through the source
driver in 2.8–3.4s, with the two library artifacts reused, so the memo is not material for current
compiler or test workloads. Keeping the simple representation is therefore deliberate, not an
unmeasured assumption.

**Why the obvious hash table still is not portable.** Emit now provides
`make-eq-hash-table`, backed by constant-time `%eq-hash`, but the compiler core runs under both
Chez and Emit. Chez exposes the equivalent facility through its own `make-eq-hashtable` API and
operation names. Calling either host's constructor directly would split the shared core; the
remaining work is a small host-neutral table interface, not a missing Emit capability.

**Fix sketch.** Add a compiler-host compatibility wrapper over Emit's `make-eq-hash-table` and
Chez's eq-hashtable, then replace the alist while keeping the memo local to one outer constant and
preserving allocate-before-fill for pairs and vectors. This is worth doing when real source
contains constants in the tens of thousands of aggregate nodes, or if self-compile profiles put
`const-memo-ref` on the hot path; neither is true today.

**Value:** low now, potentially high for generated constant tables. **Cost:** low–medium — the
identity-table substrate exists, but the compiler still needs the dual-host wrapper and memo
conversion.

**OpenSpec change:** `eq-keyed-hash-tables` supplies the Emit-side prerequisite but deliberately
does not convert the compiler memo.


**Fixed (2026-12-18, `immutable-literals-and-hot-path-sweep`, design D5).** `src/chez-host.ss` gives the Chez host
Emit's `make-eq-hash-table`, `hash-table-ref/default`, and `hash-table-set!` names, and the memo is
an eq table on both hosts. The Emit-hosted run had a second quadratic this entry did not name, in
the reader: `rd-finish` walked every datum with `rd-resolve`, which searched the path from the
root, so a long list cost O(n^2) to read. It now skips the walk when the read defined no label.
The expander's datum walks were a third cost on the Chez host, fixed with eq tables in the same
change. One quoted list of N fixnums through `--emit`:

| N | Emit before | Emit after | Chez after |
|---:|---:|---:|---:|
| 4,000 | 0.44 s | 0.05 s | 0.34 s |
| 16,000 | 4.48 s | 0.16 s | 0.38 s |
| 64,000 | 72.2 s | 0.83 s | 0.57 s |

Both hosts are now linear in the IR they write. The IR is unchanged. Numbers in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

---

## P19 — `rt_intern` scanned the whole symbol table, on every quoted symbol

**Kind:** speed · **Value:** high · **Cost:** low · **OpenSpec change:** none · ☑

`rt_intern` walked its entire table and `strcmp`'d each entry. That would be defensible if
interning happened only where a program says `string->symbol` — but `encode-const` emits a
`rt_intern` call for every **evaluation** of a quoted symbol literal, so

```scheme
(define (doc-concat? d) (and (doc? d) (eq? (doc-kind d) 'concat)))
```

interned `concat` on every call. A predicate like that in an inner loop therefore cost
O(symbols interned so far), and for any program whose *input* supplies symbols — a compiler, a
formatter, a reader — both factors grow together and the program is quadratic.

Measured in isolation, two million `eq?` comparisons against a constant:

| interned symbols | `(eq? x 'concat)` | `(eq? x kind-concat)` |
|---|---|---|
| 500 | 2.19 s | 0.00 s |
| 4000 | 15.39 s | 0.02 s |
| 8000 | 30.59 s | 0.07 s |

**Fixed** by making the table an open-addressed hash set (FNV-1a, linear probing, grown at half
load). It stays `GC_MALLOC_UNCOLLECTABLE` and scanned, so it still roots its symbols; empty
slots are 0, which no symbol can be. A hit is one hash and normally one `strcmp`.

Found while profiling `pitch`, an external formatter written in Emit: this was the single
dominant term in its whole pipeline, and removing it plus P20 and the caller-side fix for P21
made it 7–9× faster on its own corpus.

**The other half is still open, and it is P14's.** Hoisting a quoted symbol literal to a
module-level slot would remove the call rather than making it cheap — the same treatment P14-A
proposes for pairs and vectors, and the symbol case is the one that showed up in a profile
first. With the hash in place the remaining cost is a hash of a short string per evaluation,
which is small but not nothing in a tight loop.

---

## P20 — `string-set!` reallocated and copied the whole string

**Kind:** speed + memory · **Value:** high · **Cost:** low · **OpenSpec change:** none · ☑

`rt_string_set` did two O(n) things per call. It located the codepoint by scanning UTF-8 from
byte 0 — ignoring the breadcrumb index `string-ref` already uses (see P4) — and then allocated
a whole new byte buffer and copied prefix, replacement and suffix into it, even when the
replacement encodes to exactly the same width as what it replaced, which every
ASCII-for-ASCII write does.

So the ordinary idiom of filling a buffer a character at a time —

```scheme
(let ((out (make-string total)))
  ... (string-set! out i (string-ref s k)) ...)
```

— was **O(n²) in time and in allocation**, and the allocation half also fed the collector n
buffers of average size n/2. It is the idiom a program reaches for precisely to *avoid* the
quadratic of folding `string-append`, so the cost was hiding where a careful author would look
for safety.

**Fixed**: locate the codepoint the way `string-ref` does, and when `le == eo - so`, write the
encoded bytes in place and return. The byte length, the codepoint count and every byte offset
are unchanged, so the breadcrumb index stays valid and is kept rather than dropped. In-place
is sound because every string's bytes are uniquely owned: `rt_make_string` — which copies —
and `rt_string_set` itself are the only two places a buffer pointer is installed, so no two
strings can share bytes and a literal is a fresh copy like any other. The differing-width case
keeps the old reallocating path.

Found alongside P19, in the same profile: with interning fixed, this became the hottest
procedure in the program under test.

---

## P21 — An output string port is a libc `FILE`, and an unclosed one costs every later port

**Kind:** speed · **Value:** med · **Cost:** med–high · **OpenSpec change:**
`buffer-backed-string-ports` · ☑

**Status:** ☑ done (change: `buffer-backed-string-ports`, archived 2026-09-04) — the design, the
site counts, and the reasoning behind each decision are in that change's `design.md` and
`proposal.md`, at `openspec/changes/archive/2026-09-04-buffer-backed-string-ports`.

`open-output-string` **was** `open_memstream`, which is `funopen`, which is `__sfp` — and `__sfp`
walked libc's list of `FILE` objects looking for a free slot. A stream that is never closed is
never a free slot, so a program that opened string ports and dropped them without closing paid,
for each new port, a walk past every port it had ever opened.

Opening N string ports, writing ten characters to each and taking the text, as originally filed:

| ports | left open | closed |
|---|---|---|
| 20,000 | 0.68 s | 0.49 s |
| 40,000 | 1.19 s | 0.50 s |
| 80,000 | 7.09 s | 0.52 s |

Quadratic against flat, and the flat column was entirely process startup.

**A caller could avoid it** by closing a port it owns, and the program this was found in did
exactly that — a helper that opens a port, writes, takes the text and returns is unambiguously
the port's owner. That was good hygiene independent of this entry, and it took the program's
data-heavy benchmark from 19.9 s to 2.3 s. It was never the fix: a program that legitimately
holds many string ports open still hit the wall, and no R7RS program is obliged to close a port
it is finished with — the GC is supposed to be the answer. That workaround is now one way to
write the program rather than the only way it scales.

**The fix was to stop backing string ports with a `FILE`, and that is what landed.** The reason
they were one is good and is still recorded at the port table (design D1): the printer takes
one destination, so writing to a string port must be the *same* printer with a different
destination rather than a second accumulation path in Scheme. What changed is what that
destination is. `print_val` and `print_node` now take a `sink` — a tagged union of a `FILE *`
and a growable runtime-owned buffer, with `sink_putc` / `sink_puts` / `sink_write` /
`sink_printf` in place of the 62 direct stdio calls in the printer — and a string port is the
buffer arm. libc's stream list is never touched, so what opening a string port costs no longer
depends on how many are live. Two smaller alternatives were considered and rejected: a Boehm
finalizer that closes unreachable ports (finalizer ordering and cost), and closing the stream
at `get-output-string` and reopening on the next write (turns a write/read/write loop quadratic
instead).

The same program on the machine the change was implemented on, best of three — a faster machine,
so its startup cost is ~0.015 s rather than ~0.5 s and the defect showed up worse:

| ports | left open (before) | left open (after) | closed (after) |
|---|---|---|---|
| 20,000 | 0.50 s | 0.022 s | 0.022 s |
| 40,000 | 1.42 s | 0.035 s | 0.029 s |
| 80,000 | **9.14 s** | **0.042 s** | 0.039 s |

The left-open column now tracks the closed one within noise, which is the property the spec
states and `test/string-port-scaling-tests.sh` asserts as a ratio (no correctness suite can see
this defect: every port test passed while it was live). The printer stayed cost-neutral where it
had to — 200,000 mixed `display`/`write` lines, medians over five interleaved runs: stdout
0.229 s → 0.231 s, file 0.238 s → 0.240 s, string port 0.236 s → **0.152 s**. The first draft of
the conversion was *not* neutral (stdout +25%), because routing all 62 calls through the
variadic `sink_printf` added a varargs layer to the hottest path; converting the 27 calls whose
format holds no conversions into `sink_puts` / `sink_putc` — byte-identical output — recovered
it.

**Two things went away with the cost**, and they are half the value of the change. The
`open_memstream` dependency is gone, so string ports no longer rest on a POSIX extension. And
`port_memstream_state` is gone with it: `open_memstream` retained the *addresses* of its buffer
and size cells, so those could not live in the doubling port table (issue #113,
`stabilize-string-output-ports`) and needed a second, process-lifetime allocation per port. A
runtime-owned buffer has no such constraint, so the hazard is designed out rather than guarded
against, and a string port now costs one allocation instead of two.

**What did NOT go away is the retention**, and P22 records it. The proposal expected the buffer
to become collectable once the port was unreachable; it does not, and the reason is structural
rather than a matter of allocator choice. See P22.

---

## P22 — A string port's buffer is retained for the life of the process

**Related performance issue** [#262](https://github.com/bwbensonjr/emit/issues/262).

**Kind:** memory · **Value:** low–med · **Cost:** med · **OpenSpec change:**
`load-fidelity-and-port-reclamation` · ☑ — option A, landed. A dropped string port's storage is
now reclaimed; see **Resolution** at the end of this entry. The analysis below is as it stood
before the change.

A string output port's accumulated bytes are never reclaimed while the process runs. They are
`GC_MALLOC_ATOMIC` bytes hanging off the port's slot in `port_slots` (`src/runtime/runtime.c`),
and that table is `GC_MALLOC_UNCOLLECTABLE` — which Boehm defines as *scanned for pointers but
never itself collected, and scanned even when it does not appear reachable*. So the table is a
permanent strong root, slots are never freed or reused, and a buffer named from a slot is
pinned until exit. A program that opens many string ports holds every byte it ever wrote to one.

This is not a regression. Before `buffer-backed-string-ports` the same bytes leaked harder: the
memstream buffer was `malloc`'d *outside* the GC heap and never freed, alongside a second
`GC_MALLOC_UNCOLLECTABLE` allocation per port for the memstream's cells. That change deleted one
of the two allocations and moved the survivor into the GC heap. It did not, and could not,
reclaim it — which is why this is its own entry rather than a footnote to P21.

**The obstacle is that the runtime cannot see a port die.** A Scheme port record holds its
handle as a *fixnum* in field 0 (the layout contract in `src/prelude.scm`), so there is no GC
edge from any Scheme object to the buffer. The collector therefore learns nothing about the
port's reachability, and the owner of the storage has no signal to act on. Reclamation needs one
of:

- **A. Hang the storage off the port record.** Give the buffer a real Scheme-side referent — the
  output port's record has two fields (`buf`, `pos`) that only input ports use — and pass the
  record rather than the handle to `%port-get-output-string` and `%set-current-output!`. Then the
  buffer dies with the record and no finalizer is involved. This is the clean answer and the
  reason it was out of scope: it changes `src/prelude.scm`, which is baked into the compiler as
  `*prelude-source*`, so it crosses the regen barrier and widens a change that was otherwise
  `runtime.c`-only.
- **B. A Boehm finalizer on the port record**, clearing the slot when the record dies. Cheaper to
  write and worse on every other axis: P21 rejected finalizers for ordering and cost, the
  registration needs a record the runtime only sees on a port-*directed* write (a port written
  only through `current-output-port` never presents one), and it buys the same result as A with a
  weaker guarantee.
- **C. Free at `close-port`.** Rejected outright, not deferred: `get-output-string` after
  `close-port` is documented, tested, and the natural write-then-close-then-collect idiom.

**Value is low–med and deliberately so.** The retained bytes are bounded by what a program
actually wrote to string ports, which for a formatter or compiler is a fraction of its input, and
nothing about it is quadratic — this is the flat-cost half of what P21 was. It becomes worth
paying for if a long-running process (the REPL host, a server) accumulates string-port text
across a session, since that is the shape where "until exit" stops being a bound. Sequence it
behind or alongside A: hanging storage off the record is the same prelude change either way.

**Resolution — option A, with the table entry made weak** (change
`load-fidelity-and-port-reclamation`, design D6). `open-output-string` stores the port's
storage object in the record's otherwise unused `buf` field, obtained from the new primitive
`%port-output-storage`. That gives the collector the edge it lacked: the storage is reachable
exactly as long as the port record is. The same call turns the port table's entry for that
handle *weak*: the slot holds the storage pointer hidden (`GC_HIDE_POINTER`) with a disappearing
link registered on it, so the collector clears the slot when the record and its storage die and
the table no longer roots anything. A cleared slot goes on a free list, and an allocation that
finds the table full sweeps cleared slots before it grows, so handles are reused and the table
stays bounded by the ports alive at once rather than ever opened.

Nothing about the record's handle changed — it is still a fixnum, and the printer, `port_sink`,
`current-output-port`, and `get-output-string` all still find the storage through the table. A
stale handle cannot reach a reused slot because a handle outlives its slot only if its record
does, and a live record keeps its storage, and so its slot, alive. A string port that is closed
but still reachable keeps its text (`get-output-string` after `close-port` still works — option
C stays rejected), and the current output port is reachable through the parameter, so it keeps
its text across collections. A runtime driven by a prelude that never calls
`%port-output-storage` — the seed compiler during `make regen` — keeps the old strong entries,
which is the old behavior rather than a dangling one.

Peak resident size of a program that writes 256 KB to each of N string ports and keeps none of
them, arm64 darwin, best of three:

| dropped ports | before (0.21.2) | after (0.22.0) |
|---|---|---|
| 100 | 34.4 MB | 4.3 MB |
| 400 | 115.3 MB | 4.9 MB |
| 1,600 | not measured | 4.3 MB |

Before, each dropped port added its 256 KB. After, the peak is the process's own footprint and
does not depend on how many ports the program dropped.

`test/string-port-retention-tests.sh` (suite `string-port-retention-p22-native`, full profile)
pins the shape: 4x the dropped ports must peak within 2x, against a control that keeps its ports
and must peak at least 4x above.

---

## P23 — The REPL materializes every manifest library at startup, imported or not

**Related performance issue** [#253](https://github.com/bwbensonjr/emit/issues/253).

**Kind:** startup speed · **Value:** **high** · **Cost:** low–med · **OpenSpec change:**
`defer-manifest-library-init` (fix 1, landed) · ☐ — **fix 1 is done and measured below**; the
item stays open on fixes 2 and 3, which are what remains of REPL startup.

`reduce-startup-literal-and-tensor-costs` addresses the data representation in fix 3.
The `(scheme char)` native object falls from about 1.11 MB to 315 KB, and the `(emit char)`
object from 533 KB to 92 KB. Numeric table rows are static; only the bounded category
vocabulary needs interning. See the [Unicode measurements](../openspec/changes/archive/2026-12-29-reduce-startup-literal-and-tensor-costs/measurements.md#unicode-import-smoke-comparison).

**Symptom.** `emit repl` in this repository takes **2.21 s** to reach a usable prompt, and
**1.82 s** of that is a single library the session never imports. Measured arm64 darwin, best of
five, `HEAD` = a68046e, one trivial form on stdin, warm cache throughout:

| case | wall | `map` bound? |
|---|---|---|
| `emit repl`, manifest, prelude | **2.21 s** | yes |
| `emit repl`, manifest minus `(scheme char)`, prelude | **0.39 s** | yes |
| `emit repl`, no manifest, prelude | 0.34 s | yes |
| `emit repl`, manifest, `--no-prelude` | 0.07 s | no |
| `emit repl`, no manifest, `--no-prelude` | 0.01 s | no |

Row 1 against row 2 is the item: **deleting one manifest entry a session never mentions is worth
1.82 s, an 82% cut**, and the session it leaves behind is observably identical for any form that
does not `(import (scheme char))`. The other eight preloaded libraries cost 0.05 s *together*
(row 2 against row 3), so this is not "the manifest is big" — it is one library.

**Cause — eager `__init`, which defeats ORC's laziness.** `preload_libraries`
(`src/emit.cpp:1988`, called from the REPL at `src/emit.cpp:2289`) walks every manifest entry
and, for each, calls `add_ir` then `run_init`. `add_ir` alone would be nearly free in JIT terms:
ORC materializes lazily at lookup, so a module that is added and never referenced is never
code-generated. `run_init` (`src/emit.cpp:1908`) is the lookup — it resolves the unit's `__init`
symbol through `jit_lookup` (`src/emit.cpp:227`), which forces the whole module through the
transform and codegen layers *now*, at startup, for a library the session may never touch. The
comment at the call site names the eagerness ("The REPL preloads EAGERLY, so a manifest entry
the session never imports still reaches this") in the context of a typo'd path aborting startup;
the cost is the same mechanism seen on the clock instead of on an error path.

**Why `(scheme char)` and nothing else.** It is the Unicode tables, and it is an outlier by two
orders of magnitude — 198,981 B of source (`lib/scheme/char.sld` plus the generated
`lib/scheme/char-data.scm`) lowering to **4,061,923 B** of IR:

| unit | cached IR |
|---|---|
| `scheme.char` | **4,061,923 B** |
| the whole baked set (`emit.internal` + `scheme.base`) | 1,117,015 B |
| `scheme.read` — the largest of the rest | 38,678 B |

So one manifest entry is 3.6x the entire standard library and 105x the next-largest unit. The
`__init` that eager preload forces is codegen over all of it.

**It is codegen, not the optimizer.** The JIT profile barely moves it, which rules out P13's
transform as the lever:

| profile | wall | transform | materialize |
|---|---|---|---|
| `-O0` | 2.09 s | 0.0 ms | 1963 ms |
| `-O1` (default) | 2.23 s | 137 ms | 1986 ms |
| `-O2` | 2.32 s | 207 ms | 2036 ms |

Removing `(scheme char)` takes the materialize bucket from 1952 ms to 259 ms in the same
measurement, so ~1.69 s of the 1.82 s is ORC object generation and the remaining ~0.13 s is
LLVM's parse of the 4 MB of IR text in `add_ir`.

### Outcome of fix 1 (change: `defer-manifest-library-init`)

A manifest library's `__init` now runs at the first import that needs it. Registration stays
eager, so the set of importable libraries — and of libraries that failed to load — is still
fixed before the first prompt, and the session is the same open world it was. Measured the
same way as above, best of five, warm cache:

| invocation | before | after | delta |
|---|---|---|---|
| `emit repl`, repo manifest | 2.20 s | **0.42 s** | **−81%** |
| `emit repl`, no manifest | 0.33 s | 0.36 s | unchanged |
| `emit repl --no-prelude` | 0.07 s | 0.06 s | unchanged |

The session metric line says it more precisely than the clock: `12/12 modules` became
**`3/12 modules`**. Twelve modules are still added to the JIT; three are materialized. ORC was
always willing to defer the other nine — `run_init`'s symbol lookup was the only thing forcing
them, which is why the fix is a deletion rather than a mechanism.

**The work moved; it did not disappear.** A session that does `(import (scheme char))` pays the
same ~1.8 s at that import (`4/12 modules, materialize 2036ms`). That is the honest shape of
this fix: it removes work the session never asked for and does nothing for work it did. Fix 3
below is now the more interesting of the two that remain, because `(scheme char)`'s 20x
source→IR expansion *is* that remaining 1.8 s, and shrinking it would help the AOT path and P8's
size axis at the same time.

**What did not change, checked rather than assumed.** stdout is byte-identical at every
verbosity and under both dump flags, and `--dump-all`'s 2,686,855 bytes of library stage dumps
are unchanged — the surface P3's cache regression broke, and the reason that comparison was made
at all. The verbose narration gains one `initialize library <name>` line per initialization, and
the module counter now reports materialization truthfully; nothing else moved.

**One thing the change taught about the regen budget.** `src/repl-core.ss` is a compiler source
but sits *outside* the fixed point — it enters only `embed-repl.scm`, emitted in stage 3 — so
editing it converges at iteration 1 and rewrites only `bootstrap/embed-repl.ll`. Two runs took
216 s and 217 s, not the ~5 min `CLAUDE.md`'s post-edit row predicts for a `CORE_FLAT` edit. The
second of those runs also confirmed, by byte-comparison, that a layout-only reformat of that file
emits identical IR.

**Fix sketch, in the order they should be considered.**

1. **Defer the `__init` to first import.** ☑ **Landed** (change:
   `defer-manifest-library-init`) — see the outcome above for what it measured. Every manifest
   module is still added at startup, which is what makes an interactive `(import (L))`
   resolvable at all; only the `__init` waits. The hazard was **initialization order** — a
   member's initializer reads globals defined by the members it imports — and it was settled by
   reusing `run-closure-order`, the topological closure the `emit run` command already orders a program's
   inits with, so the two paths cannot drift. The prompt's import also had to be split into
   resolve-then-commit (`src/repl-core.ss`, mode 3's import arm and mode 6), so that a library
   whose body raises binds none of its names.
2. **Cache object code, not IR text.** This is the `.bc`/`.o` half P3 named and deferred as worth
   only ~0.30 s. It is worth more than that now and it is what is left after (1): the residual
   0.34 s no-manifest start is 0.27 s of baked-set materialization (the two `register baked
   library` lines, ~200 ms and ~180 ms across per-phase profiles) above a 0.07 s floor. (1) makes
   startup independent of the manifest; (2) is what shortens the part no session can avoid.
3. **Shrink `(scheme char)`'s IR.** A 20x source→IR expansion on what is fundamentally static
   table data suggests the tables are emitted as initialization *code* rather than as constant
   data. This is P14's shape (an aggregate constant rebuilt at every evaluation) at an unusual
   size, it would help the AOT path and P8's binary-size axis as well as this one, and it is the
   only one of the three that reduces the work rather than moving it.

(1) and (3) are independent and compose; (2) should follow (1), since deferring changes which
modules a typical session materializes at all.

**One hazard, from P3's own lesson.** A deferred `__init` is exactly the kind of change that
preserves every value while altering an observable — narration order, `--dump-all`'s stage
headers, the `[N/M modules]` session line. P3's cache regression was caught only by a pre-existing
dump test; test this one on "every observable is the same", not on "the answer is the same".

**How to measure it.** There is no dedicated profiler and none is needed: the path's narration is
already per-phase, and it is emitted as the work happens, so timestamping stderr turns it into a
profile with no code change —

```sh
echo '(+ 1 2)' | EMIT_VERBOSITY=verbose build/emit repl 2>&1 >/dev/null \
  | awk '{ cmd="date +%s.%N"; cmd | getline now; close(cmd);
           if (prev) printf "%7.0f ms  %s\n", (now-prev)*1000, $0; prev=now }'
```

Each delta is the work *between* two narration lines, so a library's cost is charged to the line
after it. `EMIT_VERBOSITY=verbose`'s closing `repl -> session` line gives the aggregate
(transform / materialize / execute, plus `added`/`transformed` module counts from
`src/emit.cpp:2330`), and `-O0`/`-O1`/`-O2` separate the optimizer from codegen. What the
narration does *not* time is the pre-JIT phases — manifest resolution, cache reads, `add_ir`'s IR
parse — which is why the parse figure above is a subtraction rather than a reading; `samply` is
the tool if that ever needs attribution.

**A measurement trap worth recording, since P3 fell into the sibling of it.** The obvious way to
run the row-2 experiment — copy the manifest somewhere and delete a line — is wrong: a manifest's
`(source ...)` paths resolve relative to the manifest, so a copy in a scratch directory fails to
read every library and produces a *fast* session with no libraries at all, which looks exactly
like the win being measured. It reported 0.34 s, 0.05 s off the true answer, with eight
`error: cannot read library source` lines scrolling past above the number. Rewrite the paths to
absolute, and check the run is clean of `error:` before believing its clock.

### Native-object cache baseline

The `native-library-object-cache` change started from the following single-run baseline on
2026-09-18: arm64 macOS 26.6.2, LLVM 22.1.4, `HEAD` = 39abbad. Each workload used its own empty
`EMIT_CACHE`; the warm row immediately repeated the run against the populated portable IR cache.
The first-import row is a fresh `emit repl` process after warming every portable manifest entry.
Its wall time therefore includes startup and the requested import's dependency closure, while its
transform and materialize columns cover exactly the modules forced during that session.

`compile` is Scheme source-to-IR work reported by `emit run`. `IR parse` is the host's `admit`
bucket: parsing the complete LLVM IR text and adding its modules to ORC. `transform` is the selected
per-module optimization pipeline, and `materialize` is the remainder of ORC lookup, principally
native object generation and linking. A dash means the REPL summary did not expose that phase
separately; it remains included in wall time. Times are milliseconds except wall time, which is
seconds.

| workload | profile | cache/use | compile | IR parse | transform | materialize | wall |
|---|---:|---|---:|---:|---:|---:|---:|
| baked set | O0 | empty portable | 338.7 | 17.1 | 0.0 | 282.0 | 1.10 |
| baked set | O0 | warm IR | 47.9 | 11.9 | 0.0 | 227.5 | 0.30 |
| baked set | O0 | first import | - | - | 0.0 | 239.5 | 0.31 |
| baked set | O1 | empty portable | 328.3 | 11.4 | 72.4 | 236.0 | 0.66 |
| baked set | O1 | warm IR | 48.8 | 11.4 | 57.8 | 233.0 | 0.36 |
| baked set | O1 | first import | - | - | 61.1 | 246.3 | 0.37 |
| baked set | O2 | empty portable | 339.7 | 11.6 | 98.8 | 230.7 | 0.69 |
| baked set | O2 | warm IR | 48.5 | 11.5 | 92.0 | 232.2 | 0.40 |
| baked set | O2 | first import | - | - | 95.7 | 244.7 | 0.40 |
| `(mylib)` | O0 | empty portable | 306.0 | 11.5 | 0.0 | 224.9 | 0.56 |
| `(mylib)` | O0 | warm IR | 48.5 | 11.5 | 0.0 | 224.1 | 0.30 |
| `(mylib)` | O0 | first import | - | - | 0.0 | 228.9 | 0.30 |
| `(mylib)` | O1 | empty portable | 338.2 | 11.5 | 56.5 | 232.8 | 0.65 |
| `(mylib)` | O1 | warm IR | 48.7 | 11.7 | 56.4 | 236.2 | 0.36 |
| `(mylib)` | O1 | first import | - | - | 57.5 | 233.3 | 0.36 |
| `(mylib)` | O2 | empty portable | 342.1 | 11.6 | 92.1 | 237.7 | 0.69 |
| `(mylib)` | O2 | warm IR | 49.7 | 11.3 | 90.9 | 232.4 | 0.39 |
| `(mylib)` | O2 | first import | - | - | 90.3 | 233.5 | 0.39 |
| `(scheme char)` | O0 | empty portable | 13431.5 | 48.9 | 0.0 | 2051.3 | 15.56 |
| `(scheme char)` | O0 | warm IR | 130.3 | 46.7 | 0.0 | 2047.1 | 2.24 |
| `(scheme char)` | O0 | first import | - | - | 0.0 | 2101.2 | 2.22 |
| `(scheme char)` | O1 | empty portable | 14184.8 | 47.5 | 138.0 | 2097.5 | 16.48 |
| `(scheme char)` | O1 | warm IR | 134.2 | 47.5 | 135.7 | 2101.3 | 2.44 |
| `(scheme char)` | O1 | first import | - | - | 138.1 | 2075.9 | 2.33 |
| `(scheme char)` | O2 | empty portable | 14033.1 | 47.1 | 202.0 | 2081.0 | 16.38 |
| `(scheme char)` | O2 | warm IR | 133.7 | 48.2 | 202.4 | 2055.4 | 2.46 |
| `(scheme char)` | O2 | first import | - | - | 234.6 | 2178.8 | 2.54 |

This baseline keeps source compilation visible rather than conflating it with backend cost. The
native tier's target is the warm rows: remove library IR parsing, transform, and object generation
while retaining only object admission/linking and unchanged program execution.

**Native result.** The same machine and workloads after the change used `emit run --emit` to warm
portable IR without invoking the JIT, followed by one cold-native execution, one warm-native
execution, and a warm first-import REPL process. This isolates native generation from Scheme
source compilation. `load` is object validation and ORC admission; object bytes include the baked
set plus the named ordinary library where applicable.

| workload | profile | use | transform | materialize | load | object bytes | wall |
|---|---:|---|---:|---:|---:|---:|---:|
| baked set | O0 | cold native | 0.0 | 238.3 | 0.0 | 344800 | 0.32 |
| baked set | O0 | warm native | 0.0 | 9.8 | 2.9 | 344800 | 0.08 |
| baked set | O0 | first import | 0.0 | 9.9 | 2.9 | 344800 | 0.07 |
| baked set | O1 | cold native | 58.4 | 243.9 | 0.0 | 364760 | 0.38 |
| baked set | O1 | warm native | 1.0 | 9.3 | 3.0 | 364760 | 0.08 |
| baked set | O1 | first import | 0.7 | 9.3 | 3.1 | 364760 | 0.07 |
| baked set | O2 | cold native | 94.8 | 245.4 | 0.0 | 363008 | 0.42 |
| baked set | O2 | warm native | 1.2 | 9.6 | 3.1 | 363008 | 0.08 |
| baked set | O2 | first import | 0.9 | 9.2 | 3.0 | 363008 | 0.07 |
| `(mylib)` | O0 | cold native | 0.0 | 238.5 | 0.0 | 347904 | 0.32 |
| `(mylib)` | O0 | warm native | 0.0 | 9.0 | 3.1 | 347904 | 0.08 |
| `(mylib)` | O0 | first import | 0.0 | 9.0 | 2.9 | 347904 | 0.07 |
| `(mylib)` | O1 | cold native | 59.2 | 246.7 | 0.0 | 367936 | 0.39 |
| `(mylib)` | O1 | warm native | 0.5 | 9.4 | 3.0 | 367936 | 0.08 |
| `(mylib)` | O1 | first import | 0.5 | 8.8 | 3.1 | 367936 | 0.08 |
| `(mylib)` | O2 | cold native | 93.8 | 244.8 | 0.0 | 366184 | 0.42 |
| `(mylib)` | O2 | warm native | 0.6 | 8.8 | 3.0 | 366184 | 0.08 |
| `(mylib)` | O2 | first import | 0.5 | 8.5 | 3.0 | 366184 | 0.08 |
| `(scheme char)` | O0 | cold native | 0.0 | 2061.0 | 0.0 | 1828664 | 2.28 |
| `(scheme char)` | O0 | warm native | 0.0 | 11.4 | 13.5 | 1828664 | 0.19 |
| `(scheme char)` | O0 | first import | 0.0 | 11.7 | 13.9 | 1828664 | 0.12 |
| `(scheme char)` | O1 | cold native | 141.2 | 2077.8 | 0.0 | 1850152 | 2.44 |
| `(scheme char)` | O1 | warm native | 0.6 | 12.1 | 13.7 | 1850152 | 0.20 |
| `(scheme char)` | O1 | first import | 0.5 | 11.4 | 14.2 | 1850152 | 0.12 |
| `(scheme char)` | O2 | cold native | 193.0 | 2075.0 | 0.0 | 1849104 | 2.48 |
| `(scheme char)` | O2 | warm native | 0.6 | 11.5 | 13.6 | 1849104 | 0.19 |
| `(scheme char)` | O2 | first import | 0.5 | 11.5 | 14.3 | 1849104 | 0.12 |

Warm baked and small-library executions fall from 0.30-0.40 seconds to 0.08 seconds. Warm
`(scheme char)` falls from 2.24-2.46 seconds to 0.19-0.20 seconds, and its first import falls from
2.22-2.54 seconds to 0.12 seconds. The cold-native rows intentionally retain the old backend cost:
they generate exactly the object the next process reuses.

**LLVM compatibility matrix.** The focused signature, capture, admission, and native-cache suites
were run where the required toolchain and operating system were available. Unavailable legs are
recorded as unavailable, not passing:

| platform | LLVM 19 minimum | current supported LLVM 22.1.4 |
|---|---|---|
| arm64 macOS 26.6.2 | unavailable: LLVM 19 is not installed | pass |
| Linux | unavailable: no Linux runner in this workspace | unavailable: no Linux runner in this workspace |

The adapter uses APIs with the same public signatures across LLVM 19-22: `ObjectCache`,
`setCompileFunctionCreator`, `ConcurrentIRCompiler`, and `addObjectFile`. The unavailable legs
remain explicit release-matrix work rather than inferred successes.

---

## P24 — Validation repeats setup and coverage across local and CI runs

**Related performance issues** [#267](https://github.com/bwbensonjr/emit/issues/267), [#266](https://github.com/bwbensonjr/emit/issues/266).

**Kind:** developer feedback and CI build time · **Value:** high · **Cost:** med · **OpenSpec change:** `streamline-build-and-test` · ☐

**Symptom.** At baseline commit `a6238520b38551b1042e9f35a5768e0bcdd29d36`, the full Chez-free native runner executed 53 suites in **2466 s (41:06)** with LLVM 23.1.2 and no Chez. The archived suite log records 0 failures. Six suites account for most elapsed time: R7RS sections, library partition, upstream SRFIs, import sets, installed layout, and binding contexts. The design investigation separately measured three direct Chez unit suites at 0.12, 0.18, and 0.22 s. The two classes of feedback have very different cost and should not be one unconditional developer obligation.

The release tag workflow recorded 144 minutes elapsed, with 755 aggregate compatibility provisioning minutes and 277 aggregate native build/test minutes. Those are sums across jobs, not one wall-clock test duration. A cold Linux archive job also built the same LLVM 23 recipe as the compatibility job. Existing ref-scoped caches help but do not guarantee a reusable trusted toolchain on cold refs.

**Cause.** `run-all-tests.sh` and `run-dev-tests.sh` group native integration, direct compiler units, cross-host checks, and source/bootstrap proof into broad aggregates. CI repeats every native suite across ten cells. Build-mutating tests share the checkout today, which prevents safely running them all in parallel. CI cold provisioning and test execution have historically been discussed as one wait despite being separate costs.

**Possible fix.** The `streamline-build-and-test` change introduces one versioned registry for the legacy assertions, selectable profiles, and an inspectable change classifier. First establish the exact suite/assertion inventory and repeatable baseline. Then route ordinary edits to the smallest claim-appropriate profile, isolate mutating suites before bounded scheduling, provision the four maintained LLVM/platform combinations through verified reusable artifacts, and retain equal-coverage full-run measurements. Keep source consistency, source units, and independent-host evidence as distinct claims. Do not call a profile reduction a speedup of unchanged coverage.

**Measurement limits and acceptance.** The 2466-second historical log does not preserve machine model, cache state, queue delay, or dependency provisioning time. Those values are unknown, not zero. The release run's job-aggregate minutes overlap and cannot be directly compared with local test execution. [docs/VALIDATION-BASELINE.md](VALIDATION-BASELINE.md) gives the isolated snapshot procedure and requires separate queue, provisioning, build, and test figures; the exact assertion inventory is [docs/VALIDATION-COVERAGE.md](VALIDATION-COVERAGE.md) and [tools/test-registry.json](../tools/test-registry.json). Acceptance needs paired same-machine samples for compiler, runtime, native-host, and prose edits, plus at least two equal-coverage full runs before and after. Report median and range, actual invocation counts only when observable, and any unmet equal-coverage target. No before/after speedup is claimed by this baseline entry.

**Controlled local result (2026-10-18).** With initially empty writable caches,
two legacy full-native samples passed all 53 suites in 977.047 and 960.798 s;
two new samples passed the same inventory in 675.108 and 675.300 s of worker
execution. Median test time falls from 968.9225 to 675.204 s (30.31%), with
nonoverlapping sample ranges. Builds remain separate (3.824-4.084 s), and local
queue/provisioning are not applicable. The earlier ambient-cache samples are
excluded. This establishes a local equal-coverage improvement, while integrated
CI acceptance and detailed compiler invocation measurements remain open. See
[the acceptance record](VALIDATION-RESULTS.md) for revisions, cache-policy
differences, full wall times, and retained raw reports.

**October CPU/setup cost.** The same controlled runs use 939.085 s median
user+system CPU in the legacy harness versus 1,296.305 s in the new harness
(38.04% more), despite shorter elapsed feedback. Parallelism and per-suite
checkout/cache isolation trade CPU and copying for wall time and correctness.
Do not count the local wall-time result as an aggregate CPU saving. Prioritize
measured immutable setup reuse before adding workers; keep PREFIX/VERSION,
cache invalidation, error, and recovery fixtures isolated. The present evidence
does not apportion that CPU increase between copying, cold caches, extra seed
targets, and subprocess scheduling, so profile those separately before choosing
the next optimization.

**Cold-seeding overlap (#266).** The paired November 2 runs built four identical
LLVM identities twice. The two preparation matrices spent 20,461 and 19,571
aggregate seconds resolving, provisioning, and packing dependencies. In the
December 11 control, the two source builds were for different macOS LLVM
majors. Source Compatibility now owns automatic preparation for `main` pushes.
A later run can restore a verified exact-identity bundle after that producer
succeeds. The standalone workflow still refreshes on its schedule or manual
dispatch. The cold fixture exercised the source fallback, same-run transfer,
and later trusted reuse. [Validation evidence](VALIDATION-RESULTS.md#cold-ci-toolchain-preparation-266).

**Full-native setup cost (2026-12-25, #267).** Two full copies and two copy-on-write
samples on ARM64 macOS used LLVM/clang 23.1.4, three workers, and initially empty
private caches. All four passed the same 89 suites and 90 coverage labels and
recorded 1,749 explicit success markers. Linux passed the representative suites
using the full-copy fallback. [Validation evidence](VALIDATION-RESULTS.md#full-profile-copy-on-write-comparison).

| Measured cost (seconds) | Full copies | Directory clones |
| --- | ---: | ---: |
| Aggregate user CPU | 1,503.093 to 1,539.681 | 1,509.557 to 1,522.851 |
| Aggregate system CPU | 330.046 to 341.839 | 254.500 to 259.668 |
| Aggregate CPU | 1,844.932 to 1,869.727 | 1,764.057 to 1,782.519 |
| Invocation wall | 552.580 to 569.277 | 523.677 to 524.103 |
| Seed build wall | 4.323 to 4.485 | 4.348 to 4.489 |
| Suite workspace setup sum | 100.223 to 103.848 | 12.606 to 12.843 |
| Suite command sum | 1,498.918 to 1,554.425 | 1,507.939 to 1,509.310 |
| Suite workspace cleanup sum | 28.158 to 28.239 | 23.239 to 23.825 |

Median aggregate CPU fell 4.5%, mostly in system time, and median wall time
fell 6.6%. The workspace setup sum fell 87.5%. Seed build, command timings,
cache conditions, and coverage support attributing the savings to reduced
workspace setup. The seed digest and checkout comparisons passed.

**CI native-matrix time (2026-12-19, `ci-time-and-large-body-compile`, #276).** On the 0.23.0
release pull request (run 50353437774) each of the four native cells spent 2,896 to 3,638 s of
serial suite time, and `expansion-depth` alone took 580 to 710 s of it. That suite now sizes its
fixture by the depth limit, and the compiler fix of P28 removes almost all of its `run` and `build`
cost; its REPL leg, about 8 s at the new size, is what remains. The R7RS surface probe compiles
about 141 batches instead of 549 programs, and `verification` runs its source and proof parts in
parallel. Matching `--jobs` to runner cores with longest-first scheduling, and the macOS runner
queueing, stay on #276 until a CI run measures them.

**Worker counts and longest-first order (2026-12-20, `expand-registration-and-ci-scheduling`,
0.23.2, #276).** The runner now starts suites longest first from `tools/test-durations.json`, so
`complete-upstream-srfi-suites` (300 to 450 s at 2 workers) never starts last. Each count was
measured on release pull request #279, profile `full` in every cell, against the 0.23.1 release
pull request at 2 workers (run 50572681964). Test time per cell:

| cell | 2 workers | 4 workers | 3 workers |
|---|---:|---:|---:|
| `ubuntu-24.04`/LLVM 22 | 1,578 s, 1,282 s | 1,240 s | 1,048 s, 1,320 s |
| `ubuntu-24.04`/LLVM 23 | 983 s, 1,550 s | 1,227 s | 1,063 s, 840 s |
| `macos-15`/LLVM 22 | 1,220 s | | 963 s, 978 s, 912 s, 1,089 s |
| `macos-15`/LLVM 23 | 1,119 s | | 909 s, 935 s, 1,041 s, 899 s |

- **macOS** runs 3 workers, one per core. Contention raises each suite's time about 20%, and the
  cells' mean test time still falls 19% on LLVM 22 and 15% on LLVM 23.
- **Ubuntu** runs 3. On its 4-vCPU runner, 4 workers made each suite about 2.5 times slower, so 4
  did less work at once than 2. Over two runs at 3, both cells' mean test time beat their mean
  over two runs at 2, by 17% on LLVM 22 and 25% on LLVM 23.
- **Ubuntu noise:** the same cell at the same count took 983 s in one run and 1,550 s in another,
  so the decision compares means, not single runs. Remeasure with several runs per count
  before changing it again.

macOS queueing is GitHub capacity, outside this repository. Running full regression on LLVM 22
for every pull request, not only release pull requests, was declined. Numbers in
`openspec/changes/archive/2026-12-20-expand-registration-and-ci-scheduling/measurements.md`.

## P25: Malt object traversal and writer retention

**Related performance issue** [#260](https://github.com/bwbensonjr/emit/issues/260).

**OpenSpec changes:** `improve-writer-performance` isolates generic writer costs;
`reduce-startup-literal-and-tensor-costs` reduces traversal dispatch. Fixed-arity calls
through stable library-local bindings bypass the closure code-pointer load while retaining
the callable check. The registered renderer remains reachable through its type descriptor.
See [Malt traversal and retained renderer code](../openspec/changes/archive/2026-12-29-reduce-startup-literal-and-tensor-costs/measurements.md#malt-traversal-and-retained-renderer-code)
for the separate CPU, allocation, and link-map comparisons. The original measurements
below come from the combined custom-writer and tensor-object implementation.

Malt moved to the [emit-packages](https://github.com/bwbensonjr/emit-packages) collection after these measurements; its
library paths below are now under that repository's `lib/`, and the measurement
notes are in its `packages/malt/docs/MALT-MEASUREMENTS.md`.

The 2026-11-17 comparison in Malt's measurement notes holds the
original 95-assertion core workload fixed: its executable grows from 210,136 to
228,248 bytes, an 18,112-byte (8.6%) increase. The seeded XOR workload grows from
172,432 to 174,688 bytes (1.3%), with median process CPU increasing from 0.844447
to 0.897120 seconds (6.2%). Each figure uses three alternating executions,
AOT `-O2 -flto`, on macOS arm64 with LLVM 23.1.4. Observed resident memory is
unchanged at roughly 3 MB; that coarse process measurement does not establish
unchanged allocation volume. The expanded core acceptance tests are excluded
from this size comparison.

Tensor axes now allocate a record around vector storage in
`lib/malt/learner/tensors.sld`; `tensor-storage`, `tref`, `tlen`, and the variadic
`tmap` also mediate access to both object and raw-vector inputs. This adds a
known allocation and dispatch mechanism to repeated training traversal.
`map*` and gradient construction in `autodiff.sld` preserve container kinds.
Per-type writer registration retains the rendering closures and their shared
formatting parameter; the larger core exercises a much broader library surface
than XOR. These are plausible sources of the observed costs, not a profile
establishing which one dominates. The native atomic-print fast path avoids
allocating printer contexts for ordinary atoms, and a minimal no-Malt control
does not grow, so optimizing all printing indiscriminately is not justified.

A follow-up should measure allocation counts and retained symbol sizes for
these exact workloads, then try specialized object/raw-vector traversal and
known-accessor inlining before changing representation. If renderer reachability
dominates size, reduce closure dependencies while preserving callbacks for
values escaping into automatic output. Keep distinct tensor identity, shallow
conversion, raw-vector interoperability, and identical gradients; removing
writers or reverting to indistinguishable vectors would discard the behavior
this change supplies. Re-run seeded XOR and the fixed core fixture with size,
CPU, and allocation measurements after each candidate.

Sequence this after the tensor API settles. P6's known-call work is already
available to exploit, and P21's output-port correction is already present.
P11's runtime compilation cache would improve build time, not the measured
training CPU, so it is independent. This small optional-library cost does not
justify blocking general custom writers or adding Malt-specific runtime tags.

The 2026-11-18 [writer investigation](performance/writer-report.md) compares the
same program/library IR against released and optimized runtime snapshots. Bounded
outermost traversal reuse removes repeated graph-bookkeeping allocation and cuts
ordinary small-list renderer CPU by about 49.5% in each of two ten-pair sessions.
Seeded XOR process CPU changes by +0.03% and +0.72%, with identical predictions
and loss. This does not recover or attribute the earlier combined training
slowdown; the tensor traversal and retained-renderer questions above remain.

Generic callback costs also remain distinct from numerical traversal. An
eight-level native callback fixture still requests 23 objects/1,584 printer bytes
per render, versus 24/1,664 before; the actual Scheme adapter additionally creates
its recursive-rendering closure. Mode-symbol caching gave mixed results and was
rejected. A nesting-depth pool might remove independent traversal-context
allocations, but would add cache lifetime and retained-memory policy beyond the
one outermost context. Revisit it for a demonstrated callback-heavy application,
with the existing depth, allocation, saved-handle, and unwind fixtures; do not
reuse escaped invocation identities or treat fewer allocations as measured
latency improvement.

## P26 — An explicit port costs every textual input call a rest list

**Related performance issue** [#259](https://github.com/bwbensonjr/emit/issues/259).

**Status:** ☑ done (`immutable-literals-and-hot-path-sweep`, design D7; found implementing `add-srfi-132-and-default-input-port`, issue #214)

**Symptom.** R7RS makes the port of `read-char`, `peek-char`, `read-line`, `read-string`, and
`read` optional, so `src/prelude.scm` now defines each with a rest parameter
(`(define (read-char . port) ...)`) resolved by the private `%input-port-arg`. Code that passes the
port explicitly, which is every parser loop (pitch's reader calls `peek-char`/`read-char` per
character), got slower per call, although its behavior is unchanged.

**Measured cost.** A 10,000,000-iteration `read-char` loop over a 10 MB string port, built with
`emit build`, macOS arm64, LLVM 23.1.4, five alternating runs each:

| | real |
|---|---|
| explicit port, fixed arity (0.13.0) | **0.22 s** |
| explicit port, rest parameter (this change) | **0.38 s** |
| no port, `parameterize`d `current-input-port` (this change) | **0.35 s** |

About **16 ns per call**, +73% on a loop that does nothing else. A control loop of `string-ref`
over the same string measured 0.03 s under both compilers, so the delta is the procedure, not the
toolchain. A user-level reproduction under one compiler isolates it: a fixed-arity procedure ran
10M calls in 0.04 s, the same body behind a rest parameter in 0.21 s, and adding the
`%input-port-arg` helper call 0.22 s. The cost is the rest list, not the helper.

**Cause.** P9's `variadic-min-arity-fast-entry` makes a call at exactly the minimum arity bind the
rest parameter to `()` without `rt_build_rest`. That is the port-less call, and its remaining
cost is the helper call plus the parameter lookup in `(current-input-port)`. A call *above* the
minimum, the explicit-port call, takes the ordinary entry, which builds and heap-allocates a
one-pair rest list on every call. `case-lambda` does not help: `(scheme case-lambda)` is itself a
`(lambda args ...)` plus `apply`, and it is not available where the prelude defines these.

**Possible fix.** Give a variadic body a second specialized entry at *minimum + 1*, binding the
rest parameter to a one-element list only if the body actually escapes it. More simply, give the
compiler a native optional-parameter form (or a native multi-entry `case-lambda`), so a clause per
arity is a direct entry with no list at all. Either one applies to every prelude procedure with a
trailing optional argument (`number->string` from P9, the input procedures), not
just these five. The integrable-primitive route the output side uses (`docs/PRIMITIVES.md`, "The
I/O primitives") also works, but it moves pure-Scheme port logic into the runtime for one family of
names.

**Value:** low. Real input is dominated by what happens per character, not by the call. pitch
reading a 100 KB file pays a few milliseconds of a run measured in tens of seconds. **Cost:** med,
because it's a calling-convention addition and needs compiler regeneration.


**Fixed (2026-12-18, `immutable-literals-and-hot-path-sweep`, design D7).** A procedure with fewer than eight fixed
parameters whose rest variable appears only as the operand of `null?`, `pair?`, `car`, or `cdr`,
and is not captured, gets a third entry at minimum + 1 arguments, `opt-entry:`. That entry binds
the rest variable to its one optional argument and rewrites those four tests on it, so it builds
no list. Known and cross-unit direct calls with exactly one optional argument target it, and a
sixth field in a library's call rows names it. The input procedures take their port apart
through `%input-port-arg1`, so `read-char`, `peek-char`, `read-line`, `read-string`, `read`, and
`char-ready?` qualify, along with `number->string`, `string->number`, `member`, `assoc`,
`make-list`, and `make-parameter`. 10 million `(read-char p)` calls went from 0.165 s to
0.129 s and from 87 collections to 2; a user procedure behind a rest parameter now costs what its
fixed-arity twin does (0.060 -> 0.016 s). Each optional entry is a copy of its procedure's body:
16 of them add 3.1 MB to the 84-demo IR capture, and `read-char-port` grows 208 bytes. Numbers
in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

---

## P27 — A call with more than eight arguments to a library procedure allocates

**Related performance issue** [#264](https://github.com/bwbensonjr/emit/issues/264).

**Status:** implemented by `eliminate-call-boundary-allocations`. [Measurement record](../openspec/changes/archive/2026-12-23-eliminate-call-boundary-allocations/measurements.md).

**Symptom.** Library, REPL, and baked units compile at the pinned closure arity `K` = 8, so a call
passing nine or more arguments spills the excess into a heap-allocated overflow vector
(`emit-spill` → `rt_alloc_words`). Before issue #215 was fixed, a library procedure with more
than eight fixed parameters could not be defined at all; now it can, and each call to it pays
this allocation. A whole program never pays it for its own procedures, because its `K` is its own
maximum arity.

**Measured cost.** 10,000,000 calls from a program loop to a library procedure, built with
`emit build`, macOS arm64, LLVM 23.1.4, three alternating runs each:

| | real |
|---|---|
| 8 fixed parameters (positional slots only) | **0.01 s** (the call is inlined by LTO) |
| 9 fixed parameters (one overflow word) | **0.08-0.09 s** |

About **8 ns per call**. LTO still inlines the nine-parameter callee, but the allocation survives
because its result is a heap object the optimizer cannot prove dead.

**Possible fix.** Pass overflow arguments in a caller-stack buffer when the callee is statically
known and the call is not a tail call. The buffer dies with the caller's frame, which is safe
because the callee reads every overflow parameter in its entry block (design D1 of the change).
A tail call would still need the heap copy, since `musttail` reuses the frame.

**Value:** low. Procedures this wide are rare and usually not hot; the SRFI 132 merge that
motivated #215 runs once per merge, not per element. **Cost:** med: an emitter change to the
call path and a compiler regeneration.

---

**Current paired comparison (2026-12-23).** Ten million separately compiled non-tail calls
with a varying checksum make ten million one-word heap requests at baseline and zero with
caller-owned storage. On Apple M3 with the ordinary `-O2 -flto` build, the median elapsed
time fell 39.09% and 43.04% across two ten-pair sessions. The eight-argument and other
controls had no repeated regression above 5%. The nine-argument executable shrank by
32 bytes. The checked stack slot is bounded per activation and cleared after use.


## P28 — Compile time grows faster than linearly with the size of one body

**Related performance issues** [#255](https://github.com/bwbensonjr/emit/issues/255), [#254](https://github.com/bwbensonjr/emit/issues/254).

**Status:** ☑ done for `string-append`, the simplify survey, `convert-assignments`,
`collect-toplevel`, the expander's environment and lookups, and its body registration
(`immutable-literals-and-hot-path-sweep`, designs D6 and D13; `ci-time-and-large-body-compile`,
designs D4 and D5; `expand-registration-and-ci-scheduling`, design D1). Found implementing
`add-srfi-152-strings`, after issue #227.

**Symptom.** Until #227 was fixed, a body with about 1,000 sibling macro uses could not be compiled
at all. Now it can, but the time to compile one large body grows faster than its size. The
pinned SRFI 152 upstream test, about 750 tests in one SRFI 64 `test-group`, is the realistic
case, and `test/expansion-depth-tests.sh` took about 8.5 minutes across `emit run`,
`emit repl`, `emit build`, and the Chez driver with its original 5,000 siblings. Since 0.23.1 its
sibling count is twice the macro depth limit, 2,000 today (`ci-time-and-large-body-compile`, #276),
which is a smaller input rather than a faster compiler.

**Measured cost.** `emit run`, macOS arm64, LLVM 23.1.4, one run each, wall clock including
startup:

| top-level uses of a one-step macro | real |
|---|---|
| 1,000 | 0.31 s |
| 2,000 | 0.54 s |
| 4,000 | 1.61 s |

| `test-equal` forms in one SRFI 64 `test-group` | real |
|---|---|
| 250 | 1.97 s |
| 500 | 2.54 s |
| 1,000 | 12.14 s |

Going from 500 to 1,000 tests multiplies the time by almost five.

**Cause.** Not yet located. The top-level case and the group case may have different causes. A
`test-group` body becomes one large procedure, so the expander's body discovery, later passes, and
LLVM's handling of one large function are all candidates. Start by profiling the 1,000-test
program by pass, with `--dump` timings or a sampling profiler on `emit run`.

**One cause found and fixed, 2026-12-17 (`remove-hot-path-overheads`).** The emitter joined a
function's lines, and a module's bodies and globals, with `(apply string-append LIST)`. Applied to
a list, Emit's variadic `string-append` folds left over binary appends, so the join is O(n²) bytes
in the self-hosted compiler, though not under Chez. `concat-strings` in `src/emit.ss` now joins
by halves. For a quoted vector of 8,000 symbols, the `emit run --emit` front half went from
7.69 s on 0.21.1 to 0.24 s. **The top-level macro case is not that cause.** Re-measured the same day on
the same machine with `(define-syntax m (syntax-rules () ((_ x) x)))` and N uses `(m i)`:
1,000 / 2,000 / 4,000 uses take 2.70 / 11.12 / 47.27 s of `emit run` on 0.21.1, and
2.01 / 7.58 / 36.24 s with the fix. That is still quadratic, and far above the table's 1.61 s
at 4,000, so the case has regressed since it was recorded. `EMIT_DUMP_LEVEL=1` shows the
7.8 s of the 2,000-use run elapsing before the first named stage (`collect-toplevel`) is
announced, so the cost is in reading or top-level collection, not in a pass or in LLVM.
A user-level `(apply string-append LIST)` still has the quadratic too. A linear variadic
`string-append` (sum the lengths, copy once) would fix it for every program.

**Possible fix.** Depends on the cause. If one pass is quadratic in the forms of a body (for
example a linear `assq` per form over the body's declarations), an eq-hashtable would fix it.
If it is LLVM on one huge function, the remedy is outlining large bodies.

**Value:** med. Large generated or test bodies are common in real programs, and it makes the
SRFI 152 upstream acceptance suite expensive. **Cost:** unknown until the cause is found.


**Partly fixed (2026-12-18, `immutable-literals-and-hot-path-sweep`).** `string-append` used as a value, which
is what `apply` reaches, now calls `rt_string_append_list`: one pass sums the lengths and one
copies, so `(apply string-append LIST)` over 1,000, 2,000, 4,000, and 8,000 ten-character pieces
costs 1.7 to 2.0 ns per output character, flat, against 34, 63, and 144 ns before (#254). On the
compile side, the expander's datum memos and its reserved-name check became eq tables (design
D13), so `defs2000.scm` compiles in 7.2 s instead of 12.9 s. The macro case improved less (7.6 ->
6.7 s for 2,000 uses): its cost is the `sfy-uses` occurrence survey in simplify, which needs
incremental use counts rather than a table and stays open on #255. Numbers in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

**Mostly fixed (2026-12-19, `ci-time-and-large-body-compile`, 0.23.1).** Profiling under Chez named
four whole-scope rescans, each fixed locally with byte-identical IR on a 94-program corpus and on the
compiler's own self-compile:

- simplify counted each binding's uses by walking its whole scope, which for a top-level `let`
  is the rest of the program. It now reads counts from occurrence summaries built bottom-up and
  rewrites only the parts of a scope where the name occurs (design D4).
- `convert-assignments` collected every free reference of each `letrec` initializer to test a few
  of them for readiness. It now stops at the first unready one. This was the group case: eightfold
  growth per doubling of a `test-group`.
- `collect-toplevel` re-scanned every form to name each top-level effect. It now checks one
  symbol set.
- The expander copied a body's definitions onto its enclosing environment on every call, and
  `syntax-lookup` walked the copy for every identifier. The environment now grows by consing onto
  itself, and long lookups answer from a cached index of the list, extended as the list grows.

`emit run`, macOS arm64, LLVM 23.1.4, median of three against 0.23.0:

| program | 0.23.0 | 0.23.1 |
|---|---:|---:|
| 4,000 top-level uses of a one-step macro | 28.03 s | 0.28 s |
| 4,000 one-line definitions | 41.39 s | 1.90 s |
| 1,000 `test-equal` forms in one `test-group` | 7.04 s | 1.04 s |
| the same, `emit build` | 10.51 s | 4.57 s |
| `expansion-depth`'s 5,000-sibling fixture | 85.29 s | 0.41 s |
| self-compile (`emit-boot --emit < build/embed.scm`) | 76.05 s | 2.86 s |

The REPL leg of `expansion-depth` does not change (23.5 s at 5,000 siblings), because the REPL
compiles each top-level form alone; it is linear at a few milliseconds per form. What remains on
#255 is expansion of many definitions: `defs4000` still expands in about four times the time of
`defs2000`, in list primitives that body registration runs once per definition (`assq` over
`declarations`, `assoc` over `top-targets`, and `memp` over `registered`). Numbers in
`openspec/changes/archive/2026-12-19-ci-time-and-large-body-compile/measurements.md`.

**Fixed (2026-12-20, `expand-registration-and-ci-scheduling`, 0.23.2).** Body registration
asked, once or more per definition, whether a form was already declared or registered and
whether a name was already noted or bound, by scanning lists that grow with the body. Counting the
list elements those scans walked during expansion gave 42 million on `defs2000` and 169 million on
`defs4000`. `declarations` and `top-targets`, which are only looked up, became tables. The lists
whose order reaches the output (`registered`, the source alias and target lists, and the body's
`group`) each gained a table beside them. Keys were unique by construction, so every table answers
as its scan did, and the IR stayed byte-identical on the 94-program corpus and the self-compile.
Expansion under Chez now takes 0.016 s and 0.031 s (ratio 1.94, against 3.98), walking 0.38 and
0.75 million list elements.

`emit run`, macOS arm64, LLVM 23.1.4, median of three alternated against 0.23.1:

| program | 0.23.1 | 0.23.2 |
|---|---:|---:|
| 2,000 one-line definitions | 0.61 s | 0.36 s |
| 4,000 one-line definitions | 2.04 s | 0.79 s |
| 4,000 top-level uses of a one-step macro | 0.28 s | 0.28 s |
| self-compile | 2.87 s | 2.83 s |

The native ratio for doubling the definitions is 2.18. Numbers in
`openspec/changes/archive/2026-12-20-expand-registration-and-ci-scheduling/measurements.md`.

---

## P29 — Hello-world grew 2.4% across `r7rs-small-alignment`

**Related performance issue** [#258](https://github.com/bwbensonjr/emit/issues/258).

**Status:** ☑ closed, measured no-go (`immutable-literals-and-hot-path-sweep`, design D10): the
binary-port test is no longer on the hello-world path; see the re-attribution below.

**Symptom.** The `emit build` hello-world executable (`(display "hello, world") (newline)`, macOS
arm64, LLVM 23.1.4) grew from **37,112** to **38,000** bytes (+888, +2.4%) over the change. Measured
after each phase:

| phase | bytes | delta | what reached the executable |
|---|---:|---:|---|
| before (0.17.0) | 37,112 | | |
| 2 and 3 (syntax, reader, writer, raise) | 37,112 | 0 | nothing on the hello-world path |
| 4 and 5 (binary ports, libraries) | 37,968 | +856 | the binary-port flag the textual output path now tests |
| 6 (`(emit base)`, platform features) | 38,000 | +32 | the third baked member's initializer |

**Cause.** Phase 4 gives the port record an eighth field marking a binary port, and the textual
output procedures check it so that a character procedure on a binary port reports the port's
kind. That check is on `display`'s path, so every executable that prints pays for it. The
binary procedures themselves are pruned.

**Possible fix.** Fold the textual/binary test into the existing open-and-kind check
(`%check-output-port`), so the textual path makes one record read rather than two, or let the
binary port record be a distinct record type so textual procedures never test the flag.

**Value:** low. 888 bytes is under 3% of the smallest executable. **Cost:** low: a prelude change
and one regeneration.

**Re-attribution (2026-12-18, `immutable-literals-and-hot-path-sweep`, design D10).** The 0.17.0
tag and the 0.22.0 tree, each building `(display "hello, world") (newline)` with its own `emit
build` under the same toolchain (LLVM 23.1.4, Apple clang 21.0.0, libgc 8.2.12, Apple M3): 37,960
and 38,312 bytes (+352). Per-function text sizes, from `nm -n` address gaps:

| function | 0.17.0 | 0.22.0 | delta | cause |
|---|---:|---:|---:|---|
| `flonum_format` | 472 | 612 | +140 | the canonical exponent spelling (`1.0e-323`) |
| `rt_report_uncaught` | 0 | 104 | +104 | catchable errors: the uncaught-raise report |
| `rt_main` and what LTO inlined into it (`rt_display`, `rt_newline`, `rt_make_string`, `scheme_entry`) | 1,512 | 1,520 | +8 | |
| everything else | | | -8 | |

`__text` grew by 244 bytes and `__cstring` by 99: the static-error-context format `while
evaluating the top-level form at %s:%ld`, the exponent format `%.*s%se%d`, and the source path the
location global names. `display` and `newline` are runtime primitives here, and neither reads the
port record's binary flag, so there is no kind test on this path to fold into
`%check-output-port`. #258 is closed as a measured no-go.

---

## The 2026-12-17 review against Chez Scheme (P30–P37)

P30–P37 come from one review: eleven small programs built with `emit build` and run beside
`chez --optimize-level 2 --script`, then profiled with macOS `sample` and read in the emitted IR and
the linked disassembly. Provenance: Emit 0.21.1 at `a944a12`, LLVM 23.1.4, Apple clang 21.0.0 as
the link compiler, libgc 8.2.12 (shared), Chez Scheme 10.4.1, Apple M3, macOS 26.6.2. Times are
the best of three runs after one warm-up run, not the alternating paired runs
`performance-evaluation` asks for, so treat them as the evidence that justified the work. The
change that fixes them re-measures under that spec. The Chez column includes about 0.03 s of
startup and compile-at-load.

| program | what it stresses | Emit | Chez | ratio |
|---|---|---:|---:|---:|
| `fib` (38) | non-tail calls, fixnum arithmetic | 0.17 s | 0.22 s | 0.8 |
| `tak` | calls | 0.04 s | 0.05 s | 0.8 |
| `vec` | `vector-ref`/`vector-set!` sieve | 0.13 s | 0.14 s | 0.9 |
| `hash` | `equal?` hash table, 1M keys | 0.13 s | 0.80 s | 0.2 |
| `compose` | closures the simplifier inlines away | 0.03 s | 0.11 s | 0.3 |
| `nqueens` | `append`, `cons`, short lists | 0.16 s | 0.06 s | 2.7 |
| `alloc` | `map`/`reverse` over 100k-element lists | 0.85 s | 0.20 s | 4.2 |
| `flo` | flonum loop, 20M iterations | 1.26 s | 0.29 s | 4.3 |
| `str` | `number->string`, `string-append`, `string-ref` | 0.87 s | 0.45 s | 1.9 |
| `callcc` | escaping `call/cc` from `for-each` | 0.21 s | 0.09 s | 2.3 |
| `assoc` | `assq` over 200 symbols, `equal?` on small trees | 3.86 s | 0.77 s | 5.0 |
| `fold-plus` | `(fold + 0 lst)`, `+` passed as a value | 2.99 s | 0.13 s | 23 |

Fixnum and call-heavy code is at parity or better: P5, P6, and P9 did their job. The gaps are
allocation, runtime primitives that are never inlined, escapes, and primitives used as values.

**A measurement trap:** macOS charges the *first* launch of every newly linked executable about
0.2 s (code-signature assessment). A single timed run right after `emit build` showed `fib` as 5x
slower than Chez when it is faster. Always discard one warm-up run.

**After `remove-hot-path-overheads` (P30–P36).** Measured under `performance-evaluation`:
`tools/performance-measure.py`, 7 alternating pairs after one warm-up, `--min-seconds 0`
(the fixtures take no iteration argument). Each fixture's output was checked against the
Chez-generated `.expected` file in `test/performance/hot-paths/`, the eleven review programs plus
`callcc-3m` and `fold-lam`. The before executables are 0.21.1 at `a944a12`, and the after
executables are the change's final tree. Same host and toolchain as above. Wall-clock medians;
"range" is the after run's minimum to maximum; "paired" is the median of the per-pair
process-CPU changes. The reports are `build/hot-paths-reports/final/NAME.json` in the
measuring checkout. They are not committed, and the table is their summary.

| fixture | before | after | change | after range | paired | bytes before → after |
|---|---:|---:|---:|---|---:|---|
| `fib` | 0.189 s | 0.194 s | +3% | 0.188–0.197 | +4% | 38,480 → 38,720 |
| `tak` | 0.052 s | 0.039 s | −26% | 0.038–0.046 | −20% | 38,560 → 38,720 |
| `vec` | 0.143 s | 0.142 s | −1% | 0.139–0.143 | +5% | 55,232 → 55,424 |
| `hash` | 0.142 s | 0.092 s | −35% | 0.091–0.097 | −28% | 57,416 → 57,192 |
| `nqueens` | 0.172 s | 0.075 s | −56% | 0.073–0.081 | −54% | 55,768 → 55,752 |
| `alloc` | 0.882 s | 0.459 s | −48% | 0.447–0.470 | −54% | 55,960 → 55,848 |
| `flo` | 1.314 s | 0.710 s | −46% | 0.696–0.727 | −37% | 55,136 → 38,752 |
| `str` | 0.913 s | 0.565 s | −38% | 0.555–0.572 | −36% | 57,296 → 57,008 |
| `callcc` | 0.234 s | 0.061 s | −74% | 0.060–0.061 | −73% | 74,264 → 73,896 |
| `callcc-3m` | 2.261 s | 0.531 s | −77% | 0.527–0.538 | −73% | 74,264 → 73,896 |
| `assoc` | 3.403 s | 1.396 s | −59% | 1.365–1.601 | −55% | 74,696 → 74,168 |
| `fold-plus` | 3.003 s | 0.157 s | −95% | 0.153–0.174 | −96% | 55,320 → 38,824 |
| `fold-lam` | 0.212 s | 0.157 s | −26% | 0.157–0.181 | −24% | 55,256 → 55,352 |

Against Chez's column above, `fold-plus` goes from 23x to 1.2x, `assoc` from 5.0x to 1.8x,
`alloc` from 4.2x to 2.3x, `flo` from 4.3x to 2.4x, `callcc` from 2.3x to 0.7x, and `nqueens`
from 2.7x to 1.3x. `vec`'s pairs are mixed (−2% to +7%) and its wall medians agree, so it is
within noise. `fib` is a real +3–5%, in every pair, and P30 records why. Sizes: across hello-world
and all 84 demos, the delivered executables total 5,145,960 → 5,198,072 bytes (+1.0%), and
hello-world is 38,184 → 38,168. A demo whose file grew more than 2% crossed a 16 KiB arm64 page
boundary, and five demos crossed back down. In section contents (`llvm-size -m`), D1 alone
accounts for +3.3% (the runtime inlined into Scheme code), and D2–D7 add +1.6% on top. Of that,
about 240 bytes of text per program is the allocator's refill path, and `__bss` holds the free
lists and one 8-byte slot per quoted symbol.

---

## P30 — LTO never inlines the C runtime into Scheme code

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** high · **Cost:** low ·
**OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** The linked executable still calls `rt_car`, `rt_cdr`, `rt_null_p`, `rt_eq_p`,
`rt_cons`, and `rt_check_callable` out of line from Scheme code, although the link is `-O2 -flto`
and each is a few instructions. `scheme.base:code:assq` in the `assoc` executable makes four
`bl _rt_*` calls per element.

**Cause.** The emitted `.ll` units carry no function attributes, while clang compiles
`runtime.c` with `"target-cpu"="apple-m1"` and a `"target-features"` list. LLVM refuses to inline
a callee whose target features are not a subset of its caller's. A minimal reproduction (one C
accessor, one attribute-free IR caller) reports
`'rt_car' not inlined ... (cost=never): conflicting attributes`. Neither `-mcpu` given to LTO
(`-Wl,-mcpu` or `-Wl,-mllvm,-mcpu=`) nor compiling the runtime with `-mcpu=generic` helps, since
generic still lists `+neon,+fp-armv8`. Stamping the caller with the C compiler's two attributes
does help. It inlines and folds.

The archived `checked-primitive-arguments` design (D1, D2) and P16 both assumed that `-flto`
inlines `rt_car` into its caller. On this platform it never did. P15 and P16's "free" verdicts are
still right, because the checks sat inside calls that were not inlined either way. They should be
re-read once this lands.

**Measured.** I rebuilt each program with a `CC` wrapper that compiled `runtime.c` to IR and
stripped the two attributes before the same LTO link. The output was identical and the
executables were slightly smaller (assoc 74,696 → 73,784 B):

| program | before | after | |
|---|---:|---:|---:|
| `assoc` | 3.84 s | 1.81 s | −53% |
| `nqueens` | 0.16 s | 0.11 s | −31% |
| fold with a user `add` | 0.20 s | 0.16 s | −20% |
| `callcc` | 0.22 s | 0.18 s | −18% |
| `alloc` | 0.85 s | 0.72 s | −15% |
| `str` | 0.87 s | 0.75 s | −14% |
| `fib`, `vec` | | | within noise |

**Possible fix.** Stamp the units, not the runtime: at link time `emit build` gives every
function defined in a unit the `target-cpu` and `target-features` the toolchain C compiler
gives an empty C function. That is the probe `link_clang` already runs on riscv64 for issue #247,
generalized. The cached portable IR stays attribute-free, because the stamp is applied to the
link's temporary copies. Linux is unverified (x86-64's generic baseline may already be a subset),
and the stamp is correct there too.

**Not a cost (measured while here).** A library procedure's self-call goes through its global
cell, `rt_check_callable`, and an indirect branch (`assq` loads `@"scheme.base:assq"` to recurse).
An identical user-defined `my-assq`, whose self-call is direct, ran in 0.61 s against the
library's 0.62 s once P30 is fixed. The branch predicts perfectly, so leave it.

**Fixed by `remove-hot-path-overheads` (design D1).** `emit build` probes the toolchain C
compiler for its `target-cpu`, `target-features`, and `tune-cpu` (when present) and stamps every `define` in the link's
temporary copies of the units. The stamp is textual (`#0` plus one attribute group), because
Apple clang 21 cannot read LLVM 23 bitcode. The cached IR stays attribute-free. Stamping all
1,435 functions of the assembled compiler takes 26 ms. Measured alone, D1 against 0.21.1
(7 pairs, wall medians): `assoc` −45%, `nqueens` −31%, `callcc` −16%, `alloc` −9%, `flo` −10%.
`assq` in `assoc` now makes no `bl _rt_car`/`_rt_cdr`/`_rt_null_p`/`_rt_eq_p` call, and
`test/hot-path-tests.sh` checks that. The cross-change table above has the final figures.
`tune-cpu` was added after CI's macOS LLVM 23 job, which links with clang 23: that clang gives
the runtime `"tune-cpu"="apple-m5"`, and without it in the stamp the inliner still reported
"conflicting target features" and `assq` still called `_rt_car`.

**A cost it brought: `fib` +3–5%.** With the runtime inlinable, LLVM inlines `rt_lt` and
`rt_add`, the generic (non-fixnum) fallbacks, into `fib`'s body. Their flonum code wants
callee-saved FP registers, so the function now saves `d8`/`d9`, and its frame is 0x60 bytes
instead of 0x50. The fixnum fast path pays that prologue on every call. A follow-up could mark
the generic arithmetic fallbacks `cold` or `noinline` for fixnum-evident callers. Measure `flo`
when doing so, since its mixed-type operations take those fallbacks.

**P15 and P16 predate this.** Both entries measured the cost of argument and bounds checks while
the checks sat inside runtime calls that never inlined. Their "free in time" verdicts were taken
with the check and the call together out of line. Re-measure them when either is next touched.

---

## P31 — Every escape frame saves and restores the signal mask on macOS

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** high for `call/cc`, `guard`, and raising ·
**Cost:** low · **OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** About 70% of an escaping-`call/cc` loop's samples are kernel time: `sigprocmask`
(320 of ~800), `__sigreturn` (136), `__sigaltstack` (120).

**Cause.** `rt_run_guarded` (`src/runtime/runtime.c`) `setjmp`s an escape frame for every
`call/cc`, `guard`, and handler frame, and `rt_escape_to` `longjmp`s to it. On Darwin, as on the
BSDs, `setjmp`/`longjmp` save and restore the signal mask, which takes two system calls per
frame. glibc's `setjmp` does not save the mask, so Linux likely does not pay this.

**Measured.** With a 3,000,000-iteration `callcc` and P30's fix in both builds, replacing the
runtime's `setjmp`/`longjmp` with `_setjmp`/`_longjmp` took it from **1.78 s to 0.65 s (−63%)**.
Chez ran the same program in 0.68 s.

**Possible fix.** Use the mask-free pair (`_setjmp`/`_longjmp`, or `sigsetjmp(env, 0)`) for every
jump buffer the runtime and the host share: the escape frames, `rt_trap`, and the host's landing
pads in `src/emit.cpp`, which a runtime `longjmp` reaches. No signal handler unwinds by
`longjmp`. The stack-exhaustion handler `rt_stack_fault` writes a report and calls `_exit`, so no
landing pad needs the mask restored.

**Fixed by `remove-hot-path-overheads` (design D2).** Every shared jump buffer in
`runtime.c`, `src/emit.cpp`, and `src/run-boot.cpp` uses `_setjmp`/`_longjmp`. On top of D1,
`callcc` went from −16% to −69% and `callcc-3m` from −18% to −70% against 0.21.1. With every
item in, the cross-change table shows −74% and −77%, and `callcc` now beats Chez (0.061 s
against 0.09 s). `test/hot-path-tests.sh` checks with `nm -u` that `build/emit` and an
executable import only the mask-free pair (`__setjmp`/`__longjmp` on Darwin, `_setjmp` on ELF).

---

## P32 — A variadic primitive used as a value allocates on every call

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** med · **Cost:** med ·
**OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** `(fold + 0 lst)` over a 1M-element list, 50 times, takes 2.99 s against Chez's 0.13 s.
The same fold with a user `(define (add a b) (+ a b))` takes 0.20 s.

**Cause.** A value reference to `+`, `-`, `*`, `/`, `=`, `<`, `>`, `<=`, `>=`, `string=?`, or
`string-append` becomes `eta-integrable`'s rest-parameter fold (`src/parse.ss`, `left-fold-eta`
and its siblings). Every *call* of it therefore: spills the eight positional registers to a fresh
8-word heap block (P36), builds a rest list with `rt_build_rest`, and allocates a closure for the
fold's `loop` (`closure-block` capturing itself). Every *reference* also allocates the
zero-free-variable outer closure (P33). Four heap allocations to add two fixnums.

**Possible fix.** Give these etas an exact-arity-2 entry that runs the bare binary primcall
before any rest list exists, with the existing fold as the fallback for other argument counts.
The emitter already dispatches on `%argc` in every prologue, and P9's
`variadic-min-arity-fast-entry` already gives a variadic body a second specialized entry. This
is one more specialized entry, for the arity that almost every higher-order use passes. P33
removes the reference-time allocation.

**Fixed by `remove-hot-path-overheads` (design D6).** `fold-eta` wraps the eta's body in a
`(primcall %binary-entry (const RAW) (const KIND))` marker. On the non-minimum entry, the emitter
tests `%argc` = 2 and runs the bare binary primcall on `%a0`/`%a1` before any rest list exists.
Other counts fall through to the fold. `fold-plus` went from 3.003 s to 0.157 s (−95%),
1.2x Chez where it was 23x. A user `add` (`fold-lam`) went from 0.212 s to 0.157 s, the
same speed. `test/hot-path/binary-entry.scm` checks every eta kind's results and errors
at two arguments and at other counts.

---

## P33 — A closure with no free variables is heap-allocated at every evaluation

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** med · **Cost:** med ·
**OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** In the IR `emit run --emit` produces for a small program (prelude units included),
**389 of 565** `rt_alloc_words` closure-allocation sites allocate a one-word closure: a code
pointer and no captured values. Each runs every time control reaches the `lambda`, including inside
loops (P32's `+` reference is one).

**Cause.** `lower` emits `(make-closure label ())` for a lambda with no free variables, and the
emitter lowers every `make-closure` to `rt_alloc_words` plus stores, whatever its capture list.
A `closure-block` member whose only capture is itself, such as a named-`let` loop that calls
itself through `self-app`, is the same shape one word larger.

**Possible fix.** Emit a capture-free closure as a private, 8-byte-aligned constant global
(`[1 x i64] [code pointer]`) and tag its address at the use site. It holds no heap pointer and is
never written, so it needs no GC root, and libgc ignores pointers outside its heap. A self-only
`closure-block` member can be a two-word constant whose second word is its own tagged address, a
`ptrtoint (getelementptr ...)` constant expression. Identity changes in one observable way: two
evaluations of the same capture-free `lambda` now return `eq?` procedures, which R7RS permits
(the `eqv?` of procedures is unspecified).

**Fixed by `remove-hot-path-overheads` (design D4).** A capture-free closure is a private
`@clo.L` constant. A closure block whose members capture only each other is a set of constants,
found as a greatest fixpoint. Across the 84 demos' IR, the change removed 39,176
`rt_alloc_words` calls, together with P36's spill. It added 31,419 one-word and 525
multi-word constants, re-recorded in `test/module-scaffold-baseline.sh`'s log.

---

## P34 — Flonum, symbol, and string literals are rebuilt at every evaluation

**Related performance issue** [#265](https://github.com/bwbensonjr/emit/issues/265).

**Status:** ☑ done (flonums and symbols: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`; strings: `immutable-literals-and-hot-path-sweep`) · **Kind:** speed · **Value:** med · **Cost:** low–med ·
**OpenSpec change:** `remove-hot-path-overheads` (flonums and symbols), `immutable-literals-and-hot-path-sweep` (strings)

P14 records this for quoted pairs, vectors, and bytevectors. It also holds for the three
literal kinds P14 does not name, and they are cheaper to fix:

- **A flonum literal** (`0.5`) calls `rt_flonum_lit`, which runs `strtod` on its decimal text and
  heap-allocates a new flonum. `strtod`'s `fastParse64` plus `_ffpp_strtoencf64_l` are about 7%
  of the `flo` profile. The flonum-unboxing regions avoid it only on their fast arm (`emit.ss`,
  "the per-iteration rt_flonum_lit allocations both vanish on the hot path").
- **A quoted symbol** calls `rt_intern` on its name at every evaluation (170 sites in the same
  IR). P19 made each call a hash lookup rather than a scan, but it still hashes the string.
- **A string literal** calls `rt_make_string` and copies its bytes at every evaluation (127 sites).

**Possible fix.** A flonum literal becomes a constant `{ i64 HDR_FLONUM, double d }` global.
`ir-double` already spells every double, NaNs and infinities included, as an LLVM operand.
A symbol literal gets a per-site `i64` cache slot, filled by `rt_intern` the first time and loaded
after that. Interned symbols are held by the uncollectable intern table, so the slot needs no root.
Strings are left out on purpose. R7RS makes literal strings immutable, but Emit lets
`string-set!` mutate a literal without error (the same choice `rt_set_car` documents for quoted
pairs). Sharing one heap copy would make such a mutation visible at the next evaluation, which is
a behavior change that needs its own decision.

**Flonums and symbols fixed by `remove-hot-path-overheads` (design D5); strings stay open.**
A flonum literal is a `@.flo.N = private constant { i64 8, double D }` used through `ptrtoint`
and `or 7`, and the emitted program no longer calls `strtod`. A quoted symbol loads its
`@.sym.slot.N` and calls `rt_intern` only while the slot is zero. That is nine IR lines per site
instead of one, which exposed a quadratic join in the emitter (P28). The emitter's joins were
made O(n log n) in the same change, so `(emit char)`'s 3,410-symbol table compiles in 1.6 s,
down from 6.0 s on 0.21.1. `rt_flonum_lit` stays in the runtime until a bootstrap without it is
committed.


**Strings fixed (2026-12-18, `immutable-literals-and-hot-path-sweep`, designs D1 to D3).** The decision the
paragraph above asks for was taken: a literal string, vector, or bytevector is immutable, and a
store into one reports `<procedure>: immutable <kind>`. A string literal is then a
`@.str.obj.N` static object with the immutable header flag, shared by every occurrence of the same
text in a unit; an ASCII one is `constant`, a non-ASCII one a writable `global` so the runtime can
cache its index. A 20-million-call loop returning a 31-byte literal went from 0.570 s to 0.024 s,
as cheap as returning a shared string. Across the 84 demos, 10,887 `rt_make_string` calls left
the IR. Numbers in `openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md`.

---

## P35 — Every allocation is an out-of-line libgc call

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** med–high · **Cost:** med ·
**OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** With P30 fixed, about 65% of the `alloc` program's samples are in the allocator:
`GC_malloc_kind` (233), `GC_build_fl` (52), `GC_allochblk_nth` (34), `pthread_getspecific` and
its stub (30), and the `GC_malloc` stub (11). `flo` shows the same pattern through
`GC_malloc_atomic`.

**Cause.** `rt_cons`, `rt_box`, `rt_alloc_words`, and `rt_make_flonum` each call `GC_MALLOC` in the
shared libgc. That call goes through a dynamic-library stub, then a `pthread_getspecific` lookup
of the thread-local free list, then the free-list pop. None of it can inline into Scheme code,
whatever P30 does.

**Measured (C, no Scheme).** 200M two-word allocations, each linked into a list that is dropped
every 1,000 links: `GC_malloc` **1.84 s**, the `gc_inline.h` fast path `GC_FAST_MALLOC_GRANS` over a
static free-list array **0.92 s**.

**Possible fix.** One inline small-object allocator in `runtime.c`, used by all four, over
`GC_FAST_MALLOC_GRANS` with runtime-owned free lists (`GC_I_NORMAL` for pairs, boxes, and
closures; `GC_I_PTRFREE` for flonums). The free lists are static data, which libgc scans. They
are unsynchronized, which is sound only because one thread at a time runs Scheme code and calls
the runtime: the `rt_run_on_big_stack` handoff is synchronous. The change must state that invariant
where the free lists are declared. With P30 fixed the fast path inlines into Scheme code.
Separately, `GC_MARKERS=1` made `flo` 15% faster (parallel-mark contention on a small heap), but
the other programs moved within noise. That is a tuning question, not part of this fix.

**Fixed by `remove-hot-path-overheads` (design D3), with two corrections to the plan above.**
`GC_FAST_MALLOC_GRANS` is not used as is. With interior pointers on, as Emit runs libgc, the
collector does not trace an object's last word unless the client adds one extra byte. The macro
does not add it, and a C reproduction corrupted lists through it. The runtime's
`rt_alloc_small` rounds `bytes + 1` up to granules and pops a runtime-owned free list, refilling
it through `GC_generic_malloc_many`. Second, a pointer-free free list is not safe across a
collection: libgc does not scan its links, so it can reissue reserved objects. A
`GC_set_start_callback` hook drops the pointer-free reserves at the start of every collection.
`test/hot-path/gc-stress.scm` with a 1 MiB initial heap fails on either defect and passes on
`emit run`, `emit build`, and `emit build --static-gc`. On top of D1 and D2, `alloc` went from
−8% to −46%, `flo` from −7% to −33%, and `nqueens` from −29% to −49% against 0.21.1.

---

## P36 — A variadic prologue heap-allocates its argument spill

**Status:** ☑ done (change: `remove-hot-path-overheads`, archived at `openspec/changes/archive/2026-12-17-remove-hot-path-overheads`) · **Kind:** speed · **Value:** low–med · **Cost:** low ·
**OpenSpec change:** `remove-hot-path-overheads`

**Symptom.** Every call that reaches a variadic procedure's general entry allocates an 8-word heap
block (`rt_alloc_words(8)`) before building its rest list.

**Cause.** `emit-build-rest` (`src/emit.ss`) spills the `K` positional registers with
`emit-spill`, which always heap-allocates (it also serves the overflow vector of a call, where
the callee may read it later). `rt_build_rest` reads the block once, immediately, and keeps
nothing.

**Possible fix.** Spill the rest prologue to an entry-block `alloca`. The conservative collector
scans the Scheme thread's stack, so the values stay visible while `rt_build_rest` allocates. The
alloca must not reach the body's `musttail` calls (it is dead by then), and the fix must check that
LLVM still accepts the `musttail`s in such a function. P26 and P32 both pay this cost.

**Fixed by `remove-hot-path-overheads` (design D7).** `emit-build-rest` stores the positional
registers into `%restspill = alloca [K x i64]` in the entry block. All 6,055 rest sites across
the demos now pass it instead of a heap block. `test/hot-path-tests.sh` checks that no function
holding a `%restspill` calls `rt_alloc_words`, and that `musttail call fastcc` survives in the
same IR. P26's input calls are cheaper by this allocation, but they still build a rest list.

---

## P37 — Loop-carried flonums are boxed at every iteration

**Related performance issue** [#257](https://github.com/bwbensonjr/emit/issues/257).

**Status:** implemented by `eliminate-call-boundary-allocations`. [Measurement record](../openspec/changes/archive/2026-12-23-eliminate-call-boundary-allocations/measurements.md).

**Symptom.** `flo`, a 20M-iteration accumulation loop, is 4.3x Chez. In the profile, `rt_add`,
`rt_mul`, and `rt_flonum_p` are separate frames, and every iteration allocates.

**Cause.** The archived `flonum-unboxing` change computes flonum-evident expression trees
unboxed but boxes once at each root, and its D4 states the limit: loop-carried flonums cross the
tail-call back edge boxed. The accumulator and the loop variable are boxed every iteration, and
operands not evident as flonums take the generic `rt_*` path behind the fixnum test.

**Possible fix.** Unboxed loop parameters, meaning a specialized entry for a self-tail-call loop
whose flonum-stable parameters travel as `double`. That is Rung 2, loop-carried unboxing, of
`openspec/explorations/flonum-unboxing.md`, which calls it the rung where the work gets
genuinely hard. Do it after P34 and P35, which take the literal and
allocation share out of the same loop. Measure what remains then, before taking on this cost.

**Re-measured after P30–P36, 2026-12-17.** `flo` went from 1.314 s to 0.710 s (7 pairs, wall
median; the paired CPU change is −37%). Chez runs it in 0.30 s, so the gap is now **2.4x**,
down from 4.3x. The literal share is gone, since `0.5` is a constant, and the allocation is the
inline fast path. What remains is this entry's premise. The loop function still has four `rt_add`
and two `rt_mul` call sites on its generic paths, because `(+ i 0.5)` mixes a fixnum and a flonum.
It still allocates the boxed accumulator every iteration (`rt_alloc_refill` is the out-of-line
refill). Unboxed loop parameters would remove both. It is still worth doing, and still the
costliest item here.

**Current paired comparison (2026-12-23).** Against the caller-storage compiler, the
checked local loop improved `flo` median elapsed time by 16.59% and 18.50% across two
ten-pair sessions. The accumulator contributes zero boxes on the eligible back edge.
The 20-million-step program drops from 100,000,003 to 80,000,003 flonum boxes. Mixed
argument arithmetic and the callback result still account for four boxes per iteration.
The literal-step loop drops from one million boxes to one box at its exit. Its extra
384 text bytes cross a 16 KiB Mach-O segment boundary, while the primary executable
grows by eight total bytes on the measured build. The common self-compile median
was 2.97 s with both fixes and 2.97 s before either fix.


---

## P38 — A REPL form's compile cost grew with the session's definitions

**Related performance issue** [#270](https://github.com/bwbensonjr/emit/issues/270). The
input-size curve beside it, multi-line input re-scanned on every line, is
[#282](https://github.com/bwbensonjr/emit/issues/282).

**Status:** ☑ done · **Kind:** speed · **OpenSpec change:** `repl-incremental-session-index`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-20-repl-incremental-session-index/measurements.md)).

**Symptom.** In `emit repl`, each form cost more the more definitions the session held: on
0.23.2, about 3 ms at an empty session and 20 ms after 4,000 definitions, so a long session or a
large `load` followed by work was quadratic overall. With 20 macros defined in the session it was
433 ms per form at 4,000 definitions.

**Cause.** The session's state is a set of lists, and every form re-derived everything the
compiler needs from them: the binding rows of every alias, membership tables over each list, and
the expander's reserved-symbol set, built by walking the bindings, the known names and the macro
environment, including each macro's captured context, a copy of the whole session's bindings. So
per-form cost was O(definitions), and O(macros × definitions) with session macros. Several steps
also copied a list whose contents had not changed, such as a `filter` that removed nothing.

**Fix.** The lists stay the state of record. Tables beside them are keyed by list identity: a
table answers for the list it was built from, adds just the new front when the list grew at the
front, and rebuilds itself otherwise, after an import or a failed form's restore. That makes
recovery need no new mechanism. The tables ride the REPL's state vector across host calls. The
bindings are maintained per alias, with a redefinition's older row kept but shadowed. The expander
accepts an optional prepared scope from the REPL with these parts: a reserved base counted per
symbol, known and public lookups, the superseded rows (left out of captured contexts), and an
indexed environment. Batch callers pass no scope. `emit-repl-module` takes a prior-slot predicate.
Emitted IR is byte-identical for a 372-form REPL corpus and for the batch corpus.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, `bench/measure-late.sh`, median of 3, per
late form after N definitions loaded as one group:

| shape | build | 0 | 1,000 | 2,000 | 4,000 |
|---|---|---:|---:|---:|---:|
| plain definitions | 0.23.2 | 3.1 ms | 7.3 ms | 11.3 ms | 20.2 ms |
| | 0.23.3 | 1.4 ms | 1.5 ms | 1.5 ms | 1.5 ms |
| each calling `g0`, `g1`, `g2` | 0.23.2 | | 7.6 ms | 12.1 ms | 20.8 ms |
| | 0.23.3 | | 1.9 ms | 2.0 ms | 2.0 ms |
| after 20 session macros | 0.23.2 | | 80.3 ms | | 433.4 ms |
| | 0.23.3 | | 1.4 ms | 1.5 ms | 1.3 ms |

Peak RSS is within 3%. What remains per form is the JIT and the form's own compile, not the
session. The JIT's memory per form, which this change left out of scope, is [P40](#p40--each-repl-form-held-whole-pages-of-jit-memory).

## P39 — A multi-line form at the prompt was re-scanned on every line

**Related performance issue** [#282](https://github.com/bwbensonjr/emit/issues/282). The same
change fixes [#283](https://github.com/bwbensonjr/emit/issues/283), the first stdin read taking
the REPL's remaining input.

**Status:** ☑ done · **Kind:** speed · **OpenSpec change:** `reader-input-on-demand`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-20-reader-input-on-demand/measurements.md)).

**Symptom.** Piping or typing one form of L lines into `emit repl` took time quadratic in L
before any compilation: a `begin` of 4,000 one-line definitions took 14.35 s on 0.23.3, against
2.34 s for the same group through `load`. A non-ASCII character before the form made it worse,
23.56 s.

**Cause.** After every input line, the host copied its whole accumulated buffer into the
compiler and asked an input-completeness probe, a second scanner mirroring the reader, whether
the buffer began with a complete datum. The probe scanned from the start each time, so an L-line
form was scanned L times. Each call also built the buffer string's codepoint index again, and the
host converted the probe's codepoint answer back to a byte offset, both per line.

**Fix.** The reader asks for more input when it reaches the end of its text, and the standard
input port supplies it a line at a time into one growing runtime buffer whose views share a
codepoint index. The prompt reads each form with that reader from the stdin port (compiler mode
31), so a form is scanned once however many lines it spans, and the probe is deleted. Mode 3 reads
the form's text a second time, from a string, which is linear. Because the port stops at the end
of the form, the code a form runs reads the input after it, which is #283.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, the change's `bench/measure.sh`, median of 3
wall-clock runs including startup:

| lines in the form | piped, 0.23.3 | piped, 0.24.0 | through `load`, 0.24.0 |
|---:|---:|---:|---:|
| 1,000 | 1.36 s | 0.60 s | 0.61 s |
| 2,000 | 4.06 s | 1.05 s | 1.09 s |
| 4,000 | 14.35 s | 2.34 s | 2.38 s |

The 4,000-line form with a non-ASCII comment on its first line: 23.56 s -> 2.35 s. Reading the
compiler's own 677 KB source with the reader is unchanged (15.3 ms -> 15.2 ms), and a hello-world
executable grows by 96 bytes, 38,248 -> 38,344, for the runtime's line hook and buffer.

## P40 — Each REPL form held whole pages of JIT memory

**Related performance issue** [#288](https://github.com/bwbensonjr/emit/issues/288). P38 left
the JIT's per-form memory out of scope; this is that cost.

**Status:** ☑ done · **Kind:** memory · **OpenSpec change:** `repl-memory-and-streaming-file-ports`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-21-repl-memory-and-streaming-file-ports/measurements.md)).

**Symptom.** An `emit repl` session grew by about 55 KB of peak resident memory per definition
and 17 KB per expression on 0.24.0: 157 MB after 1,000 definitions, 534 MB after 8,000. A live
session of 4,000 definitions held about 12,000 separate JIT memory regions.

**Cause.** Each form is one JIT module, and LLVM's stock in-process memory manager gives each
linked graph its own mapping per memory protection, rounded up to whole pages. A definition has
code, read-only data and writable data, so it took three 16 KB pages on macOS arm64 whatever its
size; an expression, one. A finalized graph's pages are never shared with the next one, so the
waste is per form and permanent for the session.

**Fix.** `src/jit-memory.h` adds a packing JITLink memory manager, installed through
`LLJITBuilder::setMemoryManagerCreator` on every JIT path (through the executor process control
on LLVM 22, which has no such creator). It keeps one arena per protection,
grown in 256 KiB chunks, and places each segment at its own alignment inside the arena, so
consecutive forms share pages. A page is made writable while a graph in flight is being written
to it and gets the arena's protection back when no graph needs it. All chunks come from one
reservation of four ordered slots, read-only below code, because compact unwind on macOS measures
a graph's functions forward from its Mach-O header in the read-only segment as a 32-bit offset; a
read-only chunk mapped above the code broke every form after about 2,255 definitions in the first
version. Deallocation returns ranges to a coalescing free list; alignment padding under 64
bytes is not recorded, because no later request fits it and a first-fit walk over one such entry
per form made a long session quadratic. `EMIT_JIT_MEMORY=pages` restores the stock manager for
comparison, and `EMIT_VERBOSITY=verbose` reports the arenas at exit. The JIT states
`setSupportConcurrentCompilation(false)`: on LLVM 22, LLJIT turns concurrent compilation on
whenever it is given a process control, and then clones every module through bitcode on emit,
which cost about 20% of each form with LLVM 22 until it was found.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, the change's `bench/repl-rss.py`, one session
per process, peak RSS:

| session | 0.24.0 | 0.25.0 |
|---|---:|---:|
| 1,000 definitions | 156.8 MB | 110.4 MB |
| 8,000 definitions | 534.4 MB | 157.0 MB |
| growth per definition | 55.2 KB | 6.8 KB |
| 8,000 expressions | 240.1 MB | 109.4 MB |
| growth per expression | 17.2 KB | 0.6 KB |

After 8,000 definitions the arenas hold 3.6 MB in 256 pages, where 0.24.0 used about 24,000
pages. Most of what remains is the collector's heap, not the JIT. With 4 KB pages, Linux lost
less to rounding (0.24.0: 19 KB per definition on x86_64, 17 KB on arm64) and gains less:

| per form, 1,000 to 8,000 | macOS arm64 | Linux x86_64 (Rosetta 2) | Linux arm64 |
|---|---:|---:|---:|
| definition, 0.24.0 to 0.25.0 | 55.2 to 6.8 KB | 19.0 to 7.7 KB | 17.3 to 6.9 KB |
| expression, 0.24.0 to 0.25.0 | 17.2 to 0.6 KB | 5.9 to 1.7 KB | 5.4 to 1.3 KB |

The gates were 8 KB per definition and 4 KB per expression; both pass everywhere, with the least
margin on x86_64 (3 to 5%), which ran emulated on Apple silicon. Time per form is within 2.5% of
`EMIT_JIT_MEMORY=pages` over ten alternating pairs in each of two sessions on all three, and
`emit run` is within 2.1% of 0.24.0. On riscv64 (QEMU) the call stubs of #246 install on the
packed layer and a 1,000-definition session passes. The per-form IR is byte-identical for the
85-transcript REPL corpus.

## P41 — A file input port read and copied its whole file at open

**Related performance issue** [#289](https://github.com/bwbensonjr/emit/issues/289). The
on-demand reader it builds on is [P39](#p39--a-multi-line-form-at-the-prompt-was-re-scanned-on-every-line).

**Status:** ☑ done · **Kind:** memory · **OpenSpec change:** `repl-memory-and-streaming-file-ports`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-21-repl-memory-and-streaming-file-ports/measurements.md)).

**Symptom.** `open-input-file` and `open-binary-input-file` read the whole file before returning
the port. Reading the first line of a 256 MB file peaked at 578 MB on 0.24.0, counting its lines
at 994 MB, and summing a 256 MB binary file in blocks at 977 MB. A file larger than about half of
memory could not be opened, and a named pipe returned nothing until its writer closed.

**Cause.** The port was a string, or a bytevector, plus a cursor, made from the whole file at
open: `rt_read_file` grew a buffer by doubling and then copied it into the string, about 2.3
times the file at the peak.

**Fix.** A file port reads on demand through the per-port runtime buffer that standard input
already used (P39), generalized to a buffer per port in text or byte mode. A regular file of at
most 64 KiB is still read whole, into a string or bytevector of exactly its size, and holds no
descriptor afterwards. Any other file keeps its descriptor and is read 64 KiB at a time with
`read(2)`; a text refill appends whole characters only, carrying the bytes of a split UTF-8
sequence. The descriptor closes at end of input, at `close-port`, or by a collector finalizer, and
an open that finds descriptors exhausted collects and retries once. Every input operation starts
by letting the port drop what it has consumed once the unread rest is at most an eighth of its
text, so the buffer stays near the longest operation rather than the file. `load` still reads its
file whole, for its line counting and error locations. The 64 KiB threshold was timed against
reading whole from 4 KiB to 8 MiB: below it a stream's per-open costs make it up to 1.85 times
slower; above it streaming is within 2 to 6% of reading whole for text and 8 to 13% for bytes,
which reading whole would buy with memory proportional to the file.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, `emit build` executables, peak RSS:

| program on a 256 MB file | 0.24.0 | 0.25.0 |
|---|---:|---:|
| first line by `read-line` | 578 MB | 2.8 MB |
| every line by `read-line` | 994 MB | 9.7 MB |
| first 100 bytes by `read-bytevector` | 771 MB | 2.7 MB |
| every byte by `(read-bytevector 4096)` | 977 MB | 3.6 MB |

Reading a whole file is no slower than 0.24.0 from 64 KiB to 256 MiB over ten alternating runs,
and 3% faster at 256 MiB (1.489 s -> 1.447 s by `read-line`, 1.247 s -> 1.206 s by blocks). A
hello-world executable grows by 160 bytes, 38,344 -> 38,504. Two defects in the shared buffer
surfaced while timing, and both were fixed: a port compacted only when an operation began at the
exact end of its text, which a file's chunks seldom give, and the buffer stepped and indexed every
codepoint eagerly where an ASCII string keeps no index.

## P42 — Every global assignment was rooted forever

**Related performance issue** [#291](https://github.com/bwbensonjr/emit/issues/291).

**Status:** ☑ done · **Kind:** memory · **OpenSpec change:** `retention-output-and-jit-fixes`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-22-retention-output-and-jit-fixes/measurements.md)).

The separate process-startup residual in #295 was traced in part to repeated per-process
work reading and hashing the executable. `reduce-startup-literal-and-tensor-costs`
uses LLVM's bulk read and keeps the same cache identity bytes. With and without the
read change on the same compiler snapshot, paired warm packed wall time fell by
24 to 29 ms across two sessions. See the [startup phase attribution](../openspec/changes/archive/2026-12-29-reduce-startup-literal-and-tensor-costs/measurements.md#startup-phase-attribution-and-candidate)
for `pages`, `--emit`, and production controls.

**Symptom.** A program that called `read` 2,000,000 times peaked at 133 MB, against 3.4 MB for
the same loop calling `read-char`, and its live heap grew by about 16 bytes per call. A library
setter called in a loop with a fresh pair peaked at 45 MB after 1,000,000 calls and 87 MB after
2,000,000. Nothing the program kept explained either.

**Cause.** A global slot lives in JIT memory or in an executable's data, which the collector does
not scan, so the `global-set!` lowering passed every stored value to `rt_root`, which appended it
to an uncollectable root table. Nothing ever removed an entry, so every value a global ever held
stayed alive, and the table itself grew by 8 bytes per store. `read` assigns the reader's
`rd-more` global twice per call, and a library's own globals are persistent on every execution
path, so the leak reached ordinary programs, not only the REPL it was written for.

**Fix.** The lowering now calls `rt_root_slot(slot, v)` with the global's address. An
open-addressed index from slot address to root-table entry, doubling at half full, gives each
global one entry, and a store overwrites it. A replaced value is garbage once nothing else holds
it, and the table grows with the number of globals. `rt_root` stays for code compiled by 0.25.0
and earlier. The generated IR changes in exactly one way: each `rt_root(v)` call becomes
`rt_root_slot(slot, v)` with the same value and the same store after it.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, `emit build` executables, live heap from
`GC_PRINT_STATS` and peak RSS:

| program, 2,000,000 calls | 0.25.0 live | 0.25.0 peak | now live | now peak |
|---|---:|---:|---:|---:|
| `read` from a fresh string port | 32,784 KiB | 133,376 KiB | 16 KiB | 3,408 KiB |
| `read-from-string` | 16,404 KiB | 65,808 KiB | 16 KiB | 3,408 KiB |
| library setter with a fresh pair | 36,655 KiB | 86,976 KiB | 4 KiB | 3,344 KiB |
| `read-char` control | 16 KiB | 3,376 KiB | 13 KiB | 3,408 KiB |

Overwriting an entry is cheaper than appending one. 10,000,000 stores to a library global take
0.024 s built against 0.050 s, and 0.137 s against 0.158 s under `emit run -O2`. The reader corpus
is unchanged built (0.076 s against 0.075 s median, with the same CPU time and the same 17
collections) and 4% faster under `emit run`, together with P43.

## P43 — Packed JIT code ran slower than page-per-module code

**Related performance issue** [#295](https://github.com/bwbensonjr/emit/issues/295). The
packing memory manager it corrects is [P40](#p40--each-repl-form-held-whole-pages-of-jit-memory).

**Status:** ☑ done · **Kind:** speed · **OpenSpec change:** `retention-output-and-jit-fixes`
(evidence: its [`measurements.md`](../openspec/changes/archive/2026-12-22-retention-output-and-jit-fixes/measurements.md)).

**Symptom.** `emit run -O2` was 4 to 7% slower on 0.25.0 than on 0.23.3 on the reader corpus and
the string benchmark, and `EMIT_JIT_MEMORY=pages`, the stock memory manager, recovered most of
it: the corpus took 0.190 s packed and 0.179 s with pages, and `str` 0.893 s and 0.847 s.

**Cause.** The packing manager took one 1 GiB reservation, which the kernel placed about 8.8 GiB
from the host image on macOS arm64. An arm64 direct branch reaches ±128 MiB, so JITLink routed
every call from JIT code into the runtime through a stub, a load and an indirect branch. The stock
manager maps each graph on its own, and the kernel puts those small mappings just above the host,
within reach. A temporary build with a 16 MiB reservation, which landed at +116 MiB, ran `str` at
page speed; a `sample` profile could not show the stubs, which are anonymous JIT addresses like
their callers.

**Fix.** No 1 GiB range near the host is free: within 128 MiB lie the dylibs, malloc zones, the
collector's heap and `libLLVM` from about +170 MiB, and Darwin honors an `mmap` hint only when its
range is free. `src/jit-memory.h` now keeps a chain of 8 MiB regions, each of four 2 MiB slots in
the old order (read-only, read-write, code, other), so compact unwind's forward 32-bit offsets
still hold. A region is kept where the kernel puts it when its code slot is within 120 MiB of a
runtime function, and is otherwise placed at the first honored hint, walking away from that
function in 2 MiB steps. A graph goes to the newest region with room; one larger than a slot gets
a region sized to fit. `emit run` and `emit repl` reserve the first region before compiling,
because a long compile grows the collector's heap into the nearby gaps first. A region that cannot
be placed within reach still works, through stubs. `EMIT_VERBOSITY=verbose` reports
`regions N, M within branch reach of the host` at exit.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, `emit run -O2`, ten alternating pairs after
two warm-ups, median seconds:

| program | 0.25.0 packed | 0.25.0 pages | now packed | now pages |
|---|---:|---:|---:|---:|
| reader corpus | 0.190 | 0.179 | 0.183 | 0.181 |
| `str` | 0.893 | 0.847 | 0.839 | 0.851 |
| hello-world | 0.080 | 0.079 | 0.084 | 0.084 |

Packed code is now within the 2% of page-per-module code that the `compiler-embedding` requirement
asks: 1.1% slower on the corpus and 1.4% faster on `str`. In 60 of 60 runs the first region was
within reach, its code slot 112 to 114 MiB from `rt_make_string`. A 20,000-definition REPL session
spilled into a second region out of reach and still ran correctly. REPL memory stays within P40's
bounds: 8,077 and 7,970 bytes per definition and 1,627 per expression on macOS, and on Linux
x86_64 under Rosetta 7,365 and 7,418 per definition against the same-host base's 7,845 and 7,713.
`build/emit` grows by about 96 KB (2.6%); built executables do not change.

The issue also reported a hello-world delay of about 4 ms, which this does not fix. Bisected
over release builds it arrives with 0.25.0 (0.081 s on 0.24.0, 0.084 s on 0.25.0) and is user
time on the JIT side, under either memory policy; the program's own compile, admit and
materialize steps are no slower. 0.26.0 adds about 1.4 ms more of the same kind (0.083 s to
0.085 s, installed builds), equally under `EMIT_JIT_MEMORY=pages`, so not from the region
chain. That release left the startup question open.

**v0.26.3 follow-up.** The executable read and hash optimization in
`reduce-startup-literal-and-tensor-costs` reduced the warm startup cost. A direct check of
clean v0.23.0 and v0.26.3 installs on macOS 26.6.2 arm64 used LLVM 23.1.4 and libgc 8.2.12.
`emit run -O2 hello.scm` printed `hello` and a newline in every run. Both releases ran outside
a project manifest with the shared Emit cache disabled. Each cold sample used a fresh user
cache directory, with the OS file cache warm. The two sessions reversed the alternating order.

| Check | Pairs | Median paired wall change | Median paired user CPU change |
| --- | ---: | ---: | ---: |
| Cold, defaults | 60 | -145.1 ms | -86.1 ms |
| Warm, defaults | 40 | -14.2 ms | -13.6 ms |
| Cold, `--emit` | 24 | -208.0 ms | -153.2 ms |
| Cold, pages on v0.26.3 | 24 | -149.7 ms | -95.7 ms |

Deltas are v0.26.3 minus v0.23.0. The two cold default medians were -144.2 and -146.7 ms,
with a pooled 95% median interval of -151.0 to -142.0 ms. The original regression did not
reproduce. [Issue #295 closure evidence](https://github.com/bwbensonjr/emit/issues/295#issuecomment-8203552529) records the build commands and ordered cold deltas.

---

## P44 — Each REPL redefinition allocated a new global

**Related issue** [#306](https://github.com/bwbensonjr/emit/issues/306), a semantics change whose
evaluation asked for these figures.

**Status:** ☑ done · **Kind:** memory · **OpenSpec change:** `repl-redefinition-in-place`
(evidence: its `measurements.md`).

**Symptom.** Every `define` of a name already defined at the prompt allocated a new generation
global, `name.gN`, with its own root-table entry. The previous value stayed reachable through the
old global for the rest of the session, even when nothing could call it.

**Cause.** The REPL treated a redefinition as a new binding, so that forms compiled earlier kept
the old one. Issue #306 changed that contract: a redefinition now stores into the name's existing
session global, as `set!` already did, so earlier callers see the new definition and the old value
is garbage once nothing else holds it.

**Measured.** macOS arm64 (Apple M3), LLVM 23.1.4, `build/emit repl` at the default `-O1`. Each
session defines `f` and a caller, redefines `f` N times, then calls the caller 1,000,000 times.
Medians of 3 runs before, 5 after:

| | before, N = 1,000 | before, N = 4,000 | after, N = 1,000 | after, N = 4,000 |
|---|---:|---:|---:|---:|
| generation globals defined | 1,006 | 4,006 | 6 | 6 |
| peak RSS | 81.6 MB | 91.3 MB | 79.9 MB | 83.9 MB |
| ns per caller call | 8 | 7 | 8 | 8 |
| JIT code (r-x) | 372,172 B | 780,172 B | 380,172 B | 812,172 B |
| JIT data (rw-) | 236,720 B | 692,720 B | 228,720 B | 660,720 B |

Per redefinition, peak RSS growth fell from about 3.2 KB to between 0.9 and 1.3 KB (the 3-run and
5-run measurements), and the global count no longer grows. The call cost is unchanged, because a call to a session global already loaded the
slot at each call. Time per redefinition form, about 2.9 ms, is the cost of compiling and
materializing a form and is unchanged. JIT code (about 140 bytes) and data (about 144 bytes) per
redefinition are also unchanged, because each form still materializes its own module and nothing
reclaims a superseded procedure's code.

## Maintaining this file

Keep existing P headings and anchors when updating the historical record. Preserve
measurements, relevant trade-offs, and links to completed OpenSpec changes. Record new
measurements or design decisions here or in a checked-in report and link that evidence from
the relevant issue.

Follow the [performance evaluation process](PERFORMANCE-EVALUATION.md) to
file or update an issue, link the work to an OpenSpec change, and record its resolution.
