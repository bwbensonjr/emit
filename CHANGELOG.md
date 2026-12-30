# Changelog

## 0.27.0

### BREAKING

- At the REPL prompt, a `define` of a name you already defined now updates that definition in
  place, so procedures and macros entered earlier use the new one. Before, they kept calling the
  old definition, unlike `load`, `emit run`, and `emit build` of the same definitions. The prompt
  now gives the same answer as those paths and as Chez Scheme, Guile, and Racket. To keep an old
  version, save it as a value first, as in `(define old-f f)`, or give the new definition another
  name. Defining an imported name such as `abs` still creates your own binding, and forms entered
  before it keep the library's. Fixes #306.

### Changes

- A redefinition at the prompt no longer allocates a new global, so a session that redefines a
  procedure many times stops growing by one global per definition, and a replaced value can be
  collected. Recorded as P44 in `docs/PERFORMANCE.md`.

### Fixes

- `(define x (+ x 1))` after `(define x 1)` at the prompt reads the previous value instead of
  failing with `unbound variable %binding.0.x`. Fixes #312.
- A redefinition whose initializer raises an error keeps the previous value, instead of leaving
  the name bound to `0`. A first definition that raises still binds the name to `0` (#310).
- Two scratch files that the R7RS alignment tests write in the current directory are no longer
  tracked in the repository.

## 0.26.3

### Changes

- Standalone programs, `emit run`, and loaded libraries reuse quoted pair graphs after
  first evaluation. Incremental REPL expressions retain their existing behavior.
- The character libraries use static numeric Unicode tables, reducing emitted IR and
  initialization work. Both changes address #253.
- Fixed-arity calls through stable bindings in the same library use direct code labels.
  This reduces dispatch in Malt tensor traversal. Addresses #260.

### Fixes

- Startup reads and hashes the executable's cache identity with less CPU work. Addresses #295.

## 0.26.2

### Fixes

- CI proof reuse and its policy checks run on Python 3.15. Fixes #301.
- Release handoff reports that an unchanged `VERSION` merge produced no release. Fixes #303.
- Emit prunes older portable and native artifacts when its writable cache exceeds 256 MiB.
  Fixes #256.

## 0.26.1

### Changes

- Known non-tail calls to fixed-arity library procedures use bounded caller storage for excess
  arguments. Tail calls and other paths that need heap storage retain it. Fixes #264.
- Eligible direct self-tail loops carry a flonum accumulator as a native double. The checked
  entry and numeric fallback preserve ordinary procedure and arithmetic behavior. Fixes #257.

## 0.26.0

### BREAKING

- A binary output file port now holds an open descriptor from `open-binary-output-file` until
  `close-port` or process exit, as a textual output file port does. Before, it kept every byte in
  memory and reopened the file to rewrite it whole on each flush. A program that opens many binary
  output files and never closes them can run out of descriptors.

### Changes

- Assigning a global no longer keeps every value it ever held. Each store passed its value to a
  root table that was never trimmed, so `read`, which assigns a reader global on every call, grew
  the heap by about 16 bytes per datum, and a library setter called in a loop kept every value it
  was given. Each global now has one root entry, which a store overwrites. Reading 2,000,000 datums
  from string ports peaks at 3.4 MB instead of 133 MB, and 10,000,000 stores to a library global
  take half the time. Fixes #291.
- Binary output file ports write through to the file. A flush writes only the bytes not yet
  written, so flushing after each of 8,000 blocks of 4 KB takes 0.03 s instead of 61 s, and
  writing a 256 MB file peaks at 3.3 MB instead of 516 MB. Bytes neither flushed nor closed reach
  the file when the program ends by its last form, `exit`, or an uncaught error; before, they
  were lost. `write-u8` to a file is 17% faster. Fixes #290.
- An uncaught error's report carries its whole message, up to 4,096 bytes, followed by up to 128
  bytes of irritants. Before, the report was cut at 127 bytes, so an error from `load` of a file
  under a long path lost its line, column, and the reader's message. Fixes #293.
- Code run by `emit run` and `emit repl` calls the runtime directly again. The packing JIT memory
  manager of 0.25.0 placed code about 8.8 GiB from the runtime on macOS arm64, out of direct
  branch range, so every runtime call went through a stub; it now places code in 8 MiB regions
  within branch range. On the reader corpus `emit run -O2` takes 0.183 s, against 0.190 s on
  0.25.0, and the string benchmark 0.839 s against 0.893 s, within 2% of
  `EMIT_JIT_MEMORY=pages`. The hello-world startup delay that #295 also reports, about 4 ms since
  0.25.0, was bisected but not fixed, and this release adds about 1.4 ms more of the same kind;
  it stays open on #295.

## 0.25.0

### BREAKING

- A file input port, textual or binary, now holds an open descriptor while it reads a file larger
  than 64 KiB, or any file that is not a regular file. The descriptor is released when the port
  is closed with `close-port`, when it is read to the end of input, or when the collector finds
  the port unreachable. A program that opens many large files and keeps every port reachable
  without closing it can run out of descriptors; a regular file of at most 64 KiB is still read
  whole at open and holds none, as before.

### Changes

- `emit repl` uses a fraction of the memory per form. Each definition took three whole pages of
  JIT memory, so a session grew about 55 KB per definition; segments from successive forms now
  share pages through a packing JIT memory manager. On macOS arm64, 8,000 definitions peak at
  157 MB instead of 534 MB, 6.8 KB per definition, and 8,000 expressions at 109 MB instead of
  240 MB; Linux, which rounded less, goes from 17 to 19 KB per definition to 7 to 8 KB.
  `EMIT_JIT_MEMORY=pages` restores the previous layout, and `EMIT_VERBOSITY=verbose`
  reports the JIT memory in use at exit. Fixes #288.
- `open-input-file` and `open-binary-input-file` read on demand, so a large file no longer has to
  fit in memory and a named pipe delivers each line or block as its writer sends it. Counting the
  lines of a 256 MB file peaks at 9.7 MB instead of 994 MB, summing its bytes in blocks at 3.6 MB
  instead of 977 MB, and reading a whole file is no slower. `read-bytevector` and
  `read-bytevector!` are still short only at end of input. `load` still reads its file whole.
  Fixes #289.
- `read` lets a port drop the text it has consumed, as the other input operations do, so a
  program that reads standard input with `read` no longer keeps all of it.

## 0.24.0

### BREAKING

- The embedded compiler's mode 2, the REPL's input-completeness probe, is removed, with
  `form-complete-code` and its scanner. A host that drove the compiler through mode 2 must read
  forms with mode 31, which reads the next form from standard input and returns
  `(form TEXT . FOLD)`, `(eof)`, or `(error . MESSAGE)`.
- Standard input is read a line at a time as a program asks for it, instead of to end of input
  at the first read. A program that reads part of stdin leaves the rest unread, and an
  interactive program gets each line as it is typed rather than waiting for ^D.
  `read-all-stdin` after a partial read returns the unread rest. `char-ready?` on stdin answers
  whether a read would wait. File ports still read the whole file at open.
- A read error at the REPL prompt reports the reader's own diagnostic, such as
  `error: read: no datum here, at index 0`, instead of `error: malformed input`, and the session
  continues with the next line.

### Changes

- Code run at the REPL prompt reads the input that follows its form. `(read-line)` returns the
  next line, and the forms after that line are still read and evaluated; before, the first read
  took all the remaining input, so later forms were lost without a report. When only whitespace
  or a comment follows a form on its line, the rest of the line goes with the form. The prompt is
  printed only while the REPL waits for a form. Fixes #283.
- A form typed or piped at the REPL prompt is read once, in time linear in its length. The prompt
  reads each form with the reader, which asks for another line only while the form is
  unfinished; before, the whole buffer was scanned again after every line. On macOS arm64,
  medians of three against 0.23.3, a piped `begin` of one-line definitions: 1,000 lines
  1.36 s -> 0.60 s, 2,000 4.06 s -> 1.05 s, 4,000 14.35 s -> 2.34 s, which is the time the same
  group takes through `load`. With a non-ASCII comment before it, the 4,000-line form went from
  23.56 s to 2.35 s. Fixes #282.
- End of input inside a form at the prompt reports the unfinished construct, such as
  `unterminated list (`, and ends the session.
- `#\` at the very end of input is a read error, `end of input where a datum was expected`,
  instead of a substring range error.

## 0.23.3

- A form typed or loaded at the REPL compiles in the same time however many definitions the
  session already holds, and the compiled code is byte-identical. The REPL re-derived its whole
  session on every form: the bindings of every name, its lookup tables, and the set of names the
  expander must not reuse, which included a copy of the session inside every session macro. It now
  keeps those tables between forms and adds only what each form defines, rebuilding them after an
  import or a failed form. On macOS arm64, medians of three, per form after 4,000 loaded
  definitions against 0.23.2: 20.2 ms -> 1.5 ms; with 20 session macros 433 ms -> 1.3 ms; and
  1.4 ms at an empty session, down from 3.1 ms. A session of 4,000 loaded definitions and 400 more
  forms takes 3.0 s instead of 10.8 s. Fixes #270.
- The release checks no longer fail at random on a valid release. `tools/changelog-section.awk`
  stopped reading at the next heading, so on a large `CHANGELOG.md` the `git show` feeding it could
  be killed by SIGPIPE, which `pipefail` reported as a missing section. It now reads its whole
  input, as do the archive and submodule checks and three other pipelines in the release scripts.
  Fixes #280.

## 0.23.2

- Expanding many definitions grows linearly instead of quadratically, and the compiled output is
  byte-identical. Body registration answered its "already declared, registered, or bound?"
  questions by scanning lists that grow with the body; it now answers them from tables, and keeps
  the lists only where their order reaches the output. On macOS arm64, medians of three `emit run`s
  against 0.23.1: 4,000 one-line definitions 2.04 s -> 0.79 s, 2,000 0.61 s -> 0.36 s. Duplicate
  definitions are rejected with the same messages. Fixes #255.
- The native test runner starts suites longest first, from expected durations in
  `tools/test-durations.json`, which `tools/test-durations.py` writes from CI reports. Suites with no
  recorded duration start first. Which suites run, and their outcomes, are unchanged.
- CI's native cells run 3 suites at a time instead of 2. Each suite's children still run one job.
  Mean test time fell 15 to 19% on `macos-15` and 17 to 25% on `ubuntu-24.04`, where 4 workers
  were slower than 2. Fixes #276.

## 0.23.1

- Compiling a program with thousands of top-level forms or definitions is linear or close to it,
  instead of quadratic, and the compiled output is byte-identical. On macOS arm64, medians of three
  `emit run`s against 0.23.0: 4,000 top-level macro uses 28.0 s -> 0.28 s, 4,000 one-line
  definitions 41.4 s -> 1.9 s, and a 1,000-test SRFI 64 `test-group` 7.0 s -> 1.0 s (10.5 s ->
  4.6 s under `emit build`). The compiler's own self-compile takes 2.9 s, down from 76 s, and a
  `make regen` with nothing to change takes about 30 s. Four passes stopped rescanning a whole
  program or body once per binding or form: simplify reads use counts from occurrence summaries
  built bottom-up; `convert-assignments` stops at the first unready reference of a `letrec`
  initializer; `collect-toplevel` names top-level effects against one symbol set; and the expander
  keeps a body's environment instead of copying it on every lookup, and indexes long lookups.
  Expanding many definitions still grows faster than linearly through per-definition list scans.
  Part of #255.
- `test/expansion-depth-tests.sh` sizes its sibling fixture at twice the macro depth limit (2,000
  today) instead of a fixed 5,000, reading the limit from `src/passes/expand.ss`. With the compiler
  fix, the suite's `run` and `build` legs at the old size fall from 85 s to under 1 s each.
- The R7RS surface probe compiles one batch per library and retries only the names a batch
  reports, about 141 compiles instead of 549, with identical classifications. `--per-name` keeps
  the old method. Its worker count follows `EMIT_JOBS`.
- CI's `verification` job runs the source-consistency check and the independent-host proof as two
  parallel matrix parts. Part of #276.

## 0.23.0

**Breaking: literal strings, vectors, and bytevectors are immutable.** A store into one
(`string-set!`, `vector-set!`, `bytevector-u8-set!`, `string-fill!`, `string-copy!`,
`vector-fill!`, `vector-copy!`, `bytevector-copy!`, and the other mutators) raises a catchable
error naming the procedure, such as `string-set!: immutable string`, where it used to succeed.
R7RS already made this an error. To migrate, copy a literal before mutating it (`(string-copy
"abc")`, `(vector-copy '#(1 2))`). Identical string literals in one unit may now be the same
object, so `(eq? "abc" "abc")` can be `#t`. Quoted pairs stay mutable, and every procedure that
returns a newly allocated object still does.

- A string literal is static data shared by every occurrence of its text in a unit, instead of
  a fresh copy at each evaluation. A vector literal of constants and every bytevector literal are
  static too; a vector holding a symbol or a pair is built once and frozen. A loop returning a
  31-byte literal runs 24x faster, and one returning `'#(1 2 3)` 10x faster. A cold `(scheme
  char)` import takes 2.3 s, down from 4.0 s. Fixes #265. Part of #253.
- `(apply string-append LIST)` and other value uses of `string-append` copy each piece once, so
  the time per character no longer grows with the piece count: 4,000 pieces join 280x faster.
  `(string-append)` with no arguments returns a fresh string. Fixes #254.
- A procedure whose rest list is only taken apart (`null?`, `pair?`, `car`, `cdr`) gets an
  entry for exactly one optional argument that builds no list. `read-char`, `peek-char`,
  `read-line`, `read-string`, `read`, and `char-ready?` with an explicit port, and
  `number->string` with a radix, use it, including across library boundaries, where call rows
  gain an optional sixth field. 10 million `(read-char p)` calls take 22% less time and build no
  rest lists. Fixes #259.
- Compiling one large quoted datum is linear in its size: the constant memo is an eq hash table,
  and the reader no longer walks a datum that defines no `#n=` label. One quoted list of 64,000
  numbers compiles in 0.8 s, down from 72 s. Fixes #261.
- The reader rejects a token as a number from its first character, so reading source is about
  a third faster under `emit run`. Fixes #263.
- In a REPL group, or a run of definitions read by `load`, a value definition can call a
  procedure that the group defines later, as it can under `emit run`. Before, it trapped with
  `not a procedure`. Fixes #269.
- A REPL session with many definitions compiles each later form much faster: with 1,000 prior
  definitions, 5.7 ms per form instead of 387 ms. Part of #270.
- The expander keeps its datum memos in eq hash tables, so a program of 2,000 procedure
  definitions compiles in 7.2 s instead of 12.9 s. Part of #255.
- `(features)` reports `riscv64` on riscv64 Linux, under `emit run` and in an `emit build`
  executable. Fixes #248.
- `tools/release-handoff.sh` no longer counts a Markdown link to evidence (`- [text](path)`) as
  an unchecked task. Fixes #212.
- The hello-world size increase from 0.17.0 was re-measured. It comes from the flonum exponent
  spelling and the uncaught-error report, not from the binary-port check, so there is nothing
  to recover; #258 closes as a measured no-go.

## 0.22.0

- `load` compiles each run of consecutive definitions in a file (`define`, `define-values`,
  `define-record-type`, `define-syntax`) as one unit, like a top-level `begin`. A file whose
  procedures call each other in either order now loads in `emit repl` the way `emit run` runs it,
  instead of failing on the first forward reference. Any other form ends a run. A compile error
  anywhere in a run stops the whole run before any of it runs. Fixes #243.
- In a REPL group (a top-level `begin`, or a run of loaded definitions), a redefined name starts
  out holding the value it redefines until its own `define` runs, so a piece that reads the name
  first sees the old value rather than an empty slot. Procedures defined in a group report their
  own source line in error messages and traces.
- A `load` failure names each file once: `load: outer.scm: load: inner.scm: expand: unbound
  variable helper`. Before, the innermost file's prefix appeared twice. Fixes #244.
- A string output port that the program no longer references is reclaimed with its text. Before,
  the runtime's port table kept every string port's text until the process exited: a program that
  wrote 256 KB to each of 400 ports and kept none of them peaked at 115 MB. Port table slots are
  reused, and `get-output-string` still works on a closed port the program holds. Fixes #262.
- `exact-integer-sqrt` raises an error for an argument that is not an exact nonnegative integer.
  Before, it returned wrong values for negative and inexact arguments. Fixes #239.

## 0.21.2

- Compiled programs run faster on the paths a review against Chez Scheme found slow (the
  2026-12-17 review in `docs/PERFORMANCE.md`, P30-P36). Against 0.21.1 on macOS arm64, wall
  medians over 7 paired runs: `(fold + 0 lst)` 3.00 s -> 0.16 s, `assq`-heavy code 3.40 s ->
  1.40 s, escaping `call/cc` 2.26 s -> 0.53 s, list allocation 0.88 s -> 0.46 s, and a flonum
  loop 1.31 s -> 0.71 s. `fib` is 3-5% slower, for the reason P30 records.
- `emit build` stamps the Scheme units it links with the `target-cpu`, `target-features`, and
  `tune-cpu` of the toolchain C compiler, so LTO inlines small runtime procedures such as `rt_car` into Scheme
  code. Before, LLVM refused that inlining because the attributes conflicted. This replaces the
  riscv64-only `-mattr` link option from 0.21.1 with one mechanism on every target. Cached IR is
  unchanged. Executables differ in their bytes, and in total size grow by 1.0% across the demos.
- Escape frames (`call/cc`, `guard`, error handlers) and the hosts' landing pads use
  `_setjmp`/`_longjmp`, which do not save and restore the signal mask. On macOS that removes two
  system calls per frame.
- Pairs, boxes, closures, and flonums are allocated by an inline small-object allocator
  over libgc's free-list protocol, instead of a call into the shared libgc per object.
- A closure that captures nothing is a constant instead of a heap object. Two evaluations of the
  same capture-free `lambda` now give `eq?` procedures, which R7RS permits.
- A flonum literal is a constant object, and a quoted symbol is interned once per unit and then
  cached.
- `+`, `*`, `-`, `/`, comparisons, `string=?`, and `string-append` passed as values take a
  two-argument entry that allocates nothing. A variadic procedure's rest prologue spills its
  arguments to the stack instead of the heap.
- The compiler joins emitted text in O(n log n) instead of O(n^2). A function with thousands of
  quoted symbols compiles about 4x faster than in 0.21.1: `(emit char)`'s Unicode table takes
  1.6 s, down from 6.0 s, a cold REPL import of `(scheme cxr)` 5.0 s, down from 19.1 s, and
  `make regen` about 410 s.
- `test/hot-path-tests.sh` (suite `hot-path`) checks the review's fixtures against Chez's output
  on `emit run` and `emit build`, along with each item's code shape.

## 0.21.1

- On riscv64 Linux, `emit run`, `emit repl`, and the bootstrap runner no longer corrupt the
  ninth machine argument of a call into another JIT module. `(list 0 1 2 3 4 5 6)` used to
  print an address in its last position, and 12 of the 82 demos failed. JITLink's riscv64
  call stub used scratch register t3, which `fastcc` uses to pass that argument. The JIT
  hosts now install a JITLink plugin (`src/jit-riscv64.h`) whose stubs use t1. Fixes #246.
- On riscv64 Linux, `emit build` links programs that use floating point. Link-time code
  generation used to compile Scheme code for bare `rv64i`, so unboxed flonum arithmetic
  needed soft-float library calls and the link failed. The link now passes the toolchain C
  compiler's default target features (`-Xlinker --plugin-opt=-mattr=...`), the same baseline
  `runtime.c` is compiled with. lld must be clang's default linker, as
  `packaging/oci/Containerfile` already arranges. Fixes #247.
- `demos/run-tests.sh` gains an `emit build` runner (`RUNNER=emit-build`), an
  `EMIT_DEMO_TIMEOUT` override (default 60 s), and two demos that call `list` and `vector`
  with nine arguments across the `(scheme base)` boundary.
- `tools/riscv64-check.sh` builds Emit in a Debian sid riscv64 container under QEMU and runs
  the demos through both runners. riscv64 is verified this way, not gated in CI; see
  `src/TOOLCHAIN.md`. `(features)` does not yet report `riscv64` (#248).
- Nothing changes on aarch64 or x86-64. Both fixes are compiled only on riscv64. With the
  change applied, `src/emit.cpp` and `src/run-boot.cpp` preprocess to the same bytes as
  before on macOS arm64 and x86-64 Linux, and on macOS arm64 the `emit build` executables
  for all 82 existing demos, and their link command lines, are byte-identical to 0.21.0's.
  No compiler source, bootstrap IR, or generated library changes.

## 0.21.0

- A syntax error in a source file now says where it is. `emit run`, `emit build`, and
  `emit lib` used to report only a character index, such as
  `emit: read: no datum here, at index 6274`. They now name the file, line, and column:

  ```
  emit: day-06.scm:204:40: read: no datum here
  ```

  This covers the program, a library's `.sld`, and a file brought in by `include` or
  `include-ci`, each named by its own path. An unterminated list, string, `#|` comment, or
  `|identifier|` is located where it opens. A token error, such as `#\alarmm`, is located at
  the token and still names it. The condition is still a `read-error?`. (#241)
- `load` reports a read error the same way, as `load: day-06.scm:204:40: read: no datum here`,
  after running the forms before it. It no longer adds a `while evaluating the top-level form`
  line naming the last form that ran, because no form was running. A completed load also no
  longer leaves its last form's location behind for an error raised later in the same form.
- `(emit base)` exports `read-all-from-source` and `read-all-from-source-ci`. They read every
  form of a source text, as `read-all-from-string` does, and report a read error located in the
  file name you give them. The compiler now reads source files through them.
- Text with no file reads exactly as before, `at index` and all: `read-from-string`,
  `read-all-from-string`, a string port, a file port the program opened itself, and a form typed
  at the REPL prompt.

## 0.20.0

### BREAKING

- The message of an arity error now begins with the procedure's name when it has one:
  `f: arity error: expected 3 argument(s), got 2`. The condition's kind and irritants are
  unchanged; a `guard` handler that matches the exact message text must allow the prefix. A
  procedure with no name, such as a `lambda` passed directly to `apply`, keeps the old message.
- `emit run` no longer prints its own `emit run: trap: <message>` line, and no longer repeats
  the message. Its standard error for an uncaught error is now byte-identical to what the
  `emit build` executable of the same program writes. The exit status is still non-zero.
  Scripts that matched `emit run: trap:` should match the message instead.

### Changes

- An uncaught error now says where it happened. After the message, `emit run`, an `emit build`
  executable, and `emit repl` add context lines naming the top-level form that was running and,
  for an arity error, where the procedure is defined:

  ```
  f: arity error: expected 3 argument(s), got 2
    f is defined at day-06.scm:3
    while evaluating the top-level form at day-06.scm:8
  ```

  The line is that of the top-level form containing the code, not the exact call. Procedures
  defined by `define`, internal `define`, `letrec`, and named `let` are named, including one
  later assigned with `set!` or wrapped by `trace`, which reports the same error as when
  untraced. A library's procedures are located by the library's path under its root, such as
  `aoc/grid.sld`. Files read with `load` report their own path and line.
- Each uncaught error is reported once. The REPL used to print a loaded file's error twice, once
  on standard error and once as its `!trap:` line; it now prints only the `!trap:` line, with the
  context lines after it.

## 0.19.0

### Changes

- A new library, `(emit trace)`, reports a running program's calls and returns: each call of a
  traced procedure with its arguments, and each return with its values, indented by nesting
  depth in Chez Scheme's style (`|(fact 2)`, `| (fact 1)`, ..., `|2`). It exports
  `trace-lambda`, `trace-case-lambda`, `trace-define`, `trace-let`, `trace` and `untrace` for
  top-level procedures your program, library, or session defines, `trace-procedure` for any
  procedure value, and the parameters `trace-output-port` and `trace-print`. Trace lines go to
  standard error by default, and the same program traces identically under `emit repl`,
  `emit run`, and an `emit build` executable. A program that does not import the library
  contains none of it. See `docs/TRACING.md`.
- An `emit repl` session now has `trace` and `untrace` without an import, next to `load`.
  Programs, libraries, and files loaded by `emit run` still import `(emit trace)`.

## 0.18.0

### BREAKING

- `(scheme base)` and `(scheme char)` now export exactly their R7RS-small names. Emit's 28
  base extensions move to a new `(emit base)` library: `fold-left`, `andmap`, `memp`,
  `list-head`, `void`, `unwind-all!`, `with-parameters`, `list->bytevector`,
  `make-hash-table`, `make-eq-hash-table`, `hash-table?`, `hash-table-ref`,
  `hash-table-ref/default`, `hash-table-contains?`, `hash-table-set!`, `hash-table-delete!`,
  `hash-table-size`, `hash-table->alist`, `hash-table-keys`, `hash-table-values`,
  `read-from-string`, `read-all-from-string`, `read-all-from-string-ci`, `port-closed?`,
  `flonum?`, `exact->inexact`, `inexact->exact`, and `read-all-stdin`. `char-general-category`
  moves to a new `(emit char)` library.
- A program with no import declaration is unaffected: its implicit view is now `(scheme base)`
  plus `(emit base)`. A program or library that imports `(scheme base)` explicitly and uses
  one of these names adds `(import (emit base))`, or `(import (emit char))` for
  `char-general-category`. `display` and `write` stay in `(scheme base)` as a documented
  deviation.

### Changes

- A program may end in a definition, as R7RS 5.1 allows. Its result is the unspecified value,
  so `emit run` and a built executable print nothing for it and exit 0. Before this change a
  program ending in `define` or `define-record-type` was rejected with "program must end in an
  expression".
- `apply` is now a `(scheme base)` procedure rather than syntax, so `(map apply fs argss)` and
  `(define my-apply apply)` work, and a local binding named `apply` is an ordinary variable. A
  direct call `(apply f args)` still compiles to the same specialized call.
- `make-list` and `make-bytevector` take their fill as optional; an omitted fill is 0.
  `write-string` takes R7RS's optional port, start, and end. The bounds are checked as
  `substring` checks them, and the characters are written without an intermediate string.
- The reader reports a datum comment around a dotted pair as a read error when it leaves no
  datum before the dot or stands where the dot should be: `(#;a . b)`, `(a #;. b)`, and
  `(#;x #;y . z)`. These used to read successfully. A second datum after a dotted tail, as in
  `(a . b c)`, is now an error too; the old reader silently skipped it. `(1 . #;2 3)` still reads
  as `(1 . 3)`.
- `write` puts bars around any symbol that R7RS would read as a number or that is not a valid
  identifier: `|+i|`, `|-i|`, `|-nan.0|`, `|+.|`. Emit's own reader accepts these bare, but
  other R7RS readers do not. `display` is unchanged.
- `let-values` and `let*-values` are provided, and `define-values` accepts every R7RS formals
  shape (`()`, `(x)`, `(x y)`, `x`, and `(x y . z)`) at top level, in bodies, and in library
  bodies. A value count that does not match the formals is a catchable arity error. Before
  this change only the two-name list shape worked, and only at top level. Malformed or
  duplicate formals are reported by name.
- `syntax-error` is provided. Expanding it fails compilation with its message and irritants, on
  every compilation path; in the REPL the session continues.
- `define-record-type` is accepted in a body, such as inside a procedure or `let`. Each
  evaluation of the body creates a distinct record type.
- `syntax-rules` accepts a custom ellipsis identifier, as in `(syntax-rules ::: () ...)`,
  including one introduced by another macro's template.
- A vector quasiquote template such as `` `#(1 ,x ,@xs) `` now evaluates its `unquote` and
  `unquote-splicing` parts. They used to be left in the vector literally.
- A handler that returns from a `raise` now raises a secondary error in the handler's own dynamic
  environment, so an enclosing `guard` catches it. It used to abort the program. With no
  outer handler the program still aborts, reporting the original object.
- Binary I/O: `binary-port?`, bytevector ports (`open-input-bytevector`,
  `open-output-bytevector`, `get-output-bytevector`), `read-u8`, `peek-u8`, `u8-ready?`,
  `write-u8`, `read-bytevector`, `read-bytevector!`, `write-bytevector`, `char-ready?`,
  `string->utf8`, and `utf8->string` in `(scheme base)`, and `open-binary-input-file` and
  `open-binary-output-file` in `(scheme file)`. A byte procedure on a textual port, or a
  character procedure on a binary port, reports an error naming the port kind.
  `flush-output-port` now takes its port as optional.
- `(scheme lazy)`: `delay`, `delay-force`, `make-promise`, `force`, and `promise?`, from the
  R7RS reference implementation. A `delay-force` chain runs in constant stack, so a
  1,000,000-step lazy loop completes.
- `(scheme eval)` and `(scheme repl)`: `eval`, `environment`, and `interaction-environment`,
  through the in-process compiler, on `emit run` and `emit repl`. Definitions made through
  `eval` persist, and compile and runtime errors inside `eval` can be caught with `guard`. At
  the REPL, `(interaction-environment)` is the session's own top level. Every environment
  shares one interaction scope, so a definition made through one is visible through another.
  `emit build` refuses a program that references one of these bindings, or the two R5RS
  environment procedures, naming the binding and `emit run`. Importing the library without
  referencing them still builds.
- `(scheme r5rs)`: the R5RS names as a re-export aggregate, plus `null-environment` and
  `scheme-report-environment` (version 5). It can be imported beside `(scheme base)` without
  a conflict. The six complex-number names are absent, as in `(scheme complex)`.
- Flonums in exponent form print canonically: a fraction digit always, no `+`, and no leading
  exponent zeros. `1e-323` is now `1.0e-323`, `1.5e-07` is `1.5e-7`, and `1e+300` is
  `1.0e300`. Every value still reads back exactly, and the emitted IR is unchanged.
- `features` and `cond-expand` advertise `full-unicode` and the R7RS platform identifiers:
  `posix`, the operating system (`darwin` or `linux`), and the architecture (`x86-64` or
  `aarch64`). A built executable reports the platform it runs on.

## 0.17.0

- Add `(srfi 152)`, SRFI 152's reduced string library, as an optional library imported
  explicitly like the other bundled SRFIs. It exports all 73 names in the SRFI's procedure
  index. The 44 it adds to R7RS are searching (`string-index`, `string-contains`, `string-skip`,
  and their right-to-left forms), splitting and joining (`string-split`, `string-join`,
  `string-segment`), trimming and padding, prefixes and suffixes, folds, `string-replicate`,
  and the take/drop/span family. For the 29 R7RS names it lists, it re-exports the
  `(scheme base)` and `(scheme char)` bindings, so `(import (scheme base) (scheme char)
  (srfi 152))` needs no `except`. It is a port of John Cowan's reference implementation (Olin
  Shivers' SRFI 13 lineage) at srfi-152 commit `3462b35`, with two differences. Its
  `%substring` helper, which collides with a reserved Emit primitive, is renamed
  `substring/shared`. Its replacement string comparisons are not shipped, because the shared
  ones now behave the same way (below). The pinned upstream test program passes all 755 of its
  tests. Provenance and terms are in `lib/srfi/README.md`
  and `lib/srfi/152-LICENSE.txt`.
- `string-map` accepts a string as well as a character from its procedure, concatenating the
  results, as SRFI 152 specifies. R7RS left that case unspecified, and before this change a
  string result produced a corrupted string instead of an error. Any other result now raises a
  catchable error. `string-map` also no longer recurses once per character, and a
  one-million-character `char-upcase` map takes about 56 ms where it took 88 ms.
- The ten string comparisons, `string=?` through `string>=?` and `string-ci=?` through
  `string-ci>=?`, accept zero or one argument and return `#t`, the way `=` already did. That
  holds when they are called directly and when they are passed as values. R7RS requires two or
  more arguments, so a call with fewer, which used to be an arity error, now succeeds. Calls
  with two or more arguments are unchanged.
- Fix `string-append` with one argument returning that argument instead of a new string. R7RS
  requires a newly allocated result, so mutating the result used to change the argument too.
- Fix the reader treating a form feed or vertical tab as part of a symbol instead of as
  whitespace (#226). A source file with `^L` page breaks, common in SRFI 13 lineage code, failed
  on `emit run` and `emit build` with an unbound variable whose name was the form feed, while the
  Chez-hosted driver accepted it. Source files, `read`, `read-from-string`, and the REPL now all
  skip both characters. String and character literals are unchanged.
- Fix about 1,000 macro uses side by side in one body, or at a program's top level, failing with
  "macro expansion did not terminate (depth limit exceeded)" (#227). The expander counted every
  sibling macro use against one shared depth. It now counts depth along each chain of
  expansions, so a 1,000-test SRFI 64 `test-group` compiles, and a macro that expands into
  itself is still reported.

## 0.16.0

- Add `(srfi 28)`, SRFI 28's basic format strings, as an optional library imported explicitly
  like the other bundled SRFIs (#223). `(format format-string obj ...)` returns a string: `~a`
  inserts the next argument as `display` writes it, `~s` as `write` writes it, `~%` a newline,
  and `~~` a tilde. A trailing lone `~`, an unknown directive, or a directive with no argument
  left raises a catchable error whose message starts with `format:`; extra arguments are ignored.
  It is the unmodified snow-fort package `lassi.io/lassi/srfi/28` 0.9, Scott G. Miller's
  reference implementation under the MIT license.
- Fix exact `expt` trapping on results that fit in a fixnum, such as `(expt 2 32)` and
  `(expt 10 18)` (#222). The base was squared on the last step too, where the square is never
  used, so any result that needed a base above about 2^30 overflowed. A result outside the
  fixnum range still traps, and the first such power of two is `(expt 2 60)`, since the largest
  fixnum is 2^60 - 1; the prelude comment that called `(expt 2 60)` exact was wrong.
- Give `emit repl` a small set of REPL-only interactive procedures that need no import, starting
  with `load` (#181). A session imports them at startup, so `(load "file.scm")` works at the first
  prompt. Programs, libraries, and files loaded by `emit run` still import `(scheme load)`. A
  session definition or later import of `load` replaces it, `--no-prelude` leaves it out, and a
  session that cannot resolve `(scheme load)` warns and starts without it. See
  `docs/PROJECTS.md`, "REPL-only interactive procedures".

## 0.15.0

- Add `(scheme time)`, the R7RS-small time library, imported explicitly (#217). It exports
  `current-jiffy`, `current-second`, and `jiffies-per-second`. A jiffy is a nanosecond of a
  monotonic clock, so elapsed jiffies never go negative when the wall clock is set, and
  `jiffies-per-second` is `1000000000`. `current-second` returns POSIX (UTC-based) seconds since
  the epoch as an inexact number; R7RS specifies TAI, and POSIX time is the usual approximation.
- Let a library procedure take more than eight fixed parameters (#215). Such a library used to
  fail to load on `emit run`, `emit repl`, and `emit build` with
  `definition arity exceeds REPL max (8)`, though the same procedure worked in a program. The
  parameters past the eighth now arrive through the call's overflow vector, so these calls cost
  one small allocation, measured in `docs/PERFORMANCE.md` P27. Calls with eight or fewer
  arguments are unchanged.
- Run Scheme code on a 1024 MB stack, so non-tail recursion about 16 million frames deep works
  where about 130,000 used to crash with a segmentation fault (#216). The stack applies to
  `emit run`, `emit repl`, the compiler, and built executables alike, and only the part a
  program uses is committed. `EMIT_STACK_SIZE` sets it in megabytes. A program that still
  exhausts its stack now prints `emit: stack overflow` and exits 1, keeping what it already wrote
  to standard output, instead of dying from a signal. A `guard` cannot catch stack exhaustion,
  and an `emit repl` session ends with it.
- Make `append` and `list-copy` iterative, so they no longer use stack in proportion to the
  length of a list (#216). Results are unchanged: `append` still shares its last argument, and
  `list-copy` still keeps an improper tail.

## 0.14.0

- Add `(srfi 132)`, the SRFI 132 sort library, as an optional library imported explicitly like
  the other bundled SRFIs (#213). It exports all 23 SRFI 132 procedures: `list-sort`,
  `list-stable-sort`, `vector-sort`, `vector-stable-sort`, their `!` variants, the list and
  vector merges, `list-sorted?` and `vector-sorted?`, neighbor-duplicate deletion,
  `vector-find-median`, `vector-select!`, and `vector-separate!`. Each takes the comparison
  first. It is an Emit port of the reference implementation, and every procedure handles a
  million elements without exhausting the stack. The port fixes a reference bug that made the
  vector stable sort quadratic, and N calls deep, on descending input. With no exact rationals,
  the median of an even-length vector of integers can be inexact (`2.5`). See
  `lib/srfi/README.md`.
- Make the port argument of `read-char`, `peek-char`, `read-line`, `read-string`, and `read`
  optional, as R7RS specifies (#214). Omitted, it is the current input port at the time of the
  call, so `(read-line)` reads standard input and follows `with-input-from-file` and
  `parameterize`. Calls that pass a port behave as before. They cost one small allocation per
  call, measured in `docs/PERFORMANCE.md` P26.

## 0.13.0

- Add `emit pkg`, which installs packages from the
  [emit-packages](https://github.com/bwbensonjr/emit-packages) collection into the user
  library root, so `emit pkg install malt` is all it takes to use `(malt learner)`. Its
  subcommands are `install`, `list`, `available`, `remove`, and `update`. Each network
  command resolves the collection's `main` branch to one commit, fetches that commit over
  HTTPS with `curl` and `tar`, and records it beside every package it installs.
  `--from DIR` installs from a local checkout with no network. An install refuses a package
  that needs a newer Emit, never writes through a symbolic link, and refuses only when a
  file it would place belongs to the user or to another package. Every check runs before
  anything is written. Files are placed by atomic rename under a lock, and an interrupted
  command is undone by the next one. See `docs/PACKAGES.md`.
- Add `(emit process)`, exporting `run-program` and `program-output`, which run a host
  program with an argument list directly (no shell) and return its exit status, or the
  status and its captured standard output. A program that cannot be started raises a
  catchable file error.
- Add `create-directory` and `delete-directory` to `(emit filesystem)`. Directory creation
  fails when the path exists, and deletion, including recursive deletion, never follows a
  symbolic link.

## 0.12.0

- Add a default user library root, `$XDG_DATA_HOME/emit/lib`, or
  `~/.local/share/emit/lib` when `XDG_DATA_HOME` is unset or relative. It is consulted after
  the project's `lib/` and before Emit's installed libraries, by every command and by the Chez
  source driver, so a package collection placed there (for example a link to
  `emit-packages/lib`) resolves from any process with no environment setup. A project's own
  copy still wins, and a library there overrides a non-baked shipped one. Emit never creates
  the directory. `--no-library-paths` disables it with the other roots, `emit doctor` lists it
  as a `user` provider, and verb help names it. `EMIT_LIBRARY_PATH` is unchanged and still
  takes precedence.

## 0.11.1

- Fix undefined behavior when the C runtime tags a negative exact integer. `FIX` shifted a
  negative signed value left, which C leaves undefined, so ordinary results such as `(- 0 1)`,
  `(quotient -7 2)`, or `(exact -8.0)` reached by runtime arithmetic were undefined behavior even
  though every value is in range. Tagging now shifts the unsigned representation, which produces
  the same bits. A new `fixnum-tagging` suite runs negative and boundary results through every C
  arithmetic entry point with undefined behavior trapped (#188).

## 0.11.0

- **Breaking:** `(malt learner)` no longer ships with Emit. It moved to the
  [emit-packages](https://github.com/bwbensonjr/emit-packages) collection, which
  carries its history, tests, and documentation. To keep using it, clone the
  collection and add its `lib/` directory as a library root:
  `EMIT_LIBRARY_PATH=/path/to/emit-packages/lib`. Imports are unchanged.
- Validate a pinned commit of the emit-packages collection in the full and
  reference profiles, through `emit run`, `emit repl`, standalone builds,
  published artifacts, and the Chez source driver. The pin is in
  `tools/emit-packages-pin.sh`; see `docs/DEVELOPMENT.md`.
- Check the installed SRFI 27 source closure in its own suite, including that
  the installed payload no longer carries Malt.

## 0.10.0

- Expose Malt's book notation in `(malt learner)`, including `λ`, Greek AD
  names, and Unicode primal-operation aliases, while retaining all ASCII names.

## 0.9.1

- Reuse bounded outermost printer traversal storage, avoiding repeated graph
  bookkeeping allocations for ordinary values while preserving nested custom
  writers, expired callback handles, and recovery after failed printing.
- Add reproducible writer performance fixtures and measurement tools, a shared
  evaluation process, and an agent skill for comparing generated code and
  measured alternatives.

## 0.9.0

- Add `(emit write)` custom record-type writers shared by interactive results,
  explicit textual output, and standalone executables, with recursive rendering,
  cycle boundaries, and recovery after callback failures.
- Give Malt duals and tensors distinct object representations and automatic
  value printing: scalar multiplication prints `6` and tensor multiplication
  prints `(tensor 3 6 9)`. Preserve raw-vector inputs and add `tensor->vector`
  for shallow conversion; constructed tensors now use record identity equality.

## 0.8.0

- Let explicit program imports replace overlapping implicit base defaults, while
  preserving strict conflict checks among explicit imports.
- Let successive REPL import declarations replace earlier imported bindings;
  conflicts within a declaration remain errors.

## 0.7.0

- Add the explicitly imported `(malt learner)` library: nested-vector tensors,
  reverse-mode automatic differentiation, layers, losses, blocks, initialization,
  sampling, and naked, velocity, RMS, and Adam gradient descent.
- Add `(srfi 27)` random sources using MRG32k3a, deterministic indexed streams,
  readable state snapshots, unbiased bounded integers, open-interval uniform
  reals, and explicit operating-system entropy randomization.
- Adapt Malt's teaching API to ASCII identifiers, shared dynamic hyperparameters,
  synchronous recording callbacks, and explicit tensor printing. Seeded learning
  programs use the same libraries in run, REPL, and standalone executables.
- Ship the complete optional library source and license closure. Add independent
  reference fixtures, gradient checks, replay/failure checks, and seeded XOR
  acceptance across source-driven compilation and native execution paths.

## 0.6.0

- Add the explicitly imported `(scheme load)` library with sequential, one-argument file loading in
  `emit run` and `emit repl`. REPL loads share the prompt's interaction scope; `emit run` loads use
  a separate persistent interaction scope. Nested paths resolve beside the active file, completed
  forms retain their effects after a later error, and non-local escapes clean up loader state.
- Standalone executables provide a catchable unsupported-host error for `load`; use libraries and
  `include` for source compiled into a standalone executable. The optional R7RS environment
  argument is not implemented.
- Ordinary `emit run` execution no longer mixes manifest, resolver, cache, compilation, or loading
  narration with program output at default verbosity. `EMIT_VERBOSITY=verbose` retains progress;
  diagnostics, explicit dumps, final-value reporting, and `--emit` behavior remain available.

## 0.5.1

- Embed generated standard-library forms instead of reconstructing their exports and bodies
  inside the compiler (#31). Generation and whole-file freshness checks run without Chez.
- Exercise declaration guards with isolated invalid fixtures and specific diagnostic checks,
  with Emit/Chez generation parity and valid private-macro controls (#40).

## 0.5.0

`emit build --static-gc` delivers an executable that does not need the Boehm garbage collector
(libgc) installed to run. It links libgc's static archive in place of the shared library, so the
executable depends only on the platform C library. The default build is unchanged.

- `emit build --static-gc` links `libgc.a` from the libgc directory `emit build` already resolves
  (`GC_LIB`, discovery, or the build-time default). On macOS arm64 it adds 76-93 KB to the
  measured examples. It works for manifest programs and direct source files.
- When that directory has no `libgc.a`, `emit build --static-gc` names the path it looked for,
  writes nothing, and exits non-zero. It never falls back to the shared link.
- `emit build` now prints a `link` line naming the libgc link mode (`shared` with its directory, or
  `static` with the archive), before the `wrote` line.
- `emit doctor` reports whether the static archive is available. A missing archive is information,
  not a failed check.
- The CI toolchain recipe builds and verifies a static libgc archive beside the shared library
  (recipe 7), which invalidates cached toolchains.

## 0.4.0

A Scheme program can now run as an executable script with `#!/usr/bin/env -S emit run` (#166).
To make that work, `emit run` now reads program arguments the way `sh` and `python3` do, which
is an incompatible change to how it parses its command line.

- **Incompatible:** `emit run` stops parsing options at the source file, and every token after
  the file goes to the program unchanged, including `--` and anything that looks like an Emit
  option. The synopsis is `emit run [options] [FILE [ARG ...]]`. To migrate:
  - Write program arguments directly after the file: `emit run f.scm a` instead of
    `emit run f.scm -- a`. A `--` after the file now reaches the program, so the old form passes
    an extra `--` without any error.
  - For source on stdin, name it `-`: `emit run - a` instead of `emit run -- a`, which now
    treats `a` as the source file.
  - Put Emit options before the file: `emit run --manifest m.scm app.scm` instead of
    `emit run app.scm --manifest m.scm`. An option after the file is now a program argument,
    which usually shows up as an `unresolved import` error.
  - A second source file is no longer a usage error; it is the program's first argument.
  A `--` before the file still ends Emit's options, for a source whose name starts with `-`.
  `--emit` and `--resolve-program` still reject program arguments.
- `emit run` and `emit build` ignore a program source's first line when it starts with `#!/` or
  `#! `, so the same file runs as a script and builds into an executable that receives the same
  arguments. A first-line reader directive such as `#!fold-case` keeps its meaning, and `#!/`
  anywhere else is still a read error. `docs/PROJECTS.md` shows how to write a script.

## 0.3.0

Installations ship a prebuilt standard library, so the first command after installing no longer
compiles it. On an Apple Silicon laptop, a first `emit run` importing `(scheme char)` takes 0.26 s
instead of 17.7 s, and a first `emit repl` starts in 0.16 s instead of 16.9 s. `make install`
behaves differently, as described below.

- An installation now carries a read-only shared library cache in `share/emit/library-cache`:
  the shipped libraries' portable IR, compile-time interfaces, and `-O1` native objects, compiled
  by the installed binary. Every user's `emit run`, `emit repl`, and `emit build` reads it before
  their own cache, and new entries still go only to the user's cache. A shared entry that does
  not match the running binary, the library sources, the CPU, LLVM, or the optimization profile
  is a miss, and the command falls back to the user's cache or compiles. Deleting the directory
  is always safe.
- Adds `emit build --stdlib --shared`, which rebuilds the shared cache from scratch for the
  invoked binary and swaps it into place only once it is complete. `EMIT_SHARED_CACHE` relocates
  the shared cache, or disables it when set to the empty string.
- `make install` without `DESTDIR` now prepares the shared cache, about 8 MB in the prefix,
  instead of warming the installing user's cache, and privileged installs prepare it too.
  Staged installs and `WARM_STDLIB=0` still defer. `make uninstall` removes the shared cache.
- The Homebrew formula, the Nix package, and the OCI image ship the shared cache. The Homebrew
  caveat asking users to run `emit build --stdlib` is gone. An image's native objects match the
  CPU of the runner that built it; on other hosts they are generated once into the user's
  cache, while the portable entries still serve every host.
- `emit doctor` reports the user and shared cache locations, and whether the shared cache was
  prepared by the running binary. Verbose cache narration names the cache each reuse came from,
  `[shared]` or `[user]`, and `emit build --stdlib` reports how many entries the shared cache
  supplied.

## 0.2.1

Corrects how Homebrew prepares the standard libraries, and makes distribution-channel retries
safe. No language or CLI changes.

- Homebrew no longer prepares the standard-library cache during installation. The 0.2.0 notes
  said `post_install` prepared it, but Homebrew runs post-install work in a sandbox with a
  temporary `HOME`, so the cache it filled was discarded. The formula's caveats now name
  `emit build --stdlib`; without it, the first command after installing compiles the libraries
  itself, which takes about a minute (#154).
- Re-running distribution-channel promotion for a published release succeeds for channels that
  already promoted it. An OCI retry re-tests the published image instead of rebuilding it, and
  no channel moves back to an older release (#153, #155, #156).

## 0.2.0

Standard-library precompilation, source-order program evaluation, quieter REPL startup, and
automatic releases. The top-level evaluation order of programs changes, as described below.

- Adds `emit build --stdlib`, which precompiles the installation's standard libraries
  (portable IR, compile-time interfaces, and `-O1` native objects) so later commands start
  faster. `make install` runs it after an unprivileged, non-staged install, and defers it for
  `DESTDIR`, root, and `WARM_STDLIB=0`, naming the command to run. Homebrew prepares it in
  `post_install` (#148).
- Evaluates a program's top-level forms in source order. An expression between definitions now
  runs at its position, so later initializers observe earlier mutations and parameter updates,
  under `emit run`, `emit build`, and the REPL. Programs that relied on every definition
  initializing before any top-level expression ran see the new order (#140).
- Summarizes REPL library sources in one `resolve libraries ->` startup line; per-manifest and
  per-library startup lines move to verbose. `emit repl` now accepts `-q` and `-v` (#149).
- The REPL banner and top-level `emit --help` name the Emit and build-time LLVM versions,
  matching `emit --version`. Per-verb help and program output are unchanged.
- `emit doctor` reports Apple clang's textual-IR compatibility as unverified instead of
  rejecting the default macOS compiler (#139).
- Adds `make uninstall`, which removes exactly the files `make install` wrote under the same
  `PREFIX` and `DESTDIR`.
- Releases automatically: merging a `VERSION` change to `main` tags it, and the existing gated
  source release and distribution channels follow. Every non-trivial change now bumps the
  version under the policy in `docs/RELEASES.md`, and pull requests that change `VERSION` must
  advance past every release tag.
- Fixes a race in the test runner's cancellation check with `/proc` entry removal (#146).

## 0.1.1

Distribution channels and validation fixes. No incompatible language or CLI changes.

- Installs through a Homebrew tap (`brew install bwbensonjr/emit/emit`, Apple Silicon), a
  Nix flake (`aarch64-darwin`, `x86_64-linux`), and a `ghcr.io/bwbensonjr/emit` image
  (`linux/amd64`), each built from this release's source archive against LLVM 22.
- Adds `make install TOOLCHAIN_PIN=1`, which records a package's toolchain so `emit build` uses
  the declared clang and libgc instead of whatever clang is first on `PATH`; explicit
  environment overrides still win. `emit doctor` reports the toolchain origin and pin.
- Shares one installed acceptance check (`tools/channel-accept.sh`) across source-release and
  channel validation, and documents downstream packaging in `docs/PACKAGING.md`.
- Makes exported library metadata canonical, so `.exports` bytes no longer depend on binding
  graph sharing (#136).
- Streamlines development validation and CI toolchain provisioning, and completes the pinned
  LLVM backend tools and Chez compatibility used by reference verification (#137).

## 0.1.0

Initial public source release of Emit.

- Provides the `emit` command for Scheme compilation, execution, REPL, and library workflows.
- Builds from committed bootstrap IR with LLVM and libgc, without Chez Scheme.
- Establishes the initial release identity and source-build compatibility baseline.
- Adds `emit --version` and read-only `emit doctor` installation diagnostics.
- Verifies relocatable installed payloads and automates source archives, checksums,
  compatibility checks, and tagged release publication.
