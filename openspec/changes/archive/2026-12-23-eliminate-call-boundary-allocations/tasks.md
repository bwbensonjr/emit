# Tasks

## 1. Establish current baselines

- [x] 1.1 Record revision, host, toolchain, flags, cache state, control workloads and decision thresholds in `measurements.md`. Reproduce both baseline builds from the recorded commands and compare outputs.
- [x] 1.2 Add equivalent eight- and nine-argument library benchmarks with observable checksums and a literal-step flonum loop alongside `flo.scm`. Check expected results and inspect optimized IR to rule out folded loops.
- [x] 1.3 Trace overflow and accumulator allocations in current emitted and optimized code. Record counts, timings, executable bytes and self-compile cost; reconcile discrepancies with P27 and P37 before proceeding.

## 2. Caller-owned overflow storage (#264)

- [x] 2.1 Extend `test/library-arity-tests.sh` with direct non-tail, nested, indirect, tail and above-cap cases. Confirm the new non-tail allocation assertion fails on the baseline and existing arity checks pass.
- [x] 2.2 Trace fixed-entry argument loads and implement bounded entry storage for eligible calls in `src/emit.ss`. Verify null overflow within K, a stack pointer at nine arguments and heap storage on unsafe paths with source-generated IR.
- [x] 2.3 Exercise repeated calls under collection pressure and tail forwarding on a bounded stack. Verify argument order, live caller values, retention and arity errors; document the lifetime rule beside the emitter.
- [x] 2.4 Run `bash tools/test.sh units` and save the candidate for isolated validation. In a separate checkout regenerate and validate it per group 4 before paired timing. Record the P27 comparison and independent decision in `measurements.md` and `docs/PERFORMANCE.md`.

## 3. Loop-carried flonums (#257)

- [x] 3.1 Add source tests for direct self-binding, all recursive edges, wrong arity, mutation, captures and type changes. Verify eligible and rejected cases against the analysis, including shadowed names.
- [x] 3.2 Emit the checked entry and local loop with simultaneous parameter updates. Verify the million-step loop returns `500000.0`, has no per-step accumulator allocation and retains a generic path for other inputs.
- [x] 3.3 Guard the callback result in the `flo` recurrence. Test flonums, fixnums and invalid operands with counted side effects; verify one invocation per step and identical results or errors to the baseline.
- [x] 3.4 Check zero iterations, escaping results, signed zero, infinities, NaN, mixed arithmetic and deep ordinary tail calls. Confirm `musttail` survives on emitted tail calls and document eligibility and fallback in the compiler.
- [x] 3.5 Run source units, then regenerate and validate the candidate per group 4. Measure against the preceding candidate, inspect the hot path and record the P37 decision and any remaining allocations in `measurements.md` and `docs/PERFORMANCE.md`.

## 4. Compiler integration and acceptance

- [x] 4.1 For each candidate finish source edits, run `make format-check` and `make regen`, then hold compiler inputs fixed through `bash tools/test.sh full`, `bash tools/test.sh units`, classified targeted reference suites and `bash tools/test.sh source`. Retain passing reports and confirm bootstrap convergence.
- [x] 4.2 Exercise a combined loop and separately compiled library fixture through `emit run`, `emit repl` and `emit build`; compare results, diagnostics and side effects and run the byte-identical backends check.
- [x] 4.3 Compare final and original builds under the paired protocol, including controls, size and compiler costs. Verify each accepted optimization passes its own gate; revise scope and repeat validation for any withdrawal.
- [x] 4.4 Verify a single patch bump and matching nonempty `CHANGELOG.md` section for the implemented fixes. Run `openspec validate eliminate-call-boundary-allocations --strict` and reconcile the delta with the recorded decisions before handoff.
