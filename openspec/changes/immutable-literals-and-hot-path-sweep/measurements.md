# Measurements

Evidence for `immutable-literals-and-hot-path-sweep`, recorded under
`docs/PERFORMANCE-EVALUATION.md`. Baselines are taken on the unmodified 0.22.0 tree; the after
samples are added by task 12.1 beside each baseline.

## Setup

- **Revision:** `beda1058e51a1de8f7db8f222b10fb665189efd9` (0.22.0, `main` at branch point), clean
  compiler inputs (`python3 tools/source-fingerprint.py --status` reported `matching`).
- **Machine:** Apple M3, macOS 26.6.2, arm64, otherwise idle.
- **Toolchain:** Homebrew LLVM 23.1.4 (`clang++`, `libLLVM.23.1.dylib`), Apple clang 21.0.0 for
  the runtime, bdw-gc 8.2.12 (Homebrew), Chez Scheme 10.4.1.
- **Baseline installation:** `make install PREFIX=$PWD/build/sweep/before-prefix`, then `make` to
  restore the checkout build. Every "before" executable is built by
  `build/sweep/before-prefix/bin/emit build bench/NAME.scm -o build/sweep/before/NAME`, so an
  installed library cache, not the checkout, resolves the standard libraries.
- **Fixtures:** `bench/` beside this file. `bench/measure.sh` runs
  `tools/performance-measure.py` (2 warm-ups, 10 alternating pairs, process wall and CPU time per
  child) over every executable workload. Given the same directory twice, it measures a byte copy
  against the original, so the delta is run-to-run noise. `bench/alternate.py` times shell
  commands round-robin for the compile-time workloads and keeps every raw sample.
- **Reader corpus:** `chez --script tools/gen-reader-bench.ss build/sweep/reader-bench.scm`:
  1,939,560 bytes, 200,000 tokens, sha256
  `6248636f095f57b3de55c813e3e3d6ebe5189cc7dc8314ae4c64397e865b7708`.

## 1.1 Baselines

### Executable workloads (`emit build`)

`bench/measure.sh build/sweep/before build/sweep/before build/sweep/reports/baseline`. Process wall
seconds. The "after" columns are the noise run: a byte copy of the same executable.

| workload | median | min-max | copy median | min-max | delta |
|---|---:|---|---:|---|---:|
| `str-literal` (20M calls returning a 31-byte literal) | 0.611 | 0.563-0.630 | 0.614 | 0.564-0.649 | +0.4% |
| `str-shared` (control: one shared string) | 0.023 | 0.023-0.030 | 0.023 | 0.023-0.030 | -0.1% |
| `vec-literal` (20M calls returning `'#(1 2 3)`, P14) | 0.207 | 0.200-0.214 | 0.207 | 0.199-0.213 | -0.1% |
| `read-char-port` (10M explicit-port `read-char`, P26) | 0.157 | 0.153-0.162 | 0.157 | 0.155-0.160 | +0.3% |
| `optional-user fixed` (10M fixed-arity calls) | 0.016 | 0.014-0.016 | 0.016 | 0.016-0.016 | +0.0% |
| `optional-user rest` (the same body behind a rest parameter) | 0.061 | 0.059-0.067 | 0.061 | 0.059-0.067 | +0.0% |
| `apply-append 1000 50` (P28, 50 reps) | 0.172 | 0.167-0.200 | 0.171 | 0.163-0.202 | -0.4% |
| `apply-append 2000 50` | 0.633 | 0.618-0.654 | 0.630 | 0.618-0.685 | -0.5% |
| `apply-append 4000 50` | 2.889 | 2.823-2.948 | 2.855 | 2.785-2.939 | -1.2% |

Every workload reproduces within 1.5% between the two sides. The string literal costs
0.59 s over the shared-string control: about 29 ns per evaluation. `apply string-append` grows
by 3.7x per doubling, so the time per character grows with the piece count: 34, 63, and 144 ns
per output character at 1k, 2k, and 4k pieces.

Raw paired samples: `build/sweep/reports/baseline/*.json` (the `samples` field).

### Hello-world size

`bench/hello.scm` (`(display "hello, world") (newline)`): **38,312 bytes**, 130 `nm` symbols, 19
of them text (`nm build/sweep/before/hello | grep -c ' [Tt] '`).

### `(scheme char)` import (P14)

