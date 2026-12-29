# Design

## Context

The corrected #295 comparison found an additional 1.4 ms from 0.25.0 to 0.26.0 on top of the earlier startup loss. Both memory managers showed it. P25 compares a simultaneous change in tensor representation and printing. P14 and P23 predate static vector support and the split between the two character libraries. These observations guide reproduction; establish current baselines before changing code.

## Goals / Non-Goals

**Goals:** Give each issue an independent control, correctness oracle and decision. Keep REPL, `emit run` and standalone results consistent.

**Non-Goals:** Changing pair mutability, REPL binding semantics, the Unicode version, tensor representation, public writer semantics or the default JIT memory manager. General REPL reachability tracking and machine-code reclamation are outside this change. No Malt dependency in the release or ordinary test suite.

## Decisions

### 1. Isolate candidates before combining them

Follow `docs/PERFORMANCE-EVALUATION.md`. Use isolated builds, the same LLVM and GC, recorded fixture hashes and validated outputs. Estimate noise from baseline pairs and declare acceptable CPU, size and memory changes before candidate runs. Preserve ordered samples, warmups, medians, spread and paired differences. Repeat gains beyond baseline variation on production builds. Keep failed experiments in the report. Recheck the combined build because changing compiler output can itself change startup and application size.

### 2. Account for startup before selecting the host fix (#295)

Alternate installed 0.24.0, 0.25.0, 0.26.0 and current builds against a common control outside any manifest tree. Start with 50 warm-cache hello-world pairs per comparison; measure cold caches separately. Record wall, user and system time, output and exit status. Use `--emit` to bound front-end work and `EMIT_JIT_MEMORY=pages` where supported to isolate placement.

In a diagnostic build of `src/emit.cpp`, time disjoint regions for cache access, LLJIT setup, baked object admission, lookup/materialization, initializers, program compilation, entry and shutdown. Reconcile phase sums with external timings including residual process costs. Compare object sections, relocations and initializer calls across the first divergent builds. Test one change at a time, such as eliminating a verified duplicate lookup or deferring unused setup where initialization order allows. Object growth alone cannot select a fix.

Require a repeatable reduction in the identified phase and end-to-end startup. Quantify the residual relative to the earlier release. Guard reader corpus and `str` against `pages`, use `fib` and `alloc` as controls, and compare peak RSS for 8,000 REPL definitions against current packed and pages builds. Reverting packing would lose the #288 memory gain.

Phase measurements identify the executable read and digest as a recurring cost in both execution and `--emit`. Use the host's existing LLVM buffered file reader and hash the contiguous bytes directly. Preserve the digest format and disable caching if the executable cannot be read. Keep JIT admission and initialization order.

### 3. Separate renderer reachability from traversal (#260)

Pin `bwbensonjr/emit-packages` and reconstruct the original 95-assertion core and seeded XOR from `packages/malt/docs/MALT-MEASUREMENTS.md`. Use AOT `-O2 -flto`. Preserve any benchmark-only patches. Compare identical tensor math with registration disabled, registration without printing and a fixed rendering workload. Add a raw-vector traversal control and a no-Malt program. Validate tensor identity, raw-vector interchange, gradients, XOR outputs and callback bytes against the baseline.

Use allocation counters separately from production CPU timings. Trace record access, checks and calls through emitted IR, optimized IR and assembly. Follow retained renderer symbols back to roots with link maps and section sizes. Test removal of redundant checks only with proof of type, or narrower retention only for provably unreachable code. Registration can be observable even when a benchmark never prints. Reject changes that drop reachable callbacks. Require lower CPU or fewer attributed bytes with stable controls; give upstream a minimized reproduction for costs owned by Malt.

The fixed traversal fixture spends time in indirect calls among procedures in the same library. At emission, reuse the unit's completed `unit-procs` metadata, which excludes all assigned bindings. Emit direct calls for matching fixed arities. Retain the closure slot load and callable check: a command or another initializer can reach a call before the callee's initializer runs. This retains the usual error, operand order, and tail-call behavior. A registered renderer remains live through its record type descriptor and is retained.

### 4. Cache the entire reached graph when its owner is known (#253)

Choose the literal policy at the emitter entry points. Cache standalone program sites for the life of the executable, `emit run` program sites for the life of that execution, and library sites for the life of the loaded instance. An initialized library remains owned while its code can be called, even if a prompt name is shadowed. Emit ordinary per-evaluation construction in incremental REPL forms and dynamically compiled forms without one of these owners. Apply that rule also to procedures created by those forms, even when they escape into a binding. This keeps existing redefinitions, saved procedures, and hygienic references working without tracking old REPL generations; [#306](https://github.com/bwbensonjr/emit/issues/306) evaluates the binding model separately.

At the outer constant boundary in `src/emit.ss`, detect pair-containing graphs with an identity-based visited set. Allocate a private empty cell per eligible site. On a miss retain `encode-const*`'s allocate, memoize and fill sequence, including vector freezing. Publish only the complete graph; on a hit return it without rebuilding. Avoid nested independent caches that could split shared nodes or cycles. Keep traversal linear. Read-only pair storage would violate the heap-store guarantee in `core-language`.

Use collector-visible storage for cached values. For JIT code, attach it to the existing program or loaded-unit lifetime and keep it live while entry points can still run. Initialize each instance empty; never serialize a heap pointer into portable IR or a native cache artifact. Release cache roots when their owner is discarded, including failed admission and teardown, without touching roots belonging to successful dependencies or still-callable code. On failed initialization, preserve any owner whose code remains callable or can be retried; when an instance is actually discarded, a later admission gets fresh roots. Use the same rules for fresh IR and cached native objects and for packed and page-based JIT memory. Keep the existing `rt_root_slot` contract for ordinary globals; it cannot retire roots and is therefore unsuitable as the sole ownership mechanism for JIT literal caches.

Verify live roots across forced collection and verify release with cache-root counts, separately from JIT memory. Repeat transient prompt forms and redefinitions to demonstrate that the optimization adds no roots there. Compare first-use, repeated and never-reached sites, including large quoted lists and mixed graphs.

### 5. Generate numeric tables independently of the pair cache (#253)

Change `tools/gen-unicode-tables.ss` to emit sorted key/value fixnums for simple mappings and offset/length slices into a flat scalar vector for full mappings. Adapt `lib/scheme/char.sld` to consume slices in order and pass through unmapped scalars. In `lib/emit/char.sld`, decode numeric category IDs using a bounded vocabulary of interned symbols generated with the range triples. Preserve `Cn` for gaps. This avoids both per-row constructors and a new static symbol representation.

Regenerate both files from pinned Unicode inputs. Compare decoded results across all supported scalars with the original tables, including expansions and range edges. For each library require smaller portable IR and no per-row construction; measure native bytes, cold compile, parse, materialization, initialization, warm import and steady lookup costs separately.

## Risks / Trade-offs

- Instrumentation can obscure milliseconds. Run matched diagnostic controls and confirm recovery without probes.
- Cached graphs extend object lifetimes. Measure retained roots and binary growth; reject stale roots or unbounded growth from retired units.
- An external revision may be unavailable. Record the missing provenance and keep attribution open until equivalent work can be verified.
- Keep each change independently reversible. Revert generated tables with their readers, and regenerate bootstrap after reverting compiler inputs. Leave unresolved costs linked to open issues.
