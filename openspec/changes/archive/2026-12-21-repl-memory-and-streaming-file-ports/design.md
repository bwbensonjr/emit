# Design

## Context

See `proposal.md` ("Why") for the symptoms. The two halves share no code, so each has its own
context.

### The REPL's memory goes to page-granular JIT segments (#288)

Every form at the prompt becomes its own LLVM module. `handle_form_result` passes it to `add_ir`
(`src/emit.cpp:577`), which calls `LLJIT::addIRModule` with no resource tracker. The JIT is built
in `create_emit_jit` (`src/emit.cpp:2496`) with LLVM's defaults, so objects are linked by JITLink
and placed by `jitlink::InProcessMemoryManager`. That manager lays out each allocation with
`BasicLayout::getContiguousPageBasedLayoutSizes`, which rounds every segment up to whole pages.

A measurement for this proposal checked #288's hypotheses. It fed one-line forms to
`build/emit` 0.24.0 on macOS arm64 (Apple M3, 16 KB pages, LLVM 23.1.4), held standard input open,
and ran `vmmap` on the live process:

| session | resident | `VM_ALLOCATE` regions | 16 KB regions by protection |
|---|---:|---:|---|
| 1,000 definitions | 126 MB | 3,082 | |
| 4,000 definitions | 285 MB | 12,241 | 4,004 `r-x`, 4,004 `r--`, about 4,000 `rw-` |
| 4,000 expressions | 140 MB | | about 4,000 in total |

Between 1,000 and 4,000 definitions, resident memory grew by 153.5 MB, or 51.2 KB per definition.
Mapped regions grew by 3.05 per definition. Every definition owns exactly three 16 KB pages: code
(`r-x`), read-only data (`r--`), and the data page that holds its global slot (`rw-`). That is
48 KB. An expression owns one page. Malloc zones grew by 1.4 MB in total, about 0.5 KB per
definition, which is LLVM's and ORC's bookkeeping. The libgc heap and the session index of #270
account for the remaining 2 to 3 KB. On Linux, with 4 KB pages, the same layout should cost about
12 KB per definition. The page size makes Apple silicon four times worse.

So the cost is not the code: a definition compiles to a few hundred bytes. It is the rounding.

Three facts constrain the fix:

- **One thread runs Scheme and the runtime at a time** (`runtime-allocation` spec). LLJIT runs
  with no compile threads, so linking happens on the calling thread, inside `jit_lookup` or
  `addObjectFile`. No JIT code runs while a module is being linked.
- **JIT memory is not a collector root.** Values held only in JIT globals are rooted through
  `rt_root` (`src/runtime/runtime.c:2222`). Where the JIT puts its memory therefore makes no
  difference to the collector.
- **Literals and lambdas live in the module that created them.** String, list and flonum literals
  and static closures are constant globals of the form's module (`src/emit.ss`, "static immutable
  literals" and `clo-table`). A module whose values have escaped can never be freed.

A probe for this proposal (C, `mmap` without `MAP_JIT`) checked that macOS arm64 lets a page that
already holds executed code go back to `rw-`, take more code, return to `r-x`, and run both the
old and the new code. Linux allows the same.

### File ports read the whole file because the port model once required it (#289)

Design D2 of `scheme-io-library` (`openspec/changes/archive/2026-08-02-scheme-io-library/design.md`)
made an input port a string plus a cursor. `open-input-file` calls `%read-file`
(`rt_read_file`, `src/runtime/runtime.c:1834`). That function reads into a buffer that doubles when
full and then copies it into a new string, so peak memory is about 2.3 times the file's size.

0.24.0 (`reader-input-on-demand`, archived 2026-12-20) built the missing mechanism:

- Every reader procedure asks `rd-more` for more input at the end of its text. The reader is
  correct for any split of the input; `test/reader-refill-tests.ss` checks every two-piece split
  and one-character pieces.
- An input port whose slot 4 holds a procedure is a port with a source (`%port-more`,
  `src/prelude.scm:2534`). `read-char`, `peek-char`, `read-line`, `read-string` and `read` all
  refill through it.
- The runtime keeps one stdin buffer (`stdin_buf`). It holds bytes with spare capacity, a shared
  codepoint index, and immutable **views**, which are string headers over a prefix of the bytes
  (`stdin_append`, `stdin_view`, `rt_stdin_drop`). `%port-compact!` drops consumed text between
  operations.

