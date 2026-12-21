# Measurements

Evidence for `repl-memory-and-streaming-file-ports`, recorded as `docs/PERFORMANCE-EVALUATION.md`
asks: revisions, binary hashes, toolchain, the command that regenerates each number, and the raw
samples.

## Environment

| item | value |
|---|---|
| machine | macOS 26.6.2 arm64, Apple M3, 16 KB pages |
| LLVM | 23.1.4 (Homebrew, `/opt/homebrew/opt/llvm@23/bin/llvm-config`) |
| libgc | 8.2.12 (Homebrew) |
| baseline | 0.24.0, `11765bc`, `build/emit` sha256 `1195747f52e627ac0aafee994d1790178a5ebf7578149129f7c397b38d7db7d2` |
| baseline tree | a detached worktree at `main` (`git worktree add --detach WT main && make -C WT`), because `emit build` compiles the runtime from its own tree |
| candidate | branch `feat/repl-memory-and-streaming-file-ports`, `build/emit` from `make`; final code (after 2.7's fixes) sha256 `a78aeb702c46a2de884424b4ac579d3398ccd2dd9f47dc86f471cdacd8c43f70` |
| Linux | Docker Desktop on the same Mac: engine 29.1.3, kernel `6.12.54-linuxkit`, 8 CPUs, 8 GB, 4 KB pages |
| Linux x86_64 | `ubuntu:26.04` (Ubuntu 26.04.1, index digest `sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd`) with `--platform linux/amd64`, **emulated by Rosetta 2** (`/proc/cpuinfo` reports `VirtualApple`); `clang-22`, `llvm-22-dev`, `lld-22` `1:22.1.2-1ubuntu1`, `libgc-dev` `1:8.2.12-1`, glibc 2.43 |
| Linux arm64 | the same image and packages with `--platform linux/arm64`, **native**; used as the unemulated Linux control |
| riscv64 | the `emit-rv64` image of 2026-12-12 (Debian sid, `sha256:18b4dd6b0afe0e02622bca7c87fd253c8467b15160d55e5b297cfdd2d60bf6b0`) under QEMU user mode; `clang-22` `1:22.1.8-4`, `libgc-dev` `1:8.2.12-1` |
| Linux builds | `bench/linux-build.sh NAME` in each container (its header gives the archive, `docker run` and `apt-get` commands); 0.24.0 from `git archive 11765bc`, the candidate from the working tree. `build/emit` sha256: x86_64 0.24.0 `4c10cbd5e91e429bdc26d3fe81ccca64ab4152602b8344302c9038147fed43c3`, candidate `464a6d62f8f57d69d0150991dc3d0da0e6bd134a1aa8cf0f6476c798df14792b`; arm64 0.24.0 `af5349dc0115d794533dadf89da5dff1d90241303816e926d693b8cb8eea4563`, candidate `ecd5bf4a255b2de402bf561be29cb60dd23e86b2fc55ef0c21a730da41e44ece`; riscv64 candidate `1b4b3635ae32975ce76849530fd5bad0c64e04a5d0d4d4fec4e5eb9645cb5317` |

Bench scripts are in this change's `bench/`; commands below run from the repository root.

## 1.1 REPL memory on 0.24.0 (#288)

`python3 bench/repl-rss.py --emit WT/build/emit` (one session per process, peak RSS from
`os.wait4`):

| kind | N | wall | ms/form | peak RSS |
|---|---:|---:|---:|---:|
| def | 1,000 | 1.81 s | 1.81 | 156.8 MB |
| def | 2,000 | 3.60 s | 1.80 | 211.5 MB |
| def | 4,000 | 7.12 s | 1.78 | 312.0 MB |
| def | 8,000 | 14.27 s | 1.78 | 534.4 MB |
| expr | 1,000 | 1.35 s | 1.35 | 122.8 MB |
| expr | 2,000 | 2.45 s | 1.23 | 138.6 MB |
| expr | 4,000 | 4.81 s | 1.20 | 170.5 MB |
| expr | 8,000 | 9.14 s | 1.14 | 240.1 MB |

Growth, 1,000 to 8,000 forms: **55.2 KB per definition, 17.2 KB per expression.** Between 1,000
and 4,000 definitions it is 54.2 KB, within 6% of the design's 51.2 KB (which used `vmmap`
resident rather than peak RSS).

`python3 bench/repl-rss.py --emit WT/build/emit --regions 4000` (live session, `vmmap -wide`,
`VM_ALLOCATE` regions by protection):

| session | `r-x` | `r--` | `rw-` |
|---|---:|---:|---:|
| 4,000 definitions | 4,011 regions, 62.8 MB | 4,010 regions, 62.7 MB | 4,214 regions, 91.7 MB |
| 4,000 expressions | 4,011 regions, 62.8 MB | 10 regions, 0.2 MB | 31 regions, 12.7 MB |

This reproduces the design's Context table: three 16 KB pages per definition, one per
expression.

## 1.2 File input on 0.24.0 (#289)

`bash bench/file-ports.sh WT/build/emit OUT 1 64 256`, run with `WT` as the working directory;
one run per row, built executables, peak RSS from `os.wait4`:

| program | file | result | wall | peak RSS |
|---|---:|---:|---:|---:|
| first-line | 1 MiB | 99 | 0.190 s | 5.8 MB |
| count-lines | 1 MiB | 10,485 | 0.169 s | 7.5 MB |
| first-bytes | 1 MiB | 100 | 0.159 s | 6.9 MB |
| sum-bytes | 1 MiB | 133,718,823 | 0.157 s | 8.3 MB |
| first-line | 64 MiB | 99 | 0.037 s | 154 MB |
| count-lines | 64 MiB | 671,088 | 0.366 s | 227 MB |
| first-bytes | 64 MiB | 100 | 0.025 s | 219 MB |
| sum-bytes | 64 MiB | 8,556,963,840 | 0.303 s | 303 MB |
| first-line | 256 MiB | 99 | 0.139 s | **578 MB** |
| count-lines | 256 MiB | 2,684,354 | 1.515 s | 994 MB |
| first-bytes | 256 MiB | 100 | 0.090 s | 771 MB |
| sum-bytes | 256 MiB | 34,226,052,784 | 1.219 s | 977 MB |

