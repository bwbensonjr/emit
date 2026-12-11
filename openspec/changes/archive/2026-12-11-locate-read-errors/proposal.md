# Proposal

## Why

A syntax error in a source file gives a character index and no file or line: `emit run
day-06.scm` reports `emit: read: no datum here, at index 6274`, and so do `emit build` and
`emit lib`. Under `emit repl`, `(load "day-06.scm")` reports the same index followed by
`while evaluating the top-level form at day-06.scm:200`. That line names the last form that
ran, not the place where reading failed, so it points the reader at the wrong code (issue
#241). Release 0.20.0 (`add-static-error-context`) located runtime errors only, which left
read errors as the one common failure that still names no location.

## What Changes

- A read error in source read from a known file is reported as `FILE:LINE:COL: read:
  <message>`, with a 1-based line and column, in place of the trailing `at index N`. This
  covers the program read by `emit run`, `emit build`, and `emit lib`, a library's `.sld`
  file, a file brought in by `include` or `include-ci`, and a file read by `load`. A
  location names where the problem is: the stray delimiter, the unknown token, or the
  opening of an unterminated list, string, block comment, or `|identifier|`.
- A read error in text with no file keeps its current message byte for byte. This covers
  `read-from-string`, `read-all-from-string`, `read` on a string port or on a file port a
  program opened itself, and a form typed at the REPL prompt.
- `load` no longer leaves the previous form's location in place while it reads the next
  form, so a read error during a load has no `while evaluating the top-level form at` line.
  A completed load also stops leaving its last form's location behind for code that runs
  after it, in the same top-level form, before the next marker.
- `(emit base)` gains `read-all-from-source` and `read-all-from-source-ci`. They take the text
  and the file it came from, and report a read error with that file's location. The compiler
  reads source files through them, and a program can use them the same way.
- Minor release (0.21.0), because of the two new `(emit base)` exports. The message text of
  an uncaught read error from a source file changes. The condition kind (`read-error?`)
  does not. Neither does the message of any read that has no file.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `frontend-diagnostics`: adds a requirement that a read error in source from a known file
  names that file, line, and column on every compilation path, that text with no file
  keeps its current message, and that `(emit base)` offers the located whole-source read.
- `runtime-diagnostics`: adds a requirement that a read error during `load` reports no
  evaluating-form context line, and that a completed load leaves no stale form location.

## Impact

- `src/prelude.scm`: `rd-report` and `rd-all` take a file argument (`#f` keeps today's
  text). `load` reads through a located path and clears the form location before each
  read. The generated partition members (`lib/scheme/base.sld`, `lib/emit/base.sld`,
  `lib/scheme/read.sld`, `lib/scheme/load.sld`) are regenerated.
- `src/core.ss`, `src/repl-core.ss`, `src/include-reader.ss`: the reads of a source file's
  text go through `read-all-from-source`. `src/compile.ss` and the Chez-hosted unit tests
  supply Chez shims for it.
- `docs/MODULES.md`: the two new `(emit base)` exports.
- `src/runtime/runtime.c`: a form marker with an empty file name means "no form".
- Bootstrap: the compiler calls a new `(emit base)` export, so this lands as a staged
  three-pass regeneration: the reader and `load`, then the export, then the compiler's call
  sites.
- Tests: new cases in `test/runtime-diagnostics-tests.sh` for every path, and in
  `test/read-all-tests.ss` for the located and unlocated reader messages. Existing tests that match the
  substring `unterminated list` keep passing.
- `VERSION` 0.21.0 and a `CHANGELOG.md` section.
