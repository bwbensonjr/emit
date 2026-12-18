# Design

## Context

See `proposal.md` for the four defects. This section records only the current mechanics the
decisions build on.

**How `load` compiles today.** `load` (`src/prelude.scm`) reads one form at a time from a file
port. For every form except `import` and `define-library`, it renders
`(begin (%form-location PATH LINE) FORM)` through a string output port and sends the text to the
host as mode 1. The host compiles it with `compile-one-form` (`src/repl-core.ss`), which takes the
compile-time location from the first marker, and then invokes the entry. One form is one unit.
`resolve-globals` (`src/parse.ss`) raises `unbound variable` for a name that no earlier unit
defined. That is the per-form rule in the `interactive-repl` spec.

**How a top-level group compiles today.** `repl-compile-source-form` expands the form. When the
expansion has more than one piece, it calls `repl-register-define!` on every `define` before
lowering any piece. `repl-env-define!` allocates a fresh generation (`NAME.gN`) for each one. So
pieces in a group resolve each other in either order: a prompt `begin` of mutually recursive
procedures works today. The global names known before the group (`prior`) are captured before
registration and declared external. One gap, shown by the probes during proposal research: a
piece that reads a name before the group's own `define` of it gets the new, still-zero slot.
`(begin (define saved ev) (define (ev) 20))` traps when `saved` is called, while the same forms
typed one at a time save the old `ev`.

**Locations.** `*form-location*` (`src/passes/lower.ss`) is the location of the single form being
lowered. A group sets it once, from its first marker. The runtime half, `%form-location` markers
executed in order, is already per piece.

