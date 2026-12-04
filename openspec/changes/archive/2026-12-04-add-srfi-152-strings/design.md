# Design

## Context

See proposal.md for the motivation and the specs for the required behavior.

**The reference.** No snow-fort package provides SRFI 152. The source is the reference
implementation at `github.com/scheme-requests-for-implementation/srfi-152`, commit `3462b35`
(2026-11-13, "Fix errata."). Its R7RS entry point, `srfi-152.sld`, declares
`(define-library (srfi-152) ...)`. That library includes three files:

- `macros.scm`: `receive` and a Scheme 48 `let-optionals*`.
- `portable.scm`: 1,240 lines, Olin Shivers' SRFI 13 code as cut down through SRFI 130 by John
  Cowan. It defines the 44 new procedures and `string-map`.
- `extend-comparisons.scm`: Sudarshan Chawathe's wrappers, which give the ten comparisons
  zero- and one-argument forms.

The repository's other files serve other hosts and are not used by an R7RS build:
`r7rs-shim.scm`, `srfi-152.scm`, the `utf8-*` files, and `chicken-test.scm`. The test program for
R7RS hosts is `chibi-test.scm`. It has about 750 `test` forms, and through `cond-expand` it falls
back to SRFI 64 when `(chibi test)` is absent. Licensing is the MIT Scheme and scsh BSD-style
terms at the end of `portable.scm`, plus the SRFI document's MIT notice (John Cowan, 2017).

**What reading the code found.** The live probe of the pristine library was not run during
planning (tasks 1.1 runs it), so these findings come from reading the source against Emit 0.16.0:

1. **Library name.** `(srfi-152)` is not the conventional `(srfi 152)`, which resolves to
   `lib/srfi/152.sld`. The include paths are relative to the reference's flat directory.
2. **A reserved name.** `portable.scm` defines `%substring`, its helper that returns the string
   itself when the range covers it, and uses it 17 times. `%substring` is one of Emit's 156
   reserved raw primcall heads (`src/parse.ss` `*prims*`), and the core-language requirement
   "Reserved-keyword status is limited to raw primitive operators" keeps those reserved. None of
   the reference's eleven other `%`-names collides.
3. **The overlap with R7RS.** `extend-comparisons.scm` redefines the ten comparisons and
   `portable.scm` redefines `string-map`. Under module-system "Overlapping imports resolve
   deterministically", `(import (scheme base) (srfi 152))` would be an import conflict. Even
   the upstream test's own import, which excludes the comparisons from `(scheme base)` but not
   `string-map`, would conflict.
