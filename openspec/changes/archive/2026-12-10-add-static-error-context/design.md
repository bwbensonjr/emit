# Design

## Context

See proposal.md for motivation and specs/runtime-diagnostics/spec.md for the observable contract.

Where things stand today:

- **The arity check is in the callee.** `emit-arity-check` (`src/emit.ss`) emits the argument
  count compare into each procedure's own prologue and calls `rt_arity_error(expected, got)`
  (`src/runtime/runtime.c`). That writes `rt_trap_msg` (a fixed 128-byte buffer) and calls
  `rt_trap_deliver`. Because the failing procedure is the one emitting the check, its identity is
  a compile-time fact.
- **Closures carry no name.** A closure is `{code-ptr, cap...}` tagged 4. Code labels come from
  `fresh-code-label` (`src/passes/lower.ss`) as anonymous `code_N`. The exception is library
  top-level procedures, which get the stable `<unit>:code:<name>` label from
  cross-unit-direct-calls.
- **Names are visible to `lower` without changing the IR.** A top-level initializer is a
  `global-set!` of a `lambda` on the lowered spine. A `letrec` or closure block is lowered with its
  binding names beside the labels it allocates. Internal definitions and named `let` reach
  `lower` as `letrec`. Rename has suffixed local names (`f.3`).
- **The reader knows top-level positions.** `rd-all` (`src/prelude.scm`) loops over a whole
  source string by character index, so each top-level form's start index is available. A line is
  a newline count over the prefix. Nested data are plain pairs with no positions. The Chez
  driver reads with Chez's `read` (`read-forms`, `src/compile.ss`).
- **`load` re-renders.** `load` reads a file, then sends each form to the host as rendered text
  (`%load-render`, `%load-request`). It tracks the current file in `%load-path`, which already
  handles nested loads.
- **Every hosted error is reported twice.** `rt_raise` (an unhandled raise) and `rt_trap_deliver`
  (a trap with no raiser) both `fprintf(stderr, msg)` *before* checking whether a host has set
  `rt_trap`. A host that catches the error then reports it again: `emit run` prints
  `emit run: trap: <msg>` (`src/emit.cpp`), and the REPL prints `!trap: <msg>` on stdout, where
  `load` has already prefixed `load: <path>: `. A built executable has no host
  (`rt_trap == NULL`), so it prints once and exits 1. That is the only path that is already right.
- `make regen` and the cross-path byte-identity of emitted IR (Chez vs native) constrain every
  choice here. So does the content-addressed artifact cache.

## Goals / Non-Goals

**Goals:**

- Every piece of new information is computed at compile time. The only runtime addition is one
  store per top-level form.
- The REPL, `emit run`, and built executables share one mechanism, so dev-to-ship fidelity holds.
- Determinism: the IR stays identical across the Chez and native paths and across working
  directories.

**Non-Goals:**

- Any dynamic call information: backtraces, the procedure in which a primitive failed, caller
  identity. The decisions below leave room for a follow-on that adds a code-address table and a
  frame walk. Decision 2's per-procedure descriptor is the natural row of that table.
- Positions below a top-level form.

## Decisions

### D1. Names come from `lower`, not from a new IR field

`lower` derives a procedure's source name at the three places it already sees a binding name
beside a lambda: a top-level `global-set!` initializer, a closure or `letrec` block, and a known
local procedure. It strips rename's suffix. Anonymous lambdas get no name.

*Alternatives:* a name slot on the `lambda` IR node would touch every pass's patterns for
information only the last two stages use. A name word in each closure object would cost one word
per closure allocation at runtime, and the callee does not need it, since it knows itself.

The name-stripping rule must match how rename suffixes names. A legitimate user name containing a
`.` (`foo.min`, see LLVM.md) must survive, so the stripping is keyed to rename's exact suffix
form, not to the last dot.

### D2. One static descriptor per named procedure, passed to `rt_arity_error`

