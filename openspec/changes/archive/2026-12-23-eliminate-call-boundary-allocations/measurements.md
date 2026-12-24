# Call boundary allocation measurements

## Baseline provenance

Both compiler builds use clean source snapshots of
`4196345ee1bf56cd8dca664262523e46eed53303` (Emit 0.26.0) and the committed
bootstrap IR. The host is an Apple M3 with four performance and four
efficiency cores, 16 GB RAM, macOS 26.6.2 (25G83), arm64, SDK 27.0.
The host build uses Homebrew LLVM 23.1.4 and Boehm GC 8.2.12. The release
link uses Apple Clang 21.0.0 (clang-2100.3.34.2), ld 27037.1 with LLVM LTO
21.0.0, and shared libgc. Chez 10.4.1 is available for source validation.

Each compiler build starts without a build directory or Emit cache. These
commands reconstruct the two builds and compare a cold-cache AOT oracle
and the corresponding emitted IR and executable instructions. Run from
the repository root with the recorded toolchain on PATH.

```sh
set -eu
revision=4196345ee1bf56cd8dca664262523e46eed53303
bench_root=$(mktemp -d /tmp/emit-call-boundary.XXXXXX)
for side in baseline-a baseline-b; do
  mkdir "$bench_root/$side"
  git archive "$revision" | tar -xf - -C "$bench_root/$side"
  (
    cd "$bench_root/$side"
    export EMIT_CACHE="$bench_root/$side.cache"
    /usr/bin/time -p make -j4 emit schemec
    build/emit build test/performance/hot-paths/flo.scm -o "$bench_root/$side.flo"
    "$bench_root/$side.flo" > "$bench_root/$side.out"
    diff -u test/performance/hot-paths/flo.expected "$bench_root/$side.out"
    build/emit run --emit test/performance/hot-paths/flo.scm > "$bench_root/$side.ll"
    otool -tvV "$bench_root/$side.flo" | sed '1d' > "$bench_root/$side.asm"
  )
done
for output in out ll asm; do
  cmp "$bench_root/baseline-a.$output" "$bench_root/baseline-b.$output"
done
for compiler in emit schemec; do
  cmp "$bench_root/baseline-a/build/$compiler" "$bench_root/baseline-b/build/$compiler"
done
```

The two compiler binaries are byte-identical across rebuilds. SHA-256 for
`emit` is `58e844be29f269be76ac20e72aa89da1cacda92e40c766dc22635ae2a4f15242`
(3,746,552 bytes), and for `schemec` is
`537fd5e0359c840e550c64a6f1540ed142395390010dd2284fc309e6f071f44e`
(1,367,640 bytes). The emitted IR SHA-256 is
`fac5ca651dad52fc2ca7ec65e6dadfb3a8462a78b25207795a65202b4d0d9fe1`.
Both `flo` binaries print `0.33333333333330895`, contain identical
disassembled instructions, and occupy 39,216 bytes. Their Mach-O UUIDs
and code signatures differ. `emit build` stamps units with the C
compiler's default `apple-m1` CPU and target features and links with
`-O2 -flto`. The native host runtime and standalone bootstrap compiler
use `-O2`; the host C++ object uses the Makefile defaults.

## Workloads and timing gates

| Workload | Purpose | Oracle |
|---|---|---|
| Nine-argument library call, 10 million calls | Primary for caller-owned overflow | Printed checksum |
| Eight-argument library call, 10 million calls | Equivalent no-overflow control | Same printed checksum |
| `flo.scm`, 20 million iterations | Primary for loop-carried flonums and callback fallback | `0.33333333333330895` |
| Literal-step flonum loop, 1 million iterations | Isolate accumulator allocation | `500000.0` |
| `fib.scm` | Integer recursion control | `39088169` |
| Mixed exact and inexact arithmetic | Fallback control | Exact output and ordinary errors |
| `alloc.scm` | Allocation-intensive control | `20000200` |
| Small standalone program | Startup and delivered size control | Fixed output |

Run ordinary AOT executables with verified output redirected to a capture
sink. Measure elapsed wall time and record CPU time separately. Warm each side,
calibrate the baseline to at least 0.5 s per batch, and freeze that batch size
for both sides. Run at least ten pairs per session, alternating order, with two
sessions starting on opposite sides. Keep timing sessions free of simultaneous
builds and tests. Save raw samples, median and spread. Require at least 5%
median elapsed improvement on the relevant primary in each session and
no repeatable control slowdown above 5%. Investigate repeatable increases
in delivered or bootstrap bytes and self-compile time before acceptance.
Compare each candidate against its immediate predecessor and the final build
against the original. Count allocations on separate instrumented builds.

