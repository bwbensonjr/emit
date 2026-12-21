# Exploration: reader input on demand (a refillable reader buffer)

Status: explored 2026-12-20; captured as the OpenSpec change `reader-input-on-demand`, which
follows `repl-incremental-session-index` (released as 0.23.3).
Related: #282 (quadratic multi-line input at the prompt), #283 (the standard input port reads all
of stdin on first use), #270 and #280 (the change ahead of this one); `src/prelude.scm:1372-2330`
(the reader), `:2436-2460` (ports as a string plus a cursor); `src/repl-core.ss:1743-1900` (the
`fc-*` completeness probe); `src/emit.cpp:4000-4025` (the host's stdin drain loop).
Captured: 2026-12-20

## Sequence

Agreed 2026-12-20, after #270's profile turned up #282 and #283:

1. **`repl-incremental-session-index`** (#270 and #280), released as 0.23.3. It goes first:
   - it is planned and smaller;
   - its proof is byte-identical emitted IR, which is cleanest with no reader edits mixed in;
   - it carries the release-check fix that this change's own handoff runs.

   Its benchmark `load`s the group of prior definitions instead of piping it, so #282 cannot
   distort the per-form figures. Nothing here undoes its design: the compiler still returns to
   the host once per form so the host can JIT it, so per-form caches in the REPL state vector
   stay right after this change.
2. **This exploration, during step 1's long validation runs.** It is reading and design only,
   with no compiler-source edits, so it does not cross step 1's `make regen` barrier. Settle
   the open questions below, and evaluate the external open-source R7RS reader as a
   differential oracle: compare its read results on the corpus, but do not adopt its code.
3. **The change that follows from it** (#282 and #283), probably 0.24.0: it changes how stdin
   reads behave in a way users can see, and it removes the completeness-probe requirement in
   `compiler-embedding`. It is done in four steps, each validated before the next:
   1. **The reader reads from a refillable buffer.** Every end-of-buffer test in the `rd-*`
      functions becomes "refill, or report end of input"; the fast path stays one comparison.
      File and string ports still read their whole input at open, so nothing observable
      changes. Proof: identical data from the reader on the corpus, a byte-identical
      self-compile, and an unchanged reading time for the compiler's own source.
   2. **The standard input port fills on demand, a line at a time.** This fixes #283 for
      `emit run`, `emit build` executables and `emit repl`. Check that standalone binary size
      does not grow beyond noise.
   3. **The REPL reads its forms with the reader, from that same port.** This deletes the
      `fc-*` probe, mode 2 and the host's per-line probing, and fixes #282. The REPL and batch
      then share one reader.
   4. **Measure.** Record the result as `docs/PERFORMANCE.md` P39, and check it with
      `gen-late.py` switched back to piping the group.

   Steps 1 and 3 change compiler inputs, so the change owes one `make regen` covering both.
   Step 2 is mostly runtime and library code.
4. **Then, independent of both:** #111 (disassemble), #49 (an explore on defining libraries at
   the prompt), the codegen performance issues (#253, #257, #264), the CI issues (#266, #267),
   #256 (cache growth), and #27 (exact rationals and bignums, which starts with an exploration).

## Why not rewrite or replace the reader

The grammar is not the problem. The reader is about 950 lines and has been through ten
archived changes, from `scheme-reader` to `locate-read-errors`. In the vendored R7RS suite its
only exclusions are rational and complex literals, the deliberate #27 gap. Several things are
pinned on its exact behavior:

- diagnostics, wording and source locations;
- fold-case and `include-ci` handling;
- datum labels, `[...]` lists, and page-layout whitespace;
- the self-compile, which reads about 400 KB of compiler source into identical data.

An external reader used as a basis would have to re-derive all of that, conform to this
codebase's style and formatting, and bring its license with it. It is more useful as a second
opinion than as a starting point.

## What is wrong is the input model

An input port is one whole string plus a cursor (`src/prelude.scm:2436`). File ports read their
whole file at open, and the standard input port reads all of stdin on its first read
(`%read-all-stdin`). Two defects follow from that:

- **#283.** A program cannot read stdin a line at a time. Under `emit run`, a delayed second line
  holds back the first `read-line` until end of input; AOT executables share the port code. In
  the REPL, the first read from `(current-input-port)` takes the rest of the session's input, so
  later forms are silently lost.
- **#282.** Because the reader cannot be handed an incomplete form and wait, the REPL host keeps
  a separate completeness scanner (`fc-*`), which its own comment calls "DELIBERATELY DIVERGENT"
  from the reader. It rescans the whole buffer after every line, so an L-line form costs O(L^2):
  15.8 s for a 4,000-line `begin` piped to the prompt, against 2.8 s through `load`.

With a refillable buffer the reader's recursive descent simply waits for the next line. Nothing
is rescanned, so nothing has to be made resumable, and the mirror grammar goes away. A resumable
`fc-*` probe was considered as a fix for #282 alone. It was rejected because step 3.3 would
delete it.

## Constraints already established

- **No read-ahead.** Code at the prompt reads from the REPL's own stdin: today
  `printf '(read-line)\nhello world\n…' | emit repl` returns `"hello world"`. Whatever reads the
  session's forms must not consume input beyond the current form. That rules out fixing #282 by
  batching lines in the host.
- **Two port implementations exist:** the compiler's prelude (`src/prelude.scm:2465`) and
  `(scheme base)` (`lib/scheme/base.sld:433`). For the REPL's reader and user code to share one
  standard input stream, the refillable buffer probably has to live in the C runtime, not in a
  Scheme record on one side.
- **Small standalone executables are a design goal.** The demand-filled stdin must not pull
  anything large into `emit build` output.
- **File and string ports keep reading their whole input at open.** Streaming large files is a
  possible later use of the same buffer, not part of this change.

## Findings of the explore session (2026-12-20)

### The reader can wait without a rewrite

The reader passes the input string `s`, its length `n` and an index `i` through every `rd-*` call,
and reports failures as negative position codes. That looked like it would force a rewrite around
a buffer object. One invariant avoids it: **within one read, the buffer only grows at its end.**

```
 view A = (s1, n1):  [ (define (f x)\n                ]
 refill              [ (define (f x)\n  (+ x 1))\n     ]  = view B = (s2, n2)
                       ^ s1's characters below n1 are unchanged
```

- Any older `(s, n)` pair stays a correct view of the start of the input.
- A function that reaches `i = n` asks for more input, then continues its own loop with the new
  `s` and `n`.
- A caller still holding an older view gets back an index past its own `n`. It fails its own end
  test, asks again, and receives the newer view, which is already there, so nothing is read.
- The normal path stays one comparison. A file or string port has nothing more to fetch and takes
  the same branch as today, so its results cannot change.
- Failure positions stay absolute, because nothing is discarded during a read.
- The only multi-line constructs that build text, `rd-string` and `rd-bar`, collect characters one
  at a time. Neither takes a `substring` of an older view.

The proof of step 3.1 follows from the invariant: read each corpus input in pieces, split at every
possible point, and require the same result as a whole-string read. That property test proves
"nothing observable changes" directly. It makes an external reader unnecessary as an oracle for
this change.

### Where reading lives

```
  +------------- C runtime (one per process) --------------+
  | stdin bytes: capacity, fill; each refill a new view     |
  | refill(): line hook ? hook() : getline(stdin)           |
  +-----------------------^---------------------------------+
                          |
     scheme.base:%stdin-port (one record: view + cursor)
          ^                               ^
  compiler reading REPL forms     user code at the prompt
  (through the substrate)         (read-line, read-char, read)

  host (emit repl): installs the line hook -> prints "> ", reads one line
```

- **One stdin port record per process; the runtime owns its bytes.** The two port
  implementations named under the constraints above exist in source only: `src/prelude.scm` and
  the `lib/scheme/base.sld` generated from it. The compiler binaries link the baked
  `(scheme base)` (`module-system`, "(scheme base) is library zero for the compiler's own
  build"), and code JIT-compiled at the prompt resolves `rt_*` and `scheme.base:*` from the host
  process (`DynamicLibrarySearchGenerator::GetForCurrentProcess`, `src/emit.cpp`). `nm build/emit`
  shows one `scheme.base:%stdin-port`. So the compiler reading forms and user code reading at the
  prompt share one port record, and its cursor stays in the record's position slot as for every
  port. The runtime holds the stdin bytes, because only C can grow them in place, and it calls the
  line hook.
- **The buffer grows in linear time.** A string is a header holding byte length, codepoint
  length, a pointer to its bytes and an optional codepoint index (`rt_make_string`,
  `src/runtime/runtime.c`). A refill appends the line's bytes to one buffer with spare capacity,
  then gives the new view a fresh 5-word header over the same bytes. The old view's characters
  below its length do not change. Building each view by concatenation would bring the quadratic
  back, only with a smaller constant.
- **The host owns the line source.** A hook supplies the next line. `emit repl` installs one that
  prints `> ` while the REPL is reading a form, so a `(read-line)` waiting in user code prints no
  prompt. The default is `getline` on C `stdin`, for `emit run` and `emit build` executables. The
  hook is also where line editing would attach later.
- **The compiler reads each form and returns its text.** A new mode reads the next datum from the
  stdin port. It returns the source text the datum was read from and the fold-case state at its
  start. The host still needs text: `process_form` scans it for `library` requirements, mode 6
  merges an import from it, and a `resolve` result re-processes it. So everything from
  `process_form` on is unchanged. Mode 22 already returns an import as text in the same way.

### The open questions, answered

- **Where reading lives.** As above. The runtime owns the stdin bytes, the one `(scheme base)`
  stdin port record owns the cursor, the host owns the line source and the prompt, and the
  compiler parses.
- **Malformed input recovery.** A read error skips the rest of the line it occurred on. For a
  person typing, this is better than today, because the error appears when the bad line is
  entered instead of after the whole form. With piped input, an error inside a multi-line form
  lets the form's later lines be read as new forms, so it can produce more than one error.
  Accepted 2026-12-20, since `load` keeps its single located diagnostic for files. Chez and
  Racket both cascade further, resuming right after the bad token, and Guile abandons piped input
  altogether. No test pins today's single "malformed input" report.
- **Terminal behavior.** After a form, the REPL consumes the rest of its line when that rest is
  only whitespace or a comment. That never blocks, because the line is already buffered. So
  `(read-line)` at the prompt returns the next line, as it does today with piped input and as a
  built program would. Chez and Racket return `""` here; both were checked on 2026-12-20. The
  deciding reason is dev-to-ship fidelity. When the line holds more text, the Chez behavior
  applies unchanged: `(read-line) tail` returns `" tail"`. End of input in the middle of a form
  still ends the session. ^C handling is out of scope. The prompt stays `> ` on every line.
- **Fold-case state.** The REPL's stdin port carries the `#!fold-case` state as every port does
  (`io-ports`, "Reader state persists per port across read calls"). The new mode reports the state
  at the datum's start. That is what `compile-one-form-text` already prefixes when it re-reads
  the text, so `*repl-reader-fold?*` takes its value from the port instead of from the probe.
- **Embedding hosts.** Only `src/emit.cpp:4009` uses mode 2. Nothing in `docs/`, `lib/`, `tools/`
  or `test/` calls the probe. Its `compiler-embedding` requirement is removed, not replaced.

### Follow-ons the design brings with it

- `char-ready?` answers `#t` for every port, which is correct only while each port holds its whole
  input. The stdin port needs an honest answer: buffered characters, or a zero-timeout `poll`.
- `read-all-stdin`, used by the batch compiler entries, must take what is already buffered before
  reading to the end.
- The trailing NUL of a string is "for C-side convenience". With in-place appends, an older view's
  NUL is overwritten, so a view must never reach C as a path or a C string.
- A non-ASCII view builds its own codepoint index on first random access. A long multi-line form
  of non-ASCII text could therefore rebuild an index per line. Measure it in step 3.4 before
  doing anything about it.
- The external R7RS reader is not needed as an oracle, because the split-point property test
  proves step 3.1. It remains available as a second opinion on the grammar.