Only standard input uses this today. That design named streaming file ports as a non-goal and
noted that "the same buffer could serve files later". This change does that.

Binary input ports are simpler. They came from D7 of `r7rs-small-alignment`. Slot 2 holds a
bytevector, slot 3 the cursor, and slot 4 is `#t` for a bytevector port or `#f` for a file. No
input operation reads slot 4. `read-u8`, `peek-u8`, `read-bytevector` and `read-bytevector!`
(`src/prelude.scm:2786`) test the end with `%byte-at-eof?`, and none of them uses the reader.
`u8-ready?` always answers `#t`. `open-binary-input-file` calls `%read-file-bytes`
(`rt_read_file_bytes`), which has the same doubling-and-copy as `rt_read_file`. A bytevector is
a header holding a length and a pointer to its bytes (`HDR_BYTEVECTOR`), so a header over a prefix
of a shared buffer is a valid bytevector, just as a string view is a valid string.

Constraints from the existing code:

- **`load` indexes the whole text.** `%load-form-start` turns the source off (`rd-set-more! #f`)
  and `%load-count-lines` counts line feeds by index from the start of `%port-buf`
  (`src/prelude.scm:3040`). Both assume the port's text starts at the file's first character.
- **`include` reads through `%read-file` in the compiler** (`src/include-reader.ss:86`), not
  through a port.
- **A new port record field breaks staged regeneration.** A port made by the seed's prelude has
  the old field count, and a generator-loaded library that reads a new field fails with
  `record-ref: index out of range` (the `r7rs-small-alignment` binary-ports regeneration).
- **File output ports are strong table entries and are never finalized**
  (`load-fidelity-and-port-reclamation`, D6). No input port holds a descriptor today.

## Goals / Non-Goals

**Goals:**

- Per-form REPL memory that tracks the bytes a form compiles to, on 4 KB and 16 KB page
  platforms alike. Emitted IR stays byte-identical.
- One JIT memory policy for every JIT path, so `emit run`, `emit repl` and `load` keep
  dev-to-ship fidelity.
- File input, textual and binary, whose memory depends on the read-ahead, not on the file's size.
  Results match a string port or a bytevector port exactly.
- Small files keep today's behavior and cost, including holding no descriptor after open.
- No change in compiler output for the compiler's own source, beyond the embedded prelude text.

**Non-Goals:**

- Returning JIT memory to the operating system. Code a session keeps is never freed, and freed
  ranges are reused within the session.
- Concurrency: JIT code running on one thread while another thread links.
- Streaming `load`. Its file is read whole.
- Absolute character positions in read errors from a streamed port. They count from the text the
  port still holds, as on standard input since 0.24.0.
- Reclaiming file *output* ports dropped without `close-port`.
- Binary output file ports, which hold the whole file in memory and rewrite it on every flush
  (`%flush-binary-file`). That cost is separate from #289.

## Decisions

### D1. A packing JITLink memory manager places segments in shared pages

The host gains a `jitlink::JITLinkMemoryManager` implementation, `PackingMemoryManager`, in a new
header `src/jit-memory.h` beside `src/jit-riscv64.h`. It keeps one **arena** for each memory
protection (`r-x`, `r--`, `rw-`). An arena is a list of chunks mapped from the operating system,
256 KiB each to begin with. It allocates by moving a pointer forward, with a free list for ranges
that are given back.

`allocate(G)` builds a `BasicLayout` for the link graph. For each standard-lifetime segment it
places the segment at the arena's next address, aligned to the segment's own alignment rather than
to a page, and sets its working memory to that address. It makes the pages that the new ranges
touch writable, and calls `BasicLayout::apply`. Segments with finalize lifetime go to a separate
scratch arena and are released after finalization, as `InProcessMemoryManager` does.

`finalize` runs the graph's finalize actions and keeps the matching deallocation actions. It then
gives every page the new ranges touch its arena's protection, and invalidates the instruction
cache for the code ranges. `deallocate` runs the deallocation actions and returns each range to
its arena's free list. `abandon` returns the ranges without running actions.

A definition then costs its code, its constants and its 8-byte slot, packed into pages that other
forms share.

