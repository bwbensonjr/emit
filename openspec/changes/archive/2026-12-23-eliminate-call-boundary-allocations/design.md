# Design

## Context

`src/emit.ss` emits a uniform `fastcc` prototype. Library units pin K to eight. Both direct and indirect calls currently use `emit-spill`, which calls `rt_alloc_words`. The numeric emitter already carries doubles within expressions. The existing `aot-codegen` requirements for numeric primitives and direct self-calls explicitly constrain what happens between iterations. See `proposal.md` for the two issues.

## Goals / Non-Goals

**Goals:** Prove storage lifetime and numeric stability locally. Keep ordinary entries callable from separately compiled code and preserve deterministic IR across hosts.

**Non-Goals:** Changing K, introducing another exported calling convention, optimizing `apply` or variadic entries, general escape analysis, speculative arithmetic reassociation, and mutual recursion specialization.

## Decisions

### 1. Bound overflow storage per activation (#264)

Start with direct imported calls whose fixed arity matches, whose callee consumes the overflow words on entry, and whose caller resumes after the call. Confirm the callee copies values and never retains the pointer. Use one entry-block scratch area sized to the largest eligible excess, capped initially at eight words. Evaluate arguments fully before filling it, preserving evaluation order. Nested calls then finish before the outer spill becomes live. Keep values visible to the collector and end scratch liveness after return; check stale pointer retention under collection pressure.

An allocation inside a loop could accumulate until return. Widening K would change all units. Keep `emit-spill` for tail calls (the caller frame disappears), indirect or uncertain calls and larger excesses. Calls within K keep null overflow.

### 2. Keep the specialized loop inside the ordinary entry (#257)

Use the existing direct self-binding after lowering. Initially accept fixed-arity procedures within K with an immutable, uncaptured accumulator used only by numeric operations and the final result. Check arity first. Prove the incoming value is a flonum or guard it at entry and retain the generic body for other inputs. A local loop header can merge double and boxed parameters with separate phi nodes without changing `musttail` prototypes. Keep other emitted tail calls as `musttail`.

Assume the candidate is a double at the header and check every reachable recurrence under that assumption. Require a flonum result on each edge. Compute all next arguments against the old bindings before branching. Reject ambiguous bindings, unsupported exits and type-changing updates. Preserve original boxes where identity is observable, including a zero-trip return of the initial value. Box computed values at escapes. Avoid duplicating side effects or changing floating-point operation order.

In `test/performance/hot-paths/flo.scm`, `f` is unknown. Evaluate it once and guard its result before adding to the accumulator. For a fixnum apply the runtime's conversion semantics; for any unsupported operand call the ordinary numeric primitive with the already evaluated operands and preserve its errors. Resume generic execution with the computed next state if needed. Never infer the callback result from benchmark inputs. A literal-step loop isolates the mechanism if callback cost dominates.

### 3. Decide independently using paired measurements

Follow `docs/PERFORMANCE-EVALUATION.md`. Record the exact baseline revision, tools, flags, fixtures, expected outputs, cache state and raw samples in `measurements.md` during implementation. P27 and P37 are historical. Compare each candidate with its immediate baseline and the combined result with the original. Inspect emitted and optimized IR plus allocation counts separately from release timings.

Use ten million nonconstant nine-argument library calls and the twenty-million-step `flo` as respective primary workloads. Check that each benchmark still executes its loop. Use eight arguments, integer recursion, mixed inputs, `alloc` and a small standalone program as controls. Proposed gates: two sessions of at least ten alternating pairs, reverse starting order, batch to at least 0.5 s baseline, require at least 5% median elapsed improvement in both sessions on the relevant primary and no repeated control slowdown above 5%. Record CPU, spread, executable bytes, compiler time and bootstrap size; investigate any repeatable size or compile-time increase before accepting. Require the targeted allocation to disappear on the eligible path. A failed gate calls for revision or explicit deferral of that issue and its delta before archive.

## Risks / Trade-offs

- A stack pointer surviving its caller would invalidate argument reads. Test tail forwarding, nested calls, collection and separately compiled callees.
- A guarded loop duplicates code. Limit specialization to eligible bodies and compare delivered size with the generic version.
- Incorrect numeric assumptions can change exceptions or results. Check signed zero, infinities, NaN, callbacks with side effects, mutation and wrong arity across all execution paths.

## Migration Plan

No user migration. Keep each optimization separable. To withdraw one, restore its generic lowering and matching spec behavior, regenerate bootstrap IR and repeat compiler validation. Keep the corresponding issue open with measurements.
