# Design

## Context

See proposal.md for the motivation. This change has two independent halves. They share a pull
request because each is small and both are portability fixes that a single minor release can
carry.

**Sorting.** No snow-fort package provides SRFI 132. The only source is the reference
implementation at `github.com/scheme-requests-for-implementation/srfi-132`, commit `3e94af4`
(2026-04-12), directory `sorting/`. That code is Olin Shivers' SRFI 32 code, adapted by John Cowan
and William Clinger. Shivers' files carry a permissive "do as you please, keep this notice"
licence, and Clinger's test program is MIT. Its `(srfi 132 sorting)` library imports
`(scheme base)` (renaming `vector-copy`, `vector-copy!` and `vector-fill!` so it can define its
own `vector-copy`), `(scheme cxr)`, and `random-integer` from `(srfi 27)`. Emit ships all three.
During planning, the reference was loaded from a scratch library root under Emit 0.13.0. Three
obstacles came up in order:

1. `132.sld` holds two `define-library` forms. Emit's resolver requires exactly one per file
   ("source is not exactly one define-library form").
2. `%vector-merge!` (`vmsort.scm`) has nine fixed parameters. Library code definitions are limited
   to 8 (`repl-arity`, `src/emit.ss:1678`), on both `emit run` and `emit build`. Filed as #215.
3. Once those two were worked around in scratch, `list-sort`, `list-stable-sort`, `vector-sort`
   and `vector-find-median` returned correct results. `(vector-find-median < #(1 2 3 4) 0)` gave
   `2.5`.