**The arenas share one ordered reservation** (found in implementation). The chunks of all arenas
are carved from one reservation of address space, divided into slots of 256 MiB: read-only, then
read-write, then code, which is the order `InProcessMemoryManager` gives a graph's segments. Two
constraints require this. A graph's code reaches its own constants and data by PC-relative
addresses (small code model), so they must lie within 2 GiB of each other. And compact unwind on
macOS measures a graph's functions forward from the graph's Mach-O header, which JITLink places in
the read-only segment, as a 32-bit offset. A first version with independent arenas failed at form
2,255 of a session, when a new read-only chunk was mapped above the code: "delta to end of
functions exceeds 32 bits".

**Pages are restored when no in-flight segment needs them** (found in implementation). ORC can
allocate one graph, then link a second one to resolve the first graph's symbols, and finalize the
second before the first. A page shared by both must stay writable until the first is finalized,
so the manager counts in-flight segments per page.

**Why reprotecting a shared page is safe here.** Linking a new module briefly makes the arena's
last page writable. That page can hold code from earlier forms, and frames of that code can be
suspended on the stack (for example, a form that calls `load`). This is safe because:

- only one thread runs Scheme and the runtime (`runtime-allocation` spec);
- JIT code does not run while a module is being linked;
- `finalize` restores `r-x` before the host returns into any JIT code.

The probe in "Context" showed that macOS arm64 permits this without `MAP_JIT`. The host asserts
that the JIT has no compile threads, because this argument depends on it.

Alternatives considered:

- **`MapperJITLinkMemoryManager` with `InProcessMemoryMapper`** (LLVM). It reserves address space
  in slabs, so it reduces the region count. But it still lays out each allocation in whole pages,
  so resident memory would not change.
- **RuntimeDyld with `SectionMemoryManager`.** This manager reuses free space only until a block
  is finalized, then trims the block to page boundaries, so it is still about one page per
  module. RuntimeDyld is also the legacy linker, and macOS arm64 uses JITLink.
- **Batching consecutive forms into one module.** Each form must run before the next is read
  (`interactive-repl`: code at the prompt reads the input that follows its form). A batch would
  have to wait for input that has not arrived.
- **Dual mapping.** This maps the same memory twice, as a writable view and an executable view,
  and is how Julia's JIT memory manager (`src/cgmemmgr.cpp`) packs code. It is needed only when
  another thread can run JIT code during linking, or when the platform forbids reprotecting
  executable pages. Neither applies, and it needs platform code for shared memory objects and
  remapping. It stays the fallback if a supported platform refuses `r-x` to `rw-`.
- **`MAP_JIT` with `pthread_jit_write_protect_np`.** This is Apple only, and is needed only under
  the hardened runtime, which Emit's binaries do not use.
- **Freeing an expression's module after its thunk runs** (#288's second suggestion). The module
  holds the expression's literals and closure code, and `(set! g (lambda ...))` or
  `(vector-set! v 0 "lit")` lets them escape. Proving that nothing escapes is a compiler analysis.
  After packing, an expression costs hundreds of bytes, so the analysis would buy little.

### D2. Every JIT path uses the manager, and an environment switch restores the stock one

`create_emit_jit` installs the manager through `LLJITBuilder::setMemoryManagerCreator`, so
`emit repl`, `emit run`, `load` and cached native objects (`native_admit`) all use it. One policy
keeps dev-to-ship fidelity and leaves one code path to test. Native objects go through the same
`allocate` and `deallocate` as IR modules, including the `tracker->remove()` on a failed admit.

Only the memory manager is replaced: LLJIT still builds its own `ObjectLinkingLayer` over it. This
was chosen in implementation over the `setObjectLinkingLayerCreator` this design first named,
because LLVM 23's `LLJIT` ties two defaults to an unset layer creator. It switches the target
machine to PIC and the small code model only when no layer creator is set
(`LLJITBuilderState::prepareForConstruction`), and its platform setup adds the
unwind-registration plugin (`UnwindInfoRegistrationPlugin` on macOS, `EHFrameRegistrationPlugin`
elsewhere) to whatever `ObjectLinkingLayer` it finds. With the memory manager creator, the layer,
its plugins, the relocation model and the riscv64 stub installation
(`emit_riscv64::install_jit_stubs`, which casts the layer to `ObjectLinkingLayer`) are exactly
those of 0.24.0, so there are no plugin lists to compare.

