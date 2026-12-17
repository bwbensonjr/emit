# Toolchain

What you need to build and use Emit. The compiler is self-hosting and ships as
committed IR under `bootstrap/`, so **`make` needs only LLVM + libgc** — it links
that IR and never runs a Scheme host.

| tool | required | example on a machine | note |
|------|----------|----------------------|------|
| LLVM **development** install | LLVM 22+ (22 and 23 maintained) | Homebrew `llvm`, apt `llvm-NN` | headers + `llvm-config`; ORC/LLJIT is linked into `build/emit` |
| libgc (Boehm) | any | 8.2.x (`pkg-config bdw-gc`) | headers `gc.h` / `gc/gc.h` |
| clang (AOT link) | recent | Apple clang 21 / apt clang 22 | a system `clang` is preferred; else the discovered LLVM one |
| Chez Scheme | **no** — verification only | 10.4.1 | explicit `units`/`reference` profiles and optional `src/compile.ss` |
| llc | — | not installed | not needed; `clang foo.ll` compiles IR directly |

`./run-all-tests.sh` (the complete native suite) and `tools/test.sh source`
(isolated source/bootstrap consistency) are Chez-free. `tools/test.sh units`
tests edited source directly under Chez; `tools/test.sh reference` checks the
independent-host fixed point and parity, including shipped stage dumps.
`./run-dev-tests.sh` aggregates source, units, and reference verification.
Explicitly requested Chez verification fails clearly if `chez` is missing;
absence never creates a passing proof. See [the CI policy](../docs/TOOLCHAIN.md).

## Toolchain discovery for the JIT/bitcode backends

The toolchain is **discovered**, not pinned to a fixed path (change:
`allow-llvm-install-flexibility`). `tools/llvm-env.sh` is the single discovery
implementation: it locates the LLVM tools via `llvm-config` (`--bindir`) and libgc via
`pkg-config bdw-gc`, and it feeds every consumer — the `Makefile` (`--print-make`
fragment), the shell drivers (they source it), and `src/compile.ss` (which shells out to
`--print-env`, since a `chez --script` cannot source the layer).

The JIT (`lli`) and bitcode (`llvm-as`, `llvm-link`, `clang`) exits use those discovered
tools; `libgc` is loaded into `lli` via `-load=<libdir>/libgc.<ext>` where `<ext>` is
`.dylib` on macOS and `.so` elsewhere. The AOT exit prefers a system `clang` on `PATH`
(keeping the macOS Apple-clang default) and otherwise uses the discovered LLVM clang.

Discovery is overridable at every step: `LLVM_CONFIG` / `EMIT_LLVM_BIN` select the LLVM
tools, `CC` selects the AOT compiler, `GC_INC` / `GC_LIB` / `GC_DYLIB` select libgc, and
`EMIT_LLVM_MIN` (default 22) sets the warn-only version floor. `require-llvm-tools` fails
with a platform-neutral message (naming the `apt`/`brew` packages and `EMIT_LLVM_BIN`) if
a needed tool is missing.

Without an explicit LLVM override, discovery first uses an unversioned `llvm-config` on
`PATH`, then tries version-suffixed commands on `PATH` from newest to oldest. Only when
neither is available does it examine known install prefixes. Executable known-prefix
candidates with a nonempty `llvm-config --version` result are ranked by that reported
version, with path order used only to break equal-version ties deterministically. Thus an
unversioned Homebrew `llvm` formula reporting LLVM 23 wins over a coexisting `llvm@22`
keg even though the latter path sorts later.

Two different LLVMs are therefore normally in play at once — a system `clang` for
the AOT link, the discovered LLVM for the JIT/bitcode exits and the ORC host. That
is deliberate, not a version skew to fix: the emitted IR uses only opaque pointers
(default since LLVM 15), `fastcc`, and `musttail`, all long-settled, so either
consumes it.

## Build and run

    make                      # build/emit -- links committed IR, LLVM only, no Chez
    build/emit run prog.scm   # compile and run in process
    build/emit repl           # interactive REPL
    build/emit build NAME     # deliver a native executable
    build/emit lib SRC        # compile one library to its .ll + .exports artifact

Every verb also takes `--dump` / `--dump-all` (stage trace to stderr) and honours
`EMIT_VERBOSITY` (see `../docs/OUTPUT.md`).

The Chez driver reaches the same core and adds the three-backend exits plus the
tree-shaking AOT ship path:

    chez --libdirs src --script src/compile.ss prog.scm -o out                    # AOT
    chez --libdirs src --script src/compile.ss prog.scm -o out --backend bitcode  # .bc + exe
    chez --libdirs src --script src/compile.ss prog.scm -o out --backend jit      # lli

Under the hood the AOT link is (paths come from discovery — `$CC`, `$GC_INC`,
`$GC_LIB`; each imported library is a separate unit module):

    $CC -O2 -flto -Wno-override-module -I$GC_INC -L$GC_LIB \
        src/runtime/runtime.c <unit>.ll ... <program>.ll -lgc -o <program>

`-O2 -flto` is the **release profile** (changes: `aot-release-profile`,
`cross-unit-direct-calls`): LTO is what lets the optimizer act across unit
boundaries, which is what makes the emitter's cross-unit direct calls worth
emitting. The JIT/REPL execution path stays unoptimized. See `../docs/PERFORMANCE.md` P5.

The 3-way equivalence harness (`demos/run-backends.sh`) runs every demo through all
three backends and asserts identical results.

## Platform note: riscv64 Linux (verified under QEMU)

