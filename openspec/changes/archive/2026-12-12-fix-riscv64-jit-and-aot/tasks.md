# Tasks

## 1. Baseline and regression checks that run on every host

- [x] 1.1 Before any source edit, record the unchanged-host baseline on macOS arm64 at the
  base commit (design D3):
  - `$CXX -E -P` output, with the build's `CXXFLAGS`, for `src/emit.cpp` and
    `src/run-boot.cpp`;
  - the sha256 of each executable `emit build` delivers for the demo set;
  - the `link:` line printed at `EMIT_VERBOSITY=verbose`.

  Save these to a scratch directory outside the repo. Verify that the files exist and that
  a second capture at the same commit is identical, which proves the comparison is
  deterministic.
- [x] 1.2 In `demos/run-tests.sh`, add an `emit-build` runner (`RUNNER=emit-build`: deliver
  with `emit build`, then run the executable with stdin from `/dev/null`) and an
  `EMIT_DEMO_TIMEOUT` override, whose default stays 60 s. Add `check` lines for
  `(list 0 1 2 3 4 5 6 7 8)` and `(vector 0 1 2 3 4 5 6 7 8)` as new demo files. Verify
  that on macOS arm64 both `RUNNER=emit-run` and `RUNNER=emit-build` pass every demo.

## 2. riscv64 JIT stubs (#246)

- [x] 2.1 Add a host header, for example `src/jit-riscv64.h`. Inside
  `#if defined(__riscv) && __riscv_xlen == 64`, it implements the JITLink plugin from
  design D1: a pass at the front of `PostPrunePasses` that gives each undefined-target edge
  of kind `R_RISCV_CALL`, `R_RISCV_CALL_PLT`, or `CallRelaxable` a per-graph pointer block
  and an `auipc t1; ld t1; jr t1; nop` stub, and retargets the edge as `R_RISCV_CALL`. It
  also provides one install helper that applies the plugin to an `LLJIT` and returns an
  error if the object layer is not `ObjectLinkingLayer`. Check the stub encoding against
  `llvm-mc -triple=riscv64 -show-encoding`. Verify that the header compiles in the riscv64
  container.
- [x] 2.2 Call the helper right after constructing the JIT in `create_emit_jit`
  (`src/emit.cpp`) and in `src/run-boot.cpp`, with each call site inside the same `#if`.
  Narrate the installation at verbose level following `docs/OUTPUT.md`. Verify in the
  riscv64 container that `(list 0 1 2 3 4 5 6)` and `(vector 0 1 2 3 4 5 6 7 8)` print
  correctly under `emit run`, `emit repl`, and `build/emit-boot`, and that
  `RUNNER=emit-run EMIT_DEMO_TIMEOUT=300 demos/run-tests.sh` passes every demo, including
  the 12 that failed before.
- [x] 2.3 Verify that the native artifact cache still works on riscv64 with a cold run and
  then a warm run. Verify that the warm `emit run` hits the cache and prints the same
  values, which confirms that cached objects need no signature change (design, Migration
  Plan).

## 3. riscv64 AOT target features (#247)

- [x] 3.1 In `link_clang` (`src/emit.cpp`), inside the riscv64 `#if`, probe `tc.cc` with
  `probe_native` for its default `"target-features"` on an empty C function, and append
  `-Xlinker --plugin-opt=-mattr=<features>` to the link. If lld rejects that spelling, use
  `-Xlinker -mllvm -Xlinker -mattr=<features>` and record which form was used and why in a
  code comment. If the probe fails, stop with a message that names the probe. At verbose
  level, narrate the feature string and its source. Verify in the riscv64 container, with
  only `-fuse-ld=lld` in `clang.cfg`, that `emit build demos/mandelbrot.scm` links with no
  "Hard-float" warning and that its output is byte-identical to
  `demos/mandelbrot.expected`.
- [x] 3.2 Verify in the riscv64 container that
  `RUNNER=emit-build EMIT_DEMO_TIMEOUT=300 demos/run-tests.sh` passes every demo.

## 4. riscv64 check script and documentation

- [x] 4.1 Add `tools/riscv64-check.sh` (design D4). It builds the `linux/riscv64` Debian sid
  image with LLVM 22, libgc, and `-fuse-ld=lld` in `clang.cfg`; copies the working tree,
  including uncommitted edits, into a container; runs `make`; and runs both demo runners
  with a raised timeout. Narration goes to stderr and pass/fail counts to stdout, per
  `docs/OUTPUT.md`. The script fails clearly when Docker or riscv64 emulation is missing,
  and removes its container when it exits. Verify by running it end to end on macOS
  arm64.
- [x] 4.2 In `src/TOOLCHAIN.md`, add a platform note: riscv64 Linux is verified under QEMU
  with `tools/riscv64-check.sh`, is not a CI-gated platform, needs lld as clang's default
  linker, and has a known gap, `(features)` reporting no `riscv64`. File that gap as a
  GitHub issue and link it from the note. Verify that the documented command runs as
  written.

## 5. Prove aarch64 and x86-64 are unchanged

- [x] 5.1 Repeat the 1.1 captures on macOS arm64 with the change applied. Verify that the
  `-E -P` diff for both files is empty apart from `__LINE__`-derived literals, and that
  every executable's sha256 and the `link:` line match the baseline.
- [x] 5.2 Repeat the `-E -P` comparison for x86-64 Linux, in an `linux/amd64` container or
  on the CI runner. Verify that the diff is empty apart from `__LINE__`-derived literals.
- [x] 5.3 Verify that the diff touches no file listed by
  `bash tools/compiler-inputs.sh --list`, nothing under `bootstrap/`, and no generated
  library. Then run `bash tools/test.sh full` and `bash tools/test.sh source` on macOS
  arm64, and verify that both pass with no `make regen`.

## 6. Release

- [x] 6.1 Bump `VERSION` to `0.21.1` (patch: two fixes) and add a `CHANGELOG.md` section
  covering the riscv64 JIT stub fix (`Fixes #246`), the riscv64 AOT target features
  (`Fixes #247`), the new demo runner and checks, `tools/riscv64-check.sh`, and the
  statement that aarch64 and x86-64 output is unchanged, with the evidence from group 5.
  Verify that `tools/release-handoff.sh preflight` accepts the version and changelog
  pair.
- [x] 6.2 Verify that the existing CI matrix (aarch64-darwin, x86_64-linux) passes on the
  pull request.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync the specs, archive, and open the pull
  request referencing `Fixes #246` and `Fixes #247`.
- Optionally, report the JITLink riscv64 stub/`fastcc` t3 conflict upstream to LLVM
  (design, Open Questions).
