# Developing a project with Emit

How to write, run, and ship your own Scheme program with Emit, starting from a cloned
repository. This is the task-ordered walkthrough; [`MODULES.md`](MODULES.md) is the reference for
the module system it uses, and the authoritative requirements live under `openspec/specs/`.

Everything below is exercised by `test/project-command-tests.sh`, which builds this same project and
asserts these commands produce these values — so if the document and the compiler disagree, the
default test suite fails.

## What you need

- A recent **LLVM** (22+; maintained coverage is 22 and 23) and **Boehm GC** (`libgc`). Emit finds them through `llvm-config` and
  `pkg-config bdw-gc`:

  ```sh
  brew install llvm bdw-gc                                  # macOS
  sudo apt-get install llvm-22 clang-22 libgc-dev            # Debian/Ubuntu
  ```

  If discovery picks the wrong toolchain, point at it: `LLVM_CONFIG=/path/to/llvm-config` (or
  `EMIT_LLVM_BIN=/path/to/llvm/bin`), and `GC_INC` / `GC_LIB` for libgc.
- **No Chez Scheme.** Building, using, regenerating, and native-testing Emit need
  no Chez. Explicit compiler source-unit and independent-host reference checks use
  Chez; they are verification tools, not requirements for an Emit project.

## Build the compiler

```sh
git clone https://github.com/bwbensonjr/emit
cd emit
make                       # links the committed compiler IR -> build/emit
```

`build/emit` is the whole toolchain — one binary with four verbs:

| verb | what it does |
|---|---|
| `emit run` | compile a program and run it in-process (JIT) |
| `emit repl` | interactive session on a persistent JIT |
| `emit build` | deliver a standalone native executable |
| `emit lib` | compile one library to its reusable artifact |

