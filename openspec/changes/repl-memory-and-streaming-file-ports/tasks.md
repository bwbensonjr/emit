# Tasks

## 1. Baselines and bench scripts

- [x] 1.1 Check in `bench/repl-rss.py`, the reproduction from #288 extended to definitions and
  expressions at N = 1,000, 2,000, 4,000 and 8,000, with one session per process. It also
  captures the region histogram by protection (`vmmap -wide` on macOS, `/proc/PID/smaps` on
  Linux) from a live session whose standard input is held open. It narrates on stderr and writes
  data on stdout (`docs/OUTPUT.md`). Verify that it reproduces the `design.md` Context table on
  0.24.0 within 10%: three 16 KB pages per definition and one per expression.
- [x] 1.2 Check in the file-port bench: `bench/first-line.scm`, `bench/count-lines.scm`,
  `bench/first-bytes.scm` and `bench/sum-bytes.scm`, generators for the 256 MB fixture, a
  multi-byte fixture and an arbitrary-bytes fixture, and `bench/file-ports.sh`, which builds the
  programs with `emit build` and records wall clock and peak RSS. Verify that it reproduces
  #289's table on 0.24.0, and records the matching binary numbers.
- [x] 1.3 Record 0.24.0 baselines in `measurements.md`: macOS arm64 and Linux x86_64 for the REPL,
  and macOS arm64 for files. Include the hello-world executable size and the timing of
  `emit run` hello world and of a self-compile. Record revisions, binary hashes, the LLVM and
  libgc versions, and the commands that rebuild each input
  (`docs/PERFORMANCE-EVALUATION.md`). Verify that every number in the table has a command that
  regenerates it.

## 2. Packing JIT memory manager (#288)

- [x] 2.1 Add `src/jit-memory.h` with the per-protection arenas of design D1: chunks of 256 KiB,
  allocation by moving a pointer forward with the segment's alignment, and a first-fit free list.
  Add a scratch arena for finalize-lifetime segments. Verify with a host-side unit check, which
  allocates and frees a mix of sizes and alignments and asserts that no ranges overlap, that
  alignment is honored, and that freed ranges are reused.
- [x] 2.2 Implement `PackingMemoryManager` (`allocate`, the in-flight `finalize` and `abandon`,
  `deallocate`) over `BasicLayout`. `finalize` reprotects the touched pages and invalidates the
  instruction cache for code. Assert at JIT creation that there are no compile threads. Verify
  that `make` builds `build/emit` and that `emit run` of hello world prints its output.
- [x] 2.3 Install the manager in `create_emit_jit` through `setMemoryManagerCreator`, so that
  LLJIT keeps its own `ObjectLinkingLayer`, its unwind-registration plugin and its PIC and
  small-code-model setup (design D2, revised in implementation). Verify that a guest error
  raised through several packed REPL frames, a `guard`, an escape through `dynamic-wind`, and a
  raise from 10,000 frames deep give the same results under the packed manager and under
  `EMIT_JIT_MEMORY=pages`.
- [x] 2.4 Add `EMIT_JIT_MEMORY=pages` to select the stock manager. Add verbose narration of the
  policy at startup and, at exit, the bytes allocated and pages mapped for each arena. Document
  the variable in `docs/OUTPUT.md` or the `emit repl` usage text. Verify that `-v` output
  shows both lines and that `EMIT_JIT_MEMORY=pages` reproduces the 0.24.0 page histogram.
- [x] 2.5 Add `test/repl-memory-tests.sh` for the `interactive-repl` scenarios "Code from many
  forms still runs after it shares memory" and "Cached native libraries load alongside packed
  forms". The second includes a failed native admit, which removes its tracker. Register it in
  `tools/test-registry.json` and pin it in `test/validation-coverage-tests.py`. Verify that the
  suite passes, and that `python3 test/validation-coverage-tests.py` passes.
