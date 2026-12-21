# Measurements

## Environment

- Base revision: `8f6113b` on `feat/reader-input-on-demand`, which adds only the planning
  artifacts to `f84b924` (main, 0.23.3).
- Machine: Apple M3, 8 cores, macOS 26.6.2.
- Toolchain: LLVM 23.1.4 (Homebrew), Apple clang 21, Chez Scheme 10.4.1.
- Baseline binary: `build/rio/emit-0.23.3`, a copy of `build/emit` built by `make` at the base
  revision (`emit --version` prints 0.23.3). It is run from the repository root, so the standard
  library resolves.

## 1.1 Baseline

`bench/measure.sh build/rio/emit-0.23.3 3`. Each figure is the median of 3 wall-clock runs,
including startup of about 0.3 s. The form is `bench/gen-group.py N`: one `begin` of N one-line
definitions.

| lines in the form | piped to `emit repl` (s) | through `load` (s) |
|---:|---:|---:|
| 1,000 | 1.36 | 0.57 |
| 2,000 | 4.06 | 1.02 |
| 4,000 | 14.35 | 2.34 |

The piped column reproduces #282's table (1.26, 4.57 and 15.85 s, single runs on 0.23.2) within
noise: the 4,000/2,000 ratio is 3.5, against 3.5 in the issue. The `load` column is lower than
the issue's 2.04 and 2.84 s because 0.23.3 removed the per-form compile cost that grew with the
session (#270).

| case | figure |
|---|---|
| 4,000 definitions, a non-ASCII comment on the form's first line, piped | **23.56 s** |
| `rd-all` over `build/embed.scm` (672,428 characters, 676 forms), native, `bench/read-time.scm` | 14.5 ms (median of 5) |
| the same, under Chez, `bench/read-time-chez.ss` | 5.0 ms (median of 7 samples of 10 reads, three runs agreeing within 0.1 ms) |
| hello-world `emit build` executable | 38,248 bytes (three builds, identical) |

The non-ASCII form costs 64% more than the ASCII one. The probe receives the whole buffer as a
string whose codepoint index is rebuilt on every line, and the host converts each cut point back
to bytes with `byte_offset_of_codepoint`, both per line.

#283's reproduction, unchanged on 0.23.3:

```
$ printf '(read-line)\nhello world\n(+ 1 2)\n(+ 3 4)\n' | build/rio/emit-0.23.3 repl 2>/dev/null
"hello world"
```

The first read slurps all of stdin into the stdin port, so `(+ 1 2)` and `(+ 3 4)` are never
evaluated and nothing reports their loss.

## 1.2 Reader inventory

Region: `src/prelude.scm` lines 1372 to 2543 at the base revision. "Line" is the line of the test.

### End-of-input tests

A mechanical search for comparisons against `n` in lines 1372 to 2543 finds 32 sites:

```
awk 'NR>=1372 && NR<=2543 { if ($0 ~ /\((<|<=|>=|=|>) [^()]*[ (]n\)|\((<|<=|>=|=|>) \([^()]*\) n\)|\((<|<=|>=|=|>) n /) print NR }' src/prelude.scm
```

Six are not end-of-input tests of a scan: the comment at 1401; `rd-token-at` 1778 and
`rd-report` 2250, which run only on the failure path after the read has ended; `rd-all` 2337,
an entry point with no source; and `read-line` 2491 and `read-string` 2511, port operations that
group 3 converts separately. That leaves the 26 tests in 21 functions below, plus 4 unguarded
reads that rely on a caller's test.

| function | line | test | what it guards |
|---|---:|---|---|
| `rd-match-at?` | 1432 | `(<= (+ i m) n)` | the whole directive text fits |
| `rd-directive-end` | 1441 | `(= j n)` | end right after a directive |
| `rd-skip-line` | 1444 | `(< i n)` | `;` comment body |
| `rd-block-open?` | 1452 | `(< (+ i 1) n)` | the `\|` after `#` |
| `rd-skip-block` | 1455 | `(< (+ i 1) n)` | two-character lookahead in `#\| ... \|#` |
| `rd-skip-ws` | 1470 | `(< i n)` | whitespace and comments |
| `rd-token-end` | 1487 | `(< i n)` | token scan |
| `rd-hex` | 1799 | `(< i n)` | `\xHH;` digits |
| `rd-intraline` | 1817 | `(< i n)` | spaces and tabs |
| `rd-line-continuation` | 1831, 1839 | `(< w n)`, `(< (+ w 1) n)` | line ending, and the LF of a CRLF |
| `rd-string` | 1850, 1860 | `(< i n)`, `(<= n (+ i 1))` | string body, and the character after `\` |
| `rd-label-scan` | 1897 | `(< i n)` | label digits |
| `rd-label` | 1930, 1953 | `(>= j n)`, `(< (+ j 1) n)` | the `=` or `#`, and the delimiter after `#N#` |
| `rd-hash` | 1965, 2001 | `(<= n i)`, `(< (+ i 2) n)` | the character after `#`, and `#u8(` |
| `rd-bar` | 2083, 2088 | `(< i n)`, `(< (+ i 1) n)` | identifier body, and the character after `\` |
| `rd-unquote` | 2107 | `(< i n)` | the `@` of `,@` |
| `rd-datum-comment?` | 2120 | `(< (+ i 1) n)` | the `;` after `#` |
| `rd-list` | 2138 | `(< j n)` | the next element or the close |
| `rd-list-close` | 2178 | `(<= n j)` | the close after a dotted tail |
| `rd-datum` | 2189 | `(< i n)` | the datum's first character |
| `%read-port` | 2539 | `(>= i n)` | end of input before a datum |

Unguarded reads that rely on a caller having tested the index, and which a refill must cover
because the caller's test may have passed on an older view:

- `rd-char` 2061-2063: `(rd-token-end s n (+ cs 1))` and `(string-ref s cs)` with `cs = i + 1`.
  `#\` at the end of the input reads past it today (`cs = n`). With a source, the character after
  `#\` has to be asked for.
- `rd-dot?` 2114, `rd-block-open?` 1451 and `rd-datum-comment?` 2119 read `(string-ref s j)`,
  which is safe only because every caller has tested `j < n` on the same view.

### Extraction sites (design D1)

Every site that reads `s` at an index a callee's scan returned, which may lie in a later view:

| function | line | site |
|---|---:|---|
| `rd-atom` | 1768 | `(substring s i j)` after `rd-token-end` |
| `rd-hash` | 1976 | `(substring s i (rd-token-end s n i))` for `#t`/`#true`/`#f`/`#false` |
| `rd-hash` | 2017 | `(substring s (- i 1) j)` for a prefixed number |
| `rd-char` | 2063 | `(substring s cs end)` |
| `rd-label` | 1932, 1933 | `(rd-digits s i j 0)` and `(string-ref s j)` after `rd-label-scan` |
| `rd-directive-end` | 1441 | `(string-ref s j)` after `rd-match-at?` |
| `rd-token-at` | 1778 | `(substring s p (rd-token-end ...))`, failure path |
| `rd-report` | 2246-2251, 2282-2292 | the delimiter at `p` and the line count, failure path |
| `%read-port` | 2539-2543 | reports and the stored cursor, with the entry point's `s` and `n` |

`rd-string`, `rd-bar` and `rd-hex` gather characters one at a time and need no extraction change,
but their loops carry `s` and `n`, so a refill must rebind them. The failure-path sites read
positions at or before the failure, and the failure is decided only once the source is exhausted,
so they need the latest view, not a new refill.

### Entry points (design D2)

| entry point | file | source |
|---|---|---|
| `read-from-string` | `src/prelude.scm:2299` | none |
| `rd-all` (`read-all-from-string`, `-ci`, `read-all-from-source`, `-ci`) | `src/prelude.scm:2330` | none |
| `%read-port` | `src/prelude.scm:2532`, private copies in `lib/scheme/read.sld:24` and `lib/scheme/load.sld:23` | the port's |
| `%load-form-start` | `src/prelude.scm:2901` (`lib/scheme/load.sld:30`) | none (a file port) |
| `form-complete-code` (the probe, deleted in group 4) | `src/repl-core.ss:2120` | none |

Direct callers of lexeme functions outside the reader: `src/repl-core.ss` (the `fc-*` probe:
`rd-skip-ws`, `rd-token-end`, `rd-label-scan`, `rd-state`, `rd-fold?`, `rd-ws?`, `rd-delim?`),
`src/import-substrate.scm` (the names the compiler imports for the probe), and the generated
`lib/scheme/load.sld` (`rd-skip-ws`, `rd-state`). Tests call them under Chez through `load`ing
the prelude. No other library under `lib/` calls a lexeme function.

## 1.3 Runtime inventory (design D3)

### `str_bytes` callers that rely on the trailing NUL

From `grep -n str_bytes src/runtime/runtime.c`: every caller that passes the bytes to a C
function taking a C string.

| line | caller | use |
|---:|---|---|
| 1206 | environment lookup | `getenv` |
| 1274 | `%string->flonum` | `strtod` |
| 1458 | `rt_string_to_symbol` | `rt_intern` |
| 1655, 1681, 1691, 1705, 1733, 1753, 1762, 1814-1816, 2512, 2775, 2800 | file and directory primitives | `fopen`, `remove`, `opendir`, `stat`, `rename`, `mkdir`, `rmdir` |
| 1840, 1842 | process spawn | `argv` |

The other callers (`string=?`, `string-append`, `substring`, output, hashing, `equal?`, error
text) pass an explicit byte length. The reader reaches `strtod` and `rt_intern` only through
fresh strings: `substring` for a token, `list->string` for a string or bar-quoted identifier. So
a view reaches no NUL-reliant caller as long as it stays inside the port, which the design
requires.

### Can views share the codepoint index?

Yes. The breadcrumb index (`cpidx_build`, `runtime.c:1367`) holds `index[j]` = the byte offset
of codepoint `j * 32`. That value depends only on the bytes before it, so the index of a prefix
is a prefix of the index of the whole. `cpidx_offset` (`runtime.c:1387`) reads `index[cp / 32]`
for `cp` up to the view's own codepoint length, inclusive. So:

- **D3's first option applies: one shared index.** The buffer extends its index as it appends,
  and each view's word 4 points at the index array current when it was made. When the array is
  reallocated, older views keep the old array, which still covers their prefix. An entry is
  recorded for every multiple of 32 up to and including the codepoint count, which is what
  `cpidx_build` records for a whole string.
- Views are heap objects (not JIT-allocated literals), so the index can be an ordinary
  `GC_MALLOC_ATOMIC` block reachable from the view's header.
- An all-ASCII view takes the fast path (`str_len == str_cplen`) and never reads the index.

### Readers of stdin

| reader | where | what it does |
|---|---|---|
| `rt_read_all_stdin` | `runtime.c:1629` | `fread` to EOF into a fresh string |
| `%read-all-stdin`, `read-all-stdin` | `src/emit.ss:728`, `src/parse.ss:39,172` | the primitive; `read-all-stdin` is its library name |
| `%port-buf` | `src/prelude.scm:2443` (`lib/emit/internal.sld:240`) | fills the stdin port's slot 2 on first use |
| `src/entry-embed.scm:17,19`, `src/entry-schemec.scm:5` | the batch compilers | read their whole input |
| `std::cin.rdbuf()` | `src/emit.cpp:2953` | `emit run` with no FILE reads the program from stdin |
| `std::getline(std::cin, ...)` | `src/emit.cpp:4005` | the `emit repl` loop |

`emit run` with no FILE consumes stdin before the program starts, so the program sees an empty
stdin. That is unchanged. The REPL loop is the reader group 4 replaces.

## 3.4 Steps 1 and 2 validated

Steps 1 and 2 landed as `e400dec` (the compiler inputs), `3b5de65` (the runtime), `f98f3e9`
(the regenerated bootstrap) and `57180a3` (tests and documents).

**Two regenerations, not one.** The prelude now calls `%stdin-refill`, `%stdin-drop` and
`%stdin-ready?`, which the seed compiler did not know as primitives. And the generator compiles
the on-disk `lib/scheme/read.sld` and `lib/scheme/load.sld` with the seed. So pass A
regenerated with the primitives registered (`src/emit.ss`, `src/parse.ss`) and the runtime
entries added, and with `lib/` at its committed state. It converged at iteration 2 in 28 s.
Pass B then regenerated `lib/` from the new prelude and regenerated again. It converged at
iteration 2 in 25 s. D7's plan of one regeneration per step holds for step 3, which adds no
primitive.

| check | result |
|---|---|
| `bash tools/test.sh units` | 20/20 passed |
| `bash tools/test.sh source` | passed, no changed module |
| `bash tools/test.sh full` | 85/86; `module-scaffold-byte-identity` failed on the expected IR drift and was re-recorded (below), then passed |
| `test/stdin-on-demand-tests.sh` | 25 passed (in `full`) |
| `reader-refill-chez` | 29,509 checks, 0 failed |

**IR identity (D8).** The harness of `ci-time-and-large-body-compile`, run with the base tree
(`8f6113b`) as before and this tree as after, reports all 92 compiled programs different (2
fail on both sides, `demo-qq-nested` and `demo-qq-splice`, as before the change). That is
expected: every import-free program carries the prelude, and the prelude's reader changed. To
isolate the compiler, the harness was rerun with an after tree holding this change's compiler
and 0.23.3's `src/prelude.scm` and `src/prelude-surface.scm`. All 133 emitted modules (the 92
programs and their library units) are then byte-identical once the three new `declare` lines
(`rt_stdin_refill`, `rt_stdin_drop`, `rt_stdin_ready`) are removed.