4. **Resolved limits.** No procedure has more than eight fixed parameters (#215 is closed anyway).
   The non-tail recursions are `string-join`'s `recur`, one frame per string, and the prelude's
   `map` used by `%string-split-chars`. Both are within the 1 GB Scheme stack that #216's fix
   provides (about 16 million frames).
5. **Dependencies.** `char-whitespace?` and the case-insensitive comparisons come from
   `(scheme char)`, and `cadr` through `cadddr` from `(scheme cxr)`. Emit ships all of them.
   The reference imports `(scheme case-lambda)`, but only `r7rs-shim.scm` uses it.

**What the probe found (task 1.1).** Built through the Chez-hosted driver, the pristine
library ran the probe correctly, including the library-level `%substring` definition. The
native `emit run` and `emit build` rejected it with `expand: unbound variable` and an
apparently empty name. That name was a form feed. `portable.scm` has three `^L` page breaks
(lines 44, 128, and 328), and Emit's reader predicate `rd-ws?` (`src/prelude.scm:1272`)
accepts only codepoints 32, 9, 10, and 13. A form feed is therefore neither whitespace nor a
delimiter, and it reads as a one-character symbol. The Chez driver reads source with Chez's
`read` (`src/compile.ss`, `read-forms`), which skips it, so the two compilation paths
disagreed on one file (#226). The REPL's completeness scanner reuses `rd-ws?`
(`src/repl-core.ss:1602`). The runtime writer already bar-quotes any symbol that contains a
control character (`sym_needs_bars`, `src/runtime/runtime.c:3173`).

**Emit's `string-map` today** (`src/prelude.scm:988`) passes the mapped results to
`list->string`, so a string result is a type error. Its single-string path, `str-map1`, recurses
once per character.

## Goals / Non-Goals

**Goals:**

- The shipped sources differ from the pinned reference only by recorded, labelled edits, and the
  record reproduces them byte for byte.
- The upstream test program runs with its assertions unchanged, under an import that is ordinary
  for a portable R7RS program: `(scheme base)`, `(scheme char)`, and `(srfi 152)`, with no
  `except`.
- R7RS programs keep their meaning. The only change visible to them is that `string-map` now
  accepts string results where it used to fail.

**Non-Goals:**

- Faster string search than the reference's KMP, or native (runtime) implementations of any
  SRFI 152 procedure.
- Exporting the reference's internal procedures (`string-reverse`, `make-kmp-restart-vector`,
  `string-kmp-partial-search`, `kmp-step`), which SRFI 152 does not list.

## Decisions

### D1. Port the reference as one library with nested includes

`lib/srfi/152.sld` holds a single Emit-authored `(define-library (srfi 152) ...)`. The two
implementation files sit beside it in `lib/srfi/152/` and are included by relative path, the
same layout as `(srfi 132)` and `(srfi 64)`. `extend-comparisons.scm` is not shipped (D3). The
declaration imports `(scheme base)`, `(scheme char)`, and `(scheme cxr)`, and leaves out
`(scheme case-lambda)`.

*Alternative.* Writing a fresh implementation was rejected. It would give up a mature SRFI 13
lineage and the upstream assertions, and it would not make the library any smaller.

### D2. Rename the one reserved identifier, and keep everything else in `portable.scm`

The port renames `%substring` to `substring/shared`, which is SRFI 13's name for the same
operation, at all 17 occurrences. Nothing else in `portable.scm` changes, and `macros.scm` ships
byte for byte. A comment at the definition cites the reserved-name rule.

Task 1.1 runs the pristine file first. If Emit turns out to accept a library-level definition of
`%substring` and call it rather than the raw primitive, the rename is still made. A library that
depends on shadowing a reserved head would break the day the compiler starts enforcing the
reservation in library bodies. If the probe finds other obstacles, they get the same treatment:
the smallest labelled edit, recorded in the patch, with an issue filed if the obstacle is an Emit
defect.

The pristine repository files are kept in `test/snow/packages/srfi-152-3462b35/` with digests in
`test/snow/sources.sha256`. `test/snow/srfi-152-emit.patch` turns the pristine `srfi-152.sld`
and `portable.scm` into the shipped `152.sld` and `152/portable.scm`.
`test/snow-provenance-tests.sh` gains the same check it runs for SRFI 64 and SRFI 132: applying
the patch must reproduce the shipped bytes. `macros.scm` is pinned in `lib/srfi/upstream.sha256`
as an unmodified upstream source.

*Alternatives.* Shipping `portable.scm` unmodified by teaching the compiler to let a library
shadow a reserved `%`-head was rejected. The reservation is deliberate (`src/parse.ss` header,
and the core-language requirement), and relaxing it is a compiler change out of proportion to one
helper name. Renaming to another `%`-prefixed name was also rejected, because it could collide
with a future raw primitive.

### D3. Conflict-free overlap: re-export the standard bindings

The declaration exports all 73 index names. The 44 new procedures are the library's own
definitions. The 29 R7RS names are re-exported from `(scheme base)` and `(scheme char)`, and
module-system "Runtime re-exports preserve the original binding" makes them the same bindings, so
a program that also imports those libraries sees no conflict. That includes the integrable
primitives among them, such as `string=?` and `string-length`; task 2.3 checks this explicitly.

`portable.scm`'s own `string-map` definition stays in the file, so the file keeps its upstream
shape. The declaration imports `(scheme base)` with `(rename (string-map base-string-map))`,
which leaves the name free for that local definition, and then exports
`(rename base-string-map string-map)`. The local definition is unreferenced (nothing in
`portable.scm` calls `string-map`), so tree-shaking drops it from programs. The pristine
`extend-comparisons.scm` is not shipped.

*Alternatives.* Following the reference, with eleven distinct bindings, was rejected by the
maintainer during planning. Every portable program would have to write an eleven-name `except`,
and the upstream test's own import would not compile.

**Revised during implementation: the shared comparisons accept zero or one argument.** The
plan said the upstream tests don't call a comparison with fewer than two arguments, and that
was wrong. Its "base cases for extended string comparisons" test calls each one through a
variable, as `(f)` and `(f "foo")`, so a search for literal calls missed it. The maintainer
chose to extend the shared bindings rather than pin a failure. Every site that decides a
comparison's arity now answers `#t` for zero or one argument:

- `string=?` in value position, in the integrable table (`src/parse.ss`). It takes the `cmp`
  chain eta that `=` and `<` use, in place of a fixed two-argument eta. Direct calls already
  went through `expand-compare`, which answers `#t` for fewer than two operands. It now still
  evaluates a lone operand for its effects.
- `string<?`, `string>?`, `string<=?`, and `string>=?` in `src/prelude.scm`, which now take a
  single rest list. The compiler never calls them, so self-compile time is unaffected.
- The five `string-ci` comparisons in `lib/scheme/char.sld`, which is not a compiler input.

R7RS gives these procedures two or more arguments, so accepting fewer is a compatible
extension, and `=` already behaves this way.

### D4. Widen the prelude's `string-map` (compiler input)

`string-map` in `src/prelude.scm` collects each result as either a character or a string, raises
"string-map: procedure returned a non-character, non-string value" for anything else, and
assembles the fresh result in one pass. When every result is a character, it fills a string of
known length. Once a string result appears, it sums the piece lengths and copies the pieces into
place. Both loops iterate, so long strings no longer need one frame per character. The private
helpers `str-map1` and `str-mapn` are replaced as needed, and `src/prelude-surface.scm`'s private
list follows the names. The generated `lib/scheme/base.sld` is regenerated, not edited.

*Cost.* `string-map` is not on the compiler's own hot path. Measure a one-million-character
`char-upcase` map before and after, and record both numbers. If the character-only path
regresses, the fill-a-known-length branch is the remedy, and it belongs in this change.

### D5. Run the upstream test unchanged, behind a header split

`chibi-test.scm` opens with an `import` and a `cond-expand` that picks a test framework. Emit's
upstream runner instead writes a driver that imports the libraries and includes the suite body
(`test/srfi-upstream-tests.sh` `write_driver`). A split script, `test/snow/srfi-152-split.py`,
derives the body from the pinned bytes on every run, following the precedent of
`srfi-132-split.py`. It drops the two header forms and emits the SRFI 64 branch's own
definitions, `test` as `test-equal` and `test-exit` as `test-end`, verbatim, along with that
branch's `(test-begin "srfi-152 top")`. It copies every other byte. The driver imports
`(scheme base)`, `(scheme char)`, `(srfi 152)`, and `(srfi 64)` with no `except`, which also
exercises D3. If the header doesn't match the pinned shape, the split fails, so a new upstream
header can't be absorbed silently. The expected pass count is recorded from the first clean run.

An Emit-authored known-answer program, `test/string-library/known-answers.scm`, covers every
string-library scenario and the new core-language `string-map` scenarios on `emit run`,
`emit repl`, and an `emit build` executable. That includes the conflict-free import and the
million-element cases.

### D6. The reader skips form feed and vertical tab

`rd-ws?` also accepts 12 (form feed) and 11 (vertical tab). Every lexeme helper built on it
follows automatically: `rd-delim?`, `rd-skip-ws`, the token scanner, and the REPL's
completeness probe. So do source reading, `read` on a port, and `read-from-string`, on every
compilation path. String literals, character literals (`#\page` still names 12), and the
line-continuation rule's intraline whitespace (space and tab only, `src/prelude.scm:1696`) are
unchanged. The writer needs no change, because it already bar-quotes such names. A form feed
inside a token now ends the token, which matches Chez's reader and R6RS lexical syntax.

*Alternatives.* Stripping the form feeds from `portable.scm` was rejected by the maintainer.
It would leave #226 open for every other page-broken source, and it would keep the native and
Chez-hosted paths disagreeing. Accepting all of `char-whitespace?` (including Unicode spaces)
was rejected as a larger lexical change than the defect needs. It would change where existing
identifiers containing such characters end.

### D7. Expansion depth is counted per chain, not per body

Running the upstream test (task 4.1) failed on every host with "macro expansion did not
terminate (depth limit exceeded)" (#227). `body` in `src/passes/expand.ss` discovers a body's
declarations by draining a `pending` list. It kept one mutable `depth` for the whole body and
added one every time a pending form was a macro use, so the Nth sibling macro use was
expanded at depth N. Any body or program top level holding about 1,000 macro uses failed, and
in SRFI 64, a `test-group` of 600 tests failed where 300 passed.

`pending` now holds `(form . depth)` pairs. A macro use's result is pushed at that form's depth
plus one, and the children of `begin`, `include`, and `cond-expand` splices are pushed at
their parent's depth. The limit (`*macro-depth-limit*`, 1000) and its message are unchanged, and
a non-terminating macro still climbs one level per expansion step. The older `exp` path
(`src/passes/expand.ss:550`) already passes depth down each chain and is unaffected.

*Alternatives.* Raising the limit was rejected, because it only moves the threshold. A body
with more forms would fail again, and a genuine runaway would take longer to report.
Splitting the upstream test into smaller groups was rejected, because it changes the pinned
program, and the defect affects any large body.

### D7a. `string-append` always allocates

The upstream test's "string-append" check expects `(eq? s (string-append s))` to be `#f`, and
R7RS says `string-append` returns a newly allocated string. `expand-string-append`
(`src/passes/expand.ss`) returned a lone argument unchanged. It now appends that argument to
`""`. `rt_string_append` always allocates, and it also checks that the argument is a string.
The value-position eta already folds from `""`, so `(apply string-append (list s))` was
already fresh.

### D8. One versioned pull request, minor bump

Bump `VERSION` from 0.16.0 to 0.17.0, with one CHANGELOG section covering `(srfi 152)` and the
widened `string-map`, the reader fix (closing #226), and the expansion-depth fix (closing #227).
Make the compiler-source edits first, then run `make regen` once, the full native
profile, source units, and `bash tools/test.sh source`. The SRFI 152 sources are not compiler
inputs, so iterating on them needs no regeneration.

## Risks / Trade-offs

- [The rename diverges from upstream, and the patch must be redone for a newer reference] → The
  edit is a single mechanical token rename, so regenerating the patch is trivial. The pin is a
  commit plus digests.
- [A one-argument comparison that used to be an arity error now returns `#t`, so a program that
  relied on the error loses it] → R7RS calls such a call an error, not a guaranteed signal, and
  `=` already answers `#t`. The CHANGELOG notes the change.
- [A string-returning `string-map` was previously an error, and a program could have relied on
  catching it] → This is unlikely, and R7RS calls the case "an error", not a guaranteed signal.
  The CHANGELOG notes the change.
- [`(srfi 152)` imports `(scheme char)`, whose Unicode tables add executable size] → Measure a
  small `string-split` program against one without the import, and record the difference in the
  README, as was done for SRFI 132.
- [The reference returns its argument itself (shared, not a copy) from `string-take` and
  friends when the range covers the whole string] → SRFI 152 does not promise fresh strings for
  these procedures. The specs assert content only, and the README notes the sharing.
- [Quadratic or deep paths in the reference that no test reaches] → The million-element
  scenarios run as known answers in an `emit build` executable. A failure gets the smallest
  labelled fix, as D2 describes.

## Migration Plan

None is required. Programs that don't import `(srfi 152)` see only the widened `string-map`.
Reverting the pull request restores the old behavior, and because the prelude is a compiler input,
that revert needs a `make regen`.
