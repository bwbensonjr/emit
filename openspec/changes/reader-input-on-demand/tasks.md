# Tasks

## 1. Baselines and inventory (no edits)

- [x] 1.1 On the unmodified tree (0.23.3), write `measurements.md` with the revision, machine and
  toolchain. Record the medians of 3 for each of the following:
  - #282's reproduction: a `begin` of 1,000, 2,000 and 4,000 one-line definitions piped to
    `emit repl`, and the same groups through `(load ...)`;
  - the same 4,000-line form with a non-ASCII comment on its first line;
  - the time to read the assembled compiler source with `rd-all`, natively and under Chez;
  - the size of a hello-world `emit build` executable.

  Record #283's reproduction too: `printf '(read-line)\nhello world\n(+ 1 2)\n(+ 3 4)\n' | emit repl`
  prints only `"hello world"`. Verify the piped figures reproduce #282's table within noise
- [x] 1.2 Inventory the reader (`src/prelude.scm` `rd-*`, and `%read-port` with its copies in
  `lib/scheme/read.sld` and `lib/scheme/load.sld`). Record in `measurements.md`:
  - every end-of-input test;
  - every site that extracts text after a scan (design D1);
  - every entry point that must set the reader's source (D2).

  Verify the count of end tests matches a mechanical search, and that every extraction site is
  named
- [x] 1.3 Inventory the runtime for design D3. Record in `measurements.md`:
  - every `str_bytes` caller that relies on the trailing NUL;
  - whether the codepoint index behind `cpidx_offset` can be shared by views of one buffer;
  - every reader of stdin (`rt_read_all_stdin` and its callers, `std::cin` in `src/emit.cpp`).

  Verify the record says which D3 codepoint-index option applies

## 2. The reader asks for more input at the end of its buffer (design D1, D2)

- [x] 2.1 Add the units suite `reader-refill-chez` (design D8). It reads each corpus input whole,
  and again through a source that delivers it in pieces: split at every position into two pieces,
  and split before every line feed. It compares the datum, or the failure code and position.
  - The corpus is the reader tests' inputs, the vendored R7RS reader cases, and extracts of
    the compiler source.
  - Include a case that raises inside a read from the piecewise source, then reads a string port,
    and checks that the string port does not refill.
  - Register it in `tools/test-registry.json` and `test/validation-coverage-tests.py`.

  Verify it fails on the unmodified tree only because the reader has no refill hook
- [x] 2.2 Add the `rd-more` global and set it at every entry point found in 1.2. Convert every end
  test to ask for more input before taking its end-of-input branch, and make every extraction site
  read from the latest view. Verify `reader-refill-chez` passes and all units suites pass, the
  self-compile reading time under Chez is unchanged within noise, and `make format-check` is clean
- [x] 2.3 Update the reader's comments where they describe end of input as the end of the string,
  starting with the "DELIBERATELY DIVERGENT" note in `src/repl-core.ss`, which this change
  removes in group 4. Verify a search for "end of input" in `src/prelude.scm` finds no comment that
  contradicts D1

## 3. The standard input port reads on demand (design D3, D4, D5's default hook)

- [x] 3.1 In `src/runtime/runtime.c`, add the stdin buffer:
  - bytes with capacity, fill, a sticky end-of-input flag, and its codepoint count;
  - the refill primitive, which appends one line through the hook (default `getline` on C
    `stdin`) and returns an immutable view;
  - the drop-consumed primitive, the zero-timeout readiness poll, and `rt_set_stdin_line_hook`;
  - the codepoint-index treatment chosen in 1.3;
  - a `rt_read_all_stdin` that returns the unread buffer before the rest of the stream.

  Register the new primitives in `src/emit.ss` and `src/parse.ss` like `%read-all-stdin`. Verify a
  C-level test drives the buffer through views that outgrow the capacity, and checks that every
  earlier view still reads its own characters
