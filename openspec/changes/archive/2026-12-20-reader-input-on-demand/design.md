# Design

## Context

The motivation is in proposal.md. The investigation behind this design, with the alternatives the
explore session weighed, is in `openspec/explorations/reader-input-on-demand.md`, "Findings of the
explore session".

**The reader.** About 950 lines of `src/prelude.scm` (`rd-*`, lines 1372 to 2330), in the
substrate partition (`src/prelude-surface.scm`). Every function takes the input string `s`, its
length `n` and an index `i`. Every function tests `(< i n)` before it reads a character. Failures
come back as values (negative position codes), and only the entry points raise. Tests and three
libraries call internal functions such as `rd-token-end`, `rd-skip-ws`, `rd-intraline` and
`rd-atom` directly, so their signatures are part of what this change keeps.

**Ports.** A port is a record of 8 slots (`src/prelude.scm:2389`). An input port's slot 2 holds
its whole text, and slot 3 holds the cursor. A file port reads its file at open. The stdin port
starts with slot 2 empty, and `%port-buf` fills it from `rt_read_all_stdin` on first use.
`lib/scheme/base.sld` is generated from this source. Each compiler binary links the baked
`(scheme base)`, and code JIT-compiled at the prompt resolves `scheme.base:*` from the host
process, so there is one `scheme.base:%stdin-port` per process (`nm build/emit`).

**Strings.** A string is a 5-word header: byte length, codepoint length, a pointer to UTF-8 bytes,
and a lazily built codepoint-to-byte index for non-ASCII text (`rt_make_string`,
`src/runtime/runtime.c:1130`). The bytes carry a trailing NUL "for C-side convenience only".

**The REPL host.** `src/emit.cpp:4000` reads lines with `std::getline` into a byte buffer. After
every line it calls mode 2 (`form-complete-code`, `src/repl-core.ss:2120`) on the whole buffer,
cuts off each complete form, and hands the form's text to `process_form`. That function and its
callees need the text: they scan it for `library` requirements, merge an import from it through
mode 6, and re-process it on `resolve`. Mode 2 also hands the fold-case state to the next form
through `*repl-reader-fold?*` and `*repl-reader-next-fold?*`.

## Goals / Non-Goals

**Goals:**

- Reading cost linear in the input, at the prompt and from stdin.
- Reading files and strings unchanged in results, diagnostics and speed. The compiler emits the
  same IR for every input as 0.23.3 does.
- One reader for every path: `read`, `load`, the compiler, and the prompt.
- No growth in the size of `emit build` executables beyond noise.

**Non-Goals:**

- Streaming file ports. File and string ports keep reading their whole input at open. The same
  buffer could serve files later.
- Line editing, history, or a separate continuation prompt. The line hook (D5) is where line
  editing would attach later.
- Signal handling (^C) at the prompt.
- Recovering a single diagnostic for a malformed multi-line form at the prompt. The spec accepts
  that the form's later lines are read afresh.
- Binary input from stdin.

## Decisions

### D1. The reader refills at the end of its buffer, and older views stay valid

When a reader function reaches `i = n`, it asks for more input instead of treating `n` as the end.
If more arrives, it continues its own loop with the new string and length. If none does, it takes
the end-of-input branch it takes today.

This works without restructuring the reader because of one invariant: **during a read, the input
only grows at its end.** Every string the reader has been handed is an exact-length view of a
prefix of the input, and a later view agrees with it below its length. So:

- A caller holding an older view `(s, n)` is still correct for every index below `n`.
- When a callee consumed refilled input, it returns an index at or past the caller's `n`. The
  caller's own end test then fails, it asks for more, and it receives the view that already
  exists. No input is read.
- Positions never shift during a read, so the failure codes and the diagnostics that locate them
  are unchanged.

The only code that extracts text after a scan is where a token is cut out of the input
(`rd-token-at` and its callers). When the scan crossed a refill, it reads from the latest view
rather than the view it was handed. `rd-string` and `rd-bar` gather characters one at a time and
need nothing.

