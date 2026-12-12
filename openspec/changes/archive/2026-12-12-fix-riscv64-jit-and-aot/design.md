# Design

## Context

Motivation is in proposal.md. Both root causes were confirmed on riscv64 (Debian sid
under QEMU user mode, LLVM 22.1.8) and against the LLVM 22 sources; #246 and #247 record
the reproductions.

**The calling convention is shared and must stay that way.** Every Scheme function uses
`fastcc i64 (self, argc, a0 … a{K-1}, ptr overflow)` (`aot-codegen` "Emit the argc +
overflow calling convention"). With the prelude, K = 8, so each call passes 11 machine
arguments. The archived `fix-high-arity-call-convention` design chose `fastcc` over
`tailcc` for arm64. It also rejected capping the positional slots and passing an `argv`
array, because both complicate the callee prologue or allocate on every call. This change
does not reopen that decision.

**Two specs rule out an emitter fix.**

- `compiler-embedding` "The embedded compiler artifact is host-agnostic and committed"
  requires the committed compiler IR to be the same bytes on every host.
- `aot-codegen` pins emitted-IR byte-identity across the AOT optimization requirements.

A target-specific choice in the emitter, such as a padding argument or a different calling
convention on riscv64, would make the emitted IR depend on the host. It would also change
the bootstrap and, unless gated, the aarch64 and x86-64 output too.

**What LLVM 22 does (read from `release/22.x`):**

- `RISCVCallingConv.cpp` `getFastCCArgGPRs`: `fastcc` passes integer arguments in
  a0–a7, then t3–t6 (X28–X31). It never uses X5–X7 (t0–t2): X5 and X6 because
  save-restore libcalls may use them, and X7 because Zicfilp uses it as the landing-pad
  label.
- `ELF_riscv.cpp`: the GOT/PLT builder gives every `R_RISCV_CALL`, `R_RISCV_CALL_PLT`, or
  `CallRelaxable` edge whose target is not defined in the graph a stub:
  `auipc t3; ld t3; jr t3; nop`. It runs in `PostPrunePasses` and is added before
  `modifyPassConfig`, so an `ObjectLinkingLayer` plugin can put a pass ahead of it.
- On aarch64, JITLink's stubs use x16/x17 (IP0/IP1), which never carry arguments. On
  x86-64 they jump through memory and use no scratch register. That is why only riscv64
  is affected.

**The AOT link.** `link_clang` (`src/emit.cpp:4228`) runs `clang -O2 -flto` over the
runtime and the units. The units have no `target-cpu` or `target-features` attributes:
`host-target-header` keeps only the `target` lines, and `emit build` units carry none.
LTO therefore compiles them for the triple's default subtarget. On aarch64 and x86-64
that default already includes hardware floating point. On riscv64 it is bare `rv64i`,
while `runtime.c` is compiled with clang's default `rv64gc` attributes and the `lp64d`
ABI.

## Goals / Non-Goals

**Goals:**

- Make both riscv64 execution paths correct without changing the emitted IR on any host.
- Leave the aarch64 and x86-64 builds provably unchanged, not merely tested: their
  preprocessed host sources, link command lines, and delivered executables must stay the
  same.
- Make riscv64 checkable on demand from a Mac or Linux workstation.

**Non-Goals:**

- Declaring riscv64 a supported platform. It becomes "verified under QEMU", with no CI
  gate, Nix platform entry, or release artifact.
- Adding `riscv64` to `rt_platform_features` / `(features)`. That gap is real but
  separate, and filing it as its own issue keeps this change's diff to the two defects.
- RV32, or riscv64 ABIs other than `lp64d`.
- Tuning AOT output on aarch64 or x86-64 by passing host target features. Doing so would
  change those executables and is a separate, measured performance change, if anyone
  wants it.
- The batch `lli` backend and the bitcode exit. `lli` links everything into one module, so
  it creates no cross-module stubs, and it uses the host's features. Neither path showed
  the defects.

## Decisions

### D1: Fix #246 with a JITLink plugin whose stubs use t1, not by changing the convention

On riscv64, each JIT host installs a JITLink `ObjectLinkingLayer` plugin. The plugin
inserts a pass at the front of `PostPrunePasses` that looks for every call edge the
built-in builder would stub: kind `R_RISCV_CALL`, `R_RISCV_CALL_PLT`, or
`CallRelaxable`, with an undefined target. For each such target, created once per graph,
the pass adds:

- a GOT-style pointer block with an `R_RISCV_64` edge to the target, and
- a 16-byte stub `auipc t1, hi; ld t1, lo(t1); jr t1; nop` with an `R_RISCV_CALL` edge to
  that pointer, which is the same edge kind the built-in builder uses for its own stub.

It then retargets the call edge to the stub as `R_RISCV_CALL`, as the built-in
`fixPLTEdge` does. The retargeted call now points at a defined symbol, so the built-in
builder skips it. GOT edges for data are left alone.

t1 is safe because `fastcc` never passes an argument in it. The C convention allows a PLT
stub to clobber it, so redirecting calls to C runtime functions through the new stub is
also correct. The plugin applies to every external call, not just Scheme ones, because the
object file does not record the callee's calling convention and no case needs telling
them apart.

The plugin is added after construction: `dyn_cast<ObjectLinkingLayer>(&JIT->getObjLinkingLayer())`
followed by `addPlugin`. If the layer is not JITLink, the host stops with a clear error
rather than silently running without the fix. This avoids replacing the layer creator and
keeps LLJIT's default memory manager and platform setup. One helper, in a header that
`src/emit.cpp` and `src/run-boot.cpp` both include, serves both JIT hosts.

Alternatives considered:

- **Pad the t3 slot with an unused argument.** This changes the emitted IR, which breaks
  the host-agnostic bootstrap requirement. Without a gate it also adds a stack store to
  every call on aarch64 and x86-64.
- **Use `ccc` on riscv64.** Same IR objection. Worse, RISC-V refuses `musttail` when
  arguments go on the stack, which would break guaranteed tail calls.
- **Use RuntimeDyld instead of JITLink.** Its riscv64 support and stub behavior are less
  well understood. It would also change the linker under the native artifact cache.
- **Patch the built-in stubs' bytes after fixup.** This depends on a private section name
  and private stub bytes. The plugin uses only public JITLink API (edge kinds from
  `JITLink/riscv.h`, `LinkGraph` block and symbol creation).
- **Fix it upstream only.** That would leave Emit broken on every LLVM release until the fix
  ships. Reporting it upstream is a follow-up; once the minimum LLVM has the fix, the
  plugin can be removed.

### D2: Fix #247 by passing the C compiler's default target features to LTO code generation

On riscv64, `link_clang` asks the toolchain C compiler (`tc.cc`) for the
`"target-features"` attribute it puts on an empty C function. This is the same probe as
`host-target-header` and uses the existing bounded `probe_native` helper. The link then
gets `-Xlinker --plugin-opt=-mattr=<features>`. `--plugin-opt=-<opt>` is the spelling that
both lld and the GNU-ld LLVMgold plugin pass to LLVM. If lld rejects it, the fallback is
`-Xlinker -mllvm -Xlinker -mattr=<features>`, which the investigation confirmed works with
lld. Functions that already carry attributes, like those in `runtime.c`, keep their own.

Features come from the C compiler, not from `sys::getHostCPUFeatures()`. The executable
then targets the same baseline as the runtime and the distribution (`rv64gc` today, or
RVA23 on distributions that move to it), not whichever extensions the build machine
happens to have, so a delivered executable still runs on other machines. If the probe
fails, `emit build` stops with a message that names the probe. It does not link without
the features, which would fail later with a less clear libcall error.

Alternatives considered:

- **Put `target-features` attributes in the emitted IR.** This breaks the host-agnostic
  committed IR and changes the output on every host.
- **Rewrite the units with the LLVM API before linking.** That is heavier: a parse and
  write per unit, for the same result.
- **Hardcode `+m,+a,+f,+d,+c`.** This goes wrong when a distribution changes its default
  profile, and it can disagree with how `runtime.c` was compiled.

### D3: Gate both fixes at compile time, and prove other hosts are unchanged

All new code, including the call sites, is inside
`#if defined(__riscv) && __riscv_xlen == 64`. Emit does not cross-compile (see the comment
at `src/runtime/runtime.c:1030`), so the build host's architecture is the target. Gating on
the preprocessor rather than at runtime makes the guarantee checkable: on aarch64 and
x86-64 the preprocessed translation units are the same as before. The new header exists
on those hosts but expands to nothing.

The unchanged-host proof has four parts, each a task:

1. **No compiler input changed.** The diff touches nothing in
   `bash tools/compiler-inputs.sh --list` or `bootstrap/`, so `make regen` is not
   involved, and `bash tools/test.sh source` passes as before.
2. **Preprocessor equivalence.** On macOS arm64, and on x86-64 Linux in CI or a container,
   `$CXX -E -P` with the build's flags gives the same output for `src/emit.cpp` and
   `src/run-boot.cpp` at the base commit and with the change, apart from `__LINE__`-derived
   literals. A small script records the diff, which is expected to be empty.
3. **Same executables.** On macOS arm64, `emit build` delivers the demo set at the base
   commit and with the change. The sha256 of each executable and the verbose `link:` line
   match.
4. **Behavior.** `bash tools/test.sh full` on macOS arm64, and the existing CI matrix
   (aarch64-darwin, x86_64-linux), pass.

### D4: Regression checks run on every host; the riscv64 run is on demand

- `demos/run-tests.sh` gains a nine-argument `list`/`vector` check, which needs no target
  to be meaningful. It also gains an `emit-build` runner (build, then execute) and an
  `EMIT_DEMO_TIMEOUT` override for slow hosts.
- `tools/riscv64-check.sh` turns the investigation into a script, following
  `docs/OUTPUT.md` (narration on stderr, results on stdout). It builds a `linux/riscv64`
  Debian sid image with LLVM 22, libgc, and lld set as clang's default linker, as
  `packaging/oci/Containerfile` does. It copies the current working tree into the
  container, runs `make`, and runs the demos through both runners.

It is not a CI gate. Under QEMU an `emit run` takes about 30 s, so the two runners together
take on the order of an hour. That is reasonable before a release, but too slow for every
pull request, and the supported matrix does not include riscv64.

## Risks / Trade-offs

- **[The plugin depends on JITLink's riscv edge kinds and its pass order.]** If a later LLVM
  renames the edge kinds or moves the builder, the plugin may fail to compile or stop
  intercepting edges. → Mitigation: the edge kinds are public (`JITLink/riscv.h`). The
  nine-argument demo check fails loudly if calls go through t3-clobbering stubs again, and
  the riscv64 script runs it.
- **[Relaxation is lost on cross-module calls.]** The built-in builder also converts these
  edges to plain `R_RISCV_CALL` and gives up relaxation on them, so behavior matches the
  current stubbed path. → No mitigation needed.
- **[The probe costs one extra C-compiler run per riscv64 `emit build`.]** Natively this is
  milliseconds. → Accept it, and narrate it in verbose output.
- **[`--plugin-opt=-mattr` behaves differently on some linkers.]** → The task checks lld
  first and falls back to the `-mllvm` form already shown to work. GNU ld without LLVMgold
  is already unsupported for LTO on Linux.
- **[The QEMU check is not real hardware.]** QEMU's memory model and its timing are not
  realistic. → The status is stated as "verified under QEMU". Real-hardware verification
  can come later with no design change.
- **[`#if` hides the riscv64 code from aarch64 and x86-64 compilers.]** A riscv64-only build
  break would not show up in the existing matrix. → The riscv64 script compiles that code.
  The plugin is small and uses only public API.

## Migration Plan

Nothing migrates. On riscv64, cached JIT objects stay valid because stubs are created when
objects are linked, not when they are compiled, so the native artifact cache signature does
not change. Rollback is reverting the commit, which touches only host C++, a test script,
docs, and the version.

## Open Questions

- Whether to report the JITLink t3 conflict upstream, and to whom: JITLink and the RISC-V
  backend share responsibility. This can be decided after the fix lands without affecting
  the plan.
