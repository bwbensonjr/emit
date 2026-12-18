# Design

## Context

See `proposal.md` (Why) for the motivation and the bundling rationale. This section records only
the current code facts the decisions depend on.

- **Literal lowering.** `encode-const*` in `src/emit.ss` (about line 374) has two halves.
  - Flonums are already constant objects: `@.flo.N = private constant { i64 8, double D }`, used
    through `ptrtoint` and `or 7`.
  - Symbols are already cached per site, in a `@.sym.slot.N` slot.
  - Strings call `rt_make_string` on every evaluation. Pairs, vectors, and bytevectors allocate and
    then fill, one runtime call per element.
  - The identity memo `*const-memo*` is an association list searched with `assq`. It is reset at
    each outer constant.
  - Static closures already tag a pointer inside a global initializer with a constant expression:
    `ptrtoint (ptr getelementptr (i8, ptr G, i64 4) to i64)` (`static-closure-const`).
- **Runtime layout.**
  - A tag-7 object is discriminated by its header word, word 0. `is_ext` and `ext_hdr` read it, and
    about 34 sites go through those two functions.
  - A string is `{ HDR_STRING, byte-length, cp-length, char *bytes, cpidx *index }`. Word 4 is a
    codepoint index built lazily, on the first random access to a non-ASCII string, with
    `GC_MALLOC_ATOMIC`.
  - Every store into a string, vector, or bytevector reaches one of three runtime functions:
    `rt_string_set`, `rt_vector_set`, `rt_bytevector_u8_set`. The bulk mutators (`string-fill!`,
    `string-copy!`, `vector-fill!`, `vector-copy!`, `bytevector-copy!`, and `read-bytevector!`
    through `bytevector-copy!`) are prelude loops over those three.
  - Flonum header tests compare the raw word with 8, both in `is_flonum` and in emitted IR.
- **Collector.** libgc scans an executable's data segment, but not the memory LLJIT allocates for
  JIT code and data. The intern table is uncollectable, which is why the symbol slot needs no
  root (archived `remove-hot-path-overheads`, D5).
- **Variadic entries.**
  - Every rest body already has a second entry at exactly the minimum arity, under a label derived
    by `minimum-entry-label` (`src/passes/lower.ss`). Export rows carry it as a fifth field, and
    known calls choose it when the argument count equals the minimum.
  - A rest body that begins with the `%binary-entry` marker also gets an `argc == 2` branch
    (`remove-hot-path-overheads`, D6).
  - `string-append` used as a value, or through `apply`, is `left-fold-eta` over binary
    `%string-append` (`src/parse.ss`, around line 265). That fold is quadratic in total bytes.
- **REPL groups.** `repl-compile-source-form` (`src/repl-core.ss:278`) lowers a group as follows:
  - first, the `global-set!`s for carried prior values (`repl-group-carries`);
  - then each piece, in source order.

  A new generation slot starts as fixnum 0. That is why `(define a (f 1))` ahead of `(define (f x)
  ...)` traps.
- **Reader.** For an unprefixed token, `rd-number` (`src/prelude.scm:1688`) runs the following
  before a symbol token is accepted:
  - `rd-numeric?`
  - `rd-flonum?`
  - `rd-nonfinite`, three case-insensitive comparisons
  - `rd-rational-body?`

  `string->number` shares `rd-number`.
- **Hosts.** The compiler runs under Chez (`src/compile.ss`, `(import (chezscheme))`, which
  includes the flat sources) and under Emit. The prelude exports `make-eq-hash-table`,
  `hash-table-ref/default`, and `hash-table-set!` from `(emit base)`, but Chez has none of those
  names.
- **Bootstrap.** Regen starts from a seed linked from the committed `bootstrap/` IR. The
  generator-loaded `lib/scheme/{file,read,load}.sld` must stay compilable by that seed. A prelude
  name that compiler source calls must exist in the seed's exports.

## Goals / Non-Goals

**Goals:**

- One regeneration and one full validation pass for every item in the bundle. Each item lands as
  its own commit, so a failure can be traced to one commit.
- Immutable literals with no new cost on any hot path: one masked header test on the three store
  functions, and nothing on reads.