LLVM 22, which the CI matrix and the container image still build with, has no
`setMemoryManagerCreator`; there the executor process control owns the memory manager. On LLVM 22
`create_emit_jit` passes the manager to `SelfExecutorProcessControl::Create` and installs that
process control with `setExecutorProcessControl`, which LLJIT would otherwise create itself with
the same arguments apart from the manager. LLJIT's default `ObjectLinkingLayer(ES)` then links
through it, and no layer creator is set, so the reasoning above holds on both versions. LLVM 23
removed the memory-manager argument of `SelfExecutorProcessControl::Create`, so the two versions
need the two calls, selected by `LLVM_VERSION_MAJOR`. The first Linux build (task 2.7) found this:
the LLVM 23 call alone did not compile with LLVM 22.

Giving LLJIT a process control has a second effect: `prepareForConstruction` then defaults
`SupportConcurrentCompilation` to true, and with it the init-helper transform layer clones every
module into a new context, through bitcode, on emit. That cost about 20% of each REPL form with
LLVM 22, on Linux and macOS alike (measurements 2.7). `create_emit_jit` therefore states
`setSupportConcurrentCompilation(false)` on every path, which is also the condition D1's
reprotection needs; the check that there are no compile threads reads the builder before LLJIT
fills in its defaults, so the setting has to be explicit for the check to mean anything.

`EMIT_JIT_MEMORY=pages` selects the stock `InProcessMemoryManager`. The paired measurement in
D3 then compares the two policies in one binary, and a user on a platform that refuses
reprotection has a way out until it is fixed. Verbose narration names the policy at startup.
At exit it reports the bytes allocated and the pages mapped for each arena, which follows the
convention in `docs/OUTPUT.md`.

### D3. REPL acceptance gates are declared before the candidate is measured

The bench script `bench/repl-rss.py` is extended from #288's reproduction. It records peak RSS for
N of 1,000, 2,000, 4,000 and 8,000 definitions and expressions, one session per process, and
adds the region histogram from `vmmap` on macOS or `/proc/PID/smaps` on Linux. The gates, on
macOS arm64 and on Linux x86_64:

- at most **8 KB per definition** and **4 KB per expression**, measured as the peak RSS
  difference between 1,000 and 8,000 forms, divided by 7,000;
- time per form within 5% of `EMIT_JIT_MEMORY=pages` in the same binary, over ten alternating
  pairs in two sessions, as `docs/PERFORMANCE-EVALUATION.md` asks;
- `emit run` of hello world and of the compiler's own self-compile within noise of 0.24.0;
- byte-identical per-form IR (the existing IR capture of `repl-incremental-session-index`).

The results go into `docs/PERFORMANCE.md` as P40.

### D4. The stdin buffer becomes a per-port input buffer

`stdin_buf`'s fields move into a struct, `inbuf`: bytes, fill, capacity, the codepoint count and
shared index, the end-of-input flag, a descriptor, a mode (text or binary), and up to three carried
bytes of an incomplete UTF-8 sequence. Binary mode keeps no codepoint index and carries no bytes
(D12). `stdin_append`, `stdin_view` and `rt_stdin_drop` become functions of an `inbuf *`.
Standard input is one static instance, and the existing `%stdin-*` primitives keep their names and
behavior, so the seed's prelude keeps working during regeneration.

A file source's `inbuf` is allocated by the collector. Scheme reaches it through a **buffer
reference**: its address, which carries the fixnum tag because it is at least 8-byte aligned.
This is the device `%port-output-storage` uses (`load-fidelity-and-port-reclamation` D6). Scheme
never interprets the value, and the conservative collector keeps the `inbuf` alive through it.

New primitives, all taking the buffer reference:

| primitive | answers |
|---|---|
| `%file-source-open path binary?` | a buffer reference for a streaming file; for a small regular file (D5), its whole contents as a string, or as a bytevector when `binary?`; or `#f` if the file cannot be opened |
| `%input-refill ref` | a new view after reading one chunk (a string, or a bytevector in binary mode), or `#f` at end of input |
| `%input-drop ref k` | a view without the first `k` characters, or bytes in binary mode |
| `%input-ready? ref` | whether a refill would return without waiting |
| `%input-close ref` | closes the descriptor and marks end of input |