Running the upstream test program was not attempted during planning. Separately, a probe showed
that non-tail recursion of 300,000 frames segfaults under both execution paths (#216). The
reference's `list-merge`, the merge inside `list-merge-sort`, and both
`*-delete-neighbor-dups` procedures recurse once per element of their output. The quicksort and
heapsort paths are not affected: quicksort recurses on the smaller partition and iterates on the
larger, so its depth is O(log n).

**Input defaults.** `read-char`, `peek-char`, `read-line`, `read-string` and `read` are pure
prelude Scheme over a slurped string and a cursor (`src/prelude.scm:2226-2287`), with fixed arity.
The output procedures get their optional port from the compiler's integrable-primitive table,
which is a runtime-backed mechanism the input side does not use. `case-lambda` is a library macro
(`(scheme case-lambda)`), not available where the prelude defines these. The generator copies
these definitions, with the private helpers they reference, into `lib/scheme/base.sld` and
`lib/scheme/read.sld`. `src/prelude-surface.scm` lists which helpers stay private per library.
Under its design D10, a stateless helper that raises, such as `%check-input-port`, is defined
again in each library that needs it, not shared from the substrate.

## Goals / Non-Goals

**Goals:**

- The port records exactly what was changed from the pristine reference and why, so
  `upstream → patch → lib/srfi/132` reproduces byte for byte. Each workaround can be reverted
  when #215 or #216 is fixed.
- The upstream test program runs with its assertions unchanged.
- Input procedures with an explicit port behave exactly as before.

**Non-Goals:**

- Faster sorting than the reference. The `(rnrs sorting)` fast path and `sortfaster.scm` are
  dropped because Emit has no R6RS libraries.
- Fixing #215 or #216 in the compiler or runtime.
- Making input procedures integrable primitives. Reading slurped stdin interactively
  (`%port-buf`) is also out of scope, and is documented instead.

## Decisions

### D1. Port the reference implementation, laid out as one library with nested includes

The port has `lib/srfi/132.sld` as the single `(define-library (srfi 132) ...)` form, and the
reference's implementation files under `lib/srfi/132/`, included with relative paths. This is the
same shape as `lib/srfi/64.sld` with `lib/srfi/64/`. The library body is the reference's `else`
branch: `delndups`, `lmsort`, `sortp`, `vector-util`, `vhsort`, `visort`, `vmsort`, `vqsort2`,
`vqsort3`, `sort`, and `select`, plus the portable `assert` fallback. The `(rnrs ...)`
`cond-expand` branches, `merge.scm` and `sortfaster.scm` are not shipped.

*Alternatives.* Writing a new sort from scratch was rejected. It gives up the SRFI's own test
program and a mature, reviewed algorithm set, for about the same patch size. Shipping only the
list subset was also rejected. Once the arity workaround is in place, the vector and selection
code works, so splitting the surface buys nothing. Keeping `(srfi 132 sorting)` as a second
library in its own `lib/srfi/132/sorting.sld` was rejected too. It adds a library and a resolver
round trip for a name no one imports.

### D2. Minimal, labelled adaptations, recorded as a patch against the pristine reference

The patch makes only these changes, each marked with a comment that cites its reason:

- **Library form:** replace the two-library `132.sld` with the single form from D1.
- **Arity (#215):** `%vector-merge!` takes `start2` and `end2` as a trailing rest list
  (`elt< v v1 v2 start start1 end1 . start2+end2`). Its two callers (`vector-merge` and
  `vector-merge!`) pass the same values. The cost is one two-element list per call to a public
  merge, not per element. The internal merge used by `vector-merge-sort` has seven parameters
  and is untouched.
- **Stack depth (#216):** rewrite `list-merge`, the merge inside `list-merge-sort`,
  `list-delete-neighbor-dups`, and `vector-delete-neighbor-dups` so their depth does not grow
  with input length. The list merges and list duplicate deletion build their result in a loop,
  accumulating in reverse and reversing at the end, or extending the tail with `set-cdr!` on
  freshly allocated pairs. This preserves stability and the reference's tail sharing where the
  SRFI permits it. `vector-delete-neighbor-dups` counts the result first, then fills a vector of
  that size.
- Audit `list-merge!` and `list-merge-sort!` (already destructive, iterative by inspection) and
  `select.scm`, and change them only if the million-element tests show a problem.
- **Upstream bug found by that audit:** `%vector-merge-sort!` (`vmsort.scm`) is meant to compute
  "the largest power of 2 <= PFXLEN", as its comment says, but it tests `(<= j pfxlen)` where
  `lmsort.scm`'s `grow` tests `(<= ls2*2 ls)`. That gives the smallest power of 2 *above*
  `pfxlen`, so on strictly descending input each nested `recur` asks for 2 elements again
  instead of halving. Recursion is then N deep and the sort is quadratic. This reproduces with
  the pristine file under Chez (8k/16k/32k descending: 114/433/1699 ms), and on Emit it
  segfaults at one million elements. The port tests `(<= j*2 pfxlen)` instead, which brings 1M
  descending to 69 ms under Chez and 0.8 s under Emit, with sortedness checked across sizes 1 to
  1001 for ascending, descending, and random input. The bug costs time and stack depth but
  never gives a wrong order, and the upstream test program sorts only random vectors of up to
  4,096 elements. So that program passes with the bug restored (checked), and the Emit-authored
  known-answer test pins descending input instead.

The pristine files go in `test/snow/packages/srfi-132-3e94af4/` with digests, plus a patch file
`test/snow/srfi-132-emit.patch`. A drift guard extends the existing SRFI 64 one, so the
"Provenance guards detect drift" scenario covers both ports.

*Alternative.* Waiting for #215 and #216 so the reference could ship unmodified was rejected.
Both are compiler or runtime changes with their own design questions, and they shouldn't block a
library. Pinning the bytes unmodified the way SRFI 1 is pinned isn't possible anyway, because of
the two-library file.

### D3. Run the upstream test program, split into Emit-runnable files

The reference test (`srfi-132-test.sps`) defines `(local olin)` and `(local benchmarking)` inline,
ahead of its program. That is the same single-library-per-file restriction from D2. The test
harness moves those two libraries verbatim into a test-only library root (`local/olin.sld`, with
its includes pointing at the shipped `lib/srfi/132/` sources), and runs the remaining program body
with its assertions untouched. This split is recorded the same way as the library patch. On top
of it, a small Emit-authored known-answer program covers the spec scenarios, including the
million-element cases. Run it both through `emit run` and as an `emit build` executable.

### D4. Optional input port: rest argument plus one private resolver

Each of the five procedures takes a rest list in place of its required port. For example,
`(define (read-line . maybe-port) ...)`, and `(define (read-string k . maybe-port) ...)`. A
private stateless helper `%input-port-arg` returns `(current-input-port)` for an empty list, the
port for a one-element list, and raises for anything longer. Its result then goes through the
existing `%check-input-port`, so a non-port still reports as it does today. Following design D10
in `src/prelude-surface.scm`, the helper is defined in each generated library that defines one of
these procedures, beside `%check-input-port`: `(scheme base)` for four of them, and
`(scheme read)` for `read`. It goes in the private lists, not the substrate.

*Alternatives.* `case-lambda` would allocate nothing, but it isn't available where the prelude
defines these. A fixed-arity `%read-char` worker with a variadic public wrapper adds five private
names for no benefit, because no prelude-internal caller needs the allocation-free entry point.
The compiler reads source through `rd-all` on strings, not through these procedures, and `load`
calls `read` once per top-level form. Making them integrable primitives with two arities, like
`write-char`, would be the only allocation-free design for user code. But that moves pure-Scheme
port logic into the compiler's primitive table and runtime, which is a larger change than this
issue warrants.

*Cost.* An explicit-port call now allocates one pair. Measure that with a `read-char` loop over a
large string port, before and after, plus the self-compile time from `make regen`. Record the
numbers in the CHANGELOG entry or the pull request. If the per-character loop regresses
noticeably, add an entry to `docs/PERFORMANCE.md` pointing at the integrable-primitive route. That
debt doesn't block this change.

### D5. One versioned pull request, minor bump

Bump `VERSION` from 0.13.0 to 0.14.0 for the new library, with one CHANGELOG section covering
both halves. Because `src/prelude.scm` is a compiler input, make all prelude and partition edits
first. Then run `make regen` once, followed by the full native suite, source units, and
`bash tools/test.sh source`. The SRFI 132 sources aren't compiler inputs, so their iteration
doesn't need regen.

## Risks / Trade-offs

- [The iterative rewrites could break stability or the SRFI's sharing guarantees] → The upstream
  stability tests run unchanged (D3), and an explicit known-answer test covers equal keys across
  both inputs of a merge.
- [The patch drifts from upstream as the reference evolves] → The pin is a commit plus digests.
  Taking a newer reference means regenerating the patch deliberately.
- [`vector-find-median` returns `2.5` where R7RS implementations return `5/2`] → This is
  specified as Emit's numeric limit (sort-library spec), consistent with `/` elsewhere. It is
  noted in `lib/srfi/README.md`.
- [A user-defined `read-line` with a different signature, imported over the default] → The
  existing replace-default-bindings policy covers it. The procedure names don't change.
- [Rest-argument allocation slows tight `read-char` loops] → Measured under D4, with a
  `PERFORMANCE.md` follow-up if it matters.
- [The `(srfi 27)` dependency pulls SRFI 27 into every program that sorts] → `random-integer` is
  used only for the selection pivot. The cost is SRFI 27's module initialization. Record its
  effect on executable size, measured on a hello-sort program.

## Migration Plan

None is required. Explicit-port calls are unchanged, and programs that didn't import
`(srfi 132)` see nothing new. If something breaks, revert the pull request. Because the prelude
edit is a compiler input, that revert needs a `make regen`.