Alternatives considered:

- **Rewrite the reader over a buffer object, with `(rd-ref b i)` in place of `string-ref`.**
  This touches every line of the reader and adds an indirection to every character, on the path
  that reads the compiler's own source.
- **Re-read from the start of the form after each line.** This is the O(L^2) of #282 in the
  reader's own code instead of the probe's.
- **A resumable probe.** Rejected in the exploration: step 3 deletes the probe, so making it
  resumable would be work thrown away.

### D2. The source of more input is a reader global, set by every entry point

The end tests reach the source through one global in the substrate, `rd-more`. It holds `#f`, or a
procedure that takes the caller's `n` and returns the latest view if that view extends past `n`.
Otherwise it asks the port for more, and returns `#f` at end of input. Every entry point sets the
global at its start: `rd-all` and the string readers set it to `#f`, and `%read-port` sets it to
the port's source. A raise in the middle of a read therefore cannot leak a source into the next
read. The reader calls no Scheme code that could re-enter it: the line hook (D5) is C.

The alternative is to carry the source in the reader state `st`. That is explicit data flow, but
about a dozen lexeme functions that have no `st` today would gain a parameter, and so would their
direct callers in tests and libraries. The global keeps every signature, and with it the test
surface, unchanged. With the source set to `#f`, behavior equals today's by construction.

Every end test refills, not only those in constructs that can span lines. The runtime delivers
whole lines (D3), so a token can never span a refill. But making the result independent of where
the input happens to break is what lets the proof in D8 split inputs at every position.

### D3. The runtime holds the stdin bytes and grows them in place

`src/runtime/runtime.c` gains a stdin buffer: bytes with spare capacity, its fill, a sticky
end-of-input flag, and its codepoint count. A refill appends one line, including its line feed,
or the final text without one at end of input. It then returns a **view**: a new 5-word string
header over the same bytes, with the new lengths. A view that has outgrown the capacity gets a
new byte array; views still alive keep the old one. Growth is therefore amortized O(1) per
character, and no view's characters below its length ever change.

- **Views are immutable** (`HDR_IMMUTABLE`), and only the port holds them. Every operation
  returns a fresh substring.
- **The trailing NUL.** Appending overwrites an older view's trailing NUL. A view must never
  reach C as a C string or a path. That is safe while views stay inside the port. Task 2
  audits the `str_bytes` callers that assume the NUL.
- **The codepoint index.** A non-ASCII view would build its own codepoint index on first random
  access. One per refill makes a long non-ASCII form quadratic again. The buffer keeps one index
  and extends it as it grows, and each view points at it: a view only ever looks up codepoints
  below its own length. If the index layout (`cpidx_offset`, `runtime.c:1387`) cannot be shared
  as a prefix, the fallback is to build each view's index only past the previous view's end. A
  test pins the linear cost either way.
- **Consumed input is dropped between reads, never during one.** When an operation starts and
  the cursor is past half of a large buffer, the port asks for a view that starts at the cursor
  and resets its cursor to 0. A read in progress never sees positions shift.

### D4. The stdin port refills on demand; other ports never do

The stdin record keeps its cursor in slot 3, like every port. Slot 2 holds the latest view. Every
input operation that reaches the end of its port's text first asks the port for more:

- `read-char`, `peek-char` and the end-of-input test refill once.
- `read-line` refills until it finds a line feed or reaches end of input.
- `read-string` refills until it has k characters.
- `read` sets the reader's source (D2).

For any other port, asking for more answers `#f` at once, so file and string ports run their
current code. `char-ready?` on stdin answers `#t` when the view has unread characters or end of
input was seen. Otherwise it asks the runtime for a zero-timeout `poll` of stdin. `read-all-stdin`
returns the unread rest of the view followed by the remaining stream, which keeps the batch
compiler entries working and makes a partial read followed by `read-all-stdin` lose nothing.