The `first-line` rows match #289's table (6, 155 and 578 MB). The 1 MiB times include the first
run's start-up. Binary input costs more than textual input, because `read-bytevector` copies
each block out of the whole-file bytevector.

## 1.3 Other 0.24.0 baselines

| item | value | command |
|---|---|---|
| hello-world executable | 38,352 bytes | `WT/build/emit build hello.scm -o hello` with `(display "hello")(newline)` |
| `emit run` hello world | median 0.080 s (10 runs) | `alternate.py`, below |
| self-compile | median 1.757 s (10 runs) | `build/emit run --emit build/embed.scm`, below |

`python3 bench/alternate.py --runs 10 --warmups 1` alternating the baseline (`cd WT &&`) and the
candidate (`cd REPO &&`), with `build/embed.scm` and `build/schemec.scm` frozen at the
committed compiler (both trees compile the same input):

| command | median | min | max | samples |
|---|---:|---:|---:|---|
| base `emit run hello.scm` | 0.080 | 0.078 | 0.081 | 0.078 0.079 0.079 0.080 0.079 0.081 0.081 0.080 0.081 0.080 |
| candidate `emit run hello.scm` | 0.082 | 0.080 | 0.085 | 0.080 0.083 0.080 0.081 0.083 0.083 0.082 0.082 0.084 0.085 |
| base self-compile | 1.757 | 1.693 | 1.799 | 1.693 1.716 1.713 1.732 1.754 1.780 1.777 1.761 1.799 1.765 |
| candidate self-compile | 1.769 | 1.713 | 1.828 | 1.769 1.754 1.759 1.713 1.769 1.804 1.747 1.828 1.815 1.797 |

### Linux x86_64 REPL baseline

`python3 bench/repl-rss.py --emit /work/base/build/emit` in the x86_64 container, run from
`/work/cand` (the bench scripts are in the candidate tree), twice. The first session after a build
fills the library cache and peaks about 50 MB higher, so both runs here follow a warm-up session.
x86_64 is emulated by Rosetta 2 (see Environment), so the times are not native x86_64 times, and
the peak RSS includes whatever the translator keeps for each form.

| kind | N | run 1 wall | run 1 ms/form | run 1 peak RSS | run 2 peak RSS |
|---|---:|---:|---:|---:|---:|
| def | 1,000 | 4.97 s | 4.97 | 162.2 MB | 161.3 MB |
| def | 2,000 | 9.42 s | 4.71 | 180.7 MB | 180.7 MB |
| def | 4,000 | 17.79 s | 4.45 | 225.1 MB | 215.6 MB |
| def | 8,000 | 36.31 s | 4.54 | 291.4 MB | 291.6 MB |
| expr | 1,000 | 3.26 s | 3.26 | 143.0 MB | 143.0 MB |
| expr | 2,000 | 5.80 s | 2.90 | 147.2 MB | 147.2 MB |
| expr | 4,000 | 10.62 s | 2.65 | 161.9 MB | 162.6 MB |
| expr | 8,000 | 20.23 s | 2.53 | 183.0 MB | 183.1 MB |

Growth, 1,000 to 8,000 forms: **18.9 and 19.1 KB per definition, 5.9 KB per expression.** The
design estimated about 12 KB per definition with 4 KB pages; the measured figure is higher, as on
macOS, where the collector heap also grows. Native Linux arm64 with the same 4 KB pages gives
17.3 KB and 5.4 KB (2.7, below), so emulation adds little.

Other Linux x86_64 baselines, from the same containers:

| item | 0.24.0 | candidate | command |
|---|---:|---:|---|
| hello-world executable | 22,336 bytes | 22,336 bytes | `build/emit build /tmp/hello.scm -o /tmp/hello-NAME` in each tree, after `printf -- '-fuse-ld=lld\n' > /usr/lib/llvm-22/bin/clang.cfg` as `packaging/oci/Containerfile` does |
| `emit run` hello world | median 0.462 s | median 0.467 s | `bench/alternate.py`, 2.7 below |
| self-compile | median 2.814 s | median 2.810 s | `build/emit run --emit embed.scm`, 2.7 below |

## 2. Packed JIT memory (#288)

The macOS figures in this section were measured before the two fixes that 2.7 describes. 2.7
repeats them on the final code, which is what the gates are judged on.

### A defect found and fixed before measuring

The first version gave each protection's arena its own chunks, mapped wherever `mmap` put them.
At form 2,255 of a 4,000-definition session every later form failed:

```text
JIT session error: In <repl>-jitted-objectbuffer __TEXT,__unwind_info, delta to end of functions  0x300154bd4 exceeds 32 bits
```

Tracing the placements showed that a new read-only chunk had been mapped at `0x300180000`, above
the code at `0x300154b68`. JITLink's compact-unwind support on macOS measures a graph's functions
forward from the graph's own Mach-O header, which it places in the read-only segment
(`CompactUnwindSupport.h`, `getOrCreateCompactUnwindBase`), as an unsigned 32-bit offset. LLVM's
stock layout always places read-only below code. The fix carves all chunks from one reservation
of four 256 MiB slots in that order (read-only, read-write, code, other), which also keeps every
graph's PC-relative references within x86_64's 2 GiB. Design D1 records it.