- [x] 2.6 Verify byte-identical per-form IR with the IR capture of
  `repl-incremental-session-index` on its transcript, and run
  `bash tools/test.sh dev --changed main` and `bash tools/test.sh full`. Verify that all are
  green, apart from the known #117 lli suites.
- [x] 2.7 Measure against design D3's gates on macOS arm64 and Linux x86_64. Peak RSS uses
  `bench/repl-rss.py`. Time per form uses ten alternating pairs against `EMIT_JIT_MEMORY=pages`
  in two sessions. `emit run` timing covers hello world and a self-compile. Verify that each gate
  passes and record the samples in `measurements.md`. If a gate fails, revise the plan
  explicitly rather than moving the gate.
- [x] 2.8 Smoke-test the riscv64 build in the Docker container: `install_jit_stubs` on the custom
  layer, the ninth-argument fastcc case of #246, and a 1,000-definition session. Verify that it
  passes and record the result in `measurements.md`.
- [x] 2.9 Add P40 to `docs/PERFORMANCE.md`, covering cause, fix, before and after, and gates. It
  links #288 and P38. Verify that `docs/PERFORMANCE.md` renders, and that P38's "out of scope"
  note points to P40.

## 3. Per-port input buffer in the runtime (#289, no behavior change)

- [x] 3.1 Move `stdin_buf` into an `inbuf` struct, and make `stdin_append`, `stdin_view`,
  `stdin_offset` and `rt_stdin_drop` functions of an `inbuf *`, with standard input as a static
  instance (design D4). Keep `rt_read_all_stdin` working. Verify that `make` and
  `test/stdin-on-demand-tests.sh`, `test/io-ports-tests.sh` and `test/repl-interactive-tests.sh`
  pass unchanged.
- [x] 3.2 Add the file-source primitives of design D4 to the runtime and to the primitive
  tables: `%file-source-open`, `%input-refill`, `%input-drop`, `%input-ready?` and
  `%input-close`, in text and binary modes. This covers the small-file whole read sized by
  `fstat` (D5), as a string or as a bytevector; `read(2)` chunks of 64 KiB with `EINTR` retry,
  carrying incomplete UTF-8 bytes in text mode only (D6, D12); bytevector views in binary mode;
  and the finalizer with the `EMFILE`/`ENFILE` collect-and-retry (D8). Verify with a C-level
  check in the style of `test/stdin-on-demand-host.c`. It covers chunk boundaries inside 2-, 3-
  and 4-byte characters, binary views over bytes that are not valid UTF-8, a FIFO short read in
  both modes, the descriptor closed at end of input, and a finalizer closing an abandoned buffer.
- [x] 3.3 Audit the `str_bytes` callers that could see a file-source view (D6), as task 2 of
  `reader-input-on-demand` did for stdin. Verify by listing each caller in `measurements.md` with
  its disposition.

## 4. Regeneration pass A: register the primitives

- [x] 4.1 With `src/prelude.scm` not yet calling the new primitives, run
  `bash tools/gen-scheme-base.sh` and confirm that `git diff lib/scheme/` is empty. Then run
  `make regen`. Verify that regen reports a fixed point, and that `bash tools/test.sh units` and
  `bash tools/test.sh source` pass.

## 5. Streaming file ports in the prelude

- [x] 5.1 Change `open-input-file` to use `%file-source-open` (design D5). Store
  `(refill . buffer-ref)` in slot 4 for a streaming port (D7). Update `%port-more`,
  `%port-compact!`, `close-port`, `char-ready?` and `current-input-port`'s constructor, and the
  layout comment. Give `load` the private `%open-input-file-whole` (D9). On the binary side
  (D12), change `open-binary-input-file`, `%byte-at-eof?`, `read-u8`, `peek-u8`,
  `read-bytevector`, `read-bytevector!` and `u8-ready?`. The two openers change in pass B2, after everything else has regenerated in
  pass B1 (design D10). Finish every prelude edit of a pass, including comments, before that
  pass regenerates. Verify with `bash tools/test.sh units`.