For each named code block, `emit` writes a private constant descriptor `{name, file, line}`
(null-terminated strings plus an i64). The arity-error branch passes it:
`rt_arity_error(i64 expected, i64 got, ptr desc)`, with `null` for anonymous procedures. The
descriptor sits only on the cold branch, after `unreachable`-terminated error blocks, so the
successful path is unchanged.

`rt_arity_error` formats `<name>: arity error: ...` into the message. It records the descriptor in
a runtime cell, `rt_trap_callee`, for the reporter (D5) and does not fold the location into the
message. That keeps `error-object-message` free of paths, which guards would otherwise have to
parse, and keeps the 128-byte buffer adequate. The buffer is checked against a long-name case in
tests, and truncation must keep the `got N` tail readable.

*Alternative:* a code-address-to-name table looked up at trap time. That is the right tool for a
backtrace, but it needs per-unit registration in the JIT. For arity errors alone it is strictly
more machinery than passing a constant.

### D3. Top-level form locations: a scanner in the core, a marker, and a name table

*Revised during implementation. The first version had lowering take a procedure's location from
the most recent marker. That cannot work for batch programs: `collect-toplevel`
(`src/parse.ss`) folds a whole program into one `letrec`, so every top-level procedure lands in
one closure group and their order relative to the markers is lost before lowering runs.*

**Finding the lines.** A scanner in `src/core.ss`, `toplevel-form-lines`, walks the source text
and returns the 1-based starting line of each top-level datum. It handles whitespace, line,
block, and datum comments, strings, `|...|` symbols, character literals, and bracket depth. It is
used only next to the real reader: if its count differs from the number of forms
`read-all-from-string` returned, the unit records no locations rather than wrong ones.
*Alternative rejected:* a line-returning variant of the prelude reader (`rd-all`). The compiler
can only call a prelude name the previous bootstrap already exports, so a new reader name the
compiler uses needs a staged two-pass regen (as `read-all-from-string-ci` did). The scanner lives
where only the compiler sees it, and both drivers share `core.ss`, so the Chez and native output
stay identical.

**The running form.** Before each top-level form other than `import` and `define-library`, the
compile driver inserts `(%form-location <file> <line>)`. It is a primitive with an effect, so it
survives expansion and `begin` splicing. In a program it becomes one of `collect-toplevel`'s
ordered effect bindings, and simplify never drops it. The emitter lowers it to
`call void @rt_set_form(ptr <file>, i64 <line>)`, with the file string emitted once per module.
That call is the one per-form runtime cost.

**Where a procedure is defined.** Before renaming, the driver walks the expanded top-level forms
in order, tracking the most recent marker, and records `name -> (file line)` for each top-level
`define`. Lowering consults that table only for procedures bound at the top level, keyed by the
name with rename's suffix stripped. A procedure lowered inside another procedure's body inherits
that enclosing procedure's location through a dynamic variable set while `hoist-code!` runs, so
an internal `step` reports its enclosing top-level form's line. For library bodies and REPL forms,
which are lowered one form at a time, the driver sets the location as the current form's before
lowering it, and the same inheritance covers inner procedures.

Rules for the marker:

- **Library bodies:** declaration-order rules apply only to user definitions. The marker is
  classified as neither a definition nor a command, so placing it before a definition does not
  turn the following definitions into "after an expression".
- **Tree-shaking:** a marker survives a prune only if the form it precedes survives. Otherwise
  whole and pruned units would differ, which is the byte-identity hazard behind the
  cross-unit-direct-calls label rule.

*Alternatives:* a parallel list of lines handed alongside the form list does not survive
`begin` splicing or macro-generated top-level forms without bookkeeping in each stage. A global
pair-to-position table costs a hashtable insert for every list the compiler reads, including its
own 400 KB self-compile, and macro expansion copies pairs, so it would also be sparse.

### D4. Which file name is recorded

- `emit run` and `emit build` record the path as given on the command line.
- `load` records the resolved path it already keeps in `%load-path`, which is relative when the
  user wrote it relative.