### Memory (gate: at most 8 KB per definition, 4 KB per expression)

`python3 bench/repl-rss.py` on the candidate:

| kind | N | wall | ms/form | peak RSS | 0.24.0 |
|---|---:|---:|---:|---:|---:|
| def | 1,000 | 1.92 s | 1.92 | 110.9 MB | 156.8 MB |
| def | 2,000 | 3.65 s | 1.83 | 118.9 MB | 211.5 MB |
| def | 4,000 | 7.28 s | 1.82 | 127.0 MB | 312.0 MB |
| def | 8,000 | 15.37 s | 1.92 | 163.6 MB | 534.4 MB |
| expr | 1,000 | 1.44 s | 1.44 | 105.2 MB | 122.8 MB |
| expr | 8,000 | 8.93 s | 1.12 | 116.5 MB | 240.1 MB |

Growth, 1,000 to 8,000 forms: **7.7 KB per definition** (7,902 bytes; an earlier run gave 7,865)
and **1.6 KB per expression**. Both pass on macOS arm64, the definition gate by about 4%.

Regions at 4,000 forms (`--regions 4000`):

| session | `r-x` | `r--` | `rw-` |
|---|---:|---:|---:|
| 4,000 definitions | 47 regions, 0.9 MB | 28 regions, 0.4 MB | 198 regions, 30.1 MB |
| 4,000 expressions | 8 regions, 0.3 MB | 1 region, 0.0 MB | 25 regions, 12.4 MB |

`EMIT_VERBOSITY=verbose build/emit repl` over 8,000 definitions reports the arenas at exit:
`r--` 873,472 bytes in 64 pages, `rw-` 1,231,152 bytes in 80 pages, `r-x` 1,574,212 bytes in 112
pages. That is 3.6 MB of JIT memory in 256 pages, where 0.24.0 used about 24,000 pages
(384 MB).

**Where the remaining 7.7 KB goes.** `vmmap -summary` at 1,000 and 8,000 definitions: physical
footprint 76.4 to 131.5 MB; `VM_ALLOCATE` resident 10.1 to 58.5 MB (6.9 KB per definition), which
is almost all the libgc heap, since the JIT arenas hold 3.6 MB in total; malloc zones about
0.9 KB per definition (LLVM and ORC bookkeeping). The growth is not linear: 5.5 KB per definition
from 1,000 to 4,000 and 9.4 KB from 4,000 to 8,000, which looks like heap growth steps rather
than per-form cost. The design's estimate of 2 to 3 KB for the collector heap and session index
was low. Attributing the collector's share is a follow-up, not part of this change.

`EMIT_JIT_MEMORY=pages --regions 4000` reproduces the 0.24.0 histogram: 4,010 `r--`, 4,011
`r-x` and 4,234 `rw-` regions for definitions.

### Time per form (gate: within 5% of `EMIT_JIT_MEMORY=pages`)

`python3 bench/repl-rss.py --pairs 10 --compare EMIT_JIT_MEMORY=pages --kinds def,expr 2000`,
run twice; each pair alternates its order:

| session | kind | packed median | pages median | packed / pages (median of pairs) |
|---|---|---:|---:|---:|
| 1 | def | 1.824 ms | 1.802 ms | 1.016 |
| 1 | expr | 1.274 ms | 1.296 ms | 1.003 |
| 2 | def | 1.875 ms | 1.851 ms | 1.012 |
| 2 | expr | 1.298 ms | 1.259 ms | 1.014 |

### `emit run` (gate: within noise of 0.24.0)

The 1.3 table: hello world 0.080 s against 0.082 s, and the self-compile 1.757 s against
1.769 s. The hello-world difference is between the two builds, not the manager. In one binary,
alternating `EMIT_JIT_MEMORY=pages` with packed over 10 runs:

| command | median | min | max | samples |
|---|---:|---:|---:|---|
| pages | 0.081 | 0.080 | 0.084 | 0.081 0.081 0.083 0.081 0.084 0.084 0.081 0.082 0.081 0.080 |
| packed | 0.081 | 0.081 | 0.084 | 0.081 0.081 0.084 0.081 0.081 0.081 0.082 0.082 0.082 0.081 |

### `build/emit` size

`build/emit` grows from 3,367,432 to 3,635,080 bytes (+267 KB). `emit.cpp` is compiled without
optimization (`CXXFLAGS` carries no `-O`), so the manager's `std::map`, `std::vector` and
`unique_function` instantiations stay out of line: `__text` +76 KB, and 1,034 more symbols
make `__LINKEDIT` +180 KB. This is the developer tool, not a built executable; no gate covers
it.

### Validation (task 2.6)

| check | result |
|---|---|
| per-form IR, `openspec/changes/archive/2026-12-20-repl-incremental-session-index/bench/repl-ir-identity.sh main .` | 85 transcripts, 372 forms: 85 identical, 0 different |
| `bash tools/test.sh dev --changed main` | 87/87 suites passed, 755 s |
| `bash tools/test.sh full` | the dev plan above selected exactly the 87 `full` suites (compared by ID), so it is the full run |
| `test/repl-memory-tests.sh` | 8 passed, 0 failed |

## 2.7 Linux, and the final code on every platform

### Three defects found by the Linux runs, and fixed

**LLVM 22 did not compile.** The first Linux build stopped at `src/emit.cpp`: LLVM 22's
`LLJITBuilder` has no `setMemoryManagerCreator`, and CI and the container image still build with
LLVM 22. On LLVM 22 the executor process control owns the memory manager, so `create_emit_jit`
now passes the manager to `SelfExecutorProcessControl::Create` and installs that process control
(design D2). LLVM 23 removed that argument, so `LLVM_VERSION_MAJOR` selects one call or the other.