The supported, CI-gated hosts are aarch64 (macOS) and x86-64 (Linux). riscv64 Linux is
**verified under QEMU user-mode emulation, not gated in CI**, and has no Nix platform
entry or release artifact (change: `fix-riscv64-jit-and-aot`). Check it on demand from a
Mac or Linux workstation with Docker:

    tools/riscv64-check.sh

The script builds a Debian sid `linux/riscv64` image with LLVM 22 and libgc, copies the
working tree (uncommitted edits included) into a fresh container, runs `make`, and runs
`demos/run-tests.sh` through both the `emit run` and `emit build` runners with a raised
timeout. It prints one `<runner> <N> passed <M> failed` line per runner on stdout. Under
emulation each `emit run` takes about 30 s, so a full check takes on the order of an hour.

On riscv64:

- **`emit build` needs lld as clang's default linker**: a `clang.cfg` holding
  `-fuse-ld=lld` beside clang, as `packaging/oci/Containerfile` sets up. GNU ld would need
  the LLVMgold plugin for `-flto`. The link gives every Scheme function the C compiler's
  default `target-cpu` and `target-features`, as on every host (below), so Scheme code
  uses the F/D extensions the `lp64d` ABI requires (#247).
- **The JIT hosts install a JITLink plugin** (`src/jit-riscv64.h`) whose cross-module call
  stubs use t1 instead of t3, because `fastcc` passes the ninth machine argument in t3
  (#246).
- **Known gap:** `(features)` reports no `riscv64` identifier
  ([#248](https://github.com/bwbensonjr/emit/issues/248)).

The JIT fix is compiled only on riscv64 (`#if defined(__riscv) && __riscv_xlen == 64`).

## Scheme units are linked for the runtime's target

On every host, `emit build` asks the toolchain C compiler which `target-cpu`,
`target-features`, and `tune-cpu` it gives an empty C function (`clang -S -emit-llvm`), and
adds them as one attribute group to every function definition in the link's temporary copies of the units.
`runtime.c` is compiled with exactly those attributes, and LLVM inlines a callee only into a
caller whose target features include the callee's, so without them link-time optimization
never inlined a runtime primitive such as `rt_car` into Scheme code (`docs/PERFORMANCE.md`
P30). `tune-cpu` is copied when the probe reports one (clang 23 on arm64 gives `apple-m5`;
Apple clang 21 gives none): without it the clang 23 inliner still reports conflicting target
features. The emitted and cached IR stay attribute-free, so they remain portable between hosts.
The stamp is textual rather than an LLVM-API rewrite because the link compiler's LLVM can be
older than the host's: Apple clang 21 rejects LLVM 23 bitcode. `EMIT_VERBOSITY=verbose`
names the CPU, the feature counts, and the time the stamp took. If the probe fails, the
link proceeds without the attributes and says so, except on riscv64, where it is an error.

## Interactive REPL: the persistent ORC/LLJIT host

The `repl` verb executes entered forms in a long-lived process built on **LLVM ORC v2 /
LLJIT** (`src/emit.cpp`, changes `interactive-repl`, `emit-cli-unification`) — which is
why the LLVM *development* install in the table above is a hard requirement, not just a
convenience for the bitcode exits.

    make                              # (or `make emit`) builds build/emit

The top-level `Makefile` owns the recipe (per-object rules for `runtime-host.o` and
`emit.o`, each also depending on the `Makefile`), so the binary is rebuilt whenever
`src/runtime/runtime.c`, `src/emit.cpp`, or the recipe changes — a stale binary would
otherwise silently lack any `rt_*` added since it was last built, breaking the prelude.
Staleness is by mtime, so a `git checkout`/`clone` that sets source mtimes behind an existing
binary may not trigger a rebuild; recover with `touch` on the source or `make clean`.

Note what is **not** a prerequisite: the committed `bootstrap/*.ll` are checked-in
*inputs*, not build products, so editing a `.ss` source does not rebuild them. Use
`make regen` for that (design D4); `test/trust-check.sh` is the CI guard that catches a
compiler edit which forgot it.

The build:

- compiles the C runtime (`src/runtime/runtime.c`) with `-DRT_NO_MAIN` so its standalone
  `main` is omitted (the host supplies its own);
- compiles `emit.cpp` against `$(llvm-config --cxxflags)`;
- links with `$(llvm-config --ldflags --libs orcjit native --system-libs)` plus `-lgc`,
  and **`-rdynamic`** so the JIT resolves `rt_*` / GC symbols from the host process via
  `DynamicLibrarySearchGenerator::GetForCurrentProcess`.

The host does **no** compilation of its own and speaks no wire protocol: it links the
compiler's own compiled IR and calls into it in process over the runtime's REPL channel
(`rt_repl_set(mode, bytes, len)` then `scheme_entry()`; the modes are enumerated at
`repl-dispatch` in `src/repl-core.ss`, change `repl-embedded-incremental`). Per entered
form it asks mode 2 whether the buffer holds a complete datum, mode 3 to compile it, then
adds the returned module to the running JIT, looks up its `@__repl_N` thunk, calls it,
and prints the value with `rt_write` (or `!<error>` on a compile/JIT failure or a trap).

This is why the REPL and the batch compiler cannot drift: they are the same core, in the
same process, reached through different modes of one entry point.

Runtime traps (e.g. arity errors) `longjmp` back to the host loop via the `rt_trap` hook
in `runtime.c`, so the session survives; when `rt_trap` is null (the standalone
executables) a trap still `exit(1)`s as before.

Drive it by piping source straight in — there is no frame generator any more:

    printf '(define (f x) (* x x))\n(f 7)\n' | build/emit repl

End-to-end host tests: `test/repl-host-tests.sh`; interactive behaviour:
`test/repl-interactive-tests.sh`.