The edits are in `src/prelude.scm`, and `tools/gen-scheme-base.ss` carries them into
`lib/scheme/base.sld`. `%read-port` has private copies in `(scheme read)` and `(scheme load)`
(`*read-port-shared-with-load*`), so all three get the same edit.

### D5. The host supplies lines through a hook and prints the prompt only while reading a form

The runtime reads a line through an installable hook. The default is `getline` on C `stdin`,
which is what `emit run` and `emit build` executables use. That keeps the executable's addition to
a few small functions over libc.

`emit repl` installs a hook that prints `> ` to standard error before reading, but only while a
flag is set. The host sets the flag around its call to the read mode (D6) and clears it before
running the form. So a form typed or piped at the prompt sees the prompt exactly when it is
waited for. Code reading stdin while it runs sees none. The hook reads from C `stdin`, so one
stdio buffer serves the host and the runtime. The host's `std::cin` loop and `std::string`
buffer go away.

### D6. A compiler mode reads the next form and returns its text

Mode 31, "read the next form from standard input", returns one of three results:

- **`(form TEXT . FOLD)`.** It skips leading whitespace, comments and directives through the
  port's reader state. It then records the start position and reads one datum. TEXT is the view's
  substring from that start to the datum's end. FOLD is the fold-case state at the start: the
  state after any directives in the leading whitespace, which is exactly the state a re-read of
  TEXT must begin in.
- **`(eof)`.** End of input with only whitespace before it.
- **`(error . MESSAGE)`.** The reader's diagnostic, worded as today's `read:` messages.

Two rules apply after a read:

- **The rest of the form's line.** After a form, if the view holds only whitespace or a `;`
  comment up to the next line feed, the cursor moves past that line feed. This only examines
  characters already buffered: the runtime delivers whole lines, so it never blocks.
- **Recovery after an error.** The cursor moves past the first line feed at or after the
  position where the reader failed. At end of input the session ends anyway.

The host loop becomes:

```
for (;;) {
  set prompting; r = mode 31; clear prompting
  eof -> break; error -> print it, continue
  form -> process_form(TEXT) with FOLD, unchanged from today
}
```

Mode 31 must read through the session's stdin port, not the compiler's. The `emit repl` process
holds two instances of the standard library: the one linked into the binary, which the compiler
runs on, and the one the session JITs for the code it compiles. Each instance makes its own stdin
port record, with its own cursor, over the runtime's one buffer (D3), and each has its own port
record type, so neither can adopt the other's port. Found during implementation: reading forms
through the compiler's port left the session's at the start of the input, so `(read-line)` at the
prompt read its own line. So at startup the host evaluates `(current-input-port)` in the session
and passes that record as mode 31's input (`rt_repl_set_value`). Mode 31 keeps it in the session
state. It touches the record only through `%record-ref`, `%port-more` and `%port-compact!`, none
of which checks the record type. Without the standard library the host passes text, and mode 31
uses the compiler's own port.

Mode 3 still compiles the text, so the form is read twice. The second read is of an in-memory
string and costs time linear in the form's length. It keeps the host's text-driven paths (imports,
`library` requirements, `resolve`) and the spliced-form queue exactly as they are.
`compile-one-form-text` takes FOLD from the mode-31 result instead of from mode 2's handoff.
`*repl-reader-next-fold?*`, `form-complete-code`, every `fc-*` function, mode 2,
`byte_offset_of_codepoint` and the per-line probe loop are deleted.

Alternative: return the datum and compile it directly, which reads it once. That would make the
host's import and `library` paths take a datum, or have the compiler render one. Both are larger
changes for a second read that costs microseconds.

### D7. Three implementation steps, two regenerations

The change is made in the order the exploration set:

1. The reader refills (D1, D2).
2. The stdin port and the runtime (D3, D4), with the default hook (D5).
3. The REPL reads with the reader (D5 host side, D6).