Alternative: generalize the existing stdin primitives in place to take a port. This was rejected
because during regeneration the seed's baked prelude calls them with their current arguments.

### D5. `open-input-file` reads a small regular file whole and streams everything else

`%file-source-open` calls `open` and `fstat`. A regular file of at most 64 KiB (one chunk) is read
whole into a string of exactly its size, and its descriptor is closed before the call returns.
`open-input-file` then makes today's port, with no source. Any other file, larger or not regular,
keeps its descriptor in a new `inbuf` and gets a streaming port.

- **Why keep a whole-file path.** `(read (open-input-file "settings.scm"))` with no
  `close-port` is common. Today it holds no descriptor after the call, and with this path it
  still holds none. A small file is one `read` either way, so streaming it would buy nothing. The
  64 KiB limit is equal to the chunk size, so the whole-file read is the same read a stream would
  make first.
- **Why `fstat` rather than reading until a short read.** A pipe or terminal can return a short
  read and still have more input. Only a regular file's size says it is all there.
- **The threshold is a tuning value.** Task 5 times both paths for files from 4 KiB to 8 MiB. If
  reading whole is measurably faster up to a larger size, the threshold moves. The specs do not
  name it.

Alternatives: stream every file. That is one path, but every small file a program forgets to close
would then hold a descriptor, which today costs nothing. Or keep `rt_read_file` for the small path.
That was rejected because its doubling-and-copy is the 2.3x of #289. The compiler's
`include` keeps using `rt_read_file` unchanged, so the compiler's own IR does not move for this.

### D6. A refill reads one chunk with `read(2)` and appends only whole characters

`%input-refill` calls `read` for up to 64 KiB, retrying on `EINTR`. `read` returns whatever is
available, so a line written to a named pipe is delivered at once, as the stdin pipe scenario
requires. Bytes are appended up to the last complete UTF-8 sequence, and up to three trailing bytes
wait for the next refill. At end of input the carried bytes are appended as they are, so the text
equals what `open-input-string` sees for the same bytes. End of input is sticky, and it closes the
descriptor at once.

Chunks do not end at line feeds. The reader's correctness does not depend on where a refill
happens (`reader-input-on-demand` D2 and D8), and `read-line` and `read-string` already refill
until they have what they need.

The view invariants of `reader-input-on-demand` D3 carry over unchanged. Views are immutable and
never leave the port, and the trailing NUL that a later append overwrites never reaches C.

### D7. A port's source and its buffer share slot 4, so the record keeps its shape

For a port with a source, slot 4 changes from the refill procedure to a pair: the refill procedure
and the buffer reference. Standard input uses the static instance. `%port-more` answers the car of
the pair. `%port-compact!` calls `%input-drop` on the cdr for any port with a source, where today it
calls `%stdin-drop`.

Compaction is asked for at the start of every input operation, `read` included, wherever the
cursor is, and it runs when at least 4,096 characters are consumed and the unread rest, which the
drop copies, is at most an eighth of the text. Before this change a port compacted only when an
operation started at the exact end of its text, and `read` never did. That suits standard input,
which delivers a line at a time, but a file's chunks seldom end where an operation does, so a port
could keep most of its file (found by task 5.5). Operations start ever nearer the end of the text
until one starts that near, so the text stays within about eight times the longest operation and
a chunk, and the copying within an eighth of what is read. The binary side does the same in
`%byte-at-eof?`. `close-port` calls `%input-close` for an input port with a source.
`char-ready?` asks `%input-ready?` instead of `%stdin-ready?`. For a regular file it answers `#t`.
Otherwise it polls the descriptor with a zero timeout, as standard input does, but without the
stdio buffer test, because file sources do not use stdio.

The record keeps its eight fields, so a port made by the seed's prelude still has the shape every
accessor expects (see "Context"). The layout comment in `src/prelude.scm` is updated. Only slot 4's
meaning changes, and every reader of slot 4 that needs updating is in the prelude: `%port-more`,
`%port-compact!`, `close-port`, `char-ready?`, and `current-input-port`'s constructor.

Alternative: a ninth record field for the buffer reference. This was rejected because of the
staged-regeneration failure described in "Context".

### D8. A descriptor is closed by `close-port`, by end of input, or by the collector

