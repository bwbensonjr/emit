# Tool Output Convention

> The durable principle behind this doc: **every tool, script, and pipeline stage
> narrates what it is doing, names its inputs and outputs, and reports the metrics that
> make the work observable** — concise by default, quiet or verbose on request, and never
> at the expense of a tool's data output. The normative contract lives in
> `openspec/specs/tooling-observability/`; this page is the "how to write a conforming
> message" contributors actually read. (Origin: issue #3.)

## Message format

```
<verb> <input> -> <output>  [<metrics>]
```

- **verb** — a lowercase action word: `link`, `compile`, `emit`, `assemble`, `regen`,
  `run`, `stage`. First token of the line.
- **input -> output** — for a step that transforms one artifact into another, show the
  arrow. When a step has many inputs (e.g. a link with several objects), name the logical
  target instead of listing them all: `link emit -> build/emit`.
- **metrics** — a trailing clause with the numbers relevant to the action: byte sizes
  (`[12345 bytes]`), durations (`[1.2s]` or `[3s]`), counts (`iter 2`, `12/12 passed`).
  Metrics accompany the action they describe; they are not deferred to a distant summary.

Multi-stage tools that interleave output prefix their lines with a short tag so the
source stays attributable: `regen:`, `test:`, `stage`.

Examples:

```
link embed-repl.ll + scheme.base.ll -> build/emit  [987960 bytes]
emit demos/fact.scm -> /tmp/…/out.ll  [9021 bytes IR]
regen: assemble flat source (ordered cat; no Chez)  [0s]
   schemec fixed point reached (iter 2)
  [PASS] demo values (emit run) (3s)
```

## Stream discipline

- **Narration and status go to standard error.** Informational lines, step banners,
  progress, and metrics are all stderr.
- **Standard output carries only machine-consumable data.** For the filter tools —
  `emit run --emit` and `schemec` — stdout *is* the emitted LLVM IR, and the
  self-hosting fixed-point and self-emission-equivalence checks compare it byte-for-byte.
  Adding or changing narration MUST NOT alter one byte of stdout.
- A tool whose primary product is itself a human report (the test runners) may print that
  report to stdout; it produces no machine-data stream to protect.
- **Usage text goes where its reason sends it.** The same block has two destinations,
  chosen by *why* it was printed (change: emit-cli-front-door):
  - **Requested** — `emit --help`, `emit <verb> --help`/`-h`, `emit help [VERB]`. The text
    is the output the user asked for, so it goes to **stdout** and the exit is **0**. This
    is what makes `emit --help | head` and `emit run --help | less` work without
    redirection; a `--help` that writes to stderr is a `--help` that cannot be piped.
  - **Diagnostic** — usage shown because the command was malformed (no verb, unknown verb,
    unknown option, missing required argument). It is narration accompanying an error, so
    it stays on **stderr** with a **non-zero** exit, and stdout stays empty.

  This is not an inconsistency; it is the rule above applied correctly. Relatedly, every
  command MUST reject an option it does not recognize, naming the command and the option, and
  exit non-zero — a flag that is silently ignored reports success for work not done.

## Verbosity

One control, three levels, read uniformly from the environment variable
`EMIT_VERBOSITY` (unset = `default`):

| level     | value                | shows                                              |
|-----------|----------------------|----------------------------------------------------|
| `quiet`   | `quiet` / `q` / `0`  | errors and data output only — no narration         |
| `default` | unset / anything     | principal actions + headline metrics (concise)     |
| `verbose` | `verbose` / `v` / `2`| per-stage and per-metric detail                    |

Tools that parse their own argv also accept `-q` / `-v` as front-ends to the same
levels. The default is informative enough to follow the work without flooding the
terminal with per-item detail.

```sh
EMIT_VERBOSITY=quiet   make            # errors only
make                                   # concise (default)
EMIT_VERBOSITY=verbose make regen      # per-step timing and detail
```

## Library resolution

REPL startup reports one library-source summary on stderr at default verbosity:

```text
resolve libraries -> emit-libs.scm, /work/app/lib, /usr/local/share/emit/emit-libs.scm, /usr/local/share/emit/lib
```

The summary names effective providers in lookup order, with physical duplicates
removed. Without filesystem providers it names the baked-in set. Individual
manifest, chained-provider, and library-resolution lines are verbose-only during
startup. Quiet suppresses the summary, while errors remain visible. Explicit
interactive imports after startup keep their ordinary provenance narration.

