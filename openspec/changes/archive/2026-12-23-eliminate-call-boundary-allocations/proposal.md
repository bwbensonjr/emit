# Proposal

## Why

Emit allocates an overflow vector for a ninth library argument even when the callee finishes before the caller returns ([#264](https://github.com/bwbensonjr/emit/issues/264)). A numeric loop can also allocate a fresh box for the same accumulator on every iteration ([#257](https://github.com/bwbensonjr/emit/issues/257)).

## What Changes

- Give known, non-tail, fixed-arity library calls bounded caller storage for excess arguments when its lifetime is safe. Retain heap storage for tail calls and uncertain lifetimes.
- Carry proven flonum accumulators as doubles around direct self-tail loops. Keep the ordinary boxed entry, arity checks, mixed arithmetic and proper tail calls.
- Evaluate each optimization independently against current generated code, allocation counts, execution time, executable size and compilation cost. Record a decision for each before shipping.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `aot-codegen`: Specify when overflow storage can live in the caller and when a local loop can replace a boxed direct self-call.

## Impact

The shared Scheme compiler (`src/emit.ss` and, if needed, `src/passes/lower.ss`), bootstrap IR, library arity and numeric regression tests, and performance records P27 and P37 are affected. The changes apply to `emit build`, `emit run` and `emit repl`. The Scheme interface, library ABI, object representation and dependencies stay unchanged.