- Library units record the library's conventional path under a root, derived from its name:
  `(aoc grid)` records `aoc/grid.sld`. *Revised during implementation:* the path the host
  resolved depends on how the root was spelled and on which host compiled the library, and the
  Chez driver and the native host must emit identical library IR. The name-derived path is the
  same on both hosts, on every machine, and in every cached artifact, and it is never absolute.
  For a manifest entry whose source is not at its conventional path, it is the library's
  location as a user would look it up, not the literal file.
- Members of the standard library's partition (the prelude's generated `.sld` files) record
  names but no file.
- Standard input records `<stdin>`.
- Forms typed at the prompt get no marker, so the cell is cleared and no context line is printed.

These choices keep artifacts byte-identical across working directories (spec: "Artifacts stay
reproducible"). The artifact cache key already covers the source, so a moved file under the same
root reuses the same artifact correctly. Prelude and baked standard-library units record names but
no file: their positions point into generated source and would mislead.

### D5. `load` takes each form's line from its port

*Revised during implementation.* `load` (`src/prelude.scm`) reads one datum at a time from a port
and sends each form to the host as rendered text (`%load-render`, `%load-request`), so the text the
compiler sees has lost its position. The line therefore comes from the port. Before each `read`,
`load` skips inter-form whitespace and comments from the port's current buffer index and counts
newlines up to that point, giving the next form's starting line. It then prefixes the rendered
text with `(%form-location <path> <line>)`, which the REPL's per-form path compiles like any other
top-level form. That needs no new request field or host change, and no new name the compiler calls.

The REPL session binds this one raw primitive, `%form-location`, so a loaded marker resolves;
the interaction environment otherwise keeps compiler primitives out of reach. Typed at the
prompt, it only sets which form the next report names.

*Revised during implementation:* there is no explicit save and restore of the cell around a
nested load. It would need a new primitive inside `(scheme load)`, which the partition generator
loads from disk under the seed compiler during regen, and the seed cannot resolve a primitive it
does not have. Restoring is not needed for the specified behavior anyway: the outer file's next
form begins with its own marker, so a later error names the outer file again. The only
misattribution left is an error raised by `load`'s own cleanup between two forms, which names the
inner file's last form.

`load` is ordinary library code. It reads the port's buffer and index through `(emit internal)`,
which `(scheme load)` now imports; the seed's `(emit internal)` already exports both, so the
generator-loaded `lib/scheme/load.sld` stays compatible with the seed.

### D6. Whoever catches the error reports it, through one formatter

**Ownership rule:** the runtime prints an uncaught error only when no host will catch it
(`rt_trap == NULL`, the built executable). When a host has set `rt_trap`, the runtime records the
message and longjmps without printing, and the host owns the single report. The two runtime
printing sites (`rt_raise`, the fall-through in `rt_trap_deliver`) both move behind that test.
Printing before the test is the whole cause of the doubled output.

**Formatter:** one runtime function, `rt_report_uncaught(FILE *)`, writes the message and the
context lines it derives from `rt_trap_callee` and `rt_current_form`:

```
f: arity error: expected 3 argument(s), got 2
  f is defined at day-06.scm:3
  while evaluating the top-level form at day-06.scm:8
```

Each path calls it:

| path | caller | stream | framing |
|---|---|---|---|
| built executable | the runtime, before `exit(1)` | stderr | none |
| `emit run` | the host's trap branch | stderr | none, because the `emit run: trap: ` line is deleted |
| `emit repl` (typed or `load`) | `run_thunk`'s trap branches | stdout | the message line is prefixed `!trap: `, and context lines follow it |

**Option A of the exploration:** `emit run` uses the executable's exact bytes rather than adding
a prefix of its own. The spec then holds `emit run` and the executable to byte-identical stderr,
which is the strongest form of dev-to-ship fidelity available here. The REPL keeps `!trap:`
because that line is its result-channel protocol, which many suites match. Only its stray stderr
copy goes away.

**Context lines in the REPL go to stdout**, right after `!trap:`, so they stay ordered with the
result line instead of interleaving with stderr. A form typed at the prompt, which has no file,
produces no context lines, so an exact-stdout REPL expectation changes only where the error is
an arity error of a named procedure, which now leads with the `<name>: ` prefix (D2).

**Narration conventions:** `emit run`'s narration (`docs/OUTPUT.md`, controlled by
`EMIT_VERBOSITY`) is separate from the program's diagnostic. Under verbose narration, `emit run`
may still announce the program's failure as a narration event, but it must not repeat the message.

