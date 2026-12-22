# Proposal

## Why

Four open issues share a root: the runtime and the JIT host spend memory or time in proportion to how much a program does, not to what it keeps, and one diagnostic loses the text it exists to show.

- **#291.** A program that calls `read` 2,000,000 times peaks at 138 MB. The leak is not in the reader. Every assignment to a library or REPL global goes through `rt_root` (`src/runtime/runtime.c`), which appends the value to an uncollectable root table that never shrinks. `read` assigns the reader's `rd-more` global twice per call, through `rd-set-more!`, so each call leaves 16 bytes in the table. The same leak hits any library global assigned in a loop. A five-line library whose exported setter is called 1,000,000 times grows the live heap by 4 MB. A same-program global does not leak, because batch compilation turns it into a local.
- **#290.** A binary output file port keeps everything written in memory and rewrites the whole file on every `flush-output-port`. Flushing as you write is quadratic (32 MB in 64 s), and not flushing costs twice the file's size in memory. A program that exits without closing the port leaves the file empty, where a textual file port keeps its data.
- **#293.** An uncaught error's report is cut at 127 bytes, the message included. A read error under `load` from a long path loses the whole message, and that already made a CI test fail on Linux (#292).
- **#295.** Since 0.25.0, `emit run` is 4 to 7% slower on some workloads (the reader corpus 0.181 s to 0.194 s, `str` 0.847 s to 0.884 s). `EMIT_JIT_MEMORY=pages` brings back the old speed, so the packing JIT memory manager from #288 is the cause. Separately, `emit run` of hello-world starts about 4 ms later than in 0.23.0 under either memory setting.

They are proposed together at the user's request, to spend one regeneration and one round of CI. The four task groups touch different code and stay independent, so a failure in one does not block the others.

## What Changes

- **A global keeps only its current value rooted.** Assigning a library or REPL global roots the new value in place of the old one, so the root table grows with the number of globals, not with the number of assignments. `read`, `read-from-string`, `load` and any user library that assigns its own globals stop leaking. Generated code still routes every global store through the runtime, so the same artifact keeps working in the REPL and in a built executable.
- **Binary output file ports write as they go.** `open-binary-output-file` opens a runtime file sink, as `open-output-file` already does. `write-u8` and `write-bytevector` hand bytes to it, a flush writes only what is new, and memory no longer grows with the file. Bytes not yet flushed reach the file at normal exit, as a textual file port's do. **BREAKING:** an open binary output port now holds a file descriptor until it is closed or the process exits. A program that keeps many binary output ports open without closing them can run out of descriptors, as it already could with textual file ports.
- **An uncaught error reports its whole message.** The message is copied in full, up to a fixed limit large enough for any path. Only the written irritants are bounded, so a cyclic or huge irritant still cannot fill the report.
- **Packed JIT memory runs as fast as page-per-module memory.** The packing manager's layout is changed so that JIT code runs within noise of `EMIT_JIT_MEMORY=pages`, while keeping #288's memory bound. The startup delay is bisected across the 0.23.x to 0.25.0 releases and fixed if it can be pinned down. If it cannot, it stays open on #295.
- **Evidence.** Each fix gets its acceptance measurement in `docs/PERFORMANCE.md` or a regression test. The `docs/PRIMITIVES.md` text on binary output ports is rewritten.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `runtime-allocation`: adds a requirement that assigning a global keeps only its current value alive, so repeated assignment does not grow the heap.
- `binary-io`: adds a requirement that a binary output file port writes incrementally, with memory independent of the file's size, and that its unflushed bytes reach the file at normal exit.
- `runtime-diagnostics`: adds a requirement that an uncaught error's report contains its whole message, however long the irritants are.
- `compiler-embedding`: adds a requirement that JIT code runs as fast under the default JIT memory policy as under `EMIT_JIT_MEMORY=pages`.

## Impact

- **Compiler and generated libraries:** `src/emit.ss` (the `global-set!` lowering and its runtime declaration), `src/prelude.scm` (binary output ports and new primitive uses), `src/parse.ss` (primitive names), and the generated `lib/scheme/{base,file}.sld`. These are compiler inputs, so the change takes staged `make regen` passes, like `repl-memory-and-streaming-file-ports` D10.
- **Runtime:** `src/runtime/runtime.c`. That means `rt_root`'s replacement, binary sink primitives over the existing port table, and the trap message buffer (`rt_trap_msg`, `err_write`, `rt_raise`, `rt_trap_deliver`).
- **Host:** `src/jit-memory.h` and `src/emit.cpp` (the packing layout, and wherever the startup delay is found). The host REPL reads `rt_trap_msg` as one string, so its size change is seen there too.
- **Docs:** `docs/PRIMITIVES.md` (binary output), `docs/PERFORMANCE.md` (new entries for the root table and the JIT layout), and `docs/performance/performance-gains.md`.
- **Compatibility:** a binary output port holds a descriptor while open (BREAKING, above). Error reports longer than 127 bytes are no longer cut. Emitted IR changes only at global stores. Pre-1.0, this takes a minor version bump.
- **Issues:** fixes #290, #291 and #293, and fixes #295 if the startup delay is fixed too. If it is not, the remaining scope stays on #295.