`bench/char-import.scm`. A cold run uses an empty user cache and an empty shared cache
(`EMIT_SHARED_CACHE=build/sweep/shared-empty EMIT_CACHE=<fresh dir>`); a warm run reuses that
user cache.

| run | pass 1 median (s) | pass 2 median (s) |
|---|---:|---:|
| cold import | 4.049 (3.968-4.055) | 4.248 (4.168-4.402) |
| warm import, user cache | 0.514 (0.510-0.522) | 0.533 (0.525-0.535) |
| warm import, installed shared cache | 0.228 (0.227-0.233) | |

The `(scheme char)` unit's portable IR is **3,197,108 bytes**, its native object 1,181,520
bytes. Its IR holds 22,768 `rt_make_vector`/`rt_vector_set` call lines: the Unicode tables are
vector literals rebuilt by the unit's initializer.

### Quoted-list lowering (P18)

`bench/qlist-measure.sh EMIT OUTDIR`: `--emit` of one top-level quoted list of N fixnums, kept live
by a `set-car!` (`bench/gen-quoted-list.sh`), with `--no-prelude`, warm (one untimed run first).

| N | Emit pass 1 | Emit pass 2 | Chez pass 1 | Chez pass 2 | IR bytes |
|---:|---:|---:|---:|---:|---:|
| 4,000 | 0.439 | 0.353 | 0.416 | 0.434 | 614,946 |
| 16,000 | 4.484 | 4.650 | 1.398 | 1.491 | 2,507,947 |
| 64,000 | 72.161 | 74.696 | 14.395 | 16.237 | 10,225,950 |

The IR grows linearly. Time grows 10x per 4x under Chez and 16x per 4x under Emit.

**The Emit side has a second quadratic, in the reader, not in lowering.** A `sample` of the
64,000-pair Emit run put `emit.internal:code:rd-seen?` at the top of the stack. `rd-finish`
(`src/prelude.scm`) runs `rd-resolve` over every datum it reads, labels or not, and `rd-resolve`
keeps the path from the root in a list it searches with `rd-seen?`. A list of N pairs is a path of
depth N, so the walk is O(N^2). With the constant pruned (no `set-car!`), the same compile still
took 3.5 s at 16,000 and 55 s at 64,000. The D5 memo fix therefore makes the Chez column linear but
not the Emit column. See "Open scope" below.

**After the D5 memo (task 6.1, commit 6cdf914), Chez host, same fixtures, 3 runs each:**

| N | Chez runs (s) |
|---:|---|
| 4,000 | 0.356, 0.327, 0.328 |
| 16,000 | 0.373, 0.371, 0.370 |
| 64,000 | 0.558, 0.549, 0.546 |