Caller storage predicts zero overflow heap allocations on the eligible hot
path and no change to the eight-argument control. Loop-carried doubles
predict zero accumulator boxes per eligible iteration. Callback argument,
callback result, and mixed arithmetic allocations have separate lifetimes
and may remain. Both predictions require correct results and the compiler
validation barrier before timing can determine acceptance.

## Baseline benchmark fixtures and optimizer inspection

The arity workloads import `(bench arity)` from
`test/performance/hot-paths/lib`. Both pass the running checksum and iteration
index into the separately compiled procedure. The ninth argument repeats the
index and the nine-argument callee uses it in the comparison. An independent
integer recurrence beginning at zero adds 21 if the checksum is below the
index and subtracts the index otherwise. After ten million iterations it
prints `4750085` in both programs. The literal-step loop sums one million
exactly representable increments of `0.5`.

Use `emit run --emit -L "$fixture_dir/lib" "$fixture_dir/$workload.scm"` to
capture the emitted units. For whole-link analysis, point `CC` at a wrapper
that copies every `*/unit.*.ll` argument just before forwarding its arguments
to `clang`. Combine those actual pruned target-stamped units with
`clang -O2 -S -emit-llvm -I/opt/homebrew/opt/bdw-gc/include src/runtime/runtime.c`
using Homebrew LLVM 23.1.4 `llvm-link -S`, then run
`opt -passes='lto<O2>' -S`. This diagnostic link uses upstream LLVM rather
than Apple's release linker. Disassemble the ordinary executable with
`otool -tvV` to cross-check the shipped machine code.

The optimized arity loops retain a loop-carried index and checksum, the
tagged bound `80000000`, and a backward branch. The literal loop retains
`%a1.tr = phi i64`, `fadd double ..., 5.000000e-01`, and a branch from
`%tailrecurse.backedge` to `%tailrecurse`. Each standalone result matches its
fixture. The same three programs are exercised on JIT and AOT with
`bash test/hot-path-tests.sh arity-8 arity-9 flo-literal`.

Fixture SHA-256 (paths relative to the repository root):

```text
9467fcec855d9155d92a4d2e93688483481dc3b269c7e8a0dd349330843f4558  test/performance/hot-paths/arity-8.scm
922313a099d2cd321a59e1e0db834e23ea5a854cf1de873d6f9f558ff04b0567  test/performance/hot-paths/arity-9.scm
e15e126a4bc2e48d1ba8838c4cda7783a8922e60d15552e3ea35d30a8e9626fa  test/performance/hot-paths/flo-literal.scm
cacaef5ddf462a4a35f8e2abfe6229d3f5f803cf901d91f9c9e2ad1a645c4b17  test/performance/hot-paths/flo.scm
c834ed2c6e468d1767526566076562c67c12d4a85365ad321a3a1fd86894651b  test/performance/hot-paths/lib/bench/arity.sld
```

## Baseline allocation and timing results

Counted builds add a process-wide counter to `rt_alloc_words` (requests and
logical words) and `rt_make_flonum` (boxes), reported from a C destructor.
Link that instrumented copy of `src/runtime/runtime.c` with the captured
`unit.*.ll` files using the same `clang -O2 -flto`, include/library paths,
`-lgc -lm` as the release link. Each counted binary matched its ordinary
build's output. These counters include all calls by the program and the
runtime, excluding static literal objects.

| Workload | Overflow/runtime word requests | Words requested | Flonum boxes |
|---|---:|---:|---:|
| arity-8 | 0 | 0 | 0 |
| arity-9 | 10000000 | 10000000 | 0 |
| flo-literal | 0 | 0 | 1000000 |
| flo | 1 | 4 | 100000003 |

For arity-9 the emitted loop calls `rt_alloc_words(i64 1)`, stores the index
at word zero and passes its pointer to the direct `bench.arity:code:step9`
call. The callee loads word zero before processing the body. The optimized
hot loop still contains the inlined allocation, including a refill branch
to `rt_alloc_refill(1, 1)`; arity-8 uses `ptr null` and has no overflow
allocation. Median elapsed time was 0.039 s vs. 0.062 s. P27 measured a
different checksum/control on an earlier revision (0.01 vs. 0.08 to 0.09 s).
The present comparison reproduces the allocation mechanism, with a different
wall-time denominator and a different release linker.

