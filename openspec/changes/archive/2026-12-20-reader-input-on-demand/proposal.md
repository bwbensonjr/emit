# Proposal: reader-input-on-demand

## Why

Every input port is one whole string plus a cursor, so the standard input port reads all of stdin
on its first read. Two defects follow:

- **#283.** A program cannot read stdin a line at a time. In the REPL, the first read from
  `(current-input-port)` takes every form the session has not read yet, and they are lost without
  a report.
- **#282.** The reader cannot wait for more input, so `emit repl` keeps a separate,
  deliberately divergent completeness scanner. That scanner rescans the whole buffer after every
  line, so an L-line form costs O(L^2): a 4,000-line `begin` piped to the prompt takes 15.8 s,
  against 2.8 s through `load`.

The grammar is not at fault. The input model is, and fixing it once fixes both issues. The REPL
then reads its forms with the same reader as `read`, `load` and the compiler. The design was
explored in `openspec/explorations/reader-input-on-demand.md`, and 0.23.3 (#270) cleared the
per-form compile cost that would otherwise hide this one.

## What Changes

- **The reader can ask for more input.** When it reaches the end of its buffer, it asks the
  port's source for more. It reports end of input only when the source has none. File and string
  ports have no source to ask, so their results are unchanged, as are the diagnostics and the
  compiler's reading of its own source.
- **The standard input port fills on demand, a line at a time.** The runtime holds the stdin
  bytes and grows them in place. `read-line`, `read-char`, `read-string`, `read` and `peek-char`
  on stdin return as soon as the input they need has arrived, under `emit run`, in `emit build`
  executables and at the prompt. `char-ready?` on stdin answers whether a read would block.
  **BREAKING (behavior):** a program that reads part of stdin no longer has the rest of stdin
  consumed behind it, and input written after its first read is now observed.
- **The REPL reads its forms from the standard input port with the reader.**
  - A form typed across lines is read incrementally, in time linear in its length.
  - Code at the prompt reads the input that follows its form, and later forms are still
    evaluated.
  - After a form, the rest of its line is consumed when it holds only whitespace or a comment, so
    `(read-line)` typed at the prompt returns the next line, as a built program would. When the
    line holds more text, that text stays for the next read: `(read-line) tail` returns `" tail"`.
  - A read error is reported and the rest of its line is skipped.
  - The prompt is printed only while the REPL waits for a form.
- **The completeness probe is deleted.** This removes the `fc-*` scanner, compiler mode 2, the
  host's per-line accumulation buffer and its codepoint-to-byte conversion, and the
  `compiler-embedding` requirement that specified the probe. **BREAKING (embedding interface):**
  mode 2 is gone. `emit repl` was its only user.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `io-ports`: input ports read their whole source at open only for files and strings. The
  standard input port reads on demand.
- `binary-io`: `char-ready?` on standard input answers whether a read would block.
- `interactive-repl`: the prompt reads forms with the reader from the standard input port. Code
  at the prompt reads the session's following input. A read error skips the rest of its line.
  Multi-line entry costs time linear in the form's length.
- `compiler-embedding`: the input-completeness probe requirement is removed.
- `core-language`: the bar-quoted identifier and unterminated-construct requirements stop naming
  the probe as a consumer. Their batch-read behavior is unchanged.
- `module-system`: the compiler's substrate import no longer names the probe's lexeme helpers.

## Impact

- **Reader:** the `rd-*` end-of-buffer tests in `src/prelude.scm`, and `%read-port`. The
  generated `lib/scheme/base.sld` and the substrate partition follow through
  `tools/gen-scheme-base.ss`.
- **Ports:** the stdin port in `src/prelude.scm`, which covers `%port-buf`, the stdin end-of-input
  test, `read-line`, `read-string`, `char-ready?` and `read-all-stdin`.
- **Runtime:** in `src/runtime/runtime.c`, a stdin buffer that grows in place, string views over
  it, a refill primitive, an installable line hook and a readiness poll.
- **Compiler:** `src/repl-core.ss` gains a mode that reads the next form and returns its text and
  fold state. It deletes the `fc-*` probe, mode 2 and the probe-fed fold handoff.
- **Host:** the `emit repl` loop in `src/emit.cpp`. The C++ line hook prints the prompt, and the
  `std::getline` accumulation and `byte_offset_of_codepoint` are removed.
- **Compiler inputs:** the reader and `src/repl-core.ss` change, so the change owes one
  `make regen`.
- **Tests:** a split-point property test for the reader. On-demand stdin cases for `emit run` and
  built executables. REPL cases for reading at the prompt, recovery and multi-line cost. The probe
  cases in `test/repl-interactive-tests.sh` keep their inputs and expected values.
- **Docs:** `docs/PRIMITIVES.md` (the port model), `docs/PERFORMANCE.md` P39, and the version:
  0.24.0, a minor bump for the behavior changes.
- **Issues:** fixes #282 and #283.