- [x] 5.2 Extend `test/reader-refill-tests.ss` with a file-shaped source: 64 KiB chunks, and
  boundaries placed inside 2-, 3- and 4-byte characters across the existing corpus. Verify that
  it passes under Chez.
- [x] 5.3 Run `bash tools/gen-scheme-base.sh` and then `make regen`, once for pass B1 and once
  for pass B2 (design D10). Verify that each regen reports a fixed point and that
  `test/scheme-base-gen-check.sh` passes after pass B2.
- [x] 5.4 Add `test/file-streaming-tests.sh` for the `io-ports` scenarios under `emit run` and an
  `emit build` executable. These are: first line and line count of the 256 MB fixture with the
  RSS bounds; the multi-byte equivalence with a string port; the FIFO handshake, modeled on the
  stdin pipe test; the three descriptor scenarios under `ulimit -n 256`; and `char-ready?`. Add
  the `binary-io` scenarios too: first bytes and block sum of the 256 MB fixture with the RSS
  bounds; equivalence with a bytevector port on arbitrary bytes; `read-bytevector` short only at
  end of input; the binary FIFO handshake; `close-port` under `ulimit -n 256`; and `u8-ready?`.
  Also check that mutating a bytevector returned by `read-bytevector` leaves the port's later
  reads unchanged (design Risks). Add a `load` of a file larger than 64 KiB whose last form has a
  read error, and check that the reported `FILE:LINE:COL` is exact. Register and pin the suite as
  in 2.5. Verify that the suite passes.
- [x] 5.5 Time reading whole against streaming for files from 4 KiB to 8 MiB, textual and
  binary, and settle the threshold (design D5, Open Questions). Verify by recording the samples and the chosen value in
  `measurements.md`. If the value is not 64 KiB, change it in the runtime and rerun 5.4.
- [x] 5.6 Measure against design D11's gates: whole-file `read-line` time and whole-file
  `(read-bytevector 4096)` time against 0.24.0, each over ten alternating pairs, and hello-world
  executable size growth of at most 1 KiB. Verify that each
  gate passes, and record the samples in `measurements.md`.
- [x] 5.7 Rewrite the "file ports read the whole file at open" limitation in
  `docs/PRIMITIVES.md` as "File input reads on demand". Cover the small-file whole read, when the
  descriptor is closed, unspecified appends, and `load` reading whole. Rewrite the binary-input
  note that says `open-binary-input-file` reads the whole file, so that it describes on-demand
  binary input and the same descriptor rules. Add P41 to `docs/PERFORMANCE.md`, linking #289 and
  P39. Verify that no text in `docs/` still says that `open-input-file` or
  `open-binary-input-file` reads the whole file.

## 6. Integration and release preparation

- [x] 6.1 Run the validation that the changed inputs call for: `bash tools/test.sh full`,
  `bash tools/test.sh units`, `bash tools/test.sh source`, and the classified reference suites.
  Verify that all are green, apart from the known #117 lli suites, and that
  `python3 tools/source-fingerprint.py --status` reports a match.
- [ ] 6.2 Bump `VERSION` to 0.25.0 and add a `CHANGELOG.md` section with the four points in
  design "Migration Plan", including the **BREAKING** descriptor note. Verify that
  `tools/release-handoff.sh preflight` passes.
- [x] 6.3 Run `openspec validate repl-memory-and-streaming-file-ports --strict`, and verify that
  it passes.

## Workflow follow-up

- Comment on #288 and #289 with a link to this change when implementation starts
  (`docs/PERFORMANCE-EVALUATION.md`, "Track performance follow-up").
- The single pull request says `Fixes #288` and `Fixes #289`.
- Finish with the `emit-finish-change` skill: sync the specs, archive, and run
  `tools/release-handoff.sh`.