- Keep every runtime change additive, so the regen seed still links.
- Before/after evidence for every performance item, recorded in `docs/PERFORMANCE.md` under the
  performance evaluation guide.

**Non-Goals:**

- One-time initialization for literals that hold symbols or pairs (the rest of #253). Those are
  still built at run time; they are only marked immutable.
- Immutable or shared quoted pairs. A pair has no header word, so it cannot carry the flag.
- Making `symbol->string` results immutable or shared. R7RS permits it, but a symbol stores its
  name as a C string, so it saves nothing.
- Lowering direct n-ary `string-append` calls differently. Their argument count is syntactic and
  small.
- An "unassigned variable" marker for REPL slots (#269's second suggestion). Hoisting removes the
  case the issue reports, and the marker would touch the printer, the emitter, and the type names
  for a diagnostic. It stays on the issue.
- A general escape analysis, or entries for every arity of a variadic procedure.

## Decisions

### D1: The immutable flag is one header bit, masked in one place

- `HDR_IMMUTABLE = (intptr_t)1 << 16` is ORed into the header of an immutable string, vector, or
  bytevector.
- `ext_hdr` returns `as_ptr(v)[0] & ~HDR_IMMUTABLE`, and `is_ext` uses `ext_hdr`. Every existing
  type test, switch arm, printer, `equal?`, and hash is therefore correct unchanged.
- `is_flonum` and the emitter's inline flonum test keep comparing the raw word. Flonums never carry
  the flag, and that invariant is stated where `HDR_IMMUTABLE` is defined.
- A predicate `rt_mutable_p`, exposed as the primitive `%mutable?`, answers for the three kinds.

Alternatives considered:

- A distinct header code per kind (`HDR_ISTRING`, and so on). That doubles every type test and
  switch arm.
- A side table of immutable addresses. That puts a lookup on every store, and needs weak entries
  for heap-built literals.

### D2: The three store functions check after their bounds check

- `rt_string_set`, `rt_vector_set`, and `rt_bytevector_u8_set` raise a catchable error after
  their existing tag, fixnum, and index checks: `"<op>: immutable <kind>"`, with the object as the
  irritant. An out-of-range store on a literal therefore keeps reporting the range.
- The bulk mutators in the prelude check `(%mutable? dest)` up front, only when their range is
  nonempty. The error then names the procedure the user called, and nothing is partly written.
  This covers `string-fill!`, `string-copy!`, `vector-fill!`, `vector-copy!`, and
  `bytevector-copy!`.
- `read-bytevector!` reports through `bytevector-copy!`.

Alternative considered: rely on the per-element check alone. The error would then name
`vector-set!`, and a fill would stop partway after writing nothing. That is safe, but the report is
misleading.

### D3: Static literals are constant globals, tagged with a GEP constant expression

`encode-const*` gains a static path for a datum that is "static-encodable":

- an immediate;
- a flonum;
- a string;
- a bytevector;
- or a vector whose elements are all static-encodable.

Each static object is emitted once per distinct datum (by identity, through the memo) as a private
global with `align 8`, and referenced as
`ptrtoint (ptr getelementptr (i8, ptr G, i64 7) to i64)`. That is the same spelling static closures
use, and it is valid inside another global's initializer. Nested static objects therefore reference
each other directly, and a cyclic static vector references itself.

- **String:** `{ i64 HDR_STRING|HDR_IMMUTABLE, i64 blen, i64 cplen, ptr @bytes, ptr null }`. An
  ASCII string is `constant`. A non-ASCII string is a writable `global`, because word 4 may receive
  its codepoint index later (D4). Identical string text within a unit shares one global. That
  replaces the per-site `@.str.lit.N` plus the `rt_make_string` call.
- **Bytevector:** `{ i64 HDR_BYTEVECTOR|HDR_IMMUTABLE, i64 n, ptr @bytes }`, `constant`.
- **Vector:** `{ i64 HDR_VECTOR|HDR_IMMUTABLE, i64 n, i64 e0, ... }`, `constant`. Elements are
  immediates or tagged static references.

A vector that is not static-encodable, because it holds a symbol or a pair, keeps today's
allocate-then-fill code, followed by a call to the new `rt_freeze(v)`. That function ORs the flag
in and returns `v`. A string or bytevector inside such a vector is still static. A pair keeps
today's code, and the strings and vectors inside it are static or frozen.

Alternatives considered:

- A per-site slot filled on first evaluation, as symbols do. That costs the first-call branch on
  every evaluation, and it needs a root in JIT memory for a heap-allocated literal.
- Static data with no immutability (Chez's model). A string's first width-changing `string-set!`
  would then store a heap pointer into JIT memory, which the collector does not scan.

### D4: An immutable string's codepoint index is uncollectable

`cpidx_build` allocates with `GC_MALLOC_ATOMIC_UNCOLLECTABLE` when its string is immutable. It
falls back to `GC_MALLOC_UNCOLLECTABLE` if the libgc build lacks the atomic variant, which a
configure-time check decides. A static string can live in JIT memory, where the collector would not
see the pointer in word 4. The leak is bounded: at most one index per non-ASCII literal per process,
and only once that literal has been indexed. ASCII strings never build an index.

Alternative considered: compute the index at compile time and emit it as constant data. That makes
every string constant, but it puts a UTF-8 breadcrumb computation into the emitter, which both hosts
would have to agree on byte for byte.

### D5: The identity memo is a host-neutral eq hash table

`*const-memo*` becomes a `make-eq-hash-table` created per outer constant, read with
`hash-table-ref/default` and written with `hash-table-set!`. Those names are already exported by
`(emit base)` in the seed, so this needs no staged pass. `src/compile.ss` defines the same three
names over Chez's `make-eq-hashtable`, `hashtable-ref`, and `hashtable-set!`, ahead of its includes,
and so does any other Chez entry that includes `src/emit.ss`. The memo scope (reset per outer
constant), the identity semantics, and the allocate-before-fill order are unchanged. Emit's
collector does not move objects, so the eq hash of a datum is stable for the table's lifetime.

Alternative considered: a private balanced tree keyed by a counter stamped on each datum. That
needs per-object storage, which neither host gives a datum.

### D6: Variadic string-append joins in one runtime call

`string-append`'s fold eta becomes `(lambda gs (seq (primcall %binary-entry ...) (primcall
%string-append-list gs)))`, so the D6 `argc == 2` branch keeps the binary path.
`rt_string_append_list` does the following:

1. Walks the list once, checking each element with the existing `string-append` tag diagnostic and
   summing byte and codepoint lengths.
2. Allocates once and copies each piece once.
3. Builds the string object around the buffer without the second copy and the `utf8_count` rescan
   that `rt_make_string` does, through a new internal constructor that takes ownership.

Zero arguments returns a fresh `""`.

Alternative considered: keep the fold and balance it by halves, as the emitter's `concat-strings`
does. That is O(n log n) and still allocates intermediates. The list is already in hand, so one
pass is simpler.

### D7: A rest body that only destructures its rest list gets a minimum + 1 entry

**Eligibility.** A rest body is eligible when all of the following hold:

- its rest variable is never assigned;
- every reference to it is the operand of `%null?`, `%pair?`, `%car`, or `%cdr`;
- its fixed parameter count is below `K`, so the extra argument arrives in a register.

**The entry.** For an eligible body, `lower` derives `optional-entry-label` beside
`minimum-entry-label`, and the emitter emits a third entry. Its body is the original body with these
substitutions:

| Original form | Becomes |
|---|---|
| `(%null? r)` | `#f` |
| `(%pair? r)` | `#t` |
| `(%car r)` | the positional operand `%a{f}` |
| `(%cdr r)` | `'()` |