**That made every form 20% slower with LLVM 22.** Measured with the LLVM 22 path, packed was
slower than `EMIT_JIT_MEMORY=pages` on both Linux platforms (`bench/repl-rss.py --pairs 10
--compare EMIT_JIT_MEMORY=pages --kinds def,expr 2000`):

| platform | kind | packed median | pages median | packed / pages (median of pairs) |
|---|---|---:|---:|---:|
| x86_64 (Rosetta 2) | def | 5.609 ms | 4.631 ms | 1.215 |
| x86_64 (Rosetta 2) | expr | 3.618 ms | 2.788 ms | 1.260 |
| arm64 (native) | def | 3.277 ms | 2.709 ms | 1.218 |
| arm64 (native) | expr | 2.300 ms | 1.906 ms | 1.207 |

The cost was not the manager. On native arm64: system calls were the same (`strace -c`:
`mprotect` 8 ms in all); collection time was the same (`GC_PRINT_STATS`: 0.29 to 0.36 s, about
1,300 collections each); the manager's own `allocate` and `finalize` took 0.17 s of the 1.1 s
(timed in an instrumented copy); mapping the arenas read-write-execute, so no page is ever
reprotected, left it slow; giving every segment its own pages, so no page is shared, left it slow;
and a 1 GiB `PROT_NONE` reservation preloaded into a pages session did not slow it. A pages
session given an explicitly created `SelfExecutorProcessControl` was as slow as packed. The extra
samples were on the main thread only, in LLVM and in `malloc` and `free`, including bitcode reading
(`BitstreamCursor::readRecord`) that pages never did.

The cause is in LLJIT (`llvm/lib/ExecutionEngine/Orc/LLJIT.cpp` at `llvmorg-22.1.2`,
`LLJITBuilderState::prepareForConstruction`): when the builder is given a process control,
`SupportConcurrentCompilation` defaults to true, and then the init-helper transform layer clones
every module into a new context on emit, through bitcode. `create_emit_jit` now states
`setSupportConcurrentCompilation(false)` on every path. That is also what design D1 requires of
the packed manager: its check of the builder's setting ran before LLJIT filled in that default,
so on LLVM 22 it could not see it.

The cost follows LLVM 22, not Linux. The macOS LLVM 22 build (`make
LLVM_CONFIG=/opt/homebrew/opt/llvm@22/bin/llvm-config` in a copy of the tree), six pairs each:

| macOS arm64, LLVM 22 | kind | packed median | pages median | packed / pages | ratios |
|---|---|---:|---:|---:|---|
| without the setting | def | 2.947 ms | 2.450 ms | 1.206 | 1.476 1.204 1.173 1.191 1.207 1.216 |
| without the setting | expr | 2.082 ms | 1.736 ms | 1.201 | 1.204 1.183 1.206 1.189 1.197 1.223 |
| with the setting | def | 2.437 ms | 2.447 ms | 0.995 | 1.291 0.994 0.995 0.993 1.004 0.995 |
| with the setting | expr | 1.725 ms | 1.720 ms | 1.000 | 1.006 1.021 0.994 0.987 1.001 0.999 |

The macOS measurements of section 2 used LLVM 23, whose memory-manager creator gives LLJIT no
process control, so they never had the cost. An earlier six-pair run of the macOS LLVM 22 build
without the setting gave about 1.02, which these runs do not reproduce; the controlled pair above
supersedes it.

**The free list grew by one entry per form.** The instrumented copy also showed 2,007 free-list
entries after 2,000 definitions: each allocation recorded its alignment padding, a range smaller
than any later request, and the first-fit walk stepped over all of them, so a session was
quadratic (0.15 s of walking at 2,000 forms; about 6% per form at 8,000 on macOS, where the
per-form time rose from 1.82 ms at 4,000 definitions to 1.92 ms at 8,000). The arena no longer
records padding or remnants under 64 bytes; ranges freed by deallocation are still recorded and
merged. `test/jit-memory-arena-check.cpp` now checks that 10,000 aligned allocations leave no more
free ranges than chunks (0 after the fix; 9,255 with the threshold set to 1).

### Memory (gate: at most 8 KB per definition, 4 KB per expression)

`python3 bench/repl-rss.py --emit build/emit` on the final code, each after a warm-up session:

| platform | definitions, 1,000 to 8,000 | expressions | 0.24.0 definitions | 0.24.0 expressions |
|---|---:|---:|---:|---:|
| macOS arm64 | **6.8 KB** (6,987 B) | **0.6 KB** | 55.2 KB | 17.2 KB |
| Linux x86_64 (Rosetta 2), run 1 | **7.8 KB** (7,944 B) | **1.6 KB** | 18.9 KB | 5.9 KB |
| Linux x86_64 (Rosetta 2), run 2 | **7.6 KB** (7,762 B) | **1.7 KB** | 19.1 KB | 5.9 KB |
| Linux arm64 (native) | **6.9 KB** (7,027 B) | **1.3 KB** | 17.3 KB | 5.4 KB |

**The memory gate passes on every platform**, with the least margin on x86_64 (3 to 5%), where the
figure includes the translator's memory. Peak RSS of the candidate sessions:

| kind | N | macOS arm64 | x86_64 run 1 | x86_64 run 2 | arm64 (native) |
|---|---:|---:|---:|---:|---:|
| def | 1,000 | 110.4 MB | 154.8 MB | 155.0 MB | 118.5 MB |
| def | 2,000 | 112.9 MB | 159.1 MB | 159.3 MB | 126.0 MB |
| def | 4,000 | 125.5 MB | 172.2 MB | 171.8 MB | 133.0 MB |
| def | 8,000 | 157.0 MB | 207.8 MB | 206.8 MB | 165.4 MB |
| expr | 1,000 | 105.4 MB | 143.7 MB | 146.4 MB | 115.6 MB |
| expr | 8,000 | 109.4 MB | 154.4 MB | 157.9 MB | 124.2 MB |

