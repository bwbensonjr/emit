# Design

## Context

See `proposal.md` for why, and `docs/PERFORMANCE.md` P30–P36 for each overhead's measurement,
profile, and cause. This section covers only the constraints that shape how they are fixed.

- **Two kinds of input.** P30, P31, and P35 change `src/emit.cpp` and `src/runtime/runtime.c`:
  native host and runtime code, which reaches binaries through plain `make`. P32, P33, P34, and
  P36 change `src/parse.ss` and `src/emit.ss`, which are listed by
  `bash tools/compiler-inputs.sh --list` and so need `make regen`. `src/prelude.scm` is not
  touched, so `tools/gen-scheme-base.sh` is not needed.
- **The regen seed links against the new runtime.** `build/emit-boot` is built from the
  committed `bootstrap/*.ll` and the *working-tree* `runtime.c`. So every runtime entry point the
  old IR calls must still exist until the new bootstrap is committed. `rt_flonum_lit` is one.
- **Prior designs assumed the inlining that P30 shows never happens.** `checked-primitive-arguments`
  D2 ("`-flto` inlines the test back into the caller") and P16 rest on it. Nothing here changes
  their conclusions, but once P30 lands the claim becomes true.
- **The riscv64 link option.** `fix-riscv64-jit-and-aot` D2 passes the C compiler's target
  features to LTO with `--plugin-opt=-mattr`. It rejected rewriting the units with the LLVM API
  as heavier for the same result. For inlining the results are not the same (D1), so that
  rejection is reopened here with new evidence.
- **The performance-evaluation spec governs the evidence.** Fixtures are versioned with expected
  outputs, and timings come from `tools/performance-measure.py` (warmed, alternating, paired
  runs, raw samples kept), not best-of-N.

## Goals / Non-Goals

**Goals:**

- Every overhead in P30–P36 removed, with each spec scenario covered by a test.
- One `make regen` and one full validation pass for the whole change.
- Delivered executables no larger than before, beyond growth the change can explain, with 2% as
  the cap for unexplained growth.

**Non-Goals:**

- The JIT paths (`emit run`, `emit repl`). Their runtime lives in the host binary, so it cannot
  inline into JIT code. P31, P33, P34, P35, and P36 still apply to them, because those are
  runtime or emitter changes.
- The Chez driver's AOT link (`src/compile.ss`, `ship-lto`). It keeps its current link. It is a
  development and reference path, compared with the others on results, not on executable bytes.
- String literals, aggregate constants (P14), loop-carried flonums (P37), and a native
  `case-lambda` (P26's broader fix).
- Collector tuning (`GC_MARKERS`, heap sizing). P35 records the observation only.

## Decisions

### D1: Stamp the link's copies of the units with the C compiler's target attributes (P30)

`link_clang` already writes each unit to a temporary `.ll` file. Before the link, the host
adds `"target-cpu"` and `"target-features"` to every function definition in those files, as
one attribute group that each `define` line references. The values come from one probe of the
toolchain C compiler on an empty C function. That is the riscv64 probe, generalized to read
`target-cpu` as well, and run on every host. On riscv64 the stamp replaces the
`--plugin-opt=-mattr` option, so every host uses one mechanism. The stamp also copies
`tune-cpu` when the probe reports one: CI found that clang 23 on arm64 gives the runtime
`"tune-cpu"="apple-m5"`, and its inliner reported "conflicting target features" against units
stamped with matching `target-cpu` and `target-features` alone. Apple clang 21 reports none. Verbose narration names the CPU,
the count of enabled features, and their source.

Measured alternatives on macOS arm64 (Apple clang 21, a one-accessor reproduction):

- **LTO code-generation options** (`-Xlinker -mllvm -Xlinker -mcpu=apple-m1`, or `-Wl,-mcpu`).
  The inliner still reports "conflicting attributes". The inline-compatibility test compares
  *function* attributes, and an attribute-free function does not get the option's CPU for that
  comparison. `-mattr` through ld64 also splits the feature list on commas and fails the link.
- **Compile the runtime with `-mcpu=generic`.** Still conflicts: generic still lists
  `+neon,+fp-armv8`, which the attribute-free caller lacks.
- **Strip the runtime's attributes** (the review's prototype, −53% on `assoc`). It works, but it
  makes the runtime's code generation depend on LTO's defaults rather than on how the C compiler
  built it, and it also needs an IR rewrite. Raising the callers to the runtime's target keeps
  the runtime exactly as the C compiler compiled it.
