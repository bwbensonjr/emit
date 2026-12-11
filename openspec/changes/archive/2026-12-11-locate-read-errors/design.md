# Design

## Context

Every reader failure becomes an error in one place, `rd-report` (`src/prelude.scm`). It
receives the source string `s`, its length, and the failure `r`, whose position is
`(rd-fail-pos (cdr r))`. It knows nothing about files. Six of its messages end in
`at index` with the position as their irritant. The others name a token and carry no
position at all. `rd-report` raises, so partition design D10 keeps it out of the substrate.
It is instead copied, as a private definition, into each member that reports
(`*reader-report-shared-with-read*` in `src/prelude-surface.scm`: `(scheme base)`,
`(scheme read)`, `(emit base)`). `%read-error` and `%raise-kinded` are copied the same way.

Source reaches the reader by three routes:

- **The compiler's whole-source read.** `read-all-from-string` (and `-ci`) wraps `rd-all`.
  The embedded compiler calls it for a program (`compile-program-text`), the host's import
  scan (`repl-source-imports*`), a library (`repl-load-library-text`,
  `repl-library-identity`, `repl-library-exports-text`), and `include`/`include-ci`
  (`src/include-reader.ss`). The file is known on all of these: the host sets the source
  home before each compile (`set_source_home` in `src/emit.cpp`), and
  `source-location-file` (`src/core.ss`) turns it into the name 0.20.0 already uses in
  context lines (`<stdin>` for standard input). The include reader resolves its own path.
- **`load`.** It reads each form with `read` on a file port, so a failure goes through
  `rd-report` with no file. `%load-reraise` then adds `load: PATH: `.
- **A program's own reads**: `read`, `read-from-string`, string ports. These have no file,
  and the spec keeps their text.

The `while evaluating the top-level form` line comes from `rt_current_form_*`
(`src/runtime/runtime.c`), which each form's `%form-location` marker sets. Nothing clears it
between `load`'s forms, so a read failure reports the form that ran last. The marker takes
only literal operands (`src/emit.ss`, `primcall %form-location (const ,file) (const ,line)`).

The archived `add-static-error-context` change is the prior art for locations. This change
uses its file naming (`source-location-file`) and its marker. It does not re-argue either.

## Goals / Non-Goals

**Goals:**

- One message formatter. The located and unlocated forms come out of the same `rd-report`
  arms, so they cannot disagree about wording.
- Unlocated text stays byte-identical. This includes the existing tests' substrings and the
  `read-error?` kind.
- `emit run`, `emit build`, `emit lib`, and `load` give the same located text for the same
  failure.

**Non-Goals:**

- Locating read errors in package manifests (`manifest-entries`, `repl-manifest-programs`),
  cached-artifact metadata, or the REPL prompt. The prompt has no file. A manifest gets an
  issue if wanted.
- Locating errors after reading (expansion, compile). `frontend-diagnostics` already allows
  host-specific location for those.
- Giving a program's own file ports a location. A port does not record its path, and adding
  a port field breaks seed compatibility for the partition generator (see the
  `r7rs-small-alignment` binary-ports history).

## Decisions

### D1. `rd-report` takes the file. `#f` keeps today's text.

`rd-report s n r file`. With `file` `#f`, every arm raises exactly what it raises now. With a
file, the arm raises the R7RS string form of `%read-error`, with the message
`FILE:LINE:COL: read: STEM`:

| arm | STEM (located) | irritants (located) |
|---|---|---|
| block comment, `|ident|`, list/vector/bytevector, string | the existing message without ` opened at index`, e.g. `unterminated list (` | none |
| `rd-eof`, `rd-unexpected` | the existing message without `, at index` | none |
| token arms (char name, `#` token, labels, rational, unrecognized) | the existing message | the token, as now |

Each arm states its stem once and passes either the index suffix and position or the
location prefix. The wording therefore has one source. The position used is the one the arm
already uses: the opening for an unterminated construct, and the token start for a token
error.

`LINE` is 1 plus the number of newlines in `s` before `p`. `COL` is 1 plus the number of
characters since the last newline, which is a character count because strings are
codepoint-indexed. A tab counts as one column. This is computed only on the failure path.

The location comes first, so the report is `emit: day-06.scm:204:40: read: no datum here`.
That is the GNU `program: file:line:col:` shape that editors' compilation modes parse.
*Alternative rejected:* `read: day-06.scm:204:40: no datum here`. It keeps `who` first as
the kinded raiser does, but tools then read `read` as the file name.

*Alternative rejected:* catching the unlocated condition and rewriting its message. Six
arms carry the position only as an irritant, and the token arms do not carry it at all.
Recovering it would mean re-running the reader, and rewriting would mean string surgery on
message text.

### D2. `rd-all` takes the file. `(emit base)` exports a located whole-source read.

`rd-all s ci file`. `read-all-from-string` and `-ci` pass `#f`, so their public behavior is
unchanged. Two new `(emit base)` exports pass the file through:
`(read-all-from-source text file)` and `(read-all-from-source-ci text file)`. A `#f` file
reads like the `-from-string` twin. A compiler helper in `src/core.ss`,
`(read-source-forms text)`, calls `(read-all-from-source text (source-location-file))`. It
replaces `read-all-from-string` only at the file-reading sites listed in Context. The
include reader calls the `-from-source` pair with its resolved path. REPL prompt text keeps
`read-all-from-string`, because an empty source home maps to `<stdin>` and would locate a
prompt form.