**Load errors.** `%load-check` raises `(error 'load (string-append path ": " msg))`. The `guard`
in `load` passes that through `%load-reraise`, which adds `load: ` plus `%load-file-prefix`. The
prefix check looks for a message starting with `PATH:`, but this one starts with `load: PATH:`,
so it is added a second time (#244).

**String-port storage.** `docs/PERFORMANCE.md` P22 already analyzes this and chooses option A:
hang the storage off the port record. It rejects a finalizer (B) and freeing at `close-port` (C).
This design adopts that analysis and settles the points P22 left open. Today `port_slots`
(`src/runtime/runtime.c`) is `GC_MALLOC_UNCOLLECTABLE`, so it roots every `port_slot`, and through
it every buffer. Slots are never reused. A port record holds only the fixnum handle in field 0.
Field 2 (`buf`) is unused (`#f`) for a textual output port. Scheme code runs on one mutator thread
at a time (`rt_run_on_big_stack` joins its stack thread), and the installed libgc is the threaded
build (8.2.12 here).

## Goals / Non-Goals

**Goals:**

- A loaded file whose definitions refer to each other compiles under `load` as under `emit run`.
  Everything that is not a definition keeps today's form-at-a-time ordering.
- One rule for redefinition inside any group, at the prompt or from `load`.
- One place adds load context to an error message.
- String-port memory is bounded by the reachable ports, with no finalizers and no change to the
  `close-port` / `get-output-string` contract.

**Non-Goals:**

- Forward references at the prompt. Option 2 of #243, which allocates a slot for an unbound name,
  is not taken. The per-form rule stays as specified.
- Hoisting lambda-valued definitions the way a batch program does. `emit run` initializes
  procedure definitions before expressions, so `(define x (f 1)) (define (f y) y)` works there. In
  a group it remains a runtime trap. A follow-up issue records that remaining fidelity gap.
- A clearer message for calling a not-yet-initialized group slot. Today it reports "not a
  procedure: got a fixnum".
- Reclaiming file ports, which still require `close-port`, or the port table's own slot
  pointers.
- Exact rationals or bignums for `exact-integer-sqrt` (#27).

## Decisions

### D1. Group runs of definitions in the loader, not in the compiler

`load` reads ahead while forms are definitions and sends each maximal run as a single
`(begin M1 F1 M2 F2 ...)` text. A definition is a form whose head is one of `define`,
`define-values`, `define-record-type`, or `define-syntax`. Any other form, including `import`,
`define-library`, `include`, `cond-expand`, a nested `begin`, or a call to a user-defined defining
macro, first flushes the pending run and is then sent alone, exactly as today. A run of one is
byte-for-byte today's text.

The head test is syntactic. The loader cannot see session bindings, so a user who rebinds
`define` gets a run boundary in the wrong place. Getting the boundary wrong only ever costs
today's behavior, never a new one, so the shallow test is safe.

*Alternatives:*

- **Group the whole file.** Rejected. A `(load "helpers.scm")` expression would then run after
  the forms that use its definitions were compiled. That breaks the most common way files are
  composed, and also the `source-loading` scenario that a reader error lets earlier forms run.
- **Forward references to undefined globals (#243 option 2).** Rejected. It changes the prompt's
  specified behavior and adds an unbound-slot state to the generation model.
- **Have the host or compiler decide the grouping.** Rejected. The loader already owns reading
  and ordering, and a mode-1 request is one compile. Splitting the grouping decision across the
  boundary would add a protocol for no gain.

### D2. Reader errors and EOF flush the pending run first

The read-ahead catches a condition raised by `%read-port`. It flushes, meaning it compiles and
runs the pending run, and then re-raises the read error. This keeps the "Reader error after
completed forms" scenario. The loop already clears the running-form marker before each read
(change `locate-read-errors`, D4). It must also clear the marker after a flush that precedes a
re-raised read error, and after the final flush at EOF. Otherwise the run's last
`%form-location` marker would be reported as the form being evaluated when the reader failed, or
would leak into whatever runs next. If the flush itself fails, that error propagates and the read
error is dropped, because the run comes first in file order.

### D3. Per-piece compile-time locations in a group

In `repl-compile-source-form`, the lowering loop sets `*form-location*` from each
`%form-location` piece as it passes it. So a procedure lowered after marker *k* reports marker
*k*'s line. Batch programs already get the same per-definition answer from
`toplevel-form-locations`. A group typed at the prompt has no markers and is unaffected.

### D4. A group's new generation starts from the generation it replaces

When a group registers a name that the session already binds, it records that prior mangled
symbol before registering. The emitted group thunk then begins by copying the prior slot into
the new slot (`(set! NAME.gNEW NAME.gOLD)`) before any piece runs. The prior symbol is already in
`prior`, so the module declares it external with no new mechanism. Defining a name twice in one
group already resolves every reference to the last generation, which makes it one variable, as
the `interactive-repl` delta specifies.

Why this rule: it is the only one that keeps both behaviors the specs require.

- `(define saved-proc evolving-proc)`, followed in the same run by a redefinition, sees the old
  value. This is the existing `source-loading` reload scenario, which plain grouping would break.
- Forward references in a re-loaded mutually recursive file reach the new definitions, because
  every reference in the group is to the new generation.

Forms compiled earlier keep their own generation, so redefinition stays prospective.

*Alternatives:*

- **Resolve a pre-definition read to the old generation.** Rejected. On reload, `f` would keep
  calling the old `g`, so editing `g` would silently not take effect.
- **Group only names the session has never defined.** Rejected. Reloading a file is the case
  #243 is about.

A name whose prior binding is not a session generation, such as an imported or prelude binding,
must either be copied through its own access path or be left out of the copy. Task 2.3 pins the
behavior with a test that redefines a standard procedure in a group.

### D5. Exactly one place adds load context

`%load-check` raises the host's message as a plain `error` with a string first argument, so it
has no who-prefix and no path. `%load-reraise` stays the only place that adds `load: PATH: `, and
its `%load-file-prefix` check for already-located read errors is unchanged. A nested failure
crosses each `load`'s `guard` once, so the message reads `load: outer.scm: load: inner.scm: msg`.
That names the outermost file and the file that failed, each once, with no extra state.

*Alternative:* pass an error through unchanged if an inner load already located it, so only the
innermost file is named. Rejected. It needs an identity side channel to tell the loader's own
errors from user errors that happen to start with `load: `, and the chain is more useful.

### D6. The port record references the slot, and the table refers to it weakly

This follows P22 option A, with these refinements.

- **What is referenced.** The record references the `port_slot` struct, not the buffer. A
  growing buffer is reallocated, so a reference to the buffer would go stale. The slot owns
  whichever buffer is current.
- **How the record gets the reference.** A new primitive, `%port-output-storage`
  (`rt_port_output_storage`), maps a string-port handle to the slot's address.
  `open-output-string` stores the result in record field 2, which is unused for a textual output
  port, and the layout comment is updated. The address is at least 8-byte aligned, so as an Emit
  value it has the fixnum tag. Scheme code never reads it. It exists so that the conservative
  collector, which scans record fields, sees the slot.
  - *Alternative:* return `(handle . storage)` from the existing open primitive. Rejected. During
    `make regen` the seed's old baked prelude runs against the new runtime, and it would read a
    pair as a handle.
  - *Alternative:* make the handle itself the address. Rejected. It would change every handle
    decode, including the current-output cell.
- **How the table stops rooting it.** For a string port, the table entry stores
  `GC_HIDE_POINTER(slot)` and registers a disappearing link on the entry, so the collector
  nulls the entry when the slot dies. File-port entries stay strong and unchanged. Reading a
  string-port entry reveals the pointer, and the resolved `sink *` stays on the C stack for the
  rest of the call. With one mutator thread, no collection can run between the read and that
  stack reference, so no allocation lock is needed.
- **Growth.** When the table doubles, each hidden entry's link is moved with
  `GC_move_disappearing_link` (libgc 7.4+). The alternative, a chunked table whose entries never
  move, costs a redesign of handle indexing for no other benefit.
- **Reuse.** When the table is full, `port_alloc_slot` sweeps it once for nulled entries into a
  free list, and doubles anyway if the sweep reclaimed less than a quarter of the capacity. Both
  sweep and doubling stay amortized O(1) per open, which keeps `test/string-port-scaling-tests.sh`
  and the io-ports "costs the same whether or not they are closed" scenario true.
- **Why reuse is safe.**
  - A handle is reused only after its slot was collected.
  - The slot is collected only once the record is unreachable.
  - Every path that presents a handle reads it from a live record, except
    `rt_current_out_handle`, and the current-output-port parameter holds that port's record.
  - Runtime entry points resolve the handle to its slot before they allocate.

  The same invariant explains why `get-output-string` after `close-port` works: the call's
  argument is the record.

### D7. `exact-integer-sqrt` guards its argument

`(exact-integer-sqrt n)` checks `(and (exact-integer? n) (>= n 0))` before calling `%isqrt`, and
otherwise raises `error` with `exact-integer-sqrt` named and `n` as the irritant. Error messages
here follow the existing prelude style (`numerator`).

## Risks / Trade-offs

- [A long run of definitions compiles as one large unit and may hit superlinear compile time
  (#255)] → Measure load time for a file of 1,000 and 2,000 small definitions before and after.
  `emit run` compiles the whole file as one program anyway, so parity is the bar. If it is badly
  worse, report it on #255 rather than capping run length. A cap would reintroduce #243 at the
  cap boundary.
- [A compile error late in a run now discards earlier definitions in that run] → This is
  specified, and it matches `emit run`. The diagnostic still names the failing form's line.
- [D4's copy meets an imported or prelude binding] → Covered by D4's note and a dedicated test
  (task 2.3).
- [A string-port handle is used after its record died, writing into a reused slot] → D6's
  invariant, plus a test that keeps a port current across heavy allocation (io-ports "A current
  output string port survives collection") and one that keeps a closed port reachable.
- [Conservative scanning can keep a dropped buffer alive by a false pointer] → The retention
  test asserts a ratio across 4x the iterations, not zero retention.
- [A new primitive used by the prelude needs the seed to accept it during regen] → It is used
  only in `(scheme base)`. The generator-loaded `lib/scheme/{file,read,load}.sld` files do not
  call it, so a single `make regen` converging at iteration 2 is expected. If pass 1 fails on the
  primitive, land it in two passes: first the runtime and primitive, then the prelude use.

## Migration Plan

No data or format migration. Users see the three behavior differences listed in the proposal,
all recorded in `CHANGELOG.md` under 0.22.0. Rollback is a revert of the change's commits
followed by `make regen`.