Outside REPL startup, hybrid resolution is narration, never program data. At default verbosity a successful non-baked
selection names the requested library, source, and provider kind:

```text
resolve library (my stats) -> /work/app/lib/my/stats.sld  [directory /work/app/lib]
resolve library (odd exception) -> vendor/exception.sld  [manifest emit-libs.scm]
```

Manifest discovery remains a separate input line:

```text
resolve manifest -> emit-libs.scm
resolve manifest -> /usr/local/share/emit/emit-libs.scm  [chained]
```

`EMIT_VERBOSITY=quiet` omits all of those lines and leaves only errors on stderr; stdout is
byte-identical. Verbose mode additionally names each configured root as it enters the provider
chain and retains cache/include detail:

```text
library root /work/app/lib  [project]
library root /usr/local/share/emit/lib  [installed]
```

Resolver errors name the library and, once a source has been selected, its path. A declared-name
mismatch names the requested name and the declaration. Do not print roots considered at default
verbosity: that is diagnostic detail, while the selected provider is a principal input.

Ordinary `emit run` execution is quiet at default and quiet verbosity so the program's own
output is not mixed with manifest, resolver, cache, compilation, or loading narration. Verbose
mode retains that narration. Diagnostics and explicit `--dump`/`--dump-all` output remain
available, and `emit run --emit` keeps its existing narration and IR stdout behavior.

## Native object cache

`emit build --stdlib` prepares the shipped manifest's full libraries without running
initializers. Its default stderr output names the manifest and cache destination,
then portable/native reused and generated counts, output bytes, and elapsed time.
Per-library resolution and cache details are verbose-only. Quiet leaves only errors;
stdout is empty at every level. The explicit command fails if requested cache
entries cannot persist, while normal execution retains best-effort cache fallback.

Native cache detail is verbose-only and always goes to stderr. Miss, generation, and reuse name
the library and JIT profile; successful operations also report object bytes and timing:

```text
native object miss for library mylib: -O1
native object generated for library mylib: -O1 [3176 bytes, 0.5ms] -> CACHE/native-unit-...o
native object reused for library mylib: -O1 [3176 bytes, 0.1ms, user]
jit -O1 program -> execute  [1/4 modules, parse 1, ..., native 2 reused/0 generated, load 3.1ms]
```

Default output remains concise. `EMIT_VERBOSITY=quiet` suppresses these lines completely and never
changes program stdout. Portable IR narration continues to use `cache:`; `native object` therefore
distinguishes the two tiers without making filenames part of program data. `--dump-all` prints the
requested library stages and produces no native miss, generation, or reuse narration.

### The shared cache

An installation can carry a read-only shared cache, consulted before the user cache (see
`docs/INSTALLATION.md`). Every reuse line names the cache it came from, `[shared]` or `[user]`
for portable IR and a trailing `shared` or `user` inside the native brackets. A shared miss is
narrated as a fall-through to the user cache, not as a recompile. Entries are only ever written
to the user cache:

```text
cache: library scheme.char: reused from PREFIX/share/emit/library-cache/unit-...ll [shared]
native object reused for library scheme.char: -O1 [1485392 bytes, 10.1ms, shared]
native object miss for library scheme.char: -O2 [shared], trying the user cache
cache: no shared entry for library mylib:, trying the user cache
```

`emit build --stdlib` appends `(K shared)` to a count when the shared cache supplied K of those
entries, so the `portable N reused/M generated` shape is unchanged. `emit build --stdlib --shared`
names its destination with `(shared)` and ends with one `replace shared library cache -> DIR`
line once the new cache is in place.

## JIT memory