**Demo IR baseline.** `test/module-scaffold-baseline.sha256` was re-recorded. The 84 demos' IR
changes only by the three declares, one function and one `__init_N` thunk for each of the nine
prelude definitions added, and the reader and port bodies that now refill. No function is
removed. The demos' output is byte-identical on both trees (84/84). The classification is in
the script's header.

| figure | 0.23.3 (base tree) | this change |
|---|---|---|
| `rd-all` over `build/embed.scm` (676,727 characters, 676 forms), median of five runs, each a median | 15.3 ms | 14.8 ms |
| hello-world `emit build` executable | 38,248 bytes | 38,344 bytes (+96) |

The read time was measured alternating the two trees on an idle machine. It is unchanged:
the refill adds one comparison at each end test, which the whole-string read passes once. The
executable grows by the runtime's line hook and buffer functions. Both are within the noise
D8 asks for.

## 4.4 Step 3 validated

Step 3 landed as `7741a48` (mode 31, alone), `6c79975` (its bootstrap), `7634500` (the host),
and `2c4eb6c` (tests). Implementation found two defects, each fixed in its own commits:

- **The prompt and the code read different ports.** `emit repl` holds two instances of the
  standard library, the compiler's and the session's, and each makes its own stdin port over the
  runtime's one buffer. Reading forms through the compiler's port left the session's at the start
  of the input, so `(read-line)` at the prompt returned `"(read-line)"`. The host now evaluates
  `(current-input-port)` in the session at startup and passes that record to mode 31 (`65d3a84`,
  its bootstrap `3ab1000`, and the host in `7634500`; design D6 records it).