For `flo` the emitted `code_22` carries the boxed accumulator in its second
argument to the `musttail` self-call. The optimized loop carries the same
tagged value in its i64 phi and inlines the allocation fast path, retaining
a refill branch. The source callback happens to inline at this call site on
the current compiler; its boxed result still feeds the accumulator addition.
The counted total is five boxes per step plus three outside the loop.
The iteration counter is a tagged immediate on this workload; P37's
description of boxing across the back edge applies to the accumulator.
Median elapsed time was 0.701 s, close to P37's 0.710 s retest. The
literal-step baseline isolates one allocation per iteration.

The standalone control sources used in this diagnostic run are:

```scheme
;; mixed.scm, expected 999999.5
(define (mixed step)
  (let loop ((i 0) (sum 0.0))
    (if (= i 1000000) sum
        (loop (+ i 1) (+ sum (if (= i 0) 0.5 step))))))
(display (mixed 1)) (newline)

;; hello.scm, expected hello
(display "hello") (newline)
```

One warm-up and five individual process samples in workload order, captured
with Python's `perf_counter` and `getrusage(RUSAGE_CHILDREN)`. Each sample
checked exact stdout. These are diagnostic baseline samples before the
paired, calibrated acceptance sessions.

```text
workload	bytes	sample	wall_s	cpu_s
arity-8	56040	1	0.038971	0.037949
arity-8	56040	2	0.035874	0.034847
arity-8	56040	3	0.039952	0.038924
arity-8	56040	4	0.038566	0.037644
arity-8	56040	5	0.039842	0.038930
arity-9	56072	1	0.060285	0.075379
arity-9	56072	2	0.060646	0.076673
arity-9	56072	3	0.062152	0.077980
arity-9	56072	4	0.064468	0.086463
arity-9	56072	5	0.062180	0.077630
flo	39216	1	0.716773	1.008395
flo	39216	2	0.661651	0.949218
flo	39216	3	0.727109	1.085577
flo	39216	4	0.700881	1.027174
flo	39216	5	0.666890	0.996517
flo-literal	39080	1	0.008649	0.012692
flo-literal	39080	2	0.008559	0.012972
flo-literal	39080	3	0.008893	0.011775
flo-literal	39080	4	0.008726	0.011261
flo-literal	39080	5	0.009055	0.011981
fib	39168	1	0.202475	0.201505
fib	39168	2	0.191372	0.190474
fib	39168	3	0.241492	0.210913
fib	39168	4	0.202662	0.200461
fib	39168	5	0.195895	0.194732
mixed	39064	1	0.011679	0.018927
mixed	39064	2	0.010288	0.012455
mixed	39064	3	0.010841	0.015464
mixed	39064	4	0.010557	0.012562
mixed	39064	5	0.010531	0.012306
alloc	56520	1	0.531183	0.610420
alloc	56520	2	0.530385	0.607990
alloc	56520	3	0.528349	0.606127
alloc	56520	4	0.696987	0.745745
alloc	56520	5	0.545519	0.620660
hello	38552	1	0.003276	0.002485
hello	38552	2	0.003025	0.002329
hello	38552	3	0.003678	0.002822
hello	38552	4	0.003184	0.002565
hello	38552	5	0.003314	0.002566
```

The original bootstrap totals 20,500,220 bytes. Baseline `make regen`
converged at iteration 1 in 24 seconds. Three subsequent
`build/emit-boot --emit < build/embed.scm` invocations produced identical
output. Elapsed/user/system seconds from `/usr/bin/time -p` were
3.11/3.08/0.02, 3.63/3.57/0.03, and 3.72/3.64/0.02.

The caller-storage pressure fixture passed through the Chez source-hosted
compiler on a 512 KiB stack. It checked nested argument order and live
caller pairs across 30,000 iterations, then 100,000 ordinary tail calls.
With `GC_PRINT_STATS=1`, Boehm reported 1,477 collections; the last four
live-heap totals were 11, 16, 9, and 9 KiB. The source-emitted call sites
also show volatile zero stores after return, which avoids retaining excess
arguments in the scratch area until the caller exits.

## Candidate mechanism checks