**Calls.** The export row gains an optional sixth field carrying the label, present only for
eligible bodies. A known call with exactly minimum + 1 arguments targets the label when the row has
one. Older artifacts and ineligible bodies keep the ordinary entry. That is the same rule the
minimum entry uses for four-field rows.

**Prelude.** The procedures are rewritten to qualify:

- `read-char`, `peek-char`, `read-line`, `read-string`, `read`, and `char-ready?` destructure
  their rest list inline. They call a new private `%input-port-arg1 p more who` with `(car rest)`
  and `(cdr rest)`, instead of passing the list to `%input-port-arg`.
- The too-many-arguments error rebuilds its irritant list with `(cons p more)`, so its text is
  unchanged.
- `number->string` already qualifies.

Alternatives considered:

- **A stack-allocated one-element rest list.** It needs the same escape analysis, plus a dangling
  pointer if the analysis is wrong.
- **A native optional-parameter form** in the parser and expander. That is new surface syntax to
  get one entry.
- **Integrable runtime primitives**, the output side's route. That moves Scheme port logic into C
  for one family of names.

### D8: A REPL group hoists its new lambda definitions

In `repl-compile-source-form`, after `carries` is computed and before the pieces are lowered, the
group's forms are partitioned.

- **Hoisted:** a form is hoisted when all of these hold:
  - it is a `define` whose expanded value is a `lambda`;
  - its target is defined once in the group;
  - its target is not among `carries`, so it has no prior value.