**Cell lifetime:** neither cell is cleared when a handler takes a condition. The running-form
cell must not be: the form is still running after a `guard` catches inside it, and its next error
belongs to it. The callee cell is instead checked when it is read: the "defined at" line is written
only while the message still contains `<name>: arity error:` for that callee, so an unrelated error
raised after a caught arity error cannot inherit a stale callee. The check also holds through
`load`, which re-raises with its `load: PATH: ` prefix in front of the same message. The REPL host
clears the form cell before each prompt form, and each top-level form's marker overwrites it. A
condition caught by `guard` is never formatted.

**Compile-time traps:** reports such as `error: compiler trap:` and `error: library init trap:`
(`src/emit.cpp`) come from the host's own guarded calls into the compiler. Under the ownership rule
their runtime stderr copy also disappears, leaving the host's `error:` line as the single report.
That is the intended result, not a side effect to suppress. This change does not alter their
wording.

## Risks / Trade-offs

- [Every unit's IR changes, including the compiler's own] -> This is a `make regen` barrier
  crossing. Land compiler edits, then regen once, then the full native suite, the source check, and
  the classified reference suites (CLAUDE.md "Build Workflow"). No reformat is mixed in.
- [Binary size grows by one descriptor per named procedure plus one location per top-level
  form] -> Measure `build/emit` and a small `emit build` executable before and after, and record
  the results in the change. Names are short and the descriptors deduplicate the file string per
  unit. If the growth matters, a later `--no-debug-names` can drop descriptors without changing
  semantics.
- [The Chez driver and the native driver disagree on form lines (for example the shebang line or
  `#;` datum comments)] -> The cross-path IR identity check catches any disagreement.
  shebang-scripts already preserves line numbering by keeping the newline.
- [Approximate lines mislead in a very large top-level form] -> This is accepted and stated in
  the spec: the line is the form's first line. Finer positions are the follow-on's job.
- [The `rt_trap_msg` length is overrun by a long name] -> The name is truncated, never the
  counts, and a test covers it.
- [The tracing library's wrapper changes which name an arity error shows] -> A procedure traced as
  `f` must still report `f`. A test confirms that the traced wrapper's own lambda either carries
  the traced name or is anonymous, so the inner procedure's name is what is shown (spec
  execution-tracing: "same arity error").

- [Tests or scripts depend on the duplicated stderr copy or on the `emit run: trap:` line] -> No
  spec, test, or doc names `emit run: trap:` today. Suites that merge `2>&1` and count or match the
  message are audited during implementation and updated to expect one copy. A suite asserting that
  a REPL error appeared on stderr moves to the `!trap:` line.
- [A host that set `rt_trap` but never reports leaves an error silent] -> Every `rt_trap` setter
  in `src/emit.cpp` is listed in the tasks, and each is checked to report on its catch branch. The
  framed embedding host already reads `rt_trap_msg` for its result channel and so loses nothing.
  The last trap message stays available in `rt_trap_msg` for any such host.

## Migration Plan

There is no data migration. Code matching an arity-error message exactly must allow the new
`<name>: ` prefix. Scripts that grep `emit run`'s stderr for `emit run: trap:` must match the bare
message instead. Record both in `CHANGELOG.md` under the minor bump this feature takes.

## Open Questions

- The exact wording of the two context lines can be settled during implementation, as long as
  each names what the spec requires.