Each step is validated before the next. Steps 1 and 2 edit `src/prelude.scm` and step 3 edits
`src/repl-core.ss`, all of them compiler inputs. So `make regen` runs after step 2, which gives
native evidence for on-demand stdin before the REPL depends on it, and again after step 3. At
about 35 s each (CLAUDE.md, "Build Workflow"), two barriers cost less than a mixed one would.

In practice steps 1 and 2 took two regenerations rather than one. The prelude calls three new
primitives, which the seed must know before it can compile the prelude, and the generator
compiles `lib/scheme/read.sld` and `lib/scheme/load.sld` from disk with the seed. So the first
pass registered the primitives with `lib/` unchanged, and the second regenerated `lib/` and the
bootstrap from the new prelude (`measurements.md`, 3.4).

### D8. How each step is proven

- **Step 1.** A Chez units suite reads each input of a corpus, and checks that the result equals
  the whole-string read for every way of splitting the input into two pieces, plus a split
  before every line feed. The corpus is the reader tests' inputs, the R7RS reader cases, and
  extracts of the compiler's own source. The result compared is the datum, or the failure code
  and position. A source that delivers one piece per refill simulates the stdin port.
  Separately, the regen fixed point converges, and the batch IR identity harness
  (`openspec/changes/archive/2026-12-19-ci-time-and-large-body-compile/bench/ir-identity.sh`)
  reports no differences against 0.23.3. The time to read the compiler's own source is compared
  before and after.
- **Step 2.** The `io-ports` and `binary-io` scenarios, under `emit run` and an `emit build`
  executable. The delayed-line scenario uses a named pipe with a handshake rather than a sleep:
  the writer sends `b` only after `a` appears on the program's output, so the test cannot flake
  on timing. The size of a hello-world executable is compared against 0.23.3.
- **Step 3.** The `interactive-repl` scenarios. The existing probe cases in
  `test/repl-interactive-tests.sh` keep their inputs and expected values, and they are what
  proves multi-line entry still works. The #282 reproduction (2,000- and 4,000-line `begin`)
  is timed and recorded as `docs/PERFORMANCE.md` P39, together with a 4,000-line form that
  starts with a non-ASCII comment (D3).

## Risks / Trade-offs

- **An extraction site reads an older view after a refill**, giving a wrong token or an index
  error → the every-split-point property test of D8 exercises every such site. Nothing in the
  REPL depends on step 1 until it passes.
- **The reading fast path slows down** → the normal path is unchanged: a failed `(< i n)` test was
  already a branch, and it now calls `rd-more`. Reading the compiler's source is timed before and
  after.
- **The global `rd-more` is set by the wrong entry point, or left over after a raise** → every
  entry point sets it first. A units case raises inside a stdin read and then reads a string port,
  checking that the string port does not refill.
- **The overwritten NUL reaches C code** → views are immutable and never leave the port. Task 2
  audits the C callers that assume the NUL.
- **A long non-ASCII form is quadratic through per-view codepoint indexes** → a shared index, or
  an index built only past the previous view (D3), pinned by a timed test.
- **Programs that relied on stdin being consumed whole** now see the rest of stdin left unread.
  One example is a child process started after a partial read, which now inherits the unread
  input. This is the point of #283, and it is listed as **BREAKING** in proposal.md and the
  changelog.
- **Errors inside multi-line forms at the prompt cascade when piped** → accepted in the spec.
  `load` keeps its single located diagnostic for files.
- **A new executable dependency on `poll`** → POSIX, used only by `char-ready?` on stdin. The size
  check in D8 covers it.

## Migration Plan

Released as 0.24.0, a minor version, because stdin reads and the embedding interface change
visibly. The changelog states three things:

- Programs see stdin a line at a time.
- `(read-line)` at the prompt is unchanged, and later forms are no longer lost.
- Mode 2 is removed.

Rollback is a revert. There is no persisted format, cache or artifact that depends on the input
model.