- `close-port` and end of input close the descriptor at once (D6, D7).
- A streaming `inbuf` registers a collector finalizer (`GC_register_finalizer_no_order`) that
  closes its descriptor, so an abandoned port eventually releases its file.
- When `open` fails with `EMFILE` or `ENFILE`, `%file-source-open` runs a full collection and the
  pending finalizers, then retries once. This makes the abandoned-port scenario deterministic,
  rather than dependent on when the collector next runs.

The static stdin instance has no finalizer, and closing the standard input port does not close
descriptor 0, as today.

Alternative: weak table entries with a sweep, as string output ports have. That machinery handles
reuse of handle numbers, which input buffers do not have, because a buffer reference is an address.

### D9. `load` opens its file whole

`load` opens its file through a private whole-file opener, `%open-input-file-whole`, rather than
`open-input-file`. Its line counting, its source-off form-start probe, and the file and line
locations of its read errors keep working on the file's whole text, and the `source-loading` spec
needs no change. A loaded file is source code, where streaming gains nothing. `include` is
unaffected, because it reads through the compiler (see "Context").

### D10. New primitives land in a staged regeneration, after the host change

The JIT manager (D1 to D3) is native host C++. It reaches binaries through plain `make` and does
not require `make regen`. It lands and is measured first.

The file-port work edits compiler inputs (`src/prelude.scm`, the runtime the seed links against,
and the generated `lib/scheme/*.sld`) and adds primitives that generated libraries call. As in
`r7rs-small-alignment` and `reader-input-on-demand` (D7 there), it takes staged passes, here
three:

1. **Pass A.** Register the primitives, text and binary modes alike, with
   `lib/scheme/{base,file,read,load}.sld` kept
   seed-compatible: `git diff` of those files is empty after `tools/gen-scheme-base.sh`. Then
   `make regen`.
2. **Pass B1.** Edit the prelude as D7, D9 and D12 describe, except the two openers:
   `open-input-file` and `open-binary-input-file` still read the whole file. Run
   `tools/gen-scheme-base.sh`, and then `make regen`.
3. **Pass B2.** Switch `open-input-file` and `open-binary-input-file` to `%file-source-open`
   (D5, D12). Run `tools/gen-scheme-base.sh`, and then `make regen`.

Pass B is split because of how regeneration stages the libraries. During regeneration the seed's
baked `(emit internal)` and `(scheme base)` are combined with the `file.sld`, `read.sld` and
`load.sld` on disk, and the generator reads `src/prelude.scm`, which is larger than 64 KiB, through
`open-input-file`. With one pass, a new on-disk `open-input-file` would make a streaming port whose
slot 4 is a pair, and the seed's baked `%port-more`, which accepts only a procedure, would answer
`#f`: the generator would see the first 64 KiB of the prelude as the whole file. After pass B1 the
seed's baked libraries know the pair shape and export `%file-source`, so pass B2's openers meet
accessors that understand them.

Every prelude edit of a pass, including its comments, is finished before that pass regenerates,
because the prelude is embedded verbatim and any edit invalidates `bootstrap/`.

### D11. File-port acceptance gates

The gates are the `io-ports` and `binary-io` scenarios, plus:

- reading a file whole by `read-line`, for sizes from 64 KiB to 256 MB, takes no longer than
  0.24.0's whole-file read, which pays for the 2.3x copy, over ten alternating pairs;
- reading a binary file whole by `(read-bytevector 4096)`, over the same sizes, takes no longer
  than 0.24.0, under the same pairing;
- the size of a hello-world `emit build` executable grows by at most 1 KiB over 0.24.0;
- `test/reader-refill-tests.ss` is extended with a file source that refills at chunk boundaries
  splitting 2-, 3- and 4-byte characters.

The results go into `docs/PERFORMANCE.md` as P41.

### D12. Binary file input uses the same buffer in byte mode

`open-binary-input-file` calls `%file-source-open` with `binary?` true. As in D5, a regular file of
at most 64 KiB comes back whole, as a bytevector of exactly its size, and the port is today's
bytevector port. Any other file gets a streaming binary port, with the `(refill . buffer)` pair
in slot 4 as D7 describes.

The buffer in byte mode reads the same 64 KiB chunks with `read(2)` (D6), but it decodes nothing:
no codepoint index and no carried bytes. A view is a bytevector header over a prefix of the
buffer's bytes, and positions and drops count bytes. Descriptors close as D8 describes.

