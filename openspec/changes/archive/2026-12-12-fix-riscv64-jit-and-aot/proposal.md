# Proposal

## Why

The first run of Emit on a riscv64 host (Debian sid under QEMU user mode, LLVM 22.1.8; see
#246 and #247) found that Emit builds from the committed bootstrap IR with no changes, but
both execution paths have a defect:

- **JIT (#246).** `emit run` and `emit repl` corrupt the 9th machine argument of any Scheme
  call that crosses a JIT module boundary. `(list 0 1 2 3 4 5 6)` prints an address in its
  last position, and 12 of the 82 demos fail.
- **AOT (#247).** `emit build` compiles Scheme code for bare `rv64i`, with no
  floating-point instructions, so any program with unboxed flonum arithmetic fails to link.

Both defects come from host integration, not from the emitted IR. Before this change, Emit
was neither tested nor supported on RISC-V. Its supported hosts are aarch64 and x86-64, and
this change must not affect them.

## What Changes

- **riscv64 JIT stubs.** On riscv64 hosts only, the JIT hosts (`src/emit.cpp` and
  `src/run-boot.cpp`) install a JITLink plugin. It gives calls to symbols outside the
  current module a jump stub that uses scratch register t1 instead of t3. RISC-V `fastcc`
  never passes arguments in t0–t2, so the stub can no longer overwrite an argument.
- **riscv64 AOT target features.** On riscv64 hosts only, the `emit build` link passes the
  toolchain C compiler's default target features (the same ones `runtime.c` is compiled
  with) to link-time code generation, so Scheme code uses the F/D extensions that the
  `lp64d` ABI requires.
- **Both fixes are gated at compile time with `#if` on a riscv64 host.** On aarch64 and
  x86-64 the preprocessed host sources are unchanged, so the JIT setup and the
  `emit build` link command are the same as before.
- **No emitted-IR change.** No Scheme compiler source, `bootstrap/*.ll`, or generated
  library changes, so `make regen` is not needed and every IR byte-identity guarantee in
  `aot-codegen` and `compiler-embedding` still holds.
- **Regression coverage that runs everywhere.** New demo checks call a built-in with nine
  arguments across the `(scheme base)` boundary. `demos/run-tests.sh` gains an
  `emit build` runner, so AOT float programs are exercised on every host.
- **Repeatable riscv64 check.** `tools/riscv64-check.sh` runs the Docker/QEMU procedure
  from the investigation: it builds Emit and runs the demos through both runners. It is
  documented but not a CI gate; see the design.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `backends`: adds a requirement that JIT execution passes every register argument intact
  across a module boundary, with RISC-V as the case that motivated it and the aarch64 and
  x86-64 JIT link configuration left unchanged.
- `aot-codegen`: adds a requirement that the AOT link generates code for the toolchain's
  baseline target features, with the aarch64 and x86-64 link command left unchanged.

## Impact

- **Code:** `src/emit.cpp` (JIT construction and `link_clang`), `src/run-boot.cpp` (JIT
  construction), and a new host header with the riscv64 JITLink plugin. All new code is
  inside riscv64 preprocessor guards.
- **Tests and tools:** `demos/run-tests.sh` (new checks, an `emit build` runner, and a
  configurable timeout) and a new `tools/riscv64-check.sh`.
- **Docs:** a platform note on riscv64 status in `src/TOOLCHAIN.md`, and CHANGELOG.
- **Release:** patch bump of `VERSION`.
- **Not affected:** the emitted IR, the committed bootstrap, the native artifact cache
  format (JIT objects are unchanged; stubs are created when objects are linked), and the
  CI matrix.
- **Follow-up outside Emit:** JITLink's riscv64 PLT stub uses t3, which RISC-V `fastcc`
  uses for arguments. That is worth reporting upstream; the plugin can be removed once
  every supported LLVM includes a fix.