Linux arm64 0.24.0, warm: 124.5, 139.8, 175.9 and 242.8 MB for 1,000 to 8,000 definitions; 112.9
and 149.5 MB for 1,000 and 8,000 expressions. The arm64 sessions ran beside other work, so only
their peak RSS is recorded; their times are not evidence.

### Time per form (gate: within 5% of `EMIT_JIT_MEMORY=pages`)

`python3 bench/repl-rss.py --emit build/emit --pairs 10 --compare EMIT_JIT_MEMORY=pages --kinds
def,expr 2000 > PAIRS.tsv`, twice per platform, summarized by `python3 bench/pairs-summary.py
PAIRS.tsv`; each pair alternates its order:

| platform | session | kind | packed median | pages median | packed / pages | ratios of the ten pairs |
|---|---|---|---:|---:|---:|---|
| macOS arm64 | 1 | def | 1.899 ms | 1.903 ms | 0.996 | 0.993 1.005 1.011 0.991 0.994 1.001 0.966 0.998 1.011 0.993 |
| macOS arm64 | 1 | expr | 1.329 ms | 1.380 ms | 0.986 | 0.992 1.017 0.983 0.933 0.899 0.990 0.924 1.058 1.055 0.929 |
| macOS arm64 | 2 | def | 1.897 ms | 1.878 ms | 1.008 | 1.017 1.025 1.004 1.005 1.013 1.024 0.987 1.007 0.987 1.009 |
| macOS arm64 | 2 | expr | 1.365 ms | 1.372 ms | 0.994 | 0.989 0.970 1.062 1.054 0.917 0.999 1.014 0.952 1.012 0.988 |
| x86_64 (Rosetta 2) | 1 | def | 4.432 ms | 4.406 ms | 0.999 | 1.042 0.998 0.993 1.011 0.997 1.000 0.990 0.984 1.024 1.003 |
| x86_64 (Rosetta 2) | 1 | expr | 2.841 ms | 2.884 ms | 0.987 | 1.008 0.983 0.965 1.080 0.943 1.010 0.992 0.939 1.019 0.940 |
| x86_64 (Rosetta 2) | 2 | def | 4.451 ms | 4.383 ms | 1.015 | 1.026 1.016 1.024 1.015 1.005 0.987 1.020 1.003 1.014 1.088 |
| x86_64 (Rosetta 2) | 2 | expr | 2.910 ms | 2.769 ms | 1.025 | 1.006 1.099 1.026 0.959 1.092 1.008 1.088 1.085 1.012 1.024 |
| arm64 (native) | 1 | def | 2.662 ms | 2.647 ms | 1.003 | 0.952 1.010 1.017 0.987 1.003 1.003 0.983 1.011 0.995 1.013 |
| arm64 (native) | 1 | expr | 1.889 ms | 1.905 ms | 0.990 | 0.997 1.014 0.970 0.908 0.985 0.994 0.974 1.036 0.995 0.973 |
| arm64 (native) | 2 | def | 2.668 ms | 2.667 ms | 0.998 | 1.003 1.017 0.997 0.979 0.999 1.023 1.011 0.990 0.964 0.993 |
| arm64 (native) | 2 | expr | 1.909 ms | 1.901 ms | 1.005 | 0.992 1.038 1.105 1.003 1.098 1.006 1.076 0.990 0.981 1.004 |

**The time gate passes on every platform**: the largest median ratio is 1.025, for x86_64
expressions in session 2, whose other session gave 0.987.

### `emit run` (gate: within noise of 0.24.0)

`python3 bench/alternate.py --runs 10 --warmups 1` with `NAME hello=cd TREE && build/emit run
hello.scm` and `NAME self-compile=cd TREE && build/emit run --emit embed.scm`, where
`embed.scm` is one copy of the candidate's assembled `build/embed.scm` (678,987 bytes) for both
trees. Each tree resolves `(emit internal)` from its own `lib/`, so the outputs differ by the
new primitives.

| platform | command | median | min | max | samples |
|---|---|---:|---:|---:|---|
| macOS arm64 | 0.24.0 hello | 0.084 | 0.083 | 0.087 | 0.084 0.084 0.084 0.083 0.086 0.087 0.085 0.087 0.084 0.084 |
| macOS arm64 | candidate hello | 0.085 | 0.084 | 0.090 | 0.085 0.088 0.085 0.086 0.090 0.085 0.084 0.086 0.087 0.084 |
| macOS arm64 | 0.24.0 self-compile | 1.823 | 1.791 | 1.857 | 1.817 1.827 1.804 1.791 1.822 1.857 1.814 1.847 1.824 1.841 |
| macOS arm64 | candidate self-compile | 1.847 | 1.785 | 1.867 | 1.851 1.847 1.846 1.846 1.830 1.785 1.853 1.857 1.867 1.837 |
| x86_64 (Rosetta 2) | 0.24.0 hello | 0.462 | 0.461 | 0.464 | 0.461 0.462 0.461 0.462 0.463 0.462 0.462 0.462 0.464 0.463 |
| x86_64 (Rosetta 2) | candidate hello | 0.467 | 0.466 | 0.482 | 0.466 0.466 0.468 0.468 0.482 0.466 0.468 0.468 0.467 0.467 |
| x86_64 (Rosetta 2) | 0.24.0 self-compile | 2.814 | 2.796 | 2.832 | 2.829 2.813 2.819 2.820 2.816 2.801 2.806 2.808 2.832 2.796 |
| x86_64 (Rosetta 2) | candidate self-compile | 2.810 | 2.771 | 2.821 | 2.806 2.790 2.793 2.811 2.811 2.815 2.810 2.771 2.821 2.815 |
| arm64 (native) | 0.24.0 hello | 0.047 | 0.046 | 0.048 | 0.047 0.047 0.046 0.047 0.047 0.048 0.046 0.048 0.047 0.047 |
| arm64 (native) | candidate hello | 0.048 | 0.048 | 0.050 | 0.048 0.048 0.050 0.049 0.048 0.048 0.048 0.049 0.048 0.048 |
| arm64 (native) | candidate hello, `EMIT_JIT_MEMORY=pages` | 0.048 | 0.048 | 0.049 | 0.048 0.048 0.049 0.048 0.048 0.048 0.048 0.049 0.048 0.048 |
| arm64 (native) | 0.24.0 self-compile | 1.975 | 1.954 | 2.018 | 1.961 1.973 2.018 1.979 1.978 1.954 2.013 1.992 1.967 1.954 |
| arm64 (native) | candidate self-compile | 2.008 | 1.971 | 2.040 | 2.011 1.993 2.022 2.020 1.976 2.040 2.009 1.971 2.007 1.997 |