- **A drop of the whole buffer wrote through a null pointer.** After a form longer than 4,096
  characters that ended its line, `%port-compact!` dropped everything, and `stdin_append` wrote
  the terminating NUL into a buffer it had not allocated. `emit repl` crashed on the next form
  (`expansion-depth`, `srfi-152`). Fixed in `3f0e0ae`, with a C host case that crashes without
  the fix and an interactive case with a 1,500-line form.

Each regeneration converged at iteration 1 in about 25 s; only `bootstrap/embed-repl.ll`
changes, since mode 31 is part of the REPL compiler alone.

| check | result |
|---|---|
| `bash tools/test.sh units` | 20/20 passed |
| `bash tools/test.sh full` | 85/86; `runtime-diagnostics` pinned the old `error: malformed input` and was updated (`542899e`), then passed alone |
| `bash tools/test.sh source` | passed |
| `bash tools/test.sh reference --changed main` | 33/33 passed |
| `test/repl-interactive-tests.sh` | 64 passed; on 0.23.3, 7 of the new checks fail |
| source fingerprint | matching after a final regeneration, which changed no bootstrap file |

## 5.1 The finished tree

`bench/measure.sh build/emit 3` on an idle machine, the same method as 1.1. Each figure is the
median of 3 wall-clock runs, including startup.

| lines in the form | piped, 0.23.3 | piped, now | through `load`, 0.23.3 | through `load`, now |
|---:|---:|---:|---:|---:|
| 1,000 | 1.36 s | 0.60 s | 0.57 s | 0.61 s |
| 2,000 | 4.06 s | 1.05 s | 1.02 s | 1.09 s |
| 4,000 | 14.35 s | 2.34 s | 2.34 s | 2.38 s |

The 4,000-line form takes 2.2 times the 2,000-line one, against 3.5 before, and piping it costs
no more than loading it. Both piped groups define all 4,000 procedures with no error.

| case | 0.23.3 | now |
|---|---|---|
| 4,000 definitions with a non-ASCII comment on the first line, piped | 23.56 s | 2.35 s |
| `rd-all` over `build/embed.scm`, native | 15.3 ms (3.4) | 15.2 ms |
| hello-world `emit build` executable | 38,248 bytes | 38,344 bytes |

The non-ASCII form now costs the same as the ASCII one: the codepoint index is shared and built
once (D3), and there is no byte-to-codepoint conversion in the host.

#283's reproduction:

```
$ printf '(read-line)\nhello world\n(+ 1 2)\n(+ 3 4)\n' | build/emit repl 2>/dev/null
"hello world"
3
7
```
