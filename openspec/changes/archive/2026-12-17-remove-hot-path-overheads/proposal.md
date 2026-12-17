# Proposal

## Why

A review against Chez Scheme 10.4.1 (`docs/PERFORMANCE.md`, "The 2026-12-17 review", P30–P37)
found Emit at parity or better on fixnum and call-heavy code, but 2–5x slower on allocation,
list library calls, and escapes, and 23x slower when `+` is passed as a value. Every gap traced
to overhead in the generated code or the runtime, not in the algorithms: runtime primitives that
LTO never inlines, signal-mask system calls on every escape, heap allocations of closures and
literals that are constant, and an out-of-line allocator call for every `cons`. Prototypes of
two fixes measured −53% on `assq`-heavy code and −63% on `call/cc`. Both are host and runtime
edits that need no compiler regeneration.

Seven of the eight entries are fixed here in one change. Each would otherwise need its own native
validation, and the four compiler-side ones would each need its own `make regen`. Ordering the
work so that every edit lands before a single regeneration barrier means one full validation pass
for all seven.

## What Changes

Host and runtime (no regeneration needed on their own):

- **P30. Runtime primitives inline into Scheme code.** `emit build` stamps every function in
  its temporary link copies of the units with the toolchain C compiler's `target-cpu` and
  `target-features`. The emitted and cached IR stay attribute-free. This generalizes, and
  replaces, the riscv64-only `-mattr` link option from `fix-riscv64-jit-and-aot`. On aarch64 and
  x86-64 the link command and the delivered executables change. The same mechanism keeps
  riscv64 correct.
- **P31. Escapes stop saving the signal mask.** The runtime's escape frames and the trap
  landing pads shared with the host use `_setjmp`/`_longjmp`. No signal handler unwinds by
  `longjmp`, so nothing depends on the mask being restored.
- **P35. Small objects are allocated by an inline fast path.** `rt_cons`, `rt_box`,
  `rt_alloc_words`, and `rt_make_flonum` share one allocator over libgc's
  `GC_FAST_MALLOC_GRANS`, with runtime-owned free lists. It is sound because one thread at a
  time runs Scheme code and the runtime. With P30 the fast path inlines into Scheme code.

Compiler (one `make regen` for all four):

- **P33. Constant closures are static.** A closure that captures nothing, or captures only
  members of its own `closure-block` group that themselves capture nothing outside that group,
  is emitted as a constant global instead of being heap-allocated at every evaluation.
- **P34. Flonum and symbol literals are built once.** A flonum literal becomes a constant
  `{HDR_FLONUM, double}` global, written with the existing canonical `ir-double` formatter, and
  `rt_flonum_lit` is retired. A quoted symbol gets a per-site cache slot that `rt_intern` fills
  on first evaluation. String literals keep their per-evaluation copy, because sharing them
  would change what mutating a literal does.
- **P32. A variadic primitive passed as a value has a two-argument fast entry.** The
  value-position etas of `+ - * / = < > <= >= string=? string-append` carry a marker the
  emitter turns into an `argc == 2` entry. That entry computes the binary operation before any
  rest list exists, and every other argument count takes the existing fold.
- **P36. A variadic prologue spills its arguments to the stack.** `rt_build_rest` reads the
  positional registers from an entry-block `alloca` rather than a fresh heap block.

Not changed: P37 (loop-carried flonum unboxing) is high cost and is re-measured after this
change. P34's string-literal half and P14's aggregate constants stay open. Nothing here changes
the `emit run`/REPL JIT link, whose runtime lives in the host and is not inlined.

Observable differences, all permitted by R7RS: two evaluations of the same capture-free `lambda`
now return `eq?` procedures, and two evaluations of the same flonum literal return `eq?`
flonums.

## Capabilities

### New Capabilities

- `runtime-allocation`: how the runtime allocates heap objects: the inline small-object fast
  path, the single-mutator invariant it depends on, and its visibility to the collector.

### Modified Capabilities

- `aot-codegen`: the target-features requirement becomes "Scheme units are linked for the
  runtime's target" on every host, so the runtime inlines. New requirements cover static
  constant closures, once-built flonum and symbol literals, and an allocation-free variadic
  argument spill. The flonum-literal formatter requirement drops its `rt_flonum_lit` string form.
- `primitive-layer`: a variadic primitive used as a value is called with two arguments without
  allocating.
- `dynamic-extent`: escapes (`call/cc`, `guard`, raising, and trap delivery) do not save or
  restore the signal mask.

## Impact

- **Code:** `src/emit.cpp` (`link_clang`, the trap landing pads), `src/runtime/runtime.c`
  (allocation, escape frames, `rt_flonum_lit` removal), `src/emit.ss` (closures, literals,
  the variadic prologue, the fast-entry marker), and `src/parse.ss` (the eta marker). No
  `src/prelude.scm` change, so no partition regeneration.
- **Regeneration:** one `make regen`, expected to converge at iteration 2. `bootstrap/*.ll`
  and the module-scaffold baseline move. The IR byte-identity guarantees across compilation
  paths still hold, because every path runs the same emitter.
- **Tests:** IR-shape tests that name `rt_flonum_lit` or the closure record shape are updated.
  New tests check runtime inlining in a linked executable, the two-argument eta entry, and
  static closures. Eleven benchmark fixtures with expected outputs are added under
  `test/performance/`.
- **Binary size:** a first-class concern. Hello-world and demo sizes are measured before and
  after, and growth over 2% that the change cannot explain blocks it.
- **Release:** patch bump (performance fix) to `0.21.2`, with a `CHANGELOG.md` section.
- **Housekeeping (no behavior):** the pull request also removes the repo-local copies of the
  OpenSpec skills and commands (`.claude/skills/openspec-*`, `.claude/commands/opsx/`,
  `.agents/skills/openspec-*`, `.agents/skills/.openspec-target`). OpenSpec is now installed
  at user level. It rides here so that it doesn't need a CI run of its own. The project's
  own skills (`emit-finish-change`, `complexity-catalogue`, `evaluate-performance`) stay.
