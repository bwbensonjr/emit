# Emit performance across 0.21.1, 0.21.2, and 0.23.0

The first sweep delivered most of the gains on the original runtime benchmarks, and those gains held in 0.23.0. The second sweep's biggest wins were in compiling large quoted data, entering forms in long REPL sessions, and repeatedly evaluating literals or joining strings.

## Before, between, and after both sweeps

These are median wall-clock seconds for compiled executables on Apple M3, with six runs per build in rotated order after warm-up. Every run matched the expected output.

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

The first two columns use the retained executables from the original study. The third uses the installed 0.23.0 release. The older builds used LLVM 23.1.4 and the installed release uses LLVM 22.1.8. Small differences between the last two columns can reflect the toolchain as well as Emit. [Original study](../PERFORMANCE.md#the-2026-12-17-review-against-chez-scheme-p30p37) | [Raw rerun results](performance-gains-0.23.0-results.md)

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