The caller-only build is reconstructable by applying
`bench/caller-storage.patch` to a clean baseline snapshot and running
`make format-check && make regen`. Its emitter SHA-256 is
`db5e13a79d1244834b0c5fcd11586fbc6fe951848395f0e8307ad9427bee79dd`.
The combined emitter SHA-256 is
`27795a8968e5284d9972d0cf536fa255032c3765a3cdb263d8b6768c3d1c0b81`.
The combined compiler uses the same toolchain and a single 0.26.1 patch bump.

The caller-storage candidate uses one `%callspill` alloca in the caller
entry and a volatile zero store after use. The optimized arity-9 loop
retains a backward branch and no overflow allocation. The instrumented
release build's counters are all zero, including on arity-8. Using the
same absolute fixture names and link recipe, arity-8 is 56,048 bytes on
both sides and arity-9 shrinks from 56,080 to 56,048 bytes.

The loop candidate carries the accumulator through a double phi. The
literal loop has one flonum box at its exit and none in the loop, compared
with 1,000,000 boxes before. The `flo` workload drops from 100,000,003 to
80,000,003 boxes with its printed result unchanged. There are still four
boxes per step in the mixed argument expression and for the callback result,
plus three outside the loop. The `flo` executable grows eight bytes
(55,720 to 55,728) under the fixed absolute fixture name. The literal
benchmark crosses a 16 KiB Mach-O `__TEXT` segment boundary (39,088 to
55,608 total bytes). `otool -l` shows the segment rising from 16,384 to
32,768 bytes. The headline baseline `flo` size earlier in this report
used a shorter relative input name, which fits the smaller segment.

`flo-callback.scm` checks 10 invocations with flonum and fixnum results
and one call per step through the fourth invocation, which returns a
symbol and raises `+: not a number`. `flo-values.scm` checks zero-trip
object identity, signed zero, infinity, NaN, mixed arithmetic, simultaneous
parameter updates, closure-entry arity, and 200,000 ordinary tail calls.
The affected fixtures passed against the baseline and the Chez-hosted
candidate. Combined compiler validation separately checks the regenerated
native compiler.

## Paired protocol

Run the following after the respective validation suites finish. The
runner saves the calibration, warm-up, and ten paired samples for each
starting order. `batch.py` checks every child's exact stdout and empty
stderr while collecting elapsed time and guest CPU time. Batches include
process launch and output collection. The invocation also checks the
binary and fixture hashes did not change. The initial diagnostic run
overlapped a formatting check and is excluded from acceptance.

```sh
bench=openspec/changes/eliminate-call-boundary-allocations/bench
"$bench/compare.sh" "$baseline" "$caller" "$evidence/caller-pairs" \
  arity-9 arity-8 fib mixed alloc hello
"$bench/compare.sh" "$caller" "$combined" "$evidence/loop-pairs" \
  flo flo-literal arity-8 fib mixed alloc hello
"$bench/compare.sh" "$baseline" "$combined" "$evidence/final-pairs" \
  arity-9 flo arity-8 flo-literal fib mixed alloc hello
```

The combined `bench/combined.scm` fixture matched its expected output
on `emit run`, `emit repl`, and the standalone from `emit build` using
`-L test/performance/hot-paths/lib`. It checks the checksum, counted
side effects, and the caught message. The program module from
`emit run --emit` and the Chez AOT driver matched byte for byte after
removing the driver's target triple and data layout. Both the double
loop and the caller spill appear in the program module. The
`backend-equivalence-native` demo suite passed.

The literal executable's actual `__text` section grows by 384 bytes.
The `flo` section grows by 852 bytes. These include the generic path
kept for other input types and the guards and operations in the local
loop. The bootstrap text totals 20,500,220 bytes at baseline, 20,571,488
with caller storage, and 21,511,609 with both changes. All six regenerated
modules independently matched in each candidate's source-consistency run.

## Validation reports

| Check | Caller storage | Combined |
|---|---|---|
| `make format-check` | 48 files, no changes | 48 files, no changes |
| `make regen` | Fixed point at iteration 1 | Fixed point at iteration 2 |
| `bash tools/test.sh full` | 88 of 89 passed initially. `global-roots` passed on a host rerun with peak RSS available. | 88 of 89 passed initially. The updated `module-scaffold-byte-identity` fixture passed on rerun. |
| `bash tools/test.sh units` | 21 of 21 | 22 of 22 |
| Classified reference suites `self-emission`, `dump-parity`, `render-datum`, `custom-writers-source` | 4 of 4 | 4 of 4 |
| `bash tools/test.sh source` | All six bootstrap modules matched | All six bootstrap modules matched |
| Backend equivalence | Covered on combined candidate | 57 of 57 |

