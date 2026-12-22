# Emit performance from 0.21.1 to 0.26.0

The first sweep (0.21.2) produced most of the gains on the original runtime benchmarks. The second sweep (0.22.0 to 0.23.0) mostly sped up compiling large quoted data, entering forms in long REPL sessions, and repeatedly evaluating literals or joining strings. Releases 0.23.1 through 0.25.0 changed no generated code, so compiled executables run exactly as fast as in 0.23.0. Those releases made compiling many definitions 26 times faster and a late REPL form about 5 times faster. They also added one regression of 4 to 7% in some `emit run` workloads ([#295](https://github.com/bwbensonjr/emit/issues/295)). 0.26.0 removes that regression and two memory problems: `read` no longer keeps every datum's reader state, and binary output files no longer sit whole in memory.

## 0.26.0 compared with 0.25.0

Measured on 2026-12-22 on the same Apple M3 (macOS 26.6.2, libgc 8.2.12), before 0.26.0 was released. Both versions were installed with `make install` on Homebrew LLVM 23.1.4: 0.25.0 from its release tarball and 0.26.0 from the `retention-output-and-jit-fixes` change. Commands ran from a directory with no project manifest. [Raw results](performance-gains-results.md#0260-run-2026-12-22)

### Runtime benchmarks

Each value is the median wall-clock time in seconds for a compiled executable, with one warm-up run per build and then eight rounds in rotated order, as in the 0.25.0 section. Every run matched the expected output.

| Workload | 0.25.0 | 0.26.0 | Change |
|---|---:|---:|---:|
| `(fold + 0 list)` | 0.147 | 0.146 | -0.6% |
| Escaping `call/cc`, long run | 0.511 | 0.509 | -0.3% |
| Escaping `call/cc`, short run | 0.054 | 0.054 | -0.1% |
| `assq` and structural equality | 1.331 | 1.350 | +1.4% |
| N-queens | 0.072 | 0.072 | +0.4% |
| List allocation, `map`, and `reverse` | 0.458 | 0.460 | +0.6% |
| Flonum loop | 0.701 | 0.701 | -0.1% |
| String processing | 0.544 | 0.538 | -1.1% |
| Hash table | 0.093 | 0.092 | -0.9% |
| Vector sieve | 0.142 | 0.142 | -0.1% |
| Fibonacci | 0.192 | 0.194 | +0.8% |
| Takeuchi | 0.038 | 0.038 | -1.1% |
| `fold` with a lambda | 0.156 | 0.155 | -0.6% |

0.26.0 changes generated code in one place: a store to a library global calls `rt_root_slot` instead of `rt_root` ([#291](https://github.com/bwbensonjr/emit/issues/291)). None of these workloads depends on it, and every difference falls inside the overlapping run-to-run ranges. Executables grow by 48 to 384 bytes. The flonum loop's shrinks from 55,664 to 39,200 bytes only because its code and strings now fit one fewer 16 KiB page. Every executable's zero-filled data grows by 4,224 bytes, the larger buffer that lets an uncaught error's report carry its whole message ([#293](https://github.com/bwbensonjr/emit/issues/293)).

### `emit run`

Timed by the archived `bench/alternate.py`: ten alternating pairs after two warm-ups.

| Workload | 0.25.0 | 0.26.0 | Change |
|---|---:|---:|---:|
| Read a 200,000-token corpus under `emit run -O2` | 0.195 s | 0.187 s | 4% less time |
| String processing under `emit run -O2` | 0.916 s | 0.861 s | 6% less time |
| Hello-world under `emit run -O2` | 0.083 s | 0.085 s | 2 ms more |

The packing JIT memory manager of 0.25.0 placed code about 8.8 GiB from the runtime, out of an arm64 direct branch's reach, so every call into the runtime went through a stub. 0.26.0 places JIT code in 8 MiB regions within reach ([P43](../PERFORMANCE.md#p43--packed-jit-code-ran-slower-than-page-per-module-code)), which removes [#295](https://github.com/bwbensonjr/emit/issues/295)'s regression. The corpus is now within 2% of `EMIT_JIT_MEMORY=pages`. Startup is not fixed. Hello-world was 4 ms slower in 0.25.0 than in 0.24.0, and 0.26.0 adds about 1.4 ms more: user time spent in the JIT path, the same under either memory layout, while compiling to IR is no slower. That scope stays open on #295.

### Memory and binary output

Executables built by each version. Live heap is libgc's last `In-use heap` figure, and peak memory is the maximum resident set size. Single-run times are at `/usr/bin/time`'s 0.01 s resolution. The `write-u8` row used ten alternating pairs.

| Workload | 0.25.0 | 0.26.0 | Change |
|---|---:|---:|---|
| `read` from a fresh string port 2,000,000 times, peak memory | 133,376 KiB | 3,408 KiB | 39x less |
| The same loop, live heap at the end | 32,784 KiB | 16 KiB | Constant in the count |
| A library setter called 2,000,000 times with a fresh pair, peak memory | 86,976 KiB | 3,344 KiB | 26x less |
| 10 million stores to a library global | 0.050 s | 0.024 s | 2x faster |
| Write 8,000 blocks of 4 KB, flushing after each | 61.48 s | 0.03 s | Linear in the blocks, not quadratic |
| Write a 256 MB binary file, peak memory | 528,832 KiB | 3,344 KiB | Constant in the file size |
| 10 million `write-u8` calls to a binary file | 0.221 s | 0.184 s | 17% less time |
| Bytes written but never flushed or closed | lost | in the file | At return, `exit`, or an uncaught error |

Every global store kept its value in a root table that was never trimmed, and `read` assigns a reader global on every call ([P42](../PERFORMANCE.md#p42--every-global-assignment-was-rooted-forever)). A binary output file port kept every byte in memory and rewrote the whole file on each flush ([#290](https://github.com/bwbensonjr/emit/issues/290)); it now writes through a stdio stream, as a textual port does.

## 0.25.0 compared with 0.23.0

Measured on 2026-12-21 on an Apple M3 (macOS 26.6.2, libgc 8.2.12). To compare Emit with Emit, 0.23.0 and 0.25.0 were both built from their release tarballs with `make install` on the same Homebrew LLVM 23.1.4. The retained 0.21.1 and 0.21.2 executables also used LLVM 23.1.4. The last column is the installed Homebrew 0.25.0 release, which uses LLVM 22.1.8. [Raw results](performance-gains-results.md#0250-rerun-2026-12-21)

### Runtime benchmarks

Each value is the median wall-clock time in seconds for a compiled executable. Each build had one warm-up run and then eight timed runs per fixture, with the five builds rotated through every position. Every run matched the expected output in `test/performance/hot-paths/`.

| Workload | 0.21.1 | 0.21.2 | 0.23.0 | 0.25.0 | 0.25.0, LLVM 22 | 0.21.1 to 0.25.0 | 0.23.0 to 0.25.0 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `(fold + 0 list)` | 2.886 | 0.147 | 0.161 | 0.160 | 0.155 | -94% | -0.9% |
| Escaping `call/cc`, long run | 2.175 | 0.499 | 0.504 | 0.507 | 0.502 | -77% | +0.7% |
| Escaping `call/cc`, short run | 0.220 | 0.052 | 0.053 | 0.053 | 0.053 | -76% | -0.2% |
| `assq` and structural equality | 3.530 | 1.404 | 1.331 | 1.334 | 1.326 | -62% | +0.3% |
| N-queens | 0.168 | 0.072 | 0.071 | 0.071 | 0.072 | -58% | -0.1% |
| List allocation, `map`, and `reverse` | 0.869 | 0.451 | 0.451 | 0.452 | 0.451 | -48% | +0.2% |
| Flonum loop | 1.293 | 0.704 | 0.698 | 0.710 | 0.707 | -45% | +1.8% |
| String processing | 0.902 | 0.558 | 0.543 | 0.537 | 0.538 | -41% | -1.2% |
| Hash table | 0.135 | 0.090 | 0.092 | 0.093 | 0.093 | -32% | +0.2% |
| `fold` with a lambda | 0.200 | 0.154 | 0.169 | 0.155 | 0.161 | -22% | -8.4% |
| Takeuchi | 0.048 | 0.038 | 0.038 | 0.038 | 0.038 | -21% | -0.1% |
| Vector sieve | 0.136 | 0.138 | 0.141 | 0.141 | 0.124 | +3% | -0.2% |
| Fibonacci | 0.183 | 0.190 | 0.190 | 0.194 | 0.190 | +6% | +2.1% |

From 0.23.0 to 0.25.0, every difference falls inside the overlapping run-to-run ranges. The -8.4% for `fold` with a lambda is noise: in every build after 0.21.1 its samples split between about 0.153 s and 0.172 s, and the median lands on whichever group has more samples. In every rerun with a 0.21.2 or newer build, Fibonacci is 3 to 6% slower than in 0.21.1, as [P30](../PERFORMANCE.md#p30--lto-never-inlines-the-c-runtime-into-scheme-code) records.

**A correction to the 2026-12-19 table below:** its -9% for the vector sieve came from the toolchain, not Emit. Built with LLVM 23.1.4, 0.23.0 and 0.25.0 both take 0.141 s, which matches 0.21.1. Built with LLVM 22.1.8, 0.25.0 takes 0.124 s. Neither side's samples overlap the other's. The installed 0.23.0 measured below was also an LLVM 22.1.8 build.

Executables are about 250 bytes larger in 0.25.0 than in 0.23.0. For example, Fibonacci grew from 38,864 to 39,120 bytes and the vector sieve from 55,664 to 55,920.

### Compilation, the REPL, and I/O

These are the second sweep's workloads, timed by the archived `bench/alternate.py`, which alternates the commands and checks that every run gives the same output. The "0.23.0, recorded" column is the second sweep's own figure. The other two columns were measured on 2026-12-21.

| Workload | 0.23.0, recorded | 0.23.0 | 0.25.0 | Change |
|---|---:|---:|---:|---|
| `emit run` on 2,000 procedure definitions | 7.21 s | 9.43 s | 0.36 s | 26x faster |
| Enter a REPL form after 1,000 definitions | 5.7 ms | 6.7 ms | 1.4 ms | About 5x faster |
| Pipe those 1,000 definitions to `emit repl` | | 1.68 s | 0.55 s | 3x faster |
| 10 million explicit-port `read-char` calls | 0.129 s | 0.129 s | 0.118 s | 9% less time |
| Cold `(scheme char)` import | 2.28 s | 2.24 s | 2.08 s | 7% less time |
| Compile a quoted list of 64,000 numbers | 0.83 s | 0.84 s | 0.83 s | Unchanged |
| Return a string literal 20 million times | 0.024 s | 0.022 s | 0.022 s | Unchanged |
| Return a vector literal 20 million times | 0.023 s | 0.022 s | 0.022 s | Unchanged |
| Join 4,000 pieces with `(apply string-append ...)`, 50 times | 0.009 s | 0.010 s | 0.009 s | Unchanged |
| Read a 200,000-token corpus under `emit run -O2` | 0.181 s | 0.181 s | 0.194 s | 7% more time |

The large compile and REPL gains come from linear-time passes in 0.23.1 and 0.23.2 ([#255](https://github.com/bwbensonjr/emit/issues/255)), from the incremental REPL session index in 0.23.3 ([#270](https://github.com/bwbensonjr/emit/issues/270)), and from reading each REPL form once in 0.24.0 ([#282](https://github.com/bwbensonjr/emit/issues/282)). The definitions fixture was `build/ctlb/defs2000.scm`, the one in `build/ctlb/` (0.23.0 took 9.43 s on it). The second sweep's own `defs2000.scm` was not kept, so the recorded 7.21 s may come from a different file. The REPL rows use `gen-late.py 1000 300` from the archived `repl-incremental-session-index` change. A late form's cost is the session time minus the time for the 1,000 definitions alone, divided by the 600 late forms. The 64,000-number list compiles to the same IR in both versions, apart from eight new runtime declarations, and a follow-up of eight runs per version put the two within 1%.

**The regression, [#295](https://github.com/bwbensonjr/emit/issues/295):** Under `emit run`, the corpus read slowed from 0.181 s to 0.194 s, and the string-processing fixture from 0.847 s to 0.884 s. Running 0.25.0 with `EMIT_JIT_MEMORY=pages` (the JIT memory layout used before 0.25.0) brings the corpus back to 0.184 s. That points to the packing JIT memory manager added for [#288](https://github.com/bwbensonjr/emit/issues/288). The same corpus program compiled with `emit build` takes 0.076 s on 0.25.0 and 0.077 s on 0.23.0, so the new streaming input ports are not the cause. Separately, `emit run -O2` on hello-world starts about 4 ms later (0.080 s to 0.084 s) under either memory layout.

## 0.21.1, 0.21.2, and 0.23.0

Measured on 2026-12-19. These are median wall-clock seconds for compiled executables on an Apple M3, with six runs per build in rotated order after a warm-up. Every run matched the expected output.

| Workload | Before (0.21.1) | Between (0.21.2 sweep) | After (0.23.0) | Total time change |
|---|---:|---:|---:|---:|
| `(fold + 0 list)` | 3.088 | 0.173 | 0.165 | -95% |
| Escaping `call/cc`, long run | 2.217 | 0.513 | 0.512 | -77% |
| `assq` and structural equality | 3.344 | 1.401 | 1.327 | -60% |
| N-queens | 0.171 | 0.074 | 0.074 | -57% |
| List allocation, `map`, and `reverse` | 0.867 | 0.462 | 0.466 | -46% |
| Flonum loop | 1.308 | 0.718 | 0.700 | -46% |
| String processing | 0.919 | 0.567 | 0.549 | -40% |
| Hash table | 0.138 | 0.095 | 0.095 | -31% |
| Vector sieve | 0.138 | 0.139 | 0.126 | -9% |
| Fibonacci | 0.182 | 0.192 | 0.188 | +4% |

The first two columns use the retained executables from the original study. The third uses the installed 0.23.0 release. The older builds used LLVM 23.1.4 and the installed release uses LLVM 22.1.8, so small differences between the last two columns can reflect the toolchain as well as Emit. The 2026-12-21 rerun above shows that the vector sieve's -9% is one of those toolchain differences. [Original study](../PERFORMANCE.md#the-2026-12-17-review-against-chez-scheme-p30p37) | [Raw rerun results](performance-gains-results.md#0230-rerun-2026-12-19)

## What the second sweep added

The archived second-round study used 0.22.0 as its midpoint baseline, with the first sweep already included. It recorded these workloads starting at that midpoint. [Second-round measurements](../../openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md#121-after)

| Workload | Between (0.22.0) | After (0.23.0) | Improvement |
|---|---:|---:|---:|
| Compile a quoted list of 64,000 numbers | 72.16 s | 0.83 s | 87x faster |
| Enter a REPL form after 1,000 definitions | 387 ms | 5.7 ms | 68x faster |
| Return a string literal 20 million times | 0.570 s | 0.024 s | 24x faster |
| Return a vector literal 20 million times | 0.247 s | 0.023 s | 11x faster |
| Join 4,000 pieces with `(apply string-append ...)`, 50 times | 2.525 s | 0.009 s | About 280x faster |
| Cold `(scheme char)` import | 4.05 s | 2.28 s | 44% less time |
| `emit run` on 2,000 procedure definitions | 12.93 s | 7.21 s | 44% less time |
| Read a 200,000-token corpus under `emit run -O2` | 0.280 s | 0.181 s | 35% less time |
| 10 million explicit-port `read-char` calls | 0.165 s | 0.129 s | 22% less time |

The 9 ms string-join result is mostly process startup. Longer runs measured about 2 ns per output character after the change, versus 144 ns at 4,000 pieces before it. The intervening 0.22.0 release also fixed string-port retention. Peak memory fell from 115.3 MB to 4.9 MB when writing 256 KB to each of 400 ports and dropping them. [String-join scaling](../../openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/measurements.md#executable-workloads) | [String-port memory measurements](../PERFORMANCE.md#p22--a-string-ports-buffer-is-retained-for-the-life-of-the-process)