Every JIT path (`emit run`, `emit repl`, `load`, and cached native objects) places linked code
and data with a packing memory manager. It keeps one arena per memory protection, so many small
modules share pages, and a REPL definition costs a few kilobytes rather than three whole pages
(issue #288, `docs/PERFORMANCE.md` P40). Verbose narration names the policy when the JIT is
created and, when a run or session ends, reports each arena's bytes in use and pages mapped:

```text
jit memory packed  [one arena per protection, 256 KiB chunks, 1024 MiB reserved]
jit memory r-- 873472 bytes, 64 pages mapped
jit memory rw- 1231152 bytes, 80 pages mapped
jit memory r-x 1574212 bytes, 112 pages mapped
```

`EMIT_JIT_MEMORY=pages` selects LLVM's stock manager, which gives every segment of every module
whole pages, as before 0.25.0. Use it to compare the two policies in one binary, or on a platform
that refuses to make an executable page writable again, where linking reports a `packed JIT
memory` error that names the variable. Any value other than `packed` or `pages` is an error.

```text
jit memory pages  [LLVM InProcessMemoryManager, EMIT_JIT_MEMORY=pages]
```

## Stage dumps (`--dump`)

Per-pass intermediate-language inspection is a fourth, *orthogonal* level of detail: it
is a debugging request, not narration, so an explicit `--dump` outranks the verbosity
level (including `quiet`) — the same precedence the Chez driver has always had.

| flag / variable          | shows                                                         |
|--------------------------|---------------------------------------------------------------|
| `--dump`                 | the IL after each pass, for the unit under inspection         |
| `--dump-all`             | `--dump`, plus `(scheme base)` and imported library units      |
| `EMIT_VERBOSITY=verbose` | pass *names* only (`  stage lower`), no IL                     |

Every command of the shipped binary accepts both flags — `emit run`, `emit build`,
`emit lib`, `emit repl` — as does the Chez driver (`--dump`). All dump output is
**stderr**, so it cannot perturb a command's stdout: `emit run --emit --dump` writes the
same IR bytes as `emit run --emit`, which is what keeps `make regen` and the trust-check
safe. `test/dump-stages-tests.sh` asserts that byte-for-byte.

Mechanism: the host computes a single level and forwards it to the embedded compiler in
`EMIT_DUMP_LEVEL` (`0` off, `1` names only, `2` full dump, `3` + library units), which the
compiler probes via the `%dump-level` primitive and narrates through `%stderr-write`. Tools
without an argument parser therefore use the variable directly:

```sh
build/emit run --dump prog.scm            # or: EMIT_DUMP_LEVEL=2 build/emit run prog.scm
EMIT_DUMP_LEVEL=2 build/schemec < prog.scm > prog.ll    # the filter has no flags
```

Stages that run once per top-level form (the REPL's, and each of a library's defines) tag
their header with that form: `;; ==== after convert-closures [define fact] ====`, plus
`[unit (scheme base)]` under `--dump-all`.

## Implementing a conforming tool

- **Bash scripts** — source `tools/log.sh` (after `cd`-ing to the repo root) and use its
  helpers: `say` (default-level line), `vsay` (verbose-only line), and `bytes <file>`
  (byte count for a metrics clause). Time steps with the shell's built-in `SECONDS` or a
  `date +%s` delta — no external dependency.
- **Makefile recipes** — source `tools/log.sh` in the recipe line, then `say`.
- **The Chez driver (`compile.ss`)** — reads `EMIT_VERBOSITY` (and `-q`/`-v`); stage
  announcements are gated to `verbose`, and `--dump` additionally pretty-prints the full
  intermediate form after each pass.
- **Scheme tools (`emit pkg`)** — `(emit pkg)` reads `EMIT_VERBOSITY` itself and writes
  narration to the current error port, one `verb input -> output  [metrics]` line per
  principal action (`install malt 0.1.0 -> ~/.local/share/emit/lib  [10 files, commit
  5f214cc0e0df]`), per-file lines only at `verbose`, and data (`list`, `available`) only to
  standard output.
- **The embedded compiler (the shipped commands)** — narrates through `%stderr-write`, never
  `%display`/`%write` (those are stdout, where the IR payload lives). It reads no
  environment itself: the *entry* builds the dumper from `(%dump-level)` and passes it down
  the core's `dump` parameter, so `src/core.ss` stays port-free and effect-free.

## Reviewer checklist

- [ ] Every file read/write, link, and compile is announced (unless `quiet`).
- [ ] Transforms use the `input -> output` arrow.
- [ ] Produced binaries/IR report their byte size; non-trivial steps report duration.
- [ ] All narration is on stderr; no tool's stdout data changed.
- [ ] `--help` is accepted, prints on stdout, and exits 0; usage shown after an error
      stays on stderr and exits non-zero.
- [ ] Unrecognized options are rejected by name, never ignored.
- [ ] The tool is quiet under `EMIT_VERBOSITY=quiet` and detailed under `verbose`.
