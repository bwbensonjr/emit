# Proposal

## Why

Two memory costs grow with input size rather than with what a program keeps, and both are
tracked as performance issues.

- **#288.** `emit repl` grows by about 54 KB per definition and 17 KB per expression, and never
  gives the memory back. An 8,000-form session reaches 537 MB.
- **#289.** `open-input-file` reads the whole file at open, and peak memory is 2.3 times the file's
  size. A built executable that reads one line of a 256 MB file peaks at 578 MB. A file larger than
  about half of memory cannot be opened, and a named pipe returns nothing until its writer closes.

The causes are now known, so both can be fixed. A measurement for this proposal (`design.md`,
"Context") found that each REPL definition adds exactly three 16 KB pages: code, read-only data,
and its global slot. Each expression adds one. JITLink's default memory manager gives every
segment of every module its own pages. Since 0.24.0 the reader refills from a port's source at the
end of its text. That is the mechanism a streaming file port needs, and only standard input uses
it so far.

The two fixes share no code. They are proposed together because they share a release and one
evaluation record, and they land in one pull request to spend one round of CI. Their task groups
stay independent, so a failure in one does not block work on the other.

## What Changes

- **JIT code and data share pages across modules.** A memory manager in the host packs the
  segments of many small JIT modules into shared pages, one arena per memory protection. Every
  JIT path uses it: `emit repl`, `emit run`, `load`, and cached native objects. A definition then
  costs about its own bytes plus LLVM's bookkeeping, not three pages. Generated IR, symbol
  resolution, and redefinition semantics do not change.
- **A REPL memory benchmark and acceptance bound.** A checked-in script measures peak RSS and
  per-form growth over sessions of 1,000 to 8,000 definitions and expressions. The results are
  recorded in `docs/PERFORMANCE.md` as a new P entry.
- **File input ports read on demand, textual and binary.** `open-input-file` and
  `open-binary-input-file` read a regular file of at most 64 KiB whole at open, as today. Any
  other file is read in chunks as operations need it, through the same port source path standard
  input uses. Consumed input is dropped between operations, so memory depends on how far ahead
  the program reads, not on the file's size. `call-with-input-file` and `with-input-from-file`
  follow, because they use `open-input-file`.
- **A streaming port holds an open descriptor.** `close-port` closes it. Reaching end of input
  closes it. If a port becomes unreachable before either, the collector closes it.
  **BREAKING (minor):** whether text written to a file after it is opened is seen is now
  unspecified. Before, such text was never seen. A program that opens many large files and
  neither closes them nor reads them to the end can now run out of descriptors.
- **`load` keeps reading its file whole.** Its line counting and read-error locations index the
  file's whole text, and source files are small.
- **The runtime's stdin buffer becomes a per-port input buffer.** Standard input is one instance
  and each streaming file port has its own. A binary port's buffer works in a byte mode, without
  character decoding. The existing stdin primitives keep their names and behavior.
- **Documentation.** `docs/PRIMITIVES.md` replaces its "file ports read the whole file at open"
  limitation and its matching note on binary input. The `io-ports` spec drops the requirement that
  a file port reads its whole source.

Out of scope:

- **Freeing expression modules after their thunk runs.** A literal or closure in such a module
  can escape into a global, so freeing it needs an escape proof. Once modules share pages, an
  expression costs a few hundred bytes, which leaves little to win.
- **Binary output file ports**, which buffer the whole file in memory and rewrite it on every
  flush. That is a separate cost from #289, which is about input.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `interactive-repl`: a new requirement bounds a session's memory growth per form, independent of
  the platform's page size.
- `io-ports`: "Textual input ports over files and strings" no longer requires a file port to read
  its whole source at open. A new requirement covers on-demand file input: bounded memory,
  delivery before a pipe's writer closes, results identical to a string port, and when the
  descriptor is closed.
- `binary-io`: a new requirement covers on-demand binary file input: bounded memory, results
  identical to a bytevector port, `read-bytevector` short only at end of input, delivery before a
  pipe's writer closes, and releasing the descriptor.

## Impact

- **Host (`src/emit.cpp`).** A new `JITLinkMemoryManager` implementation, installed through
  `LLJITBuilder::setMemoryManagerCreator` in `create_emit_jit` (on LLVM 22, through the executor
  process control, which has no such creator). Native host C++ reaches
  binaries through plain `make` and needs no regeneration. The riscv64 stub installation
  (`src/jit-riscv64.h`) must keep working with the new manager.
- **Runtime (`src/runtime/runtime.c`).** `stdin_buf` becomes a per-port buffer struct. New
  primitives open, refill, drop and close a file source. A collector finalizer closes an
  abandoned descriptor. `rt_read_file` keeps serving whole-file reads and `include`.
- **Prelude (`src/prelude.scm`) and generated libraries** (`lib/scheme/base.sld`,
  `lib/scheme/file.sld`, `lib/scheme/load.sld`). `open-input-file`, `%port-compact!`,
  `char-ready?`, `close-port`, and `load`'s opener change. On the binary side,
  `open-binary-input-file`, `read-u8`, `peek-u8`, `read-bytevector`, `read-bytevector!` and
  `u8-ready?` change. These are compiler inputs, and new
  primitives used from generated libraries need a staged regeneration in three passes.
- **Executables.** The streaming port's runtime code is linked into every `emit build`
  executable. The size of a hello-world executable is checked against 0.24.0.
- **Tests.** New REPL memory and file-streaming suites, covering textual and binary ports, and
  FIFO scenarios modeled on the stdin pipe test. The existing `io-ports`, `binary-io`, `source-loading` and `interactive-repl` suites
  must pass unchanged.
- **Release.** A minor version bump (0.25.0). Issues #288 and #289 are both fixed.
