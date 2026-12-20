# Exploration: reader input on demand (a refillable reader buffer)

Status: direction agreed 2026-12-20; not yet a change. It becomes the OpenSpec change that follows
`repl-incremental-session-index`.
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

## Open questions for the explore session

- **Where reading lives.** Does the host call the compiler for "read the next form", with the
  compiler pulling lines through the runtime? Or does the runtime own the line source and the
  compiler only parse? And where are the primary and continuation prompts printed?
- **Malformed input recovery.** Today the host drops its buffer. With a shared port, the natural
  rule is to skip the rest of the current line. Confirm it against
  `test/repl-interactive-tests.sh`.
- **Terminal behavior.** What does `(read-line)` typed at the prompt return: the rest of the
  current line, as in Chez, or the next line, as the REPL behaves today with piped input? Also
  decide how ^D and ^C behave mid-form.
- **Fold-case state.** `#!fold-case` state is per port today ("Reader state persists per port
  across read calls", `io-ports`). Confirm that the REPL's `*repl-reader-fold?*` handoff becomes
  that port state.
- **Embedding hosts.** Whether any host other than `emit repl` uses mode 2 (the probe), and what
  replaces it for them.