Every self-compile range overlaps its baseline's. Hello world is 1 to 5 ms slower than 0.24.0
everywhere. On native arm64 the candidate's two policies give the same time, so that millisecond
is the build, not the manager. Under Rosetta 2, in one binary, alternating
`EMIT_JIT_MEMORY=pages` with packed gave medians of 0.465 and 0.468 s (samples: pages 0.468 0.465
0.466 0.465 0.464 0.464 0.468 0.467 0.465 0.468; packed 0.468 0.468 0.467 0.468 0.468 0.469 0.474
0.468 0.474 0.468), 0.6%, which the native control does not show. **The gate passes**: no median differs from its
baseline by more than 5 ms or 2.1% (1 ms of 47 on native arm64).

### Validation on Linux

`test/repl-memory-tests.sh` on native Linux arm64 (with `LLVM_CONFIG` and the libgc paths of
`bench/linux-build.sh` exported, and `CXX=clang++-22`): 8 passed, 0 failed, including the native
object admitted after 1,000 definitions and the failed admit that removes its tracker. The same
test with the LLVM 22 build on macOS (`make LLVM_CONFIG=/opt/homebrew/opt/llvm@22/bin/llvm-config`
in a copy of the tree): 8 passed.

## 2.8 riscv64 smoke test

`bash bench/rv64-smoke.sh` in the riscv64 container, on the final code, after
`clang++-22 -std=c++17 test/jit-memory-arena-check.cpp` and its run (passed, with the padding
check: 12 chunks, 0 free ranges):

| check | result |
|---|---|
| verbose host notes | `jit memory packed [...]` and `install riscv64 call stubs -> JITLink object layer [scratch t1, not t3; #246]`: the stubs are installed on the layer that links through the packed manager |
| `emit run demos/nine-arg-list.scm`, `nine-arg-vector.scm`, packed and pages | `(0 1 2 3 4 5 6 7 8)` and `#(0 1 2 3 4 5 6 7 8)` under both policies |
| `emit repl`: nine-argument `list` and `vector`, and a user procedure of nine arguments | the same values under both policies |
| 1,000 definitions of nine-argument procedures, then calls of the first, middle and last | `(0 8 0) (0 8 500) (0 8 999)` under both policies; packed 37 s, peak 182.8 MB; pages 37 s, peak 192.4 MB |
| arenas at exit, 1,000 definitions | `r--` 194,600 bytes in 64 pages, `rw-` 66,256 bytes in 64 pages, `r-x` 372,200 bytes in 128 pages |

10 passed, 0 failed. The same script passed 10 of 10 on the two earlier builds of the day.

## 3.3 `str_bytes` callers a file-source view could reach

`grep -n 'str_bytes(' src/runtime/runtime.c` lists 45 callers. Those that hand the bytes to a C
function expecting a NUL-terminated string:

| line | caller | use |
|---:|---|---|
| 1206 | environment lookup | `getenv` |
| 1274 | `%string->flonum` | `strtod` |
| 1458 | `rt_string_to_symbol` | `rt_intern` |
| 2064, 2090, 2100, 2114, 2142, 2162, 2171, 2223-2225, 2928, 3191, 3216 | file and directory primitives | `fopen`, `remove`, `opendir`, `stat`, `lstat`, `rename`, `mkdir`, `rmdir` |
| `rt_file_source_open` | the new opener | `open` |
| 2249, 2251 | process spawn | `argv` |

Disposition: **no change needed**, by the same argument as `reader-input-on-demand` task 2. Every
other caller passes an explicit byte length. A file-source view lives only in its port's slot 2,
and every port operation that returns text returns a fresh string (`substring`, or `list->string`
in the reader for a string literal or a `|...|` identifier), so a view reaches no NUL-reliant
caller. A file can contain NUL bytes; nothing above sees a view, and the length-based callers are
unaffected by them.

Binary views are bytevector headers over the buffer's bytes. The binary input procedures read
them only through `bytevector-u8-ref`, `bytevector-length`, `bytevector-copy` and
`bytevector-copy!` (design D12), all length-based, and none returns the view itself.

## 5.5 The whole-read threshold

`bash bench/threshold.sh . OUT 7` makes two scratch roots from the candidate tree, identical but
for the whole-read test of `%file-source-open`: `whole` reads every regular file whole, `stream`
streams every file. For each size a textual program counts lines with `read-line` and a binary
one sums block lengths with `(read-bytevector 4096)`, opening the file enough times to read
64 MiB in all; the two roots' executables alternate under `alternate.py` (one warm-up, seven
timed runs each).