Put it on your `PATH`, or use it by path. The examples below assume `emit` resolves to
`build/emit`; from outside the checkout, use the absolute path (or `make install`, see
[Installing](#installing)).

## Your first program

A program is a file of top-level forms. The standard library `(scheme base)` is **auto-imported**,
so `map` and friends need no `import`:

```sh
mkdir -p ~/src/myproj && cd ~/src/myproj
echo '(map (lambda (x) (* x x)) (list 1 2 3))' > main.scm
emit run main.scm
```
```
(1 4 9)
```

Note what got printed: **the program's final value**. `emit run` prints it, and so does a delivered
executable — you do not need `display` to see a result. The one exception is the *unspecified*
value, which prints nothing at all, so a program that ends in output delivers exactly its own
bytes:

```sh
printf '(display "hi")\n(newline)\n' > hello.scm
emit run hello.scm
```
```
hi
```

That is the same rule the REPL follows, and a delivered executable follows it too — so a program's
output is identical however you run it. `emit run` also reads stdin, so `emit run < main.scm` works.

Pass program arguments after the source file:

```sh
emit run formatter.scm --check input.scm
```

Emit's own options go before the source file. Everything after the file, including `--` and
anything that looks like an Emit option, is forwarded unchanged: `(command-line)` sees
`formatter.scm`, `--check`, and `input.scm`, exactly what a delivered `formatter` executable would
see for `formatter --check input.scm`. For source on stdin, name it `-`: `emit run - --check
input.scm < formatter.scm`, whose command name is `-`. A `--` before the file ends Emit's options,
for a source whose name starts with `-`. Non-executing modes such as `--emit` reject program
arguments.

### Running a program as a script

Because arguments follow the file, a program can be an executable script. Start it with an
interpreter line and mark it executable:

```sh
cat > greet.scm <<'EOF'
#!/usr/bin/env -S emit run
(import (scheme process-context))
(display (string-append "hello, " (cadr (command-line))))
(newline)
EOF
chmod +x greet.scm
./greet.scm world
```
```
hello, world
```

`emit run` and `emit build` ignore a first line that starts with `#!/` or `#! `, so the same file
also builds into an executable. A first-line directive such as `#!fold-case` is still a directive.
The `-S` is what lets `env` pass `run` as a separate argument; it is available on macOS and in GNU
coreutils 8.30 and later.

the `emit run` command uses LLVM's `-O1` JIT profile by default. Use `emit run -O0 main.scm` for the old
unoptimized diagnostic/baseline path, or `emit run -O2 main.scm` when a longer-running program can
justify more JIT latency. These profiles affect execution only: `emit run --emit` remains the
compiler-produced IR path and therefore rejects a simultaneous `-O` option rather than ignoring it.

## A library of your own

Split code into libraries with R7RS `define-library`. A library declares its name, what it
imports, what it exports, and a body. Unlike a program, **a library does not auto-import
`(scheme base)`** — it must ask:

```sh
mkdir -p lib/my
```

`lib/my/stats.sld`:
```scheme
(define-library (my stats)
  (import (scheme base))
  (export sum-list mean)
  (begin
    (define (sum-list xs) (fold-left + 0 xs))
    (define (mean xs) (/ (sum-list xs) (length xs)))))
```

A library may import another library, including a standard one that is not auto-imported.
`lib/my/report.sld`:
```scheme
(define-library (my report)
  (import (scheme base) (my stats) (scheme inexact))
  (export describe)
  (begin
    (define (square x) (* x x))
    (define (describe xs)
      (list 'n (length xs)
            'mean (mean xs)
            'rms (sqrt (mean (map square xs)))))))
```

`square` is in the body but not the `export` list, so it stays private: importers cannot see it,
while `describe` still calls it.

`main.scm`:
```scheme
(import (my report))
(describe (list 1.0 2.0 3.0))
```

## No mapping file is needed

The project now has the conventional layout:

```text
main.scm
lib/
  my/
    stats.sld
    report.sld
```

Emit maps `(my report)` to `lib/my/report.sld` and validates the file's declared name. It searches
the project root before installed roots, so `(scheme inexact)` still comes from Emit's installed
`lib/scheme/inexact.sld`. Run the application directly:

```sh
emit run main.scm
```

Add roots explicitly with repeatable `-L DIR` / `--library-path DIR`, or set
`EMIT_LIBRARY_PATH` to the host's path-separated list. Explicit roots precede the environment,
which precedes the project `lib/` root, which precedes the user library root
(`~/.local/share/emit/lib`, or `$XDG_DATA_HOME/emit/lib`) and then the installed libraries. The
first matching source wins, so a project can override a library installed for the user.
`emit pkg install NAME` installs a package from the emit-packages collection into the user
library root; see [packages](PACKAGES.md).

## When to add a manifest

Use `emit-libs.scm` when a name cannot use the conventional mapping, when a source lives at an
exceptional path, when artifacts need a selected directory, or when you want stable named program
targets:

```scheme
((library (legacy stats) (source "vendor/statistics.sld") (artifacts "build/vendor"))
 (program myproj (source "main.scm") (output "build/myproj")))
```

Exact project entries override conventional files. Relative source, artifact, program, and output
paths resolve against the manifest's directory. You never need to map `(scheme base)`, and ordinary
installed libraries need no project mapping.

`--manifest FILE` wins over `EMIT_MANIFEST`; either selects an out-of-tree project without
consulting an unrelated working-directory manifest. Installed providers remain available. For exact
single-manifest operation, disable both independent fallback mechanisms:

```sh
emit build myproj --manifest /path/to/myproj/emit-libs.scm \
  --no-manifest-chain --no-library-paths
```

Emit narrates each selected non-baked source on stderr, including its provider kind. Quiet mode
suppresses that narration without changing program output.

## The development loop

`emit repl` is the primary way to work. It compiles each form **in-process** into a long-lived JIT
session, so definitions, closures, and heap values persist across forms, and it uses the same
compiler core as `emit build` — what works here works in the executable.

```sh
emit repl
```
```
resolve manifest -> emit-libs.scm
Emit 0.2.0 (embedded compiler, ORC/LLJIT, LLVM 22.1.0).  ^D to exit.
> (import (my report))
> (describe (list 1.0 2.0 3.0))
(n 3 mean 2.0 rms 2.160246899469287)
> (define (twice f x) (f (f x)))
> (twice (lambda (n) (* n 3)) 2)
18
```

- Exact manifest libraries are validated at startup. A conventional library such as
  `(my report)` is untouched until its first import, when Emit resolves and registers its
  dependency closure, then initializes each member once.
- A **compile error** is reported and the session rolls back, so a typo does not end your session.
  A **runtime trap** (say an arity error) is isolated the same way, and reported once as a
  `!trap:` line (see [When a program fails](#when-a-program-fails)).
- **Redefinition updates in place**: a later `define` of a name you already defined replaces its
  value, so procedures you entered earlier call the new definition, as they do when the same
  definitions are loaded or built. A value you saved first, as in `(define old-f f)`, keeps the old
  procedure. Defining a name you imported, such as `abs`, creates your own binding; forms entered
  before it keep the library's.
- References resolve to **earlier forms only** — mutually recursive top-level definitions entered
  as separate forms will not find each other, though they work inside one program compiled as a
  whole.
- `^D` exits. `emit repl --no-prelude` starts faster with no standard library, for when you want
  only primitives.
- The session uses the same `-O0`/`-O1`/`-O2` JIT profiles as `emit run`, with O1 as the default.
  The selection is fixed when the session starts and applies to libraries and every later form.

After editing an already imported library source, restart the session to pick it up — a running
session holds the unit it selected.

To watch a computation, `(trace name)` reports every call of a procedure you defined, with its
arguments, and every return, with its values; `(untrace name)` stops it. The same tracing works in
programs that `(import (emit trace))`. See [`TRACING.md`](TRACING.md).

## When a program fails

An uncaught error prints its message, then up to two lines saying where it happened. Say
`day-06.scm` defines `(define (f a b c) ...)` on line 3 and line 8 calls it with two arguments:

```sh
emit run day-06.scm
```
```
f: arity error: expected 3 argument(s), got 2
  f is defined at day-06.scm:3
  while evaluating the top-level form at day-06.scm:8
```

- **The first context line** appears for an arity error. It names the procedure and the line of
  the top-level form that defines it. A procedure defined inside another one, by an internal
  `define`, `letrec`, or a named `let`, reports the line of the top-level form around it.
- **The second context line** names the top-level form that was running when the error happened.
  It is that form's first line, not the line of the exact call inside it. That is enough to find
  the form, but in a long `define` you still read the body to find the call.
- **Paths** are written as you gave them on the command line or to `load`. A procedure from one
  of your libraries is located under its library root, such as `aoc/grid.sld:7` for
  `(aoc grid)`. Standard-library procedures are named but not located, and source read from
  standard input is reported as `<stdin>`.
- **The same report everywhere**: `emit run` writes exactly the bytes the `emit build`
  executable of the same program writes, and exits non-zero. In `emit repl` the message is the
  `!trap:` line, the context lines follow it, and the session carries on. A form typed at the
  prompt has no file, so it gets no second line. A procedure that came from a loaded file still
  gets the first line:

  ```
  > (load "day-06.scm")
  > (f 1 2)
  !trap: f: arity error: expected 3 argument(s), got 2
    f is defined at day-06.scm:3
  ```

- **A handled error prints nothing.** A `guard` sees the condition as before;
  `error-object-message` of an arity error includes the procedure's name.

There is no backtrace: Emit does not record the chain of calls that led to the error. To see the
calls themselves, trace the procedures involved (see [`TRACING.md`](TRACING.md)).

### Syntax errors

A file that cannot be read, such as one with an extra closing parenthesis, fails before any of it
runs. The report names the file, line, and column of the problem:

```
emit: day-06.scm:204:40: read: no datum here
```

- **Where it points.** For a stray delimiter or an unknown token, such as `#\alarmm`, the
  location is that character or token. For an unterminated list, string, `#|` comment, or
  `|identifier|`, it is where the unclosed construct opens, since the reader cannot know where
  you meant it to end. Columns count characters, starting at 1.
- **Every path.** `emit run`, `emit build`, and `emit lib` report the same location. A library
  `.sld` and a file brought in by `include` are named by their own paths, not the program that
  imported them.
- **`load` runs what it read first.** It reads and runs one form at a time, so the forms before
  the error have already run, and the report comes from `load`:

  ```
  !trap: load: day-06.scm:204:40: read: no datum here
  ```

  No form was running, so there is no "while evaluating" line.
- **Text with no file keeps its old message.** `read-from-string`, a string port, a file port your
  program opened itself, and a form typed at the prompt still report a character index, such as
  `read: no datum here, at index 7`.

## Delivering an executable

```sh
emit build main.scm
```
```
build main.scm -> build/main  [source main.scm]
link 6 unit(s) + runtime -> build/main  [libgc shared /opt/homebrew/Cellar/bdw-gc/8.2.12/lib]
wrote build/main  [70808 bytes exe]
```

```sh
./build/main
```
```
(n 3 mean 2.0 rms 2.160246899469287)
```

This is a real standalone native binary: your program, every library in its transitive import
closure, the baked standard library, and the C runtime, linked by `clang`. It has no dependency on
the Emit checkout at runtime.

Before linking, `emit build` tree-shakes unreachable bindings through the whole import DAG and
then runs the closed-world `-O2 -flto` ship profile. This is intentionally stronger than the
open-world per-module JIT optimization. The missing tree shake in this path was fixed by
`chez-free-unit-pipeline` and `import-dag-tree-shaking` (`Fixes #112`).

A `.scm`-suffixed or path-shaped operand is always direct source; `-o PATH` overrides its
`build/<basename>` default. A bare operand remains a manifest program name. If a manifest has
exactly one `(program …)` entry you can still omit the name (`emit build`).

### Shipping without a libgc dependency

By default the executable links the Boehm garbage collector (libgc) as a shared library, so it
runs only where libgc is installed at the path it was linked against. `--static-gc` links libgc's
static archive instead, and the executable then needs nothing beyond the platform's C library:

```sh
emit build --static-gc main.scm
```
```
build main.scm -> build/main  [source main.scm]
link 6 unit(s) + runtime -> build/main  [libgc static /opt/homebrew/Cellar/bdw-gc/8.2.12/lib/libgc.a]
wrote build/main  [147080 bytes exe]
```

Check the result with `otool -L build/main` on macOS or `ldd build/main` on Linux: no libgc
appears. The archive adds about 75-95 KB to these examples (link-time optimization drops the
parts of libgc a program never reaches). It must sit beside the shared
library, in the libgc directory `emit doctor` reports on its `libgc static archive` line;
Homebrew's `bdw-gc` and Debian/Ubuntu's `libgc-dev` ship it. When it is missing, `emit build
--static-gc` names the path it looked for and stops rather than falling back to a shared link; set
`GC_LIB` to a libgc directory that holds `libgc.a`. libgc's MIT-style license permits static
linking; include its copyright notice when you redistribute the binary.

Only libgc becomes static. The executable still links the platform C library and libm
dynamically, as every macOS program must.

## Compiling one library

`emit lib` compiles a single `define-library` to its reusable artifact — the unit IR plus a
readable export table:

```sh
emit lib lib/my/stats.sld -o build/lib
```
```
lib lib/my/stats.sld -> build/lib/my.stats.ll  [10363 bytes]
```

```sh
cat build/lib/my.stats.exports
```
```
((my stats) ((sum-list . "my.stats:sum-list") (mean . "my.stats:mean")) ((sum-list "my.stats:code:sum-list" 1) (mean "my.stats:code:mean" 1)))
```

The `.ll` is byte-identical to the unit the run and `emit build` commands emit for that source — one
compile-unit core, so an artifact cannot drift from what a build would have produced. `-o` defaults
to `build/lib`. The export table's second list records each export's code label and arity, which is
what lets an importing program call it directly instead of through its closure.

## What is in scope without an import

`(scheme base)` is auto-imported into every program and session. It holds the procedures you would
expect — `map`, `append`, `fold-left`, `assoc`, the string and character operations,
vectors, bytevectors, hash tables, records — plus the derived forms `cond`, `case`, `when`,
`unless`, `let*`, `do`, `guard`, and named `let`.

Emit's `filter`, `fold-right`, and `iota` require `(import (emit list))`.
SRFI implementations are also available through explicit imports, such as `(srfi 28)` for
string formatting with `format` and `(srfi 132)` for sorting; see
[the shipped SRFIs](MODULES.md#using-the-srfi-1-package).

R7RS-small puts sixteen names **outside** `(scheme base)`, and so does Emit. These need an explicit
import:

| library | what it holds |
|---|---|
| `(scheme cxr)` | the 24 depth-3 and depth-4 accessors: `caddr`, `cdadr`, `caddar`, … |
| `(scheme read)` | `read` |
| `(scheme file)` | `open-input-file`, `open-output-file`, `call-with-input-file`, `file-exists?`, `delete-file`, … |
| `(scheme inexact)` | `sqrt`, `exp`, `log`, `sin`, `cos`, `tan`, `asin`, `acos`, `atan`, `finite?`, `infinite?`, `nan?` |
| `(scheme case-lambda)` | the `case-lambda` derived form |
| `(scheme char)` | Unicode 17.0.0 properties, casing, folding, and case-insensitive comparisons; plus Emit's `char-general-category` extension |
| `(scheme process-context)` | `command-line`, `exit`, `emergency-exit`, and environment access |
| `(scheme write)` | `display`, `write`, `write-simple`, and `write-shared` |

Emit also ships one explicit non-standard host extension:

| library | what it holds |
|---|---|
| `(emit filesystem)` | unsorted bare-name `directory-list`, link-following `file-directory?`, final-component `file-symbolic-link?`, and atomic same-filesystem `replace-file` |

`char-general-category` is a second deliberate extension, kept in `(scheme char)`
because it shares that ordinary library's generated Unicode table. It returns
two-letter Unicode 17.0.0 category symbols such as `Lu`, `Ll`, and `Zs`, or `Cn`
for an unassigned scalar; Emit does not provide an `(rnrs unicode (6))` alias.

The predicates return `#f` for missing paths. Enumeration, classification failures other than a
missing path, and failed replacement raise catchable objects satisfying `file-error?`.

```scheme
(caddr (list 1 2 3))        ; => unbound variable caddr
(cadr  (list 1 2 3))        ; => 2   -- the depth-2 forms ARE in (scheme base)
```

Each is an ordinary installed library: import it and Emit finds its conventional source without a
project mapping. For the full exported surface, see [`MODULES.md`](MODULES.md); for the primitive
layer beneath it, [`PRIMITIVES.md`](PRIMITIVES.md).

### REPL-only interactive procedures

An `emit repl` session also has a small set of procedures that exist for typing at the prompt. The
session imports them at startup, so they work without an import:

| procedure | from | what it is for |
|---|---|---|
| `load` | `(scheme load)` | read and evaluate a source file in the session |
| `trace`, `untrace` | `(emit trace)` | report a procedure's calls and returns; see [`TRACING.md`](TRACING.md) |

With `defs.scm` holding `(define greeting 'hello-from-defs)`:

```
> (load "defs.scm")
> greeting
hello-from-defs
> (define (sq n) (* n n))
> (trace sq)
(sq)
> (sq 3)
|(sq 3)
|9
9
```

The trace lines go to standard error and the result to standard output.

The set applies only to an `emit repl` session, including files loaded into one, since those share
the session scope. Everywhere else the names need their import as usual: programs, libraries, and
files that `emit run` loads must write `(import (scheme load))` or `(import (emit trace))`. A file
meant to be loaded both ways should import what it uses. The usual REPL rules still apply: your
own `(define (load ...))` or a later import of another `load` replaces it, `emit repl --no-prelude`
leaves the set out, and a session that cannot find one of the libraries warns and starts without
its names.

## Looking inside the compiler

Every verb takes `--dump`, which prints the intermediate language after each pass to stderr,
leaving stdout untouched:

```sh
emit run --dump main.scm            # 7 stages of your program
emit run --dump-all main.scm        # ... plus (scheme base) and each imported library
emit repl --dump                    # per-form, for a whole session
```

`--dump-all` is the one to reach for when you suspect a library, not your program. See
[`PIPELINE.md`](PIPELINE.md) for what each stage means.

## Narration

Tools narrate to stderr and keep stdout for data, so you can pipe results safely. `EMIT_VERBOSITY`
controls how much:

```sh
EMIT_VERBOSITY=quiet   emit build myproj      # errors only
EMIT_VERBOSITY=verbose emit repl              # per-library detail
```

See [`OUTPUT.md`](OUTPUT.md) for the convention.

## Installing

```sh
make install                        # /usr/local/bin/emit + /usr/local/share/emit/
make install PREFIX=$HOME/.local
```

This installs the binary together with everything the commands need beside it, under
`<prefix>/share/emit/`, where the binary's own lookups find it:

- the compatibility manifest and every non-baked library source at its conventional
  `lib/<components>.sld` path, so projects need no installed-library mappings;
- the support files `emit build` needs to link — `tools/llvm-env.sh` for toolchain discovery, the
  `tools/log.sh` it sources, and `src/runtime/runtime.c`, each at the same subpath it has in the
  source tree.

So `emit build` works from an install with nothing beside it and nothing in the environment. If no
C toolchain is discoverable at all — a keg-only Homebrew LLVM, say, where neither `clang` nor
`llvm-config` is on `PATH` — `emit` falls back to the toolchain it was *built* against, recorded in
the binary. `CC` / `GC_INC` / `GC_LIB` override everything; live discovery beats the recorded
values, which are the last resort.

Nothing installed refers back into the tree it was built from, so the checkout can be deleted
afterwards.

## Language support

Emit implements a subset of R7RS-small with explicit extensions. The reference
standard under `docs/r7rs/` describes Scheme, not a claim that every feature is
implemented. The main supported facilities are:

| Area | Supported surface |
| --- | --- |
| Core language | Procedures with fixed, dotted, or rest-only parameters; application and `apply`; lexical bindings, mutation, recursion, proper tail calls, and multi-form programs. Program definition initializers and intervening expressions execute in source order. Internal definitions precede expressions in their body. |
| Macros | Hygienic `syntax-rules`, `define-syntax`, lexical `let-syntax` and `letrec-syntax`, internal syntax definitions, and exported library macros with definition-site binding context. |
| Data | Bounded exact integers, inexact real numbers, booleans, pairs/lists, interned symbols, Unicode characters and strings, mutable vectors and bytevectors, records, and Emit's hash-table extensions. |
| Multiple values | `values` and `call-with-values`, including zero or many values. Live escape continuations and continuable exception handlers can also deliver multiple values. |
| Control and errors | `dynamic-wind`, escape-only `call/cc`, `with-exception-handler`, `raise`, `raise-continuable`, `guard`, and catchable error objects. |
| Libraries and portable source | R7RS `define-library`, imports and exports, nested `only`/`except`/`prefix`/`rename` import sets, `include`, `include-ci`, and `cond-expand`. |
| I/O and processes | Textual file/string ports, datum reading and writing, command-line arguments, environment access, and process exit. |

[Modules and libraries](MODULES.md) lists the shipped libraries and extensions.
[LLVM conventions](../LLVM.md#ir-conventions-used-by-this-project) describes tagged
values, the uniform calling convention, and runtime representation.

## Limits you will hit

Emit is a real compiler with a deliberately small surface. The ones most likely to affect a
project:

- **Transformers are `syntax-rules` only.** `(export twice)` over a
  `define-syntax` is supported, bare or renamed, and its template may reach the library's private
  names. Lexical syntax bindings and internal syntax definitions also work;
  `syntax-case` and procedural/identifier transformers are unsupported. See
  [lexical macros and compile-time interfaces](MODULES.md#lexical-macros-and-compile-time-interfaces).
- **Imports must resolve to available libraries.** `only`, `except`, `prefix`, and
  `rename` work in programs, libraries, and the REPL. Conflicting bindings require
  selection or renaming; an import set naming an absent export is an error. See
  [import sets](MODULES.md#import-sets).
- **A library may be assembled from several files.** `(include "f.scm" ...)` splices a file's forms
  into the body, `(include-ci ...)` does the same case-folded, `(include-library-declarations
  "d.scm")` splices *declarations* (a shared `export` list, an `import` block), and `(cond-expand
  ...)` selects declarations by feature. A filename resolves **beside the file that named it**, so a
  library directory carries its own pieces. `include`, `include-ci`, and
  `cond-expand` also work in programs, at the REPL, and in bodies;
  `include-library-declarations` is for library declarations. See
  [portable sources](MODULES.md#portable-sources).
- **A library using `define-record-type` must import `(scheme base)`** — the constructor it lowers
  to builds its field vector with `list`.
- **Numbers**: fixnums and flonums. Exact integers span `[-2^60, 2^60)` and an out-of-range result
  is a reported error, not a wrapped value; there are no bignums or exact rationals yet, and
  `(sqrt 4)` is `2.0` (use `exact-integer-sqrt` for the exact answer). Because there are no exact
  rationals, **`1/2` is a reported error, not a value and not a symbol** — R7RS allows an
  implementation either to report an unrepresentable exact literal or to represent it inexactly, and
  Emit reports, so the missing feature says so instead of quietly changing your number. Every `n/m`
  is refused, including `4/2` and `#i1/2`, whose values Emit could represent: partial support would
  advertise a notation that is not there. Write `0.5`, or `(/ 1 2)`.
- **Lexical syntax**: line comments `;`, **nested** block comments `#| … |#`, and datum comments
  `#;` (which discards the next datum) all work everywhere they should. Number literals take the
  R7RS radix and exactness prefixes — `#x1f`, `#b1010`, `#o17`, `#d99`, `#i42`, `#e1.0`, and the
  two-prefix combinations `#x#e1f` / `#e#x1f` — in either case; a decimal point or exponent stays
  radix-10 only. The three non-finite tokens read in any case, so `+INF.0` is `+inf.0`.
  `|bar quoted identifiers|` read (with `\|` and `\xHH;` escapes) and are ordinary
  symbols, so `(eq? '|foo| 'foo)` is `#t`, and `write` emits the bars for a symbol whose name would
  not read back without them. Both boolean spellings read (`#t`/`#true`, `#f`/`#false`). Character
  literals take the R7RS names — `#\alarm`, `#\backspace`, `#\delete`, `#\escape`, `#\newline`,
  `#\null`, `#\return`, `#\space`, `#\tab` — plus the extensions `#\nul`, `#\altmode`, `#\esc`, and
  `#\page`, and the hexadecimal form `#\x03BB` (bare `#\x` is still the letter). **An unknown
  character name is a reported error**, not the first letter of the name: `#\alarmm` says so rather
  than quietly meaning `#\a`. Strings take `\a` and `\b` beside `\n \t \r \\ \" \xHH;`, and a
  backslash before a line break is the R7RS **line continuation** — the break and the next line's
  indentation contribute nothing. `#!fold-case` / `#!no-fold-case` persist through a source or
  input port, and `#0=` / `#0#` datum labels reconstruct shared and circular pairs and vectors.
- **Continuations have dynamic extent.** `call/cc` supports non-local exit while
  its capturing call is live, including delivery of zero or multiple values.
  Invoking it after that call returns raises a lifetime error. Unlimited-extent,
  re-entrant continuations for generators, coroutines, or backtracking are not
  implemented. `dynamic-wind` runs cleanup during escapes.
- **Exception handlers distinguish continuable delivery.** `with-exception-handler`
  installs a handler for the dynamic extent of its thunk. A handler invoked by
  `raise` must escape; returning from it reaches the unhandled-error path.
  `raise-continuable` instead resumes with all values returned by the handler.
  A non-matching `guard` re-raises in the guard's dynamic environment, after
  intervening cleanup, rather than in the original `raise` environment.
- **A runtime-detected error is a condition you can catch.** A wrong-typed argument, an
  out-of-range index, a negative size, an exact-integer overflow, a division by zero, and `apply`
  with an improper last argument all raise into the same handler chain `raise` uses, so a `guard`
  around them works and the diagnostic arrives as the error object's message with no irritants.
  Runtime arity mismatches from indirect or `apply` calls are catchable too;
  known-arity direct calls can be rejected during compilation instead.
  Uncaught runtime errors report and abort. Exhausting the escape/guard frame
  stack and allocation failure remain fatal runtime failures.
- **`read-error?` and `file-error?` answer for their own sources.** A malformed `read` raises a read
  error, an unopenable file or a failed `delete-file` raises a file error, `error` raises neither,
  and a caught runtime trap is an `error-object?` of neither kind. There is no `error-object-kind`
  — R7RS-small has none, and these two predicates are the whole of the surface.
- **Ports are textual and buffered in memory.** Binary ports, bytevector I/O,
  and `char-ready?` are unsupported. Input files are read completely when opened;
  standard input is read on its first use. `read-char`, `peek-char`, `read-line`,
  `read-string`, and `read` take an optional port that defaults to
  `(current-input-port)`, so `(read-line)` reads standard input. See [how input ports read](PRIMITIVES.md#file-input-reads-on-demand).
- **Some standard libraries are absent.** `(scheme eval)`, `(scheme lazy)`,
  `(scheme repl)`, and `(scheme r5rs)` are not implemented. `(scheme complex)` is
  outside the real-only numeric surface. `(scheme time)`'s `current-second` returns
  POSIX (UTC-based) seconds rather than the TAI seconds R7RS specifies, as most
  implementations do; `current-jiffy` counts nanoseconds of a monotonic clock.
- **Non-tail recursion is deep, and running out of stack is reported.** Scheme code runs on
  a 1024 MB stack by default, which holds roughly 16 million non-tail frames on every
  execution path. `EMIT_STACK_SIZE` sets it in megabytes, for `emit run`, `emit repl`, and
  a built executable alike; for example `EMIT_STACK_SIZE=4096 ./myprog`. If the stack is
  exhausted, the program prints `emit: stack overflow` on stderr and exits 1, keeping what
  it already wrote to standard output. A `guard` or exception handler cannot catch it, and
  an `emit repl` session ends.
- **The final value is printed**, as shown above.

## If you are also changing the compiler

Some library sources under `lib/` are generated from `src/prelude.scm` and the
partition declarations in `src/prelude-surface.scm`; their headers identify them
as generated. Other libraries are hand-authored or vendored. Edit the generator
inputs for generated files. The baked `(scheme base)` in the binary wins over a
manifest entry, so editing `lib/scheme/base.sld` does not change what a command
sees until regeneration. Committed IR under `bootstrap/` is never silently rebuilt.

See [compiler development](DEVELOPMENT.md#regenerating-the-compiler) for the
source map, explicit regeneration procedure, and required validation.

## Where to go next

- [`MODULES.md`](MODULES.md) — the module system in full: the export table, artifact caching,
  initialization order, cross-unit direct calls, the shipped libraries.
- [`PRIMITIVES.md`](PRIMITIVES.md) — how primitives are ordinary shadowable procedures.
- [`PIPELINE.md`](PIPELINE.md) — the pass ladder behind `--dump`.
- [`TRACING.md`](TRACING.md) — tracing procedure calls and returns with `(emit trace)`.
- [`OUTPUT.md`](OUTPUT.md) — the narration convention.
- [`PERFORMANCE.md`](PERFORMANCE.md) records performance measurements and design decisions.
  [Open performance issues](https://github.com/bwbensonjr/emit/issues?q=is%3Aissue+is%3Aopen+label%3Aperformance)
- `demos/` — around eighty small programs, each a working example of one feature.