- **Write the attributes in the emitted IR.** Rejected for the same reason riscv64 D2 rejected
  it: emitted and cached IR must stay host-independent, and byte-identical across paths.

**The stamp is textual, not an LLVM-API rewrite.** The first version of this decision parsed
each unit with the LLVM API the host links (`parseIR`) and wrote bitcode. Task 2.1 found that
the link compiler cannot read it: Apple clang 21 rejects LLVM 23 bitcode with "Unknown
attribute kind (105)", and LLVM's text printer can likewise spell what an older parser does not
know. The emitter writes every definition as one line ending in ` {` and writes no attribute
groups, so the host appends ` #0` to each `define` line and one `attributes #0 = { ... }` line
to the unit. The units stay in the emitter's own syntax, which every supported link compiler
already reads. A unit that breaks either assumption fails the link with a message naming it.

Measured in task 2.1 on macOS arm64: stamping the compiler-sized unit set (`build/schemec.scm`,
1,435 functions) takes 26 ms, against a link of minutes for that program and about two seconds
for a small one. If the probe fails, the link proceeds unstamped and says so, except on riscv64,
where an unstamped link is wrong (#247) and the probe failure is an error.

### D2: Use the mask-free jump pair for every shared jump buffer (P31)

`setjmp`/`longjmp` become `_setjmp`/`_longjmp` at every site whose buffer a runtime jump can
reach: the escape frames (`rt_run_guarded`, `rt_escape_to`), `rt_trap` delivery, `rt_main`, and
the host landing pads in `src/emit.cpp` and `src/run-boot.cpp`. A landing pad set with one pair
and reached with the other is not portable, so all of them change together. `jmp_buf` and the
`extern jmp_buf *rt_trap` interface are unchanged.

`_setjmp` is available on Darwin, glibc, and musl. glibc's `setjmp` already skips the mask, so
Linux behavior is unchanged and only macOS gets faster.

Restoring the mask matters only when a jump leaves a signal handler. None does:
`rt_stack_fault` writes its report and calls `_exit`, and there is no `SIGINT` handler. A
comment at the jump definitions states this, so that a future handler that unwinds knows to use
`siglongjmp`.

Alternative: `sigsetjmp(env, 0)`/`siglongjmp`. Same cost, but it changes the buffer type to
`sigjmp_buf` across the host-runtime interface for no benefit.

### D3: One inline small-object allocator over libgc's free-list protocol (P35)

`runtime.c` gets one `static inline` allocator, `rt_alloc_small`, used by `rt_cons`, `rt_box`,
`rt_alloc_words`, and `rt_make_flonum`. It pops runtime-owned free lists, two static arrays
indexed by size in granules, one `GC_I_NORMAL` and one `GC_I_PTRFREE`, and refills them out of
line with `GC_generic_malloc_many`, the `<gc/gc_inline.h>` protocol. Sizes past
`GC_TINY_FREELISTS` granules fall back to `GC_MALLOC`. libgc clears `NORMAL` objects when it
builds a list, and the pop clears the link word, so every object is fully zeroed, as
`GC_MALLOC`'s are. The closure-block code depends on that, because its slots are scanned before
they are patched.

**Not `GC_FAST_MALLOC_GRANS` itself.** That macro calls `GC_end_stubborn_change` out of line on
every pointer-holding allocation (a no-op unless manual dirty bits are in use, which they never
are here). The spec forbids a library call on the fast path, so the pop is written out.

Correctness rests on five facts. Each is stated in a comment where the free lists are declared,
and each is covered by a `runtime-allocation` scenario. Task 2.3 found facts 2 and 4 by
reproduction: the first version of this design had neither, and with either missing a C
reproduction and the GC-stress fixture corrupt live data within a few collections.

1. **Visibility.** The free-list heads are static data, which libgc scans as roots. A `NORMAL`
   list is linked through the first word of scanned objects, so the whole reserve is reachable.
2. **Pointer-free reserves do not survive a collection.** A `PTRFREE` list is linked through
   objects libgc does not scan, so only its head is reachable. A collection would reclaim the
   rest and hand them out again while the list still holds them. A start-of-collection callback
   (`GC_set_start_callback`, chained to any prior one) empties the `PTRFREE` lists, and the
   next allocation refills them. libgc's own thread-local lists avoid this with internal marking
   that client lists cannot use.
3. **Single mutator.** The lists are unsynchronized. `rt_run_on_big_stack` creates the Scheme
   thread and joins it before returning, so the host never calls the runtime while Scheme code
   runs. libgc's marker threads do not allocate.
4. **The extra byte.** With interior pointers recognized (libgc's default), the collector
   assumes every object ends in one byte `GC_MALLOC` adds for one-past-the-end pointers, and
   does not trace an object's last word. `gc_inline.h` leaves that byte to the client, so every
   size includes it: a pair is 32 bytes, as `GC_MALLOC(16)` makes it, and its `cdr` is traced.
5. **Kinds.** Flonums take the pointer-free kind, so their bits are never scanned as references.

With D1, the fast path inlines into Scheme code. The same code runs under `--static-gc`, and in
the JIT host, whose `runtime.c` is compiled into `build/emit`.

Alternatives:

- **Keep `GC_MALLOC`, which already uses thread-local lists.** That is the `pthread_getspecific`
  and the stub cost the profile shows.
- **`GC_FAST_MALLOC_GRANS` as written.** One library call per allocation, above.
- **A private bump allocator.** Not possible under a non-moving collector that has to own every
  object.

### D4: Closures whose captures are all compile-time constants are constant globals (P33)

This is an emitter-only change. `lower` and the IL are unchanged, so `--dump` output and the
dump-parity tests are unaffected.

- `(make-closure label ())` emits, once per label, a
  `@clo.<label> = private constant [1 x i64] [i64 ptrtoint (ptr @<label> to i64)], align 8`.
  At the use site it is `ptrtoint` of that global `or` the closure tag (4). The global is not
  `unnamed_addr`, so closures for different `lambda`s never merge.
- In a `closure-block`, a member is static if every value it captures is a static member of the
  same block. This is computed as a greatest fixpoint: start with the members whose captures are
  all group names, then repeatedly drop any member that captures a dropped one. A static
  member's slots are constant expressions:
  `ptrtoint (ptr getelementptr (i8, ptr @clo.<other>, i64 4) to i64)`. The other members are
  allocated and patched as today, and may capture static members as ordinary values.

The objects are never written after creation: captured mutable variables are boxes, and only
non-static members are patched. So they live in constant data. They hold no heap pointers, so
they need no GC root, and libgc ignores addresses outside its heap. That also holds in JIT
memory, which libgc does not scan. The `eq?` consequence is permitted by R7RS, and the one
procedure-identity test in the tree (`test/r7rs/r7rs-tests.scm:702`) compares two *different*
`lambda`s, which stay distinct.

Alternative: hoist capture-free closures to per-unit initialized slots. That still costs a load,
and it needs `__init` ordering and roots, where constant data needs neither.

### D5: Flonum literals become constant objects; symbol literals are cached per unit (P34)

- **Flonum.** `encode-const`'s inexact clause emits
  `@.flo.N = private constant { i64, double } { i64 8, double <ir-double d> }, align 8` and uses
  `ptrtoint` `or 7` (`TAG_EXT`, with header `HDR_FLONUM` = 8, as `runtime.c` defines them). It is
  memoized per distinct literal within a unit, as string globals already are. `ir-double` is
  already the canonical, path-independent spelling for every double, including the hexadecimal
  forms for non-finite values. `flonum-lit-text` and the emitted `rt_flonum_lit` calls go away,
  but **the runtime keeps `rt_flonum_lit`** for this change so that the regen seed, whose
  committed IR still calls it, links (Context). A follow-up may remove it once a bootstrap
  without it is committed. Flonum objects are never mutated in place (every arithmetic result
  is a fresh `rt_make_flonum`), so constant data is safe. Task 4.4 checks this.
- **Symbol.** The emitter already keeps one `@.str.sym.N` name global per symbol per unit. Each
  gets a companion `@.sym.slot.N = private global i64 0`. A use loads it, and on zero calls
  `rt_intern` and stores the result. The intern table is uncollectable and scanned, and the
  collector never moves objects, so the cached symbol stays valid without the slot being a root.
  That holds in JIT memory too.

Alternative for symbols: intern every one of a unit's symbols in its `__init`. It saves the
branch, but it runs for symbols tree-shaking would otherwise drop, and it adds to `__init`
ordering, which `defer-manifest-library-init` (P23) is pruning.

**Found in validation: the slot sequence exposed a quadratic in the emitter.** A symbol use
becomes nine IR lines instead of one, and the emitter joined each function's lines, and each
module's bodies and globals, with `(apply string-append LIST)`. Applied to a list, Emit's
variadic `string-append` folds left over binary appends, so the join recopies everything joined
so far. That is O(n²) bytes in the self-hosted compiler, though not under Chez. The first
regeneration exposed it. `(emit char)`'s Unicode table holds 3,410 quoted symbols in one
function, and its front half went from 6.0 s to 46.7 s. A cold REPL import of
`(scheme cxr)` went from 19.1 s to 52.8 s, which timed out in `library-partition-tests.sh`
under load. The fix is `concat-strings` in `src/emit.ss`, which joins by halves in
O(n log n) and emits byte-identical text. Every module-scale join site uses it. After the fix,
the table compiles in 1.6 s, the cold REPL import takes 5.0 s, and `make regen` drops from
632 s to 409 s. The fix landed before the second regeneration, so the change still has one
validation pass over its final compiler source.

### D6: A marker primcall gives the variadic etas a two-argument entry (P32)

`eta-integrable` (`src/parse.ss`) wraps the body of each fold eta (the `sum`, `diff`,
`product`, `quot`, `cmp`, `cmp-rev`, `cmp-le`, `cmp-ge`, and `str` kinds) as
`(seq (primcall %binary-entry (const RAW) (const KIND)) FOLD-BODY)`. When the emitter emits the
**general entry** of a rest-only code body that *begins* with this marker, it emits
`argc == 2` first. That branch computes the kind's two-argument result from `%a0` and `%a1`
through the same primcall lowering a direct `(op a b)` call uses, so the inline fixnum path and
the error reporting are shared and identical. Then it returns. Any other `argc` falls through to
the existing prologue and fold. Everywhere else, including a marker that known-call inlining
moves into another body, the marker emits nothing. Correctness therefore never depends on the
marker surviving. The two-argument results follow the fold's own pairwise rule (the
`cmp-pair`/`cmp-le` definitions), which is what makes `(<= +nan.0 1.0)` agree.

The marker is added to the effectful primcall set, as `%form-location` is, so `simplify` keeps
it. It takes no variables, so `free-vars`, `convert-assignments`, and `convert-closures` pass it
through unchanged. With D4, the eta's outer closure and its `loop` closure are static, and the
two-argument call allocates nothing.

Alternatives:

- **A native `case-lambda` IL form.** It is the general answer P26 wants, but every pass would
  have to learn a new binding form. The marker is a strict subset that a later `case-lambda` can
  replace.
- **Rely on D3, D4, and D7 alone.** That would still allocate two pairs and call
  `rt_build_rest` per call, and the spec requires no allocation.

### D7: The rest prologue spills to an entry-block `alloca` (P36)

`emit-build-rest` gets its own spill: an `alloca [K x i64]` in the entry block, filled and passed
to `rt_build_rest`. `emit-spill` keeps heap-allocating for call-site overflow vectors, where the
callee may read them later (P27 stays open). The Scheme thread's stack is registered with libgc,
so the staged values stay visible while `rt_build_rest` allocates. The alloca is dead before any
`musttail` and is never passed to one. LLVM accepts `musttail` in a function with static
allocas, and the `musttail` scenario's ten-million-iteration loop verifies it.

### D8: Order the work so that one barrier and one validation pass cover it

Each phase is in `tasks.md`.

1. **Baseline (no source edits).** Commit the eleven fixtures and their expected outputs. Build
   "before" executables and provenance metadata with the current `build/emit` and keep them under
   `build/`, uncommitted.
2. **Host and runtime (D1–D3).** Edit, `make`, then check only the fixtures and the new
   structural tests (runtime inlining, mask-free symbols, allocator). Measure each item as it
   lands, for attribution. No suite runs here, because phase 5 runs them over this code anyway.
3. **Compiler (D4–D7).** Iterate with `bash tools/test.sh units` and the Chez source driver on
   the fixtures. Update IR-shape tests that name `rt_flonum_lit` or the closure-record shape.
   Finish every compiler-source edit, including comments, before step 4.
4. **One barrier:** `make regen`, expected to converge at iteration 2.
5. **One validation pass:** `bash tools/test.sh full`, `bash tools/test.sh units`, the reference
   suites `tools/test.sh` classifies for these inputs, and `bash tools/test.sh source`. Then
   refresh the module-scaffold baseline under its header protocol, and push for CI, which covers
   Linux for D1 and D2.
6. **Evidence and records:** paired measurement of before and after executables, executable
   sizes, the `docs/PERFORMANCE.md` updates, and the version and changelog.

If a compiler item fails late, the host and runtime half stands alone. It needs no
regeneration, so it can be split into its own pull request without repeating phase 5's
compiler checks.

## Risks / Trade-offs

- [Scheme code is now compiled for the C compiler's CPU (`apple-m1`, `x86-64`, `rv64gc`), not
  LTO's default] → That is the runtime's baseline already, so an executable runs wherever its
  runtime does. Executables change bytes on every host; `aot-codegen`'s REMOVED requirement
  records this.
- [Inlining grows code] → The review's prototype shrank `assoc` by 1.2%. Sizes are measured for
  hello-world and every demo, and unexplained growth over 2% blocks the change.
- [An unsynchronized allocator breaks under a future second mutator] → The invariant is a spec
  requirement and a comment at the declaration, so threads cannot arrive silently.
- [A missing `musttail`, a dropped marker, or a mis-tagged constant] → Each has a scenario test:
  the musttail loop, the eta IR check, and the fixtures that exercise closures and flonums on
  every path.
- [Path byte-identity: Chez driver vs self-hosted] → New emitter code follows the `let*`
  sequencing rule (issue #11) for every temp-allocating step. `tools/test.sh source` and the
  dump-parity suites prove it.
- [The Linux effect of D1 is unmeasured] → The `assq` inlining scenario runs in CI on x86-64
  Linux. riscv64 is checked on demand with `tools/riscv64-check.sh`, which needs Docker (task
  6.6).

## Migration Plan

No user migration is needed. Cached artifacts are keyed by `compiler_digest()`, so entries from
0.21.1 are ignored and rebuilt. To roll back, revert the merge. The runtime keeps
`rt_flonum_lit`, so mixed old and new IR still links during the regen that reverting implies.

## Open Questions

- Whether `GC_MARKERS=1` should become the default for small heaps is left to measurement after
  D3. It changes no spec and no task here.