### Two defects found by the first run

The first run had streaming text 1.5 to 2.2 times slower than reading whole at every size, and
reading it showed two defects, both fixed before the final numbers:

1. **A port compacted only at the exact end of its text.** `%port-at-eof?` asked
   `%port-compact!` only when the cursor had reached the end, and `read` never asked. With the
   standard input port that is every line, but a file's 64 KiB chunks seldom end where an
   operation does: with 100-byte lines once every 25 chunks, with other lengths possibly never,
   so a port could keep its whole file. Every operation, `read` included, now asks at its start,
   and the trigger is a small unread rest, which the drop copies: at least 4,096 characters
   consumed and the rest at most an eighth of the text. Operations start ever nearer the end
   until one starts that near, so the text stays within about eight times the longest operation
   and a chunk. A 64 MB file of 997-byte lines, which never align with a chunk, now counts in
   3.7 MB peak.
2. **The buffer stepped and indexed every codepoint eagerly.** `inbuf_commit` walked every byte
   and wrote a breadcrumb every 32 codepoints, where an ordinary string builds its index lazily
   and only when it is not ASCII; a profile of the streaming reader had `inbuf_commit` above all
   the Scheme code. A buffer that has held only ASCII now keeps no index, and after the first
   multi-byte character ASCII runs are taken eight bytes at a time. A dropped file buffer is
   also allocated with exactly the room for its next chunk, so the kept rest is copied once.

The medians of stream / whole at 256 KiB, as each fix landed: 1.546 (first run), 2.135 (compacting
at every operation with the old trigger, at least half consumed, which copies about one byte per
byte read), 1.097 (lazy index), 1.061 (an eighth), 1.033 (exact room).

### Final run

| kind | size | opens | whole median | stream median | stream / whole | whole samples | stream samples |
|---|---:|---:|---:|---:|---:|---|---|
| textual | 4 KiB | 16,384 | 0.503 s | 0.884 s | 1.757 | 0.496 0.505 0.501 0.497 0.503 0.516 0.504 | 0.884 0.878 0.923 0.905 0.876 0.883 0.950 |
| binary | 4 KiB | 16,384 | 0.300 s | 0.554 s | 1.847 | 0.300 0.302 0.300 0.297 0.298 0.301 0.299 | 0.555 0.574 0.554 0.561 0.551 0.552 0.522 |
| textual | 16 KiB | 4,096 | 0.405 s | 0.440 s | 1.086 | 0.404 0.406 0.405 0.409 0.403 0.402 0.405 | 0.442 0.443 0.440 0.434 0.438 0.436 0.463 |
| binary | 16 KiB | 4,096 | 0.203 s | 0.235 s | 1.158 | 0.202 0.203 0.201 0.203 0.203 0.200 0.203 | 0.235 0.233 0.246 0.250 0.249 0.234 0.233 |
| textual | 64 KiB | 1,024 | 0.378 s | 0.385 s | 1.019 | 0.377 0.378 0.382 0.379 0.377 0.379 0.377 | 0.384 0.382 0.391 0.385 0.383 0.395 0.385 |
| binary | 64 KiB | 1,024 | 0.174 s | 0.193 s | 1.109 | 0.176 0.173 0.173 0.174 0.173 0.174 0.175 | 0.196 0.192 0.192 0.193 0.191 0.194 0.194 |
| textual | 256 KiB | 256 | 0.366 s | 0.378 s | 1.033 | 0.367 0.365 0.367 0.367 0.364 0.366 0.363 | 0.378 0.378 0.379 0.377 0.377 0.378 0.377 |
| binary | 256 KiB | 256 | 0.164 s | 0.177 s | 1.079 | 0.165 0.163 0.164 0.165 0.164 0.173 0.163 | 0.175 0.183 0.177 0.177 0.180 0.181 0.177 |
| textual | 1 MiB | 64 | 0.357 s | 0.380 s | 1.064 | 0.359 0.359 0.357 0.357 0.356 0.357 0.356 | 0.382 0.381 0.378 0.373 0.380 0.380 0.382 |
| binary | 1 MiB | 64 | 0.157 s | 0.177 s | 1.127 | 0.157 0.156 0.157 0.157 0.157 0.156 0.157 | 0.176 0.179 0.178 0.177 0.177 0.175 0.177 |
| textual | 4 MiB | 16 | 0.362 s | 0.378 s | 1.044 | 0.362 0.362 0.364 0.363 0.363 0.362 0.361 | 0.378 0.378 0.378 0.377 0.378 0.383 0.376 |
| binary | 4 MiB | 16 | 0.161 s | 0.175 s | 1.087 | 0.161 0.161 0.162 0.163 0.163 0.161 0.160 | 0.175 0.177 0.174 0.176 0.174 0.175 0.175 |
| textual | 8 MiB | 8 | 0.362 s | 0.381 s | 1.052 | 0.362 0.363 0.362 0.361 0.362 0.362 0.361 | 0.375 0.382 0.381 0.379 0.382 0.386 0.381 |
| binary | 8 MiB | 8 | 0.164 s | 0.178 s | 1.085 | 0.165 0.163 0.164 0.163 0.165 0.163 0.164 | 0.181 0.178 0.178 0.177 0.177 0.176 0.179 |

### Decision: 64 KiB

Below 64 KiB a stream costs more per open than a whole read: a buffer of a chunk, a finalizer,
and a second `read(2)` to see end of input, 1.09 to 1.85 times the whole read. From 64 KiB up,
streaming textual input is within 2 to 6% of reading whole, and binary within 8 to 13%. Reading
whole stays a little faster at every size, but past one chunk it buys that with memory
proportional to the file, which #289 exists to remove. At 64 KiB a whole read holds no more than
a stream's own first chunk, so the threshold stays at 64 KiB, equal to the chunk size, and 5.4
needs no rerun for it.