The prelude changes are local to the five procedures:

- `%byte-at-eof?` first compacts as `%port-compact!` does (D7), then answers `#f` while the
  cursor is inside the view. At the end, it asks the source for more.
- `read-u8` and `peek-u8` read the latest view after `%byte-at-eof?`.
- `read-bytevector` and `read-bytevector!` refill until they hold the bytes asked for or reach
  end of input. A result stays short only at end of input (`binary-io` spec).
- `u8-ready?` answers `#t` for a bytevector port or a whole-read file, and asks `%input-ready?`
  for a streaming one.

A view must never escape, because a bytevector is mutable and the next refill writes past the
view's end into the same bytes. It does not escape: `read-bytevector` and `read-bytevector!` copy
out of the view, and `read-u8` and `peek-u8` return a single byte.

Alternative: a separate binary buffer type in the runtime. This was rejected because it would be
a second copy of the chunk reading, compaction, readiness and descriptor code. Only decoding
differs between the two modes, and a mode flag covers it.

## Risks / Trade-offs

- **A platform refuses to make an executable page writable again** (for example SELinux
  `execmod`-style policy or a hardened runtime) → the first link that reuses a page fails with a
  JITLink error naming the protection change. `EMIT_JIT_MEMORY=pages` restores the stock
  manager. Dual mapping (D1) is the documented fallback design. Linux x86_64, Linux arm64 and
  riscv64 are tested, as well as macOS arm64.
- **A future change adds JIT compile threads, or runs Scheme on a second thread** → reprotecting a
  live page would race with execution. The host asserts that there are no compile threads, and D1
  records the invariant.
- **Unwind or debug registration assumes page-aligned allocations** → JITLink registers unwind
  information by address range through its plugins, which are independent of the memory manager.
  The REPL's error and escape tests cover frames in packed code.
- **Fragmentation from freed ranges** → ranges are freed only by failed native admits, so the free
  list stays short. A first-fit list is enough. Alignment padding was the exception found in
  task 2.7: recorded as free ranges, the gaps were smaller than any later request and added one
  entry per form, which the first-fit walk stepped over on every allocation. Padding and
  remnants under 64 bytes are not recorded, and the arena check bounds the list.
- **Streaming ports hold descriptors** → closed at `close-port`, at end of input, by the collector,
  and after a forced collection when `open` runs out. A program that keeps thousands of large
  files open and partly read still needs that many descriptors. This is listed as **BREAKING** in
  the changelog.
- **A chunk ends inside a multi-byte character** → bytes are carried to the next refill (D6). A
  property test splits 2-, 3- and 4-byte characters at every chunk boundary.
- **A binary view is a mutable bytevector over the port's buffer** → a view never leaves the port,
  because every binary read procedure copies or returns a single byte (D12). A test mutates what
  `read-bytevector` returned and checks that the port's later reads are unchanged.
- **A read error in a large streamed file reports an index relative to the retained text** → the
  same as standard input since 0.24.0. `load` keeps exact locations (D9). Absolute positions for
  streamed ports are a possible follow-up.
- **Text appended to a small file after open is never seen, but text appended to a large one may
  be** → the spec makes this unspecified rather than promising either behavior.

## Migration Plan

Released as 0.25.0, a minor version, because file input ports change visibly. The changelog
states:

- REPL sessions use a fraction of the memory per form.
- File input ports, textual and binary, read on demand, and a large file no longer has to fit in
  memory.
- **BREAKING:** a streaming port holds a descriptor until it is closed, read to the end, or
  collected.
- `EMIT_JIT_MEMORY=pages` restores the previous JIT memory layout.

Rollback is a revert of either half. No persisted format, cache key or artifact depends on JIT
memory placement: cached native objects are relocatable, and their identity does not include the
memory manager.

## Open Questions

- **The whole-file threshold** (D5): settled at 64 KiB by task 5.5 (see `measurements.md`).
  Reading whole stays a few percent faster at every size, but past one chunk it buys that with
  memory proportional to the file; below 64 KiB a stream's per-open costs make it up to 1.85
  times slower. Neither the specs nor the tasks depend on the value.
- **The arena chunk size** (D1): 256 KiB to begin with. The exit narration's per-arena page counts
  show whether a different size wastes less.