- [x] 3.2 Make the stdin port refill on demand in `src/prelude.scm`, covering `%port-buf`, the
  end-of-input test, `read-char`, `peek-char`, `read-line`, `read-string`, `char-ready?`, and the
  `read` source of D2. Make the same change in the `%read-port` copies in `lib/scheme/read.sld` and
  `lib/scheme/load.sld`. Regenerate `lib/scheme/base.sld` with `tools/gen-scheme-base.ss`. Verify
  `test/scheme-base-gen-check.sh` passes and all units suites pass
- [x] 3.3 Add `test/stdin-on-demand-tests.sh` for every `io-ports` and `binary-io` scenario in this
  change, under `emit run` and an `emit build` executable. Use a named pipe with a handshake for
  the delayed-line and readiness cases, never a sleep. Register it, and update the port model in
  `docs/PRIMITIVES.md`. Verify the suite fails on the unmodified tree for the delayed-line,
  partial-read and readiness cases
- [ ] 3.4 Commit the compiler-input edits of groups 2 and 3 alone, as
  `tools/compiler-inputs.sh --list` names them, and the runtime edits in their own commit. Run
  `make regen`, and commit `bootstrap/` alone. Then:
  - run units, `bash tools/test.sh full`, `bash tools/test.sh source`, and
    `test/stdin-on-demand-tests.sh`;
  - run the batch IR identity harness of design D8 against 0.23.3.

  Verify every suite passes, the harness reports no differing program, and the hello-world
  executable's size is within noise of 1.1. Record the reading time and the size in
  `measurements.md`

## 4. The REPL reads its forms with the reader (design D5 host side, D6)

- [ ] 4.1 Add mode 31 to `src/repl-core.ss`. It returns `(form TEXT . FOLD)`, `(eof)` or
  `(error . MESSAGE)`, and applies D6's rest-of-line and recovery rules. Give
  `compile-one-form-text` its fold state from the result. Delete `form-complete-code`, every
  `fc-*` function, mode 2 and `*repl-reader-next-fold?*`. Verify units pass, and a units case
  covers each D6 result and both rules
- [ ] 4.2 In `src/emit.cpp`, install the prompting line hook, replace the `std::getline` loop with
  D6's loop, and delete `byte_offset_of_codepoint` and its uses. Verify `make` builds, and that
  `test/repl-interactive-tests.sh` and `test/repl-host-tests.sh` pass unchanged, including every
  probe case
- [ ] 4.3 Add a case to `test/repl-interactive-tests.sh` for every `interactive-repl` scenario in
  this change, including the prompt count on standard error and the cascade after an error inside
  a form. Rewrite the probe-era comments there, which call the probe "deliberately divergent", to
  describe the reader. Verify the new cases fail on 0.23.3 where the behavior changes: #283's
  reproduction and the read-error cases
- [ ] 4.4 Commit the edits of 4.1 alone, run `make regen`, and commit `bootstrap/` alone. Run
  units, `bash tools/test.sh full`, `bash tools/test.sh source`, and the classified reference
  suites for the branch. Verify every suite passes and the source fingerprint matches

## 5. Measure and release

- [ ] 5.1 Repeat 1.1's measurements on the finished tree and add them to `measurements.md`. Then
  write `docs/PERFORMANCE.md` P39: the #282 table before and after, the non-ASCII form, the
  reading time and the executable size. Verify the 4,000-line piped form takes roughly twice the
  2,000-line one, not four times, and no more than about its `load` time
- [ ] 5.2 Bump `VERSION` to 0.24.0 and add its `CHANGELOG.md` section. It states three things:
  - programs read stdin a line at a time (#283);
  - multi-line entry at the prompt is linear, with the numbers (#282);
  - the **BREAKING** removal of mode 2 and the partial-stdin behavior.

  Verify `tools/release-tag.sh check HEAD` passes once committed
- [ ] 5.3 Draft the closing comments for #282 (with the before and after table) and #283. Verify
  the pull request body is set to use `Fixes #282` and `Fixes #283`

## Workflow follow-up

- When archiving, point P39's evidence link at the archived `measurements.md`.
- Finish with the `emit-finish-change` skill: preflight, spec sync, archive, commit, and pull
  request. Merging the pull request is the release approval.