## 5.6 File-port gates against 0.24.0 (design D11)

`bash bench/gates.sh WT . OUT 10`: `count-lines.scm` and `sum-bytes.scm` built by each tree, the
`gen-fixtures.py` lines and bytes fixtures at each size, ten timed runs each alternating with one
warm-up, the same output required. 0.24.0 reads each file whole at open through `rt_read_file`;
the candidate reads the 64 KiB files whole and streams the rest.

| read | file | 0.24.0 median | candidate median | candidate / 0.24.0 | 0.24.0 samples | candidate samples |
|---|---:|---:|---:|---:|---|---|
| `read-line` | 64 KiB | 0.006 s | 0.006 s | 1.000 | 0.015 0.008 0.007 0.006 0.006 0.006 0.005 0.005 0.005 0.005 | 0.011 0.008 0.006 0.006 0.006 0.006 0.005 0.005 0.005 0.005 |
| `(read-bytevector 4096)` | 64 KiB | 0.006 s | 0.005 s | 0.833 | 0.015 0.008 0.007 0.006 0.006 0.006 0.006 0.005 0.005 0.005 | 0.010 0.008 0.007 0.006 0.006 0.005 0.005 0.005 0.005 0.005 |
| `read-line` | 1 MiB | 0.011 s | 0.011 s | 1.000 | 0.011 0.011 0.011 0.011 0.011 0.010 0.011 0.011 0.010 0.011 | 0.011 0.011 0.011 0.011 0.011 0.011 0.011 0.011 0.011 0.011 |
| `(read-bytevector 4096)` | 1 MiB | 0.010 s | 0.010 s | 1.000 | 0.010 0.010 0.009 0.010 0.010 0.010 0.010 0.010 0.010 0.010 | 0.010 0.010 0.010 0.010 0.010 0.010 0.010 0.010 0.010 0.010 |
| `read-line` | 16 MiB | 0.097 s | 0.097 s | 1.000 | 0.096 0.097 0.097 0.096 0.097 0.098 0.097 0.097 0.097 0.097 | 0.097 0.098 0.097 0.097 0.097 0.098 0.097 0.097 0.098 0.098 |
| `(read-bytevector 4096)` | 16 MiB | 0.083 s | 0.082 s | 0.988 | 0.083 0.084 0.083 0.083 0.083 0.082 0.083 0.083 0.083 0.083 | 0.082 0.082 0.082 0.082 0.082 0.082 0.082 0.081 0.082 0.081 |
| `read-line` | 256 MiB | 1.489 s | 1.447 s | 0.972 | 1.488 1.463 1.490 1.490 1.492 1.485 1.486 1.493 1.492 1.464 | 1.453 1.447 1.443 1.447 1.445 1.445 1.443 1.449 1.447 1.455 |
| `(read-bytevector 4096)` | 256 MiB | 1.247 s | 1.206 s | 0.967 | 1.252 1.247 1.246 1.246 1.246 1.253 1.252 1.246 1.247 1.248 | 1.208 1.202 1.202 1.206 1.212 1.207 1.206 1.220 1.202 1.201 |

**Both time gates pass**: the candidate is no slower at any size, and 3% faster at 256 MiB, where
0.24.0 pays for growing and copying the whole-file string. The small sizes are at the timer's
resolution, so they show only that neither side is slower by a millisecond.

**Executable size gate passes**: a hello-world `emit build` executable is 38,344 bytes from 0.24.0
and 38,504 from the candidate, 160 bytes larger, within the 1 KiB gate. (1.3 recorded 38,352 bytes for
the baseline from another hello-world file; both builds here compiled the same file.)

**Memory**, from `test/file-streaming-tests.sh` on the candidate: the first line of the 256 MB
fixture at 2.8 MB peak (0.24.0: 578 MB), its 2,684,354 lines at 9.7 MB (994 MB), its first 100
bytes at 2.7 MB (771 MB), and its block sum at 3.6 MB (977 MB).

## 6.1 Final validation

After the last compiler-input edit, with `make regen` converged and `bootstrap/` byte-identical to
the tree the suites ran on:

| check | result |
|---|---|
| `bash tools/test.sh full` | 88/88 suites passed, 786 s; again after 2.7's host fixes (`src/emit.cpp`, `src/jit-memory.h`, which are not compiler inputs): 88/88, 844 s |
| `test/repl-memory-tests.sh` after 2.7's fixes | 8/8 on macOS with LLVM 23 and with LLVM 22, and on native Linux arm64 |
| `bash tools/test.sh units` | 20/20 passed |
| `bash tools/test.sh source` | passed |
| `bash tools/test.sh reference --changed main` | the 33 classified suites passed, 532 s |
| `python3 tools/source-fingerprint.py --status` | matching |
| `test/module-scaffold-baseline.sh check` | 84 hashes match, re-recorded with the logged classification |
| `openspec validate repl-memory-and-streaming-file-ports --strict` | valid |

## Open items

- **Native Linux x86_64.** The x86_64 figures in 1.3 and 2.7 ran under Rosetta 2 on Apple
  silicon; native Linux arm64 ran beside them as the unemulated control. CI's Linux x86_64 runners
  run the test suites, not these benchmarks.
- **`read` retains memory per call**, about 69 bytes for each `read` of a fresh port and 34 for
  each `read-from-string`, on 0.24.0 as on the candidate. Found while checking that a streaming
  port's buffer stays bounded under `read` (it stays under 70 KB); filed as #291, outside this
  change.