Most of each run is Chez startup and loading the compiler. Per-stage timing (`build/sweep/stage-time.ss`)
puts `emit-program` at 0.04 s for 16,000 and 0.21 s for 64,000, so lowering now grows linearly.
The IR differs from the before IR only by the three `declare` lines that commit cf957d1 added
(`rt_string_append_list`, `rt_mutable_p`, `rt_freeze`). The shared-structure and cyclic fixture
(`build/sweep/graph-consts.scm`) gives byte-identical Chez-hosted IR at HEAD and in the work tree.
The expander's datum walks were the remaining Chez-side cost at 64,000 (`frontend-expand`
11.95 s). The eq-table swaps in commit 4b39c93 (see #255 below) bring that to 0.01 s.

### Reader corpus (P12)

`bench/read-corpus.scm` over the corpus on stdin. `alternate.py --runs 5 --stdin
build/sweep/reader-bench.scm`. `hello` is `bench/hello.scm` on the same path, the fixed startup and
JIT cost.

| path | pass 1 median (s) | pass 2 median (s) |
|---|---:|---:|
| `emit run -O0` | 0.283 (0.278-0.285) | 0.284 (0.279-0.291) |
| `emit run -O2` | 0.275 (0.272-0.282) | 0.274 (0.263-0.281) |
| `emit build` (AOT) | 0.109 (0.108-0.121) | 0.108 (0.107-0.120) |
| `emit run -O0`, `hello` | 0.124 | 0.125 |
| `emit run -O2`, `hello` | 0.124 | 0.125 |

The read itself is about 0.16 s on the JIT and 0.11 s AOT. P12 recorded 3.6 s and 2.9 s for this
corpus on 2026-08-20; the runtime fixes P19 to P21 removed most of that since.

## 1.2 Profiles and the D13 gate

All profiles: `sample PID SECONDS` against `build/sweep/before-prefix/bin/emit`. Compiled Scheme
procedures appear as `code_N`; their names come from the `@.proc.N` arity-error constant in
`bootstrap/embed-repl.ll`. Tail calls flatten the stacks, so inclusive counts below are per
function, not per caller chain. Fixtures: `build/sweep/gen-late.py`, plus the generators quoted
in each issue.

### #270: admitted

A session that groups 1,000 definitions in one `begin`, then enters 300 definitions each followed
by `#t`, one form at a time (`python3 gen-late.py 1000 300`):

| session | 600 late forms | per form |
|---|---:|---:|
| no prior definitions (`gen-late.py 0 300`) | 28.8 s | 48 ms |
| 1,000 prior definitions | 232.0 s | 387 ms |

A 15 s sample taken 40 s in (during the late forms): 11,336 samples on the compiler thread, of which
**10,525 (93%) are in `memq`** and 708 in `assq`. Every other function has fewer than 600.

The per-form work in `src/repl-core.ss` that scans session-sized lists:

- After lowering each form, `repl-compile-source-form` loops over every name in
  `*repl-own-names*`, and for each one tests `memq` against `*repl-owned-globals*` and `assq`
  against the session environment. That is O(names x globals) per form.
- `repl-session-bindings`, called for each form, filters `*repl-source-aliases*` by `memq`
  against `*repl-source-names*` and `*repl-own-names*`. That is O(aliases x names) per form.

D13 gate: the profile names one data structure (the session name lists, searched linearly inside
a per-form loop over the same lists), and the fix is a list lookup becoming a table. Building an
eq hash set from each list once per form, then testing membership in it, keeps every list, its
order, and therefore the IL and IR unchanged. It uses the host-neutral
`make-eq-hash-table`/`hash-table-ref/default`/`hash-table-set!` that D5 adds. Admitted under task
10.3.

### #255: admitted in part

`macro2000.scm` (one `syntax-rules` macro and 2,000 top-level uses) compiles in 8.2 s under
`emit run`; `defs2000.scm` (2,000 one-line procedure definitions) in 13.1 s.

- **Macro case** (5 s sample, 2 s in): mostly collector work, `GC_push_contents_hdr`,
  `GC_mark_from`, and `rt_alloc_refill`, then `sfy-uses` (625) and `sfy-rewrite` (310), followed
  by `%map1`, `append`, and `rt_build_rest`. 2,000 top-level expressions become 2,000 bindings
  of the program's `letrec`. `sfy-bind` (`src/passes/simplify.ss`) runs `sfy-uses` for each
  binding over all of its siblings and the body, so the occurrence survey is O(bindings x body)
  and allocates a list per survey.
- **Definitions case** (8 s sample, 3 s in): `assq` (1,745 of 6,045, 29%), `memq` (617),
  `syntax-binding-key` (374), and the expander's `walk` and `loop` frames. Tail calls hide the
  `assq` caller.

D13 gate, first reading: neither cause is a lookup that a table replaces. The simplify survey
needs incremental use counts that rules 1 to 3 update as they inline, propagate, and drop
bindings, while staying shadow-aware. That is an algorithm change with its own IL-identity risk.
The definitions case spreads over several expander lookups. The first reading was posted on #255
(https://github.com/bwbensonjr/emit/issues/255#issuecomment-7841709388).

**Revised (2026-12-18, requester decision).** Stage timing under Chez while verifying task 6.1
showed that part of the expander cost is exactly the kind of lookup the gate admits.
`source-syntax`, `syntax-datum`, and `reserve-data!` (`src/passes/expand.ss`) memoize visited
data in association lists, and `frontend-expand-forms` checks reserved names with `memq`
against a growing list. Each of these becomes an eq hash table, keeping every list and its order,
so the IL is unchanged. Results under Chez:

| workload | `frontend-expand` before | after |
|---|---:|---:|
| P18 quoted list, 64,000 | 11.95 s | 0.01 s |
| `defs2000.scm` | 1.31 s | 0.45 s |

Admitted for those table swaps, under task 10.3 (commit 4b39c93). Two things are still out of
scope and stay open on #255: the `sfy-uses` survey in simplify, which needs an algorithm change,
and the remaining expander `assq` lookups on the definitions path. The revision is posted on #255 (https://github.com/bwbensonjr/emit/issues/255#issuecomment-7842785819).

## 1.3 Literal-mutation audit

Scope: `src/` (prelude and compiler), hand-authored `lib/**/*.sld` and their included `.scm`
files, `demos/`, `test/` (Scheme files and the Scheme embedded in test scripts), `tools/`.

**(a) A name bound to a string, vector, or bytevector literal that is later mutated.** The
scanner `bench/audit-literal-mutation.py` (run as `python3 openspec/changes/immutable-literals-and-hot-path-sweep/bench/audit-literal-mutation.py src lib
demos test tools` from the repository root) looked for every binding
form whose initializer is a string, `#(`, `'#(`, `#u8(`, or `(quote #` literal, every mutator
(`string-set!`, `string-fill!`, `string-copy!`, `vector-set!`, `vector-fill!`, `vector-copy!`,
`bytevector-u8-set!`, `bytevector-copy!`, `read-bytevector!`, `vector-sort!`) whose first operand
is such a name in the same file, and every mutator whose first operand is itself a literal. It
reported four sites, all false positives:

| site | why it is not a finding |
|---|---|
| `test/typed-argument-tests.sh:151` | `(vector-set! "abc" 0 1)`: a type-error test; the tag check reports "not a vector" before any immutable check |
| `test/typed-argument-tests.sh:310` | `(vector-set! a 0 999)` with `a` bound to `"abc"`: the same type-error test at the REPL |
| `test/cyclic-datum-tests.sh:107` | `x` is `(vector (quote a) #f)` here; the scanner matched an unrelated `x` |
| `test/indexed-access-tests.sh:101` | `s` is `(make-string 2 #\x)` here; the scanner matched an unrelated `s` |

No mutated name in the compiler sources is bound to a literal, which is what the regeneration
depends on.

**(b) A procedure R7RS calls newly allocated that returns a nonempty literal.** Checked every
prelude and library definition of `string`, `make-string`, `substring`, `string-append`,
`string-copy`, `list->string`, `string-map`, `vector->string`, `string->vector`, `vector-copy`,
`vector-append`, `vector-map`, `bytevector-copy`, `bytevector-append`, `utf8->string`,
`string->utf8`, `number->string`, `read-line`, `read-string`, and `get-output-string`.

| finding | fix |
|---|---|
| `number->string` returned the literal `"0"` for an exact zero (`src/prelude.scm`) | `(string-copy "0")` |

Every other one builds its result with `make-string`, `make-vector`, `make-bytevector`,
`list->string`, `substring`, or a runtime constructor. `string-map`'s `str-map-piece` passes
through a string the user's procedure returned, which is then joined into a fresh result. An
empty literal (`""`, `#()`) needs no fix: no store can reach it, and the bulk mutators skip an
empty range.

`bash tools/test.sh units` after the fix: 18 of 18 suites passed.

## Open scope

- **The reader's `rd-resolve` walk is quadratic in datum depth** (found while measuring P18,
  above). It is not a lowering cost, and neither #261 nor this change's tasks named it.
  **Decision (2026-12-18, requester):** fix it in this change as task 10.4. `rd-finish` skips
  `rd-resolve` when the read defined no datum label, because a placeholder exists only for a
  label. The fix is a prelude edit inside the same regeneration, and it lets the "Constant
  lowering is linear" scenario hold on the Emit host as well as on Chez.

  **Done in source (task 10.4).** The prelude reader under Chez (`build/sweep/rd-probe.ss`, which
  loads `src/prelude.scm` as `test/read-all-tests.ss` does) reads one quoted list of N fixnums in:

  | N | before | after |
  |---:|---:|---:|
  | 16,000 | 174 ms | 2 ms |
  | 64,000 | 2,107 ms | 7 ms |
  | 256,000 | 34,580 ms | 34 ms |

  The same probe checks that `#0=(a b . #0#)`, `#1=#(1 #1# (x . #1#))`, and `(#2=(p q) #2# #3="s"
  #3#)` still resolve to the cyclic and shared objects. A datum that does define a label still
  takes the quadratic walk; no workload in this change needs a deep labeled datum. The
  Emit-hosted P18 times wait for regeneration.

## 6.2 and 6.3: static literals (Chez-hosted check)

`build/sweep/d3.scm` (the task's literals, with Chez's `#vu8(` spelling for `#u8(`, since the Chez
driver reads source with Chez's reader) compiled with `src/compile.ss --emit-ir`, then linked
directly with `src/runtime/runtime.c`:

- `"hello"` is `@.str.obj.N`, `private constant`, header `65536`, with no `rt_make_string`. A
  second `"hello"` in another procedure refers to the same global, and `(eq? (f) (s))` is `#t`.
- `'#(1 2.5 "x" #u8(7) #(3))` is one `[7 x i64]` constant whose elements are the tagged GEP
  constant expressions of `@.flo`, `@.str.obj`, `@.bv.obj`, and `@.vec.obj` globals. There is no
  `rt_make_vector`, `rt_vector_set`, `rt_make_bytevector`, or `rt_bytevector_u8_set` for it.
- `'#0=#(1 #0#)` is a `[4 x i64]` constant whose second element refers to itself.
- `'#(a 1)` is built with `rt_make_vector` and filled, then `rt_freeze`. `'#1=#(#(#1# x))`, two
  vectors that reach a symbol through a cycle, both take that path and are both frozen.
- `'("abc" #(1))` keeps the pair code, with a static string and a static vector inside it.
- `"αβγδ"` is a writable `private global` (word 4 receives the index), `'#(#u8() "")` gets a
  one-byte bytes array for the empty bytevector.

The linked program prints every value correctly and preserves both cycles. A second probe
(`build/sweep/d3b.scm`) shows `string-set!`, `vector-set!` (static and frozen), and
`bytevector-u8-set!` on literals reporting `"<op>: immutable <kind>"`, `string-copy` of a literal
staying mutable, and `"αβγδ"` indexing the same before and after 200,000 allocations.

**A quadratic in `comma-join`, found here.** The static vector path joins every element word
with `comma-join`, which was a right fold over `string-append`. One quoted vector of 64,000
fixnums plus one of 16,000 two-element vectors (`build/sweep/bigvec.scm`) took 12.26 s in
`emit-program` under Chez. With `comma-join` going through `concat-strings` it takes 0.09 s, and
the D3 fixture's IR is byte-identical.

## 6.4, 6.5, and 7.2: tests before regeneration

- `test/immutable-literal-tests.sh` (suite `immutable-literals`, full profile; pinned in
  `test/validation-coverage-tests.py`, whose full-profile count moves from 84 to 85) against the
  pre-regeneration `build/emit`, whose compiler is still 0.22.0's: 13 passed, 10 failed. Every
  failure is a store into a literal succeeding (or the REPL guard printing nothing), the
  expected pre-change behaviour. The copy, fresh-result, in-place mutation, and non-ASCII
  indexing cases already pass.
- `HOT_PATH_STRUCTURE=1 bash test/hot-path-tests.sh` with the new `test/hot-path/` fixtures
  (`string-literal`, `vector-literal`, `symbol-vector`, `string-append-list`): the string-literal
  assertions ("calls no rt_make_string", "a constant immutable string object", "share one
  object"), the vector assertions, the freeze assertion, and the `rt_string_append_list`
  assertion all fail, as do the `string-literal` and `vector-literal` outputs, since `(eq?
  (hello) (hello))` is `#f` while each evaluation allocates.
- `test/performance/hot-paths/str-append.scm` holds 7.2's scenarios (lengths and contents at
  1,000, 2,000, and 4,000 pieces, 50 repetitions each, the change's `bench/apply-append.scm`
  inputs; `"éxλ"`; zero and one arguments; a non-string argument), with Chez 10.4.1's output
  as its expected file. The non-string message is checked in `test/hot-path-tests.sh`.

**Found while writing them: `(string-append)` returned the literal `""`.** The expander's
direct-call expansion of zero arguments was the literal, which D3 makes one shared object, so
`(eq? (string-append) (string-append))` would have become `#t`, against core-language's "newly
allocated for any number of arguments". The 1.3 audit (b) checked procedure definitions, not
expansions. It now appends `""` to `""` (commit "fix: zero-argument string-append returns a fresh
string"), and the suite pins `(#f 0)` for it.

## 8.1 to 8.3: the optional-argument entry (Chez-hosted check)

- `build/sweep/d7.scm` with `--no-prelude`: `(define (f x . r) (if (null? r) x (car r)))` and
  `(define (h x . r) (if (pair? r) ... (car r) (cdr r) ...))` get `@"opt-entry:$code_N"`;
  `(define (g x . r) r)` and `(define (k x . r) (lambda () r))` get none. The direct calls
  `(f 1 2)` and `(h 1 2)` target the optional entry, `(f 1)` the minimum entry, and `(f 1 2 3)`
  the ordinary one. The optional entry of `f` is `icmp ne i64 1, 1` and two returns (`%a0`,
  `%a1`), with no `rt_build_rest`. The linked program prints the same results as every other
  entry.
- `test/artifact-cache-core-tests.ss` gains a six-field call row: it decodes with its optional
  label, minimum + 1 arguments select it, the minimum keeps its own entry, and three arguments
  keep the ordinary label. Five-field rows still decode to five-element alist rows.
- The rewritten input procedures, compiled with the prelude under Chez and linked
  (`build/sweep/io7.scm`), print output byte-identical to the 0.22.0 compiler for the io-ports
  scenarios: peek-char not consuming, two `read-line`s, successive `read`s, `read-string`,
  `char-ready?`, all five omitted-port reads from standard input, too many arguments (irritant
  list unchanged, `(#<record port> 1)`), and a non-port argument for each procedure.
- Listing the lowered program's code defs that carry an optional label
  (`build/sweep/opt-names.ss`, with a program that calls all seven) gives `read-char`,
  `peek-char`, `read-line`, `read-string`, `read`, `char-ready?`, `number->string`, and also
  `current-input-port`.

## 10.1: first-character rejection (Chez-hosted check)

`build/sweep/d9-probe.ss` loads the prelude reader under Chez and records, for 59 tokens (numbers
of every shape, the non-finite spellings, rationals, prefixed numbers, the peculiar identifiers
`+`, `-`, `...`, `->x`, and identifiers starting with each special initial), `string->number` in
radix 10 and radix 16 and `read-all-from-string`. The output is byte-identical with and without
the change. Units pass (18 of 18). On the 200,000-token corpus (`tools/gen-reader-bench.ss`),
`read-all-from-string` under Chez takes 34, 35, 37 ms after against 37, 38, 39 ms before; the
Emit-hosted comparison waits for regeneration (12.1).

## 10.2: hello-world re-attribution (D10)

`v0.17.0` built in a worktree (`build/sweep/wt-017`, plain `make emit`) and the current tree, each
building `bench/hello.scm` with its own `emit build`: 37,960 and 38,312 bytes. The per-function
attribution (`build/sweep/symsize.py`, from `nm -n` gaps) puts the growth in `flonum_format`
(+140) and `rt_report_uncaught` (+104); LTO has inlined `rt_display`, `rt_newline`,
`rt_make_string`, and `scheme_entry` into `rt_main` in both. The binary-port kind test is not on
the hello-world path, so per D10 nothing is folded: the attribution is recorded in P29 and #258
closes as a measured no-go (12.4).

## 10.3: the table swaps change no IR (Chez-hosted check)

`build/sweep/ir-identity2.sh` compiles the same inputs to IR under Chez with the compiler at
`cf957d1` (before) and at `2489afb` (the memo, expander, and REPL tables, nothing else): every
import-free `demos/*.scm` program with its prelude, plus `macro2000.scm`, `defs2000.scm`,
`graph-consts.scm`, and the 16,000-element P18 list. 83 of 85 inputs give byte-identical IR; the
other two (`qq-nested`, `qq-splice`) fail to read under Chez with both compilers. The REPL tables
do not reach batch compilation; the REPL unit suites cover them. The self-compile check and the
Emit-hosted scaling of each issue's reproduction come after regeneration.

## 11.2: scaffold baseline re-record

84-demo `--emit` captures from `build/emit` at `beda105` (a detached worktree) and from the
regenerated tree, classified by line shape after normalizing numbers and string contents
(`test/module-scaffold-baseline.sh` records the breakdown). Every hash changes; no demo is added
or removed. Static strings replace 10,887 `rt_make_string` calls; 16 `opt-entry:` functions per
demo come from scheme.base; the prelude adds `%input-port-arg1`, `mut-check`, and
`rd-number-start?`. Defined functions 74,386 -> 76,067. The aggregate capture grows from
126,001,895 to 132,555,523 bytes (+5.2%), of which the optional entries' bodies are 3,086,358
bytes. `RUNNER=emit-run demos/run-tests.sh` passes 84 of 84 on both trees, and the two
transcripts are byte-identical.

## 12.1 After

Revision: the branch after the third regeneration (`da417f0` plus its bootstrap), installed with
`make install PREFIX=$PWD/build/sweep/after-prefix`; every "after" executable is built by that
installation's `emit build`, as the baselines were. Same machine, otherwise idle.

### Executable workloads

`bench/measure.sh build/sweep/before build/sweep/after build/sweep/reports/after` (2 warm-ups, 10
alternating pairs). Process wall seconds:

| workload | before median | min-max | after median | min-max | change |
|---|---:|---|---:|---|---:|
| `str-literal` | 0.570 | 0.559-0.594 | 0.024 | 0.021-0.028 | -95.9% |
| `str-shared` (control) | 0.031 | 0.029-0.031 | 0.031 | 0.023-0.031 | +0.3% |
| `vec-literal` | 0.247 | 0.205-0.264 | 0.023 | 0.021-0.024 | -90.5% |
| `read-char-port` | 0.165 | 0.159-0.166 | 0.129 | 0.127-0.134 | -21.9% |
| `optional-user fixed` | 0.016 | 0.015-0.016 | 0.016 | 0.016-0.016 | -0.1% |
| `optional-user rest` | 0.060 | 0.059-0.068 | 0.016 | 0.014-0.016 | -73.7% |
| `apply-append 1000 50` | 0.169 | 0.162-0.175 | 0.008 | 0.008-0.009 | -95.0% |
| `apply-append 2000 50` | 0.636 | 0.622-0.659 | 0.009 | 0.008-0.009 | -98.7% |
| `apply-append 4000 50` | 2.525 | 2.496-2.580 | 0.009 | 0.009-0.009 | -99.7% |

The noise run put every workload within 1.5%; each claimed change is far outside that, and the
control does not move. A string literal is now as cheap as a shared string. The rest-parameter
body with one optional argument costs what the fixed-arity body does. Every workload prints the
same output on both sides.

**String-append scaling (7.2).** At 50 repetitions the 1k to 4k cases are all startup, so the
same executable was timed at 2,000 repetitions (best of 5): 1.89, 1.83, 2.00, and 1.74 ns per
output character at 1,000, 2,000, 4,000, and 8,000 pieces, against 34, 63, and 144 ns before.
Time per character is flat.

**No rest list on the explicit-port loop (8.4).** `GC_PRINT_STATS=1` counts 87 world-stop
collections for `read-char-port` before and 2 after; the two left are the ones the 10 MB string
port itself causes.

### Sizes

| executable | before | after |
|---|---:|---:|
| `hello` | 38,312 | 38,248 |
| `read-char-port` (port-heavy) | 57,584 | 57,792 |
| `read-corpus` | 149,832 | 133,544 |
| `optional-user` | 55,776 | 55,760 |
| `apply-append` | 76,048 | 76,208 |

`read-char-port` grows by 208 bytes for the optional entries of the input procedures it links;
`read-corpus` shrinks by 16 KB, mostly from string literals that no longer need a
construction call each.

### `(scheme char)` import (P14)

| run | before median (s) | after (3 runs, s) |
|---|---:|---|
| cold import | 4.049 | 2.29, 2.28, 2.24 |
| warm import, user cache | 0.514 | 0.45, 0.45, 0.45 |
| warm import, installed shared cache | 0.228 | 0.16 |

The unit's portable IR is 2,933,297 bytes (3,197,108 before) and its native object 1,108,912
(1,181,520). Six fixnum tables are now static `@.vec.obj` globals. 18,325
`rt_make_vector`/`rt_vector_set` call lines remain: the case-mapping tables hold pairs (`97
(65)`) and `%unicode-general-category` holds symbols, and D3 builds a vector holding a pair or
a symbol at load and freezes it. That remaining scope stays open on #253.

### Quoted-list lowering (P18), Emit host

`bench/qlist-measure.sh build/sweep/after-prefix/bin/emit build/sweep/qlist-after`, 3 runs:

| N | Emit before (pass 1) | Emit after | Chez after |
|---:|---:|---:|---:|
| 4,000 | 0.439 | 0.049 | 0.342 |
| 16,000 | 4.484 | 0.162 | 0.384 |
| 64,000 | 72.161 | 0.830 | 0.567 |

Emit-hosted time now grows 3.3x and 5.1x per 4x step, linear in the IR it writes (614,946 to
10,225,950 bytes), where it grew 16x per step before. The reader fix (10.4) and the memo
(6.1) each removed one of the two quadratics. The Emit and Chez IR differ only in the
source-location records Emit adds for a file it reads (`rt_set_form`), since the Chez driver
reads standard input.

### Reader corpus (P12)

`alternate.py --runs 5 --stdin build/sweep/reader-bench.scm`, before and after alternated:

| path | before median (s) | after median (s) |
|---|---:|---:|
| `emit run -O0` | 0.287 | 0.192 |
| `emit run -O2` | 0.280 | 0.181 |
| `emit build` (AOT) | 0.117 | 0.087 |

All three print the same digest. The gain combines the first-character rejection (D9) with
the static literals in the baked units; it was not split further.

### #270: late forms after a large group

`emit repl` over `gen-late.py N 300`, whole-session wall seconds; the group alone is
`gen-late.py N 0`. Per late form = (session - group alone) / 600.

| prior definitions | session before | session after | group alone after | per late form before | after |
|---:|---:|---:|---:|---:|---:|
| 0 | 28.8 | 2.16 | 0.21 (startup) | 48 ms | 3.3 ms |
| 1,000 | 232.0 | 5.74 | 2.31 | 387 ms | 5.7 ms |
| 2,000 | | 12.33 | 5.55 | | 11.3 ms |

**Found here: the first table swap left a second O(names x environment) loop.** With only
commit 2489afb's tables, a late form cost 18 ms at 1,000 prior definitions and 55 ms at 2,000 --
still superlinear. A `sample` named `repl-env-lookup` (an `assq` over the whole session
environment), called by `repl-session-bindings` for each own alias. That function is the one
1.2 already admitted, so the fix stays inside the admission: commit da417f0 resolves each alias
through the first-entry table that the per-form loop uses. What remains is rebuilding those
tables from the session lists on every form, O(session) per form by construction; a profile at
2,000 definitions shows hash-table inserts and lookups, not list searches. Making the tables
incremental is left on #270.

### #255: `macro2000` and `defs2000`

`emit run`, `alternate.py --runs 3`, before and after alternated:

| fixture | before median (s) | after median (s) |
|---|---:|---:|
| `macro2000.scm` | 7.580 | 6.657 |
| `defs2000.scm` | 12.927 | 7.211 |

The definitions case drops 44% with the expander tables. The macro case is still mostly
`sfy-uses` in simplify, which stays open on #255 with the remaining expander `assq` lookups.

### Regenerations

Pass A (registering the primitives, every compiler change) converged at iteration 2 in 420 s;
pass B (the prelude's `mut-check` calls) at iteration 2 in 399 s; the REPL table fix at
iteration 1 in 303 s, changing only `bootstrap/embed-repl.ll`. After each, `python3
tools/source-fingerprint.py --status` reported `matching`.

## 11.3: validation

On the final tree (after the third regeneration):

- `bash tools/test.sh full`: 85 of 85 suites passed (936.5 s). It includes `hot-path` (81
  checks over 15 fixtures, with the gc-stress program built both ways), `immutable-literals`,
  `repl-interactive`, `source-load`, `cross-unit-direct-call`, and the scaffold baseline.
- `bash tools/test.sh source`: passed (328.8 s).
- `bash tools/test.sh units`: 18 of 18.
- The reference suites `tools/test.sh --classify beda105` names: `self-emission`,
  `dump-parity`, `render-datum`, and `custom-writers-source`, all passed.

Triage on the way. The first full run (after pass B) failed only `module-scaffold-byte-identity`,
whose reference had not yet been re-recorded (11.2). The new `source-load` hoisting case failed
because it ran `emit repl` in a temporary directory without `--manifest`, where a checkout
`emit` cannot find `(scheme load)`; the test was fixed. The REPL table fix (da417f0) is compiler
source, so it took another regeneration and a full, source, and reference rerun, which are the
results above.

**riscv64.** `tools/riscv64-check.sh --runners emit-build` on the final tree (Docker, Debian sid,
LLVM 22, QEMU user mode): the build succeeded, `(features)` and `cond-expand` report `riscv64`
under `emit run` and in an `emit build` executable (#248), and the demo suite passed 84 of 84
under `emit build` (1,551 s), so the static literal data links and runs on that target too. The
`emit-run` runner was not run (about another hour under emulation), so the JIT path's
execution of the new static data on riscv64 is covered only by the two `emit run` feature checks.