- **Order:** hoisted pieces are lowered first, in their relative source order. They follow the carry
  `global-set!`s and precede the remaining pieces, which keep source order.
- **Safety:** a hoisted piece only allocates a closure, so moving it cannot reorder an observable
  effect.
- **Locations:** each top-level location is keyed by name, so source locations are unaffected.

This matches the batch top level, which binds procedure definitions before other initializers
(`src/core.ss`, around line 398). It also leaves the existing redefinition rule ("a group's
redefinition starts from the value it redefines") untouched, because a carried name is never
hoisted.

Alternative considered: a full `letrec*`-style reordering. That would contradict the redefinition
rule and the "defined twice is one variable" rule.

### D9: The reader rejects a token on its first character

The unprefixed branch of `rd-number` answers `rd-not-a-number` immediately when the token's first
character cannot begin a radix-10 number. Only a digit, `+`, `-`, or `.` can. Every classifier in
the chain, `rd-rational-body?` included, requires one of those first. A prefixed token is untouched.
`string->number` takes the same path, so the two stay aligned. The 200,000-token corpus from
`tools/gen-reader-bench.ss` gives the before/after evidence. If the profile shows that the
`substring` in `rd-atom` dominates instead, that is recorded, and only the early rejection ships.

### D10: #258 is measure-first, with a stated no-go

First re-attribute the hello-world size on the current tree: compare symbols of the 0.17.0 and
current executables built with the same toolchain. If the binary-port kind test on the textual
output path still accounts for the bytes, fold it into the open-and-direction check
(`%check-output-port`), so the path reads the port record once. If it does not, record the
attribution in P29 and close #258 as a measured no-go. Either outcome completes the item.

### D11: riscv64 is one identifier in two places

`rt_platform_features` gains `#elif defined(__riscv) && __riscv_xlen == 64` consing `riscv64`.
The Chez driver's machine-type scan maps `rv64` (`rv64le` and `trv64le`) to `riscv64`. The check
runs under `tools/riscv64-check.sh`. It is not a required gate, because macOS and CI runners are
not riscv64.

### D12: The handoff task grammar excludes link labels

In `tools/release-handoff.sh`, a task is a list item whose bracket holds at most one character and
is not followed by `(`. That excludes `- [label](url)`. Any such bracket other than `x` or `X`
counts as unchecked. `test/release-handoff-tests.sh` gains three cases:

- a linked evidence bullet beside checked tasks, which passes;
- `- [ ]` and `- [~]`, which fail;
- `- [x]` and `- [X]`, which pass.

### D13: The conditional items are gated by a profile taken before any edit

#270 and #255 are profiled with the current native compiler (`sample` on macOS) before any compiler
source changes:

- #270: one late form in a session with about 1,000 definitions;
- #255: the 2,000-form macro file and a 2,000-definition file.

A fix joins this change only if both conditions hold:

- the profile names one function or data structure whose cost grows with session size or body
  size;
- the fix keeps the IL and IR unchanged, for example a list lookup becoming a table.

Otherwise the profile goes on the issue and the item leaves the bundle. This keeps an open-ended
investigation from holding the regeneration hostage.

## Risks / Trade-offs

- **[A program in the corpus mutates a literal] → it now traps.**
  - Mitigation: a pre-implementation audit (task 1.3) of the prelude, the shipped libraries, the
    compiler sources, the demos, and the tests. Literal-bound names that are later mutated are
    copied. Procedures R7RS calls "newly allocated" that return a nonempty literal (`number->string`
    returns `"0"`) get a fresh copy.
  - Programs outside the repo (pitch, Malt) get an error naming the object, not silent misbehavior.
    The CHANGELOG states the migration.
- **[The compiler mutates a literal it emitted under the seed] → the second self-compile traps.**
  - Mitigation: the source audit found no mutated name bound to a literal. Regen itself is the
    proof.
- **[A static object holds a heap pointer in JIT memory] → use-after-free.**
  - Mitigation: only word 4 of a non-ASCII string is ever written (D4, uncollectable). Vectors and
    bytevectors are `constant`, and the store functions refuse them before any write.
  - A REPL test indexes a non-ASCII literal, forces collections with `test/hot-path/gc-stress.scm`'s
    small heap, then re-reads it.
- **[An LLVM version rejects the constant expression] → emit failure.**
  - Mitigation: GEP plus `ptrtoint` is the form static closures already use on every supported
    LLVM. `or` and `add` constant expressions are avoided.
- **[A new primitive in a generator-loaded `.sld`] → the seed cannot compile it.**
  - Mitigation: `%mutable?` and `%string-append-list` are used only in `(scheme base)` members and
    compiler lowering, not in `lib/scheme/{file,read,load}.sld`.
  - Run `tools/gen-scheme-base.sh` before regen and confirm those three files reference neither
    primitive. If one does, stage a pass A.
- **[A minimum + 1 entry grows code size] → larger executables.**
  - Mitigation: only eligible bodies get the entry, about seven prelude procedures, and tree
    shaking drops it with its procedure.
  - Record hello-world and a port-heavy program's sizes before and after, and drop the entry for
    any procedure whose size cost outweighs the measured gain.
- **[A bundle failure is hard to localize] → long debugging after one regen.**
  - Mitigation: one commit per issue; `bash tools/test.sh units` under Chez after each commit;
    the Chez-hosted IR for each literal and entry change inspected before regen.
- **[Identical string literals become `eq?`] → a program comparing literals with `eq?` changes
  result.**
  - Mitigation: R7RS leaves it unspecified, and `eqv?` on strings already meant identity. Called out
    in the CHANGELOG.

## Migration Plan

1. **Baselines first,** on the 0.22.0 tree with no edits:
   - the literal loop from the investigation;
   - P14's repeated vector literal, and a cold `(scheme char)` import's IR bytes;
   - P18's 4k/16k/64k quoted lists;
   - P28's `apply string-append` at 1k/2k/4k;
   - P26's explicit-port loop;
   - hello-world bytes;
   - the reader corpus;
   - the #270 and #255 profiles.

   Recorded under the change directory.
2. **Commits,** one per item, each followed by `bash tools/test.sh units`:
   1. #212 (tools only, testable now with its own suite);
   2. #248;
   3. runtime D1, D2, D4, plus `rt_freeze`, `rt_string_append_list`, and `%mutable?`, all additive;
   4. prelude mutator checks and the literal audit fixes;
   5. emitter D3 and D5;
   6. D6;
   7. D7 and its prelude rewrite;
   8. D8;
   9. D9;
   10. D10, if it applies;
   11. any qualifying D13 fix.
3. **Regeneration:** `bash tools/gen-scheme-base.sh`, then `make regen`. Run it a second time if
   iteration 1 does not converge, which is expected because the emitter output changes.
4. **Validation:**
   - `bash tools/test.sh full`;
   - the classified reference suites;
   - `bash tools/test.sh source`;
   - the hot-path and GC-stress suites;
   - REPL and `load` suites;
   - the riscv64 check, where available.
5. **Docs and release:**
   - after measurements: `docs/PERFORMANCE.md` entries P12, P14, P18, P26, P28, P29, and P34;
   - `docs/return-values.md`, `docs/MODULES.md`;
   - `VERSION` 0.23.0, and `CHANGELOG.md` with the migration note.

**Rollback:** revert the pull request. The runtime changes are additive, and the previous bootstrap
is in git history.

## Open Questions

- Whether `GC_MALLOC_ATOMIC_UNCOLLECTABLE` is available in every libgc build Emit links (system,
  bundled, `--static-gc`). D4's fallback makes the answer a configure detail, not a design change.
- Whether identical string literals should also be shared across units in one executable, for
  example through `linkonce_odr` globals. It only affects size, and is left to measurement after
  this change.