The original 84-demo IR manifest matched the caller-storage capture.
Comparing the caller-storage and combined captures after normalizing SSA,
block, and private constant names isolated the drift to five baked
definitions and six demo-specific definitions with new checked loops.
Every existing generic body, other function, and non-function section
matched after normalization. The committed manifest uses the exact raw
combined capture and passed the repository check after refresh.

## Self-compile cost

After the paired executable sessions, each build's `build/emit-boot --emit`
compiled the same original `build/embed.scm`, with reversed execution
order in trial 2. Outputs were byte-identical across repeats of each build.
Timing used `/usr/bin/time -p`. The baseline median was 2.97 s, caller
storage 2.92 s, and the combined candidate 2.97 s. The additional generated
compiler and runtime IR did not produce a repeatable slowdown on this probe.

```text
side	sample	wall_s	user_s	sys_s
baseline-a	1	3.18	3.01	0.03
caller-storage	1	3.03	2.98	0.02
combined	1	2.97	2.92	0.02
combined	2	3.08	3.06	0.01
caller-storage	2	2.92	2.91	0.01
baseline-a	2	2.97	2.91	0.05
baseline-a	3	2.92	2.88	0.03
caller-storage	3	2.85	2.83	0.01
combined	3	2.89	2.87	0.01
```

## Independent decisions

Caller storage passed its gate. Median elapsed time for the nine-argument
primary fell 39.09% and 43.04%, with no repeated slowdown above 5% in the
eight-argument, integer recursion, mixed arithmetic, allocation, or small
standalone controls. The primary dropped all ten million overflow word
requests, the executable became 32 bytes smaller, and the source and
native checks verified the bounded stack lifetime.

The flonum loop passed its independent gate against caller storage.
Median elapsed time for `flo` fell 16.59% and 18.50%. The literal
recurrence fell about 61% in both sessions. Controls had no repeated
slowdown above 5%, including the allocation control with the longer batch. The
callback-driven program removed one box per iteration and the literal
loop removed all per-iteration boxes. Retaining the guarded and generic
paths grows the code as described above. The target `flo` executable
grows eight bytes under the fixed fixture name, the literal fixture crosses
one segment boundary, and the compiler cost probe stays within baseline
spread.

## Final paired results

Batch medians and ranges are elapsed seconds. Negative changes are faster.
The seven short baseline batches were repeated with twice their first
starting count and a 0.6-second calibration target. Every accepted baseline
median is at least 0.5 seconds. The initial interrupted calibration used the
runner's 1,000-invocation default and contributed no accepted pairs.