The compiler cannot call `rd-all` itself. It reaches the prelude only through the baked
libraries' exports, and `rd-all` is private to `(scheme base)` and `(emit base)`. Pass B
first assumed otherwise, because `with-prelude` prepends every prelude definition, and
stopped at the first self-compile with `expand: unbound variable rd-all`. *Alternatives
rejected:* exporting `rd-all` itself, which would publish an internal name and its
positional `ci` flag; homing the located read in the substrate, which is impossible
because it raises (partition design D10); and rewriting the unlocated message in the
compiler, which is the message surgery D1 rejects. The export costs one more staged pass
(D5). It is a small public extension beside `read-all-from-string`, which is how that
procedure and its `-ci` twin already reach the compiler.

A library's preload report already starts `emit: loading library PATH: `. The path then
appears twice. That is accepted: the host prefix says what was happening, and the located
message says where. Deduplicating would mean text-matching in `src/emit.cpp`.

### D3. `load` reads through a located port read

`read`'s body becomes `%read-port p file`, and `read` calls `(%read-port p #f)`. `load`
calls `(%read-port port path)`. `%read-port` and `rd-report` both raise, so neither can go
in the substrate. Instead they join the copy mechanism for `(scheme load)`: `%read-port` in
a new share list `((scheme read) private) ((scheme load) private)`, and `rd-report`,
`%read-error`, and `%raise-kinded` gain `((scheme load) private)`. These are stateless
copies of one definition, as the existing copies are.

`%load-reraise` adds `load: PATH: ` today. When the message already begins with `PATH:`, it
adds only `load: `. The result is `load: day.scm:204:39: read: no datum here` rather than
the path twice. The test is a prefix comparison against the exact `path` string that
`load` passed to `%read-port`, so the two cannot drift apart.

### D4. An empty-file marker clears the running form

Before each read, `load` evaluates `(%form-location "" 0)`. The runtime treats an empty file
name like `NULL`: `rt_report_context` prints the form line only when
`rt_current_form_file[0]` is non-zero. The next form's own marker then sets the real
location, so errors raised by loaded forms are reported exactly as before. A completed load
ends on its EOF read, so it also leaves no stale location.

*Alternative rejected:* `(%form-location #f 0)`. The emitter would need a null-operand case.
The seed's emitter lacks it, and it compiles the prelude in the first regeneration pass, so
this would add a bootstrap stage. A string literal already goes through
`location-file-global` unchanged. No real file has the name `""`, since
`source-location-file` maps an empty home to `<stdin>`.

*Alternative rejected:* suppressing the context line for `read` errors in the runtime. The
runtime sees only the message text, not the kind, and the stale location would still
mislead any non-read error raised later in the same form.

### D5. Staged three-pass landing

The compiler (D2) calls a new `(emit base)` export. During regeneration the seed, which is
linked from the committed `bootstrap/`, compiles compiler source against its own baked
libraries, so a call to a name the seed does not export fails in the first self-compile.
This follows the established staging (`reader-token-path`, which added
`read-all-from-string-ci`):

- **Pass A.** The prelude and surface changes (D1, D3, D4), the regenerated partition
  members, and the runtime change. The compiler still calls `read-all-from-string`.
  `make regen` converges, and `bootstrap/` carries the 3-argument `rd-all`. Load and
  `read-from-string` behavior is complete after this pass.
- **Pass A2.** The two `read-all-from-source` exports, in the prelude and `(emit base)`'s
  surface. No compiler source uses them yet. `make regen` converges, and `bootstrap/`
  exports them.
- **Pass B.** The compiler's call sites (D2) and the `src/compile.ss` Chez shims over the
  Chez reader, which ignore `file`. The Chez-hosted unit tests that supply their own reader
  stand-ins get the same shims. Then `make regen` again.

`CLAUDE.md` budgets about 5 self-compiles (around 5 minutes) per pass. Pass A measured 681 s
on this machine, converging at iteration 2. The generated `.sld` files that the seed loads
(`(scheme read)`, `(scheme file)`, `(scheme load)`) use only existing primitives and
substrate names, and pass A2 does not change them, so they stay seed-compatible.

## Risks / Trade-offs

- [The unlocated text shifts by accident while the arms are restructured] → A test pins
  every unlocated arm's message and irritants (`test/read-all-tests.ss` and an Emit-run
  case), checked before and after. `test/module-scaffold-baseline.sh` already lists the
  message fragments and will flag drift in emitted IR.
- [A site reads file text with a stale or empty source home and reports `<stdin>`] → Each
  D2 site gets a test with a real file: program, imported library, include, and `emit lib`.
- [More private copies in `(scheme load)` grow the binary of a program that imports it] →
  Only programs that import `(scheme load)` carry the copies, and the copies are small.
  `load` already pulls in the reader.
- [The prefix test in `%load-reraise` matches a non-read message that happens to begin with
  the path] → Such a message would already name the file, so dropping the repeated
  `PATH: ` loses nothing.
- [Three regeneration passes] → They are sequenced in the tasks. Passes A and A2 are each
  a coherent state that can be validated and committed on its own.
- [A new public name in `(emit base)`] → It is an extension beside `read-all-from-string`,
  documented in `docs/MODULES.md` and pinned by unit cases. Programs that do not use it
  carry none of it.
