# Performance report: Startup, quoted aggregates, and Malt

## Claim and correctness oracle

- [#295](https://github.com/bwbensonjr/emit/issues/295): measure process wall, user, and system time for `emit run -O2`. The benchmark writes `(display "hello") (newline)` and requires stdout `hello\n` and status zero. The `--emit` control requires IR defining `scheme_entry` and records its digest per release.
- [#253](https://github.com/bwbensonjr/emit/issues/253): identify literal allocations and measure cold and warm character-library imports. The pinned Unicode 17.0.0 checksums and the old decoded mapping tables give the expected lookup data. Use exact case and category results across paths.
- [#260](https://github.com/bwbensonjr/emit/issues/260): measure CPU, allocation and executable size for the 95-assertion core and seeded XOR comparison described in Malt's measurements. Use the original completion marker, numerical predictions and loss `4.067564042545842e-31`; preserve the workload seed and schedule.

## Provenance and reconstruction

The baseline installs below are built from clean Git archives with the committed bootstrap, using Apple M3, macOS 26.6.2 (25G83), Homebrew LLVM 23.1.4 and libgc 8.2.12. The commands use the normal release build and install targets. A local benchmark run uses a fresh directory with no project manifest, disables the shared cache, and isolates user cache directories by revision, mode and cold sample.

| Revision | Source commit | Installed binary SHA-256 for the local run |
|---|---|---|
| v0.24.0 | `c817381ddd3b1b1fa093e88ff1390586ebeda890` | `41eda49b9fa13df0c52a3ab80e36bbefa96022de4dfd2b9bd078a386d55e7ce3` |
| v0.25.0 | `1eaf63823ef848aff9488ef3f6cb48f378080ccc` | `b1df9dc98f93d405c6a9179ca501a33dd68e7a551b2ccb3dd013097dffd5314d` |
| v0.26.0 | `5a078392763d100886c714d57a5ec1210d25efdd` | `0276edfbcb8d2d6614defffa0de3818bc3d75db789df3ab08f17aa3271b8236d` |
| HEAD at baseline | `941909c8fbf10ad491bb83b0df6815dd220ccc1e` | `43f1221c9c962afacafd5bbc8df191139e07584c0f042f5fb2ec17adf61c8b31` |

From the repository, set `root` to an absolute scratch directory outside any project and use:

```sh
for rev in v0.24.0 v0.25.0 v0.26.0 HEAD; do
  mkdir -p "$root/$rev"
  source_revision="$rev"
  if [ "$rev" = HEAD ]; then source_revision=941909c8fbf10ad491bb83b0df6815dd220ccc1e; fi
  git archive "$source_revision" | tar -xf - -C "$root/$rev"
  make -C "$root/$rev" -j8 install PREFIX="$root/$rev/install" \
    LLVM_CONFIG=/opt/homebrew/opt/llvm@23/bin/llvm-config
done
python3 openspec/changes/archive/2026-12-29-reduce-startup-literal-and-tensor-costs/startup-baseline.py "$root" \
  > "$root/startup-baseline.jsonl"
```

The final working-tree build is based on `941909c8fbf10ad491bb83b0df6815dd220ccc1e` plus this change. Run `make regen`, then `make install PREFIX="$root/final/install"` with the same LLVM and libgc. The local installed binary SHA-256 is `d2ef08f016a54f39f2fc4fc6dbc68fabb7bafe53ccf002989e82150de12a82c0`; the source and bootstrap digests are in `build/source-fingerprint.json`. The quoted graph correctness fixture at `test/hot-path/quoted-pair-cache.scm` has SHA-256 `6800138aee48095a20de01486be4e800b7f1cb0338dd964cb6403098e1b6d3c1`.

| Generated or scratch fixture | SHA-256 |
|---|---|
| Reader corpus | `6248636f095f57b3de55c813e3e3d6ebe5189cc7dc8314ae4c64397e865b7708` |
| Direct vector | `4fb2290339609ffa9673530831dc77a99a5ab6308ca4e501ce2025d833f77071` |
| Malt raw vector | `002b3d99d9da1c9562f3f5f6157e799a4cd19fbca3f9def6a9c133b2aa1b9aca` |
| Malt record | `64678e5242a319fae488799d473917e7d2412498312e0077578d2f0853a091ad` |
| Malt active render | `4a335418cb11bfa23aa1a57be7f999b364921c399468ff322e0fbfd5cb257a14` |
| Case lookup | `b791a57c5e24f3551daa934119aa02ecfe74005de0a6130237fd74b7d27eb976` |
| Category lookup | `a5a8f5410aba28690aa7204cab6ce1446abecd08db5c53e46d55471cc894b7b7` |

The local package checkout is clean at `c99643c9cb28d60c63af37d2291a8b745b72fc76`. Reconstruct the historical Malt fixture from that repository's `packages/malt/docs/MALT-MEASUREMENTS.md` and Emit's v0.8.0 sources. The current package fixtures have more assertions; they cannot substitute for the original 95 in a size comparison.

The unmodified package failed to compile under the baseline Emit. [emit-packages #6](https://github.com/bwbensonjr/emit-packages/issues/6) tracks the missing hash-table imports. The benchmark scratch copy added `(only (emit base) make-eq-hash-table hash-table-set! hash-table-ref/default)` to the `tensors.sld` and `autodiff.sld` import lists; neither checkout was changed by that workaround.

For the record-backed core fixture, start with `git show v0.8.0:test/malt-core.scm` and replace the single `total` definition with its equivalent from `git show 8c69a18:test/malt-core.scm`. For XOR, copy `packages/malt/tests/xor.scm` from the pinned package revision and replace everything from `(define (round6 x)` onward with `(write (list 'xor predictions squared-error))` and `(newline)`. Their SHA-256 values respectively are `335eddb81c3b048ab673990ea9f3ef13c4c70ba26f00b7de85db30980a42fbce` and `05c4f8397298db1e9ac35e531a1c24bdac20c3c609e22d73daa211000fadb75b`. Build each with `emit build -L "$collection/lib" -L "$collection/packages/malt/tests" SOURCE -o OUTPUT`, using the default AOT `-O2` and LTO profile. The scratch builds printed `(malt-core-complete 95)` and `(xor (2.220446049250313e-16 0.9999999999999996 0.9999999999999997 2.220446049250313e-16) 4.067564042545842e-31)`.

## Workloads and controls

For startup compare the default and the pages policy and use `--emit` as a separate control (it does not accept a JIT optimization flag). Preserve the reader corpus, `str`, `alloc`, `fib` and 8,000 REPL definitions for accepted-candidate checks. Measure first imports of `(scheme char)` and `(emit char)` separately. Compare Malt with no registration, registration without rendering, and active rendering; include raw-vector traversal and no-Malt controls.

## Acceptance criteria declared before candidate timing

- Startup: each session must show lower wall and user CPU beyond baseline variation, with an attributable phase reduction. Preserve exact output and bound repeatable control slowdowns to 5%; packed peak RSS must stay within 5% of the current packed baseline.
- Unicode: no per-entry construction, smaller IR for each library, and exact decoded results. Report object bytes and time independently; cap repeatable steady lookup regressions at 5%.
- Quoted pairs: no pair allocation on hits or unreached branches, no loss of graph edges to GC, and no stale roots after retirement. Compare linear lowering and executable size against the baseline.
- Malt: a repeatable CPU improvement beyond baseline variation or fewer attributable linked renderer bytes, with no repeatable CPU regression over 5% in controls. Preserve mathematical and callback oracles and report changes to allocations and no-Malt size separately.
- For startup capture 50 warm samples per revision, mode and session plus four independent cold samples. Two sessions reverse order. Treat overlapping paired noise or inconsistent directions as inconclusive; check the candidate without probes.

## Hypotheses and generated-code evidence

The previous startup report isolates the residual away from JIT placement. Test JIT setup, object admission, relocation and teardown before selecting a candidate. The Unicode encoding predicts constant objects and elimination of per-mapping construction without a public ABI change. The tensor comparison tests record traversal separately from renderer reachability; linked retention alone does not predict execution time.

## Samples and resource measurements

The startup runner emits ordered JSON Lines with resource counters and output hashes. Timing evidence is separate from diagnostic measurements and acceptance timing.

[Ordered paired samples](bench/paired-samples.tsv) include final startup, prepared-cache, Malt, Unicode and REPL RSS comparisons, the first combined build's execution controls, and the literal lowering comparison. Rows preserve execution order within each comparison. A dash indicates an unmeasured or inapplicable field; macOS peak RSS is in bytes. TSV SHA-256: `f13a498d6eff9a15bde72a5db6527e3515489025c1659c097b8163e0796e4dc5`. Diagnostic raw files and validation reports referenced below are local `build/` outputs.

### Installed startup baselines

Fixture SHA-256: `0aaeb3bd06dfa67d48bce9aeced978011cbc3cb805c571a0168c9b6ffab860c3`. Ordered samples: `build/cost-startup-baseline.jsonl`, SHA-256 `90cb64779ad6b2abf70111f1aeb430e46d5b9fe5ef100d4880d074cc88ba8ae8` (1,188 records). All execution samples returned the expected bytes. v0.24.0 did not expose a policy switch.

| Revision | Mode | Warm median wall (ms), sessions 1 / 2 | Warm median user (ms), sessions 1 / 2 | Cold median wall (ms), sessions 1 / 2 |
|---|---|---:|---:|---:|
| v0.24.0 | default | 82.8 / 85.2 | 75.7 / 77.0 | 814.6 / 872.6 |
| v0.24.0 | emit | 60.0 / 59.7 | 55.1 / 54.1 | 389.7 / 392.0 |
| v0.25.0 | default | 86.2 / 87.8 | 79.3 / 80.3 | 813.6 / 882.1 |
| v0.25.0 | pages | 83.5 / 84.5 | 76.9 / 78.1 | 831.0 / 820.7 |
| v0.25.0 | emit | 62.7 / 62.7 | 57.7 / 57.4 | 402.1 / 391.4 |
| v0.26.0 | default | 87.1 / 89.1 | 80.3 / 82.0 | 835.4 / 892.5 |
| v0.26.0 | pages | 84.6 / 85.9 | 78.0 / 79.3 | 827.2 / 854.6 |
| v0.26.0 | emit | 63.2 / 63.8 | 58.9 / 58.4 | 437.5 / 401.2 |
| HEAD | default | 89.5 / 92.0 | 82.6 / 83.5 | 843.9 / 895.4 |
| HEAD | pages | 86.5 / 87.8 | 80.0 / 81.2 | 840.6 / 848.8 |
| HEAD | emit | 65.6 / 65.6 | 60.7 / 60.3 | 406.9 / 421.9 |

The paired warm default wall increase from 0.24.0 to 0.25.0 was 3.52 / 3.40 ms (median absolute deviation 0.54 / 1.38 ms). The `--emit` control also grew by 2.71 / 3.24 ms (MAD 0.69 / 0.60 ms). From 0.25.0 to 0.26.0 the paired increase was 0.98 / 1.26 ms by default, 1.17 / 1.41 ms with `pages`, and 1.04 / 1.03 ms in the `--emit` control. The control includes process startup, compilation and writing IR, so its movement cannot identify the responsible phase. These user-cache-only measurements differ from the historical report's front-end control; account for phases and test with the installed shared tier before attributing the difference. Session 2 overlaps other activity and has large wall outliers. Treat these baselines as diagnostic, not acceptance timing.

### Startup phase attribution and candidate

Instrument the archived release hosts by taking `steady_clock` and `getrusage(RUSAGE_SELF)` snapshots at entry to `main` and `emit_run`, then around program compilation, JIT setup, admission, entry lookup, guest execution, and destruction of the global JIT. Take two additional intervals around `read_file(exe)` and `fnv1a_hex(bytes)` in `compiler_digest`. Compare with external `wait4` resources and process wall time. CPU before `main` and after the destruction marker is charged separately; internal wall intervals include waiting but exclude launch and process exit.

| Revision | Compile, user ms | Read self, user ms | Hash self, user ms | JIT setup, user ms | Admit, user ms | Lookup, user ms |
|---|---:|---:|---:|---:|---:|---:|
| 0.24.0 | 46.04 | 9.85 | 13.91 | 0.17 | 11.17 | 9.68 |
| 0.25.0 | 48.21 | 10.61 | 14.73 | 0.18 | 11.43 | 10.21 |
| 0.26.0 | 48.97 | 10.89 | 15.32 | 0.18 | 11.42 | 9.92 |
| HEAD | 50.90 | 11.59 | 16.18 | 0.19 | 11.98 | 10.00 |

The phase and nested digest columns come from separate alternating diagnostic sessions (16 and 11 samples per release, respectively). Pre-main user time was 10.44, 11.09, 11.24 and 11.43 ms; post-JIT residual user time was about 0.12 ms in each. Guest execution including baked initializers was about 0.01 ms, and JIT teardown was 0.13 to 0.14 ms. Cache reads and self-digest work are accounted for within compilation; nested digest intervals must not be added to the compile total. `llvm-objdump --section-headers --reloc` on the three captured baked objects showed 536,200 / 541,584 / 559,472 / 561,432 total bytes and 15,385 / 15,555 / 15,646 / 15,693 ARM64 relocations respectively. The measured shifts in JIT setup, admission, and lookup are smaller than the drift within compilation. The extra executable read and hash account for about 1.6 ms of user CPU between the first two releases and 0.9 ms between the next two; pre-main work and other phases account for the residual. Ordered evidence: `build/cost-startup-phases.jsonl` and `build/cost-startup-digest.jsonl`.

The candidate uses LLVM's buffered file reader for the executable and walks contiguous bytes with `StringRef` for FNV-1a, preserving the digest and cache-key format. The prediction is a reduction in both `--emit` and execution, across both memory policies. An uninstrumented comparison with identical literal-cache bootstrap IR before the read/hash change used `startup-baseline.py ROOT --warm 50 --cold 4 pairs-before-hash candidate v0.24.0`. It gave these paired warm deltas (candidate minus baseline):

| Mode | Wall ms, sessions 1 / 2 | User ms, sessions 1 / 2 | Paired wall MAD, ms |
|---|---:|---:|---:|
| Packed | -24.42 / -28.63 | -23.31 / -26.19 | 3.26 / 5.21 |
| Pages | -26.17 / -26.04 | -23.74 / -24.65 | 3.40 / 3.07 |
| `--emit` | -23.83 / -22.62 | -20.03 / -21.68 | 3.71 / 4.64 |

Warm packed candidate medians were 74.70 / 77.15 ms versus 91.02 / 95.17 ms for 0.24.0 in the same sessions. These runs overlapped validation jobs, increasing wall variance; the direction held across sessions, policies, and process CPU. Ordered samples including cold runs: `build/cost-startup-candidate.jsonl`.

The first combined production build, before the final zero-fill layout and Unicode stride specialization, reduced paired warm wall time by 28.40 / 29.44 ms under packed, 31.79 / 26.68 ms under pages, and 22.03 / 24.63 ms under `--emit` against HEAD. The corresponding process user CPU deltas were -24.06 / -26.73, -25.37 / -24.78, and -20.09 / -21.96 ms. Each session contained 50 warm pairs and four independent cold pairs (`build/cost-startup-final.jsonl`).

The prepared installation cache ships the `-O1` baked native object. In a separate 20-pair installed `run -O1` comparison, logs confirmed shared native hits on every sample for HEAD and the final build. Median paired CPU fell by 25.31 ms (packed) and 30.29 ms (pages), with paired MADs of 4.98 and 8.15 ms. Wall medians fell by 69 and 92 ms respectively, with MADs of 24 and 30 ms amid concurrent validation. The CPU deltas are the useful cross-check. Ordered samples: `build/cost-startup-shared.jsonl`.

The final installed `run -O2` and `--emit` comparison used `startup-baseline.py ROOT --warm 50 --cold 4 HEAD final v0.24.0`. Median warm paired deltas from HEAD (candidate minus baseline) were:

| Mode | User ms, sessions 1 / 2 | Paired user MAD, ms | Wall ms, sessions 1 / 2 | Paired wall MAD, ms |
|---|---:|---:|---:|---:|
| Packed | -26.54 / -26.43 | 4.94 / 4.59 | -98.22 / -78.77 | 32.10 / 26.45 |
| Pages | -25.61 / -24.01 | 3.72 / 4.76 | -49.61 / -32.04 | 19.02 / 13.22 |
| `--emit` | -21.54 / -20.40 | 4.27 / 3.53 | -29.31 / -23.75 | 7.00 / 6.66 |

Against 0.24.0, the final warmed packed process used 17.78 / 17.76 ms less user CPU. Packed wall medians were 94.38 / 97.56 ms versus 154.81 / 149.56 ms for 0.24.0 in the same sessions. The final production series overlapped several long test jobs; use the earlier same-bootstrap hash comparison for the size of the wall improvement. Cold startup is still dominated by fresh compilation and materialization: packed paired user changes were +85 / -71 ms versus HEAD, with no repeatable cold gain. Ordered samples including every cold run: `build/cost-startup-production.jsonl`.

Five matched `run -O2` control repetitions, per session and policy, used the archived reader and the checked-in `str`, `alloc`, and `fib` fixtures. The reader input comes from `chez --script tools/gen-reader-bench.ss CORPUS` (200,000 tokens and 25,000 datums). Every output matched. Median paired process CPU change in percent for the first combined build:

| Fixture | Packed, sessions 1 / 2 | Pages, sessions 1 / 2 |
|---|---:|---:|
| Reader | -7.8 / -7.0 | -9.6 / -10.0 |
| `str` | -4.4 / -3.0 | -3.9 / +2.3 |
| `alloc` | -0.2 / +2.9 | -2.8 / -3.5 |
| `fib` | -10.4 / -4.9 | -12.9 / -7.7 |

These are end-to-end CPU totals (including startup), not measurements of guest-code throughput alone. No repeatable CPU or wall regression passed the 5% threshold. Wall samples were noisier and included load from parallel validation. Ordered samples including peak RSS: `build/cost-run-controls.jsonl`.

The archived `repl-rss.py --kinds def 1000 8000` fixture feeds numbered function definitions, then checks a sentinel. These are peak RSS measurements on macOS arm64, in bytes, for complete processes:

| Installed build | Packed at 1,000 | Packed at 8,000 | Pages at 1,000 | Pages at 8,000 |
|---|---:|---:|---:|---:|
| HEAD | 85,131,264 | 96,731,136 | 126,418,944 | 193,085,440 |
| First combined build | 77,168,640 | 99,467,264 | 124,108,800 | unavailable |
| Final build | 78,692,352 | 108,871,680 | 119,439,360 | 197,672,960 |

Packed still saves about 89 MB at 8,000 definitions on the final build compared with pages. The first combined packed run was 2.8% above HEAD and the final packed run was 12.6% above HEAD; these runs were not paired and overlapped different mixes of validation. This result does not establish the 5% packed peak-RSS gate. The final run's peak growth from 1,000 to 8,000 packed definitions was 4,311 bytes per definition, below the separate 8 KiB growth bound. Raw records: `build/cost-repl-memory-final.tsv` and `build/cost-repl-memory-production.tsv`.

The first two alternating 8,000-definition packed pairs under validation load were 101,269,504 to 96,141,312 bytes (-5.1%) and 101,629,952 to 110,051,328 bytes (+8.3%). They disagree about both direction and budget. Raw records: `build/cost-repl-memory-paired.tsv`.

Three additional alternating pairs with less validation load measured 116,801,536 to 126,386,176 bytes (+8.2%), 116,359,168 to 114,950,144 (-1.2%), and 115,884,032 to 99,991,552 (-13.7%). The median paired change is -1.2% both across all five pairs and across the last three. The median is within the 5% budget; process peak RSS is variable enough that individual runs exceeded it, and the comparison does not establish a memory improvement. Raw records: `build/cost-repl-memory-lower-load.tsv`.

### Unicode import smoke comparison

Used the same installed HEAD compiler with `run -O2 --manifest TREE/emit-libs.scm --no-manifest-chain` for both sides, changing only the library tree. Disabled the shared cache, used a distinct initially absent `EMIT_CACHE` for each side and import, and ran each fixture twice. The `(scheme char)` program prints the list of `(char-upcase #\a)` and `(string-upcase "Straße")`. The `(emit char)` program prints the two `eq?` results for U+0041 versus `'Lu` and U+0378 versus `'Cn`. `run --emit` measured the combined IR stream for each program; the native byte counts are the specific library objects from verbose logs.

| Library | IR stream bytes before / after | Native object bytes before / after | Cold wall s | Warm wall s |
|---|---:|---:|---:|---:|
| `(scheme char)` | 4,628,822 / 2,165,349 | 1,110,824 / 315,072 | 2.49 / 0.95 | 0.56 / 0.52 |
| `(emit char)` | 3,554,126 / 1,830,053 | 532,832 / 91,640 | 1.73 / 0.87 | 0.53 / 0.50 |

Both libraries returned expected results before and after with cold and warm caches. Examining the `:__init` functions in the individual `.ll` artifacts found that `(scheme char)` went from 9,397 pair and six vector constructor call sites to none. `(emit char)` went from 3,409 intern call sites to 30. Its initializer builds a bounded vector of 30 category symbols, while its 3,409 range rows are static. The cold host log reported compile/admit/materialize of 641.2/59.6/1571.5 ms before and 474.8/27.4/310.5 ms after for `(scheme char)`, and 558.5/45.6/922.1 ms before and 426.2/23.8/286.6 ms after for `(emit char)`. Those host metrics cover the entire program and need not be disjoint. The single timing sample per case is a smoke result, with concurrent workloads possible.

An LLVM 23.1.4 parse probe reads each isolated portable unit into memory before starting the clock, parses into a fresh LLVM context and stops before module destruction. Over 10 alternating samples per library and revision the median for `(scheme char)` was 37.61 to 2.90 ms (2,935,411 to 467,355 bytes); for `(emit char)` it was 20.80 to 0.86 ms (1,861,213 to 137,140 bytes). These candidate numbers precede specialization of the case-search stride; the category implementation did not change afterward. Ordered samples: `build/cost-unicode-parse.tsv`.

A separate AOT link wraps only the character library's `__init` in a thread CPU clock; the clock stops before printing. Over 12 fresh processes per library and build, median initialization for `(scheme char)` fell from 187.54 to 0.42 microseconds; for `(emit char)` it fell from 178.83 to 6.08 microseconds. The outputs matched the quick import fixtures above. These diagnostics measure the initializer body and calls, excluding LLVM materialization and the rest of executable startup. Ordered samples: `build/cost-unicode-init.tsv`.

Each steady AOT fixture performs five million lookups, rotating through four input characters and accumulating an exact result. The case workload uses `char-upcase` for ASCII, Latin-1, Deseret and an unmapped emoji; category uses uppercase, lowercase, supplementary-plane uppercase and an unassigned character. An initial generic search with a variable stride raised case CPU by about 5–8% on paired samples (`build/cost-unicode-lookup.jsonl`). Specializing the two- and three-column loops removed that regression. In two ten-pair sessions with the final build, median paired process CPU changed by -5.7% / -7.6% for case and -4.8% / -2.0% for category. All sums matched; `build/cost-unicode-lookup-production.jsonl` retains the ordered measurements.

### Quoted-pair ownership and lowering

An eligible site publishes a single scanned cell after construction. The JITLink allocation action releases reached cells before either JIT memory manager reclaims the containing allocation. Ordinary globals still use their existing root table. Incremental forms have no cache section, including previously saved procedures with quoted pairs. Standalone executables retain their cells until exit.

The fixture `test/hot-path/quoted-pair-cache.scm` checks a mixed cyclic graph, shared edges, symbol identity, a nested static vector, and fresh runtime `cons`. Baseline first and second values were distinct; the candidate returns the same root after collection. The result `(#f #t #t #t #t 7 3)` held in a standalone build and in four cold/warm packed/pages invocations with collector logging. A no-prelude fixture with two quoted sites chooses one branch twice and releases one root at teardown in both policies. A REPL library fixture reaches a site in a successful library and one immediately before a different library's initializer fails. The successful library stays callable; both roots are released at session teardown. A new session from the cached native objects reaches and releases both roots again. Cached objects start with null slots.

`test/immutable-literal-tests.sh` repeats the failing initializer with cold, warm and truncated-cache fallback under packed and pages. The successful library is a dependency of the failing one; its value still has the same identity after the trap. Each fresh process reports exactly two one-root releases. The corrupt entry falls back before admission, so it never owns a root. An independent calculation over the final installed executable also matched all 21 portable cache stamps (`415a252bb8e98f15`).

With each JIT policy, a separate prompt run evaluated 100 transient forms containing quoted pairs and churned through 150,000 vectors on a 1 MiB initial heap. Collector logs confirmed repeated collections; the saved procedure returned its old values, calls still produced fresh pairs, and the trace reported zero literal-cache roots.

Three alternating `emit run --emit --no-prelude` samples per length, quoting a flat list of repeated fixnum `1`, had medians of 0.105 / 0.397 / 2.282 CPU seconds versus 0.096 / 0.396 / 2.255 at 4,096 / 16,384 / 65,536 elements. At those sizes the candidate adds 525 / 528 / 540 bytes to the baseline IR: exactly one cache publication regardless of length. The pair constructors still appear once per element in the miss arm, with none on the hit arm. The last quadrupling costs more than four times in the complete compiler pipeline on both sides; these are end-to-end emission measurements, not a demonstration that the whole compiler is linear. Raw samples: `build/cost-literal-lowering.jsonl`.

The allocation probe increments a counter in `rt_cons` and prints it at exit. A no-prelude program calls a four-pair quote site 100,000 times and leaves a three-pair site unreached. It printed `100000` on both builds; constructors fell from 400,000 to four. In separate uninstrumented links the executable grew from 55,576 to 55,584 bytes (`__text` +200 bytes and one 8-byte zero-fill slot). An earlier Mach-O layout stored that slot in file-backed data and grew the same executable to 72,096 bytes; marking the section `zerofill` avoids the extra page. LLVM 23 handles the same portable section spelling as an ordinary named ELF section. JITLink selects the object-format-specific name for cleanup.

### Malt traversal and retained renderer code

Compile whole programs with normal `emit build` (`-O2 -flto`). The traversal loop sums 40,000,000 indexed reads from four elements, starting at index 0 and taking each index modulo 4. It prints `100000000`. The no-Malt control uses `vector-ref`; the raw and record variants use Malt's `tref` with a raw vector or `(tensor 1 2 3 4)`. The active rendering variant writes the record to a string port once and checks `"(tensor 1 2 3 4)"` before the same traversal. The no-registration build removes only the two writer registration forms in a scratch copy of `tensors.sld`. For size attribution use a clang wrapper passing `-Wl,-map,FILE` only on the `-flto` link. Record collector totals in a separate link with an `atexit` probe printing `GC_get_total_bytes()`; the totals include initialization and libgc allocation reserves.

| HEAD fixture | Median CPU, s (7 runs) | Executable bytes | Collector bytes (separate build) |
|---|---:|---:|---:|
| No Malt | 0.1365 | 55,832 | 9,344 |
| Raw vector through `tref` | 0.2643 | 76,184 | 11,952 |
| Record, no registration | 0.3057 | 75,424 | 15,600 |
| Record, registration only | 0.3060 | 76,936 | 15,856 |
| Record, active render | 0.3044 | 77,672 | 20,976 |
| Core, no registration | 0.0033 | 263,064 | 440,256 |
| Core, registration | 0.0032 | 263,496 | 440,432 |
| XOR, no registration | 0.9459 | 193,384 | 1,703,962,800 |
| XOR, registration | 0.9132 | 194,520 | 1,703,568,192 |

Removing registration removes `malt.learner.tensors:code:write-tensor`, its closure, its strings and unwind entry, and formatter/bridge dependencies. The link maps show registration adding 7,068 / 3,136 / 5,364 `__text` bytes in the traversal / core / XOR builds; file deltas are smaller because of alignment and different retained metadata. The initializer registers the closure on the type descriptor; the runtime writer dispatch reads that descriptor field. The callback is observable and remains live even if this benchmark never writes a tensor. The original historical size growth is therefore not all attributable to current registration. Registration removal did not improve traversal CPU. `build/cost-malt-controls.jsonl` retains the timing order.

The record `tref` emitted IR and arm64 assembly load and call `tensor-storage` and `primal` indirectly. In `tensor-storage`, the same closure dispatch repeats for `tensor-object?` and `tensor-data`. The raw-vector fixture also pays several of these calls; collector totals are small and independent of the 40 million reads. A link-only diagnostic replaced matching fixed calls to unassigned functions in the Malt tensor unit with direct labels, retaining the callable guard. It reduced paired record CPU by 175 / 164 ms and raw vector CPU by 124 / 126 ms in two ten-pair sessions; XOR fell by 86 / 152 ms, with paired MADs of 56 / 122 ms. The core fixture CPU is too short for attribution. Output oracles all held. Raw samples: `build/cost-malt-direct.jsonl`.

The final linked sizes (unmodified runtime, with renderer registration) are 55,848 bytes for direct vector, 76,240 for raw-vector traversal, 77,032 for record traversal, 77,768 for one active render, 263,680 for the core, and 194,768 for XOR. These are changes of +16, +56, +96, +96, +184 and +248 bytes respectively from the HEAD controls above. XOR's link map still contains the writer entry, closure, string and unwind record; the callback remains reachable. The earlier combined build added 16,752 file bytes to XOR with the same optimization, of which 16 KiB disappeared when the literal slots moved to zero-fill. The final XOR executable has 24 bytes of zero-filled literal slots. The core still completes 95 assertions, seeded XOR predictions and loss are unchanged, and the active-render fixture produces the same bytes.

Two final ten-pair sessions with uninstrumented executables returned these process CPU measurements (milliseconds; candidate minus baseline for the deltas):

| Fixture | Baseline, sessions 1 / 2 | Final, sessions 1 / 2 | Median paired delta | Paired MAD |
|---|---:|---:|---:|---:|
| Direct vector | 144.56 / 147.58 | 145.99 / 147.27 | +1.09 / -1.01 | 2.34 / 2.68 |
| Raw vector through `tref` | 316.31 / 303.59 | 154.66 / 151.96 | -160.25 / -151.72 | 8.77 / 10.03 |
| Record through `tref` | 366.00 / 354.75 | 179.84 / 173.05 | -173.29 / -179.31 | 14.13 / 18.66 |
| Core | 3.36 / 5.06 | 3.40 / 5.13 | +0.08 / -0.67 | 0.34 / 0.66 |
| XOR | 1,382.82 / 1,350.35 | 1,249.06 / 1,174.28 | -169.63 / -185.91 | 72.62 / 134.29 |

Record and raw traversal improvements are larger than the run-to-run variation. XOR also improved in both sessions, with smaller separation from noise; the core and direct-vector controls show no repeatable regression. Parallel validation increased variance. Ordered samples: `build/cost-malt-production.jsonl`. Remaining record allocation and abstraction are part of Malt's chosen tensor representation. Emit's retained code implements an observable writer callback and its dependencies.

With allocation instrumentation on the earlier combined build, the no-Malt, raw, record and active-render fixtures each allocated 96 fewer collector bytes than HEAD; core rose from 440,432 to 440,672 bytes and XOR from 1,703,568,192 to 1,712,707,296 bytes. The XOR change is 0.54%; collector totals include initialization and vary with allocator behavior. This layout-only diagnostic preceded the switch to zero-fill and used a separate runtime from the timed executables (`build/cost-malt-alloc-final.tsv`).

## Alternatives and decision

Reusing an ordinary global root for a compiler-created literal site was rejected because the table has no deletion operation. Per-allocation cleanup uses the lifetime already provided by both JITLink memory managers. Updating REPL binding semantics solely to cache literals was rejected; #306 tracks that decision separately. For startup, the phase data did not justify changing JIT memory placement or bypassing initializer work. For Malt, keep registration and its reachable rendering code; use known fixed-arity, unassigned same-library call targets to eliminate the measured dispatch cost while preserving the existing callable check and mutable-binding behavior.

## Validation, limits, and follow-up

The Unicode generator guard checks pinned input checksums, byte determinism, all category values against UnicodeData.txt, and expected failure on a malformed range. Historical and current baselines are listed separately to avoid treating a release-to-release difference as attribution.

A comparison against `git show 941909c8fbf10ad491bb83b0df6815dd220ccc1e:lib/scheme/char-data.scm` decoded each new offset/width slice and compared sorted key/mapping pairs. All 9,158 mappings and the unchanged property and digit data matched.

`test/pitch-prerequisites-tests.sh` passed all 17 checks, including REPL, `emit run`, user-library imports, and standalone execution. `test/r7rs-alignment-tests.sh` passed all 65 checks. Each character library also compiled with `emit lib` and ran in isolation through an explicit artifact manifest; verbose logs confirmed that `scheme.char.ll` and `emit.char.ll` were reused, respectively.

After the final regeneration, source units passed 22/22 suites (`build/cost-final-units.json`). The final literal and hybrid resolver suites both passed (`build/cost-final-owners.json`).

The isolated source check regenerated all six bootstrap modules byte-for-byte (`build/cost-final-source.json`).

All eight selected reference suites passed: self-emission, dump parity, AOT tree shaking, Chez binding parity, backend equivalence, source custom writers, native object cache, and explicit artifact reuse (`build/cost-final-reference.json`).

The full native run passed 88 of 89 suites (`build/cost-final-full.json`); its only failure was the expected scaffold IR hash change. The demo IR before capture matched all 84 old scaffold hashes. The after capture changes the three baked units in every demo. Beyond the baked units, the changes are lazy literal sites in nine program modules, with their function sets unchanged, and library-local dispatch in `(scheme cxr)`, `(scheme file)`, and `(scheme read)`. The aggregate capture shrank from 142,705,492 to 135,595,406 bytes. The demo value suite passed, and `module-scaffold-byte-identity` passed on the same compiler and runtime after refreshing its expected hashes (`build/cost-final-scaffold.json`).

An unprivileged Linux arm64 container with LLVM 22 passed the immutable literal, library top-level `set!`, and native-object-cache suites (`build/cost-final-linux.json`). The first root-run attempt passed the literal and assignment suites but failed two native-cache permission checks because root could read and write the protected fixtures. The unprivileged rerun exercised those cases as intended.

Issue updates: [startup and remaining cold work](https://github.com/bwbensonjr/emit/issues/295#issuecomment-8191322210), [Malt traversal and retained renderer](https://github.com/bwbensonjr/emit/issues/260#issuecomment-8191286320), and [quoted pairs and Unicode](https://github.com/bwbensonjr/emit/issues/253#issuecomment-8191263224). These updates point to the local change by name; the published change link is a review handoff item.

The REPL keeps successfully loaded modules callable for its lifetime. Cache roots follow those module instances, and no generation is retired on redefinition.