| Comparison | Workload | First side | Runs per batch | Before median (range) | After median (range) | Change |
|---|---|---|---:|---:|---:|---:|
| caller | alloc | after | 2 | 0.959 (0.939-0.993) | 0.961 (0.952-1.009) | +0.23% |
| caller | alloc | before | 2 | 0.961 (0.933-0.986) | 0.951 (0.934-0.985) | -1.00% |
| caller | arity-8 | after | 15 | 0.557 (0.543-0.584) | 0.553 (0.537-0.561) | -0.69% |
| caller | arity-8 | before | 18 | 0.676 (0.661-0.686) | 0.680 (0.653-0.975) | +0.67% |
| caller | arity-9 | after | 8 | 0.540 (0.539-0.553) | 0.308 (0.303-0.321) | -43.04% |
| caller | arity-9 | before | 9 | 0.590 (0.569-0.636) | 0.359 (0.348-0.365) | -39.09% |
| caller | fib | after | 3 | 0.580 (0.566-0.609) | 0.579 (0.569-0.591) | -0.27% |
| caller | fib | before | 4 | 0.776 (0.766-0.798) | 0.786 (0.766-0.800) | +1.23% |
| caller | hello | after | 200 | 0.557 (0.552-0.573) | 0.559 (0.551-0.585) | +0.36% |
| caller | hello | before | 276 | 0.721 (0.710-0.732) | 0.716 (0.707-0.754) | -0.68% |
| caller | mixed | after | 86 | 0.916 (0.879-0.967) | 0.922 (0.868-0.957) | +0.58% |
| caller | mixed | before | 48 | 0.553 (0.530-0.580) | 0.554 (0.517-0.566) | +0.09% |
| loop | alloc | after | 2 | 0.945 (0.930-0.952) | 0.925 (0.912-0.943) | -2.05% |
| loop | alloc | before | 2 | 0.949 (0.941-0.958) | 0.925 (0.914-0.972) | -2.45% |
| loop | arity-8 | after | 15 | 0.562 (0.533-0.578) | 0.563 (0.542-0.571) | +0.02% |
| loop | arity-8 | before | 15 | 0.553 (0.549-0.562) | 0.552 (0.544-0.566) | -0.06% |
| loop | fib | after | 3 | 0.585 (0.565-0.610) | 0.580 (0.569-0.606) | -0.79% |
| loop | fib | before | 4 | 0.778 (0.757-0.799) | 0.786 (0.760-0.798) | +1.12% |
| loop | flo-literal | after | 102 | 0.925 (0.907-0.943) | 0.353 (0.350-0.360) | -61.84% |
| loop | flo-literal | before | 60 | 0.529 (0.505-0.536) | 0.206 (0.204-0.213) | -61.04% |
| loop | flo | after | 1 | 0.800 (0.775-0.862) | 0.652 (0.643-0.666) | -18.50% |
| loop | flo | before | 1 | 0.712 (0.707-0.761) | 0.594 (0.581-0.627) | -16.59% |
| loop | hello | after | 200 | 0.560 (0.554-0.572) | 0.555 (0.552-0.564) | -0.76% |
| loop | hello | before | 312 | 0.863 (0.851-0.879) | 0.866 (0.855-0.885) | +0.36% |
| loop | mixed | after | 88 | 0.959 (0.941-0.982) | 0.310 (0.307-0.323) | -67.71% |
| loop | mixed | before | 48 | 0.514 (0.486-0.530) | 0.169 (0.167-0.169) | -67.15% |
| final | alloc | after | 2 | 0.955 (0.928-1.034) | 0.943 (0.917-0.981) | -1.24% |
| final | alloc | before | 2 | 0.951 (0.918-0.973) | 0.943 (0.933-0.974) | -0.84% |
| final | arity-8 | after | 15 | 0.553 (0.546-0.565) | 0.553 (0.536-0.561) | -0.13% |
| final | arity-8 | before | 15 | 0.554 (0.540-0.566) | 0.553 (0.541-0.572) | -0.19% |
| final | arity-9 | after | 16 | 0.996 (0.982-1.013) | 0.616 (0.603-0.628) | -38.12% |
| final | arity-9 | before | 10 | 0.659 (0.650-0.674) | 0.389 (0.384-0.401) | -40.97% |
| final | fib | after | 3 | 0.581 (0.573-0.598) | 0.589 (0.569-0.612) | +1.37% |
| final | fib | before | 4 | 0.770 (0.755-0.840) | 0.777 (0.766-0.813) | +1.00% |
| final | flo-literal | after | 104 | 0.913 (0.859-0.970) | 0.359 (0.352-0.367) | -60.73% |
| final | flo-literal | before | 60 | 0.577 (0.532-0.600) | 0.210 (0.205-0.224) | -63.62% |
| final | flo | after | 1 | 0.754 (0.713-0.810) | 0.592 (0.583-0.620) | -21.50% |
| final | flo | before | 1 | 0.790 (0.772-0.851) | 0.651 (0.634-0.669) | -17.57% |
| final | hello | after | 200 | 0.559 (0.553-0.563) | 0.561 (0.559-0.567) | +0.47% |
| final | hello | before | 288 | 0.793 (0.788-0.807) | 0.799 (0.793-0.807) | +0.69% |
| final | mixed | after | 86 | 0.926 (0.879-0.967) | 0.304 (0.300-0.307) | -67.13% |
| final | mixed | before | 48 | 0.531 (0.525-0.543) | 0.170 (0.167-0.181) | -68.05% |

Both optimizations passed in the final build. Against the original compiler
the nine-argument workload was 40.97% and 38.12% faster, and `flo` was
17.57% and 21.50% faster. No control slowed by more than 5% in both sessions.
The exact raw elapsed and guest CPU samples, including calibration and
warm-ups, are in [paired-samples.tsv](bench/paired-samples.tsv). Rows labeled
`-short` preserve the superseded batches.
