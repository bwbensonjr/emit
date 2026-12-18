# Proposal

## Why

Every change to the compiler's sources pays the same fixed cost: `make regen`, the full native
suite, the source check, the reference check, and the CI matrix. Ten open issues are well scoped,
touch the same few compiler files, or ride on checks that run anyway. Bundling them pays that cost
once instead of ten times.

The headline is a semantic decision on #265. R7RS §3.4 makes literal constants immutable. Emit
currently copies every string literal on every evaluation. A 20-million-iteration loop returning a
31-byte literal ran in 0.57 s, against 0.02 s for a shared string. That cost exists only so that
mutating a literal can quietly change a private copy. Emit will now follow the standard, as Racket
and compiled Guile do: string, vector, and bytevector literals become immutable, shared, static
data, and mutating one is reported as an error. The same decision unlocks the first step of #253
(compact static aggregate data).

## What Changes

- **BREAKING. Literal strings, vectors, and bytevectors are immutable** (#265, and #253's first
  step).
  - `string-set!`, `string-fill!`, `string-copy!`, `vector-set!`, `vector-fill!`, `vector-copy!`,
    `bytevector-u8-set!`, `bytevector-copy!`, and every other procedure that stores into one of
    these objects raises a catchable error naming the operation and the immutable object.
  - Each evaluation of a literal yields the same object. Programs that mutate a literal must copy
    it first with `string-copy`, `vector-copy`, or `bytevector-copy`.
  - Quoted pairs are unchanged: they stay mutable and freshly built, because a pair has no header
    word to carry the flag.
- **Literals become static data** (#265, #253). A string, bytevector, or vector literal whose
  elements are all static (immediates, flonums, strings, bytevectors, and such vectors) is emitted
  as a constant object instead of being rebuilt at run time. Identical string literals in a unit
  share one object. A vector containing a symbol or a pair is still built at run time, but is
  marked immutable, so the rule is the same whether or not a literal is static.
- **Constant lowering is linear** (#261). The identity memo moves from `assq` to a hash table that
  works under both compiler hosts, with the same memo scope and the same allocate-before-fill order.
- **Variadic `string-append` copies each argument once** (#254). The value and `apply` forms sum
  the lengths and copy once, instead of left-folding binary appends.
- **An explicit port costs no rest list** (#259). A variadic procedure whose rest parameter is only
  destructured gets an entry at minimum arity + 1 that binds the one optional argument directly.
  `read-char`, `peek-char`, `read-line`, `read-string`, `read`, `char-ready?`, and
  `number->string` are written to qualify.
- **REPL groups initialize procedures first** (#269). A top-level `begin`, or a run of definitions
  that `load` compiles together, assigns its new lambda-valued definitions before its other
  definitions run. `(begin (define a (f 1)) (define (f x) (+ x 1)))` then works at the prompt as it
  does under `emit run`.
- **The reader rejects non-numeric tokens early** (#263). A token whose first character cannot
  start a radix-10 number skips the classifier chain. `string->number` shares the same check.
- **Hello-world size** (#258). The textual-kind test folds into the open-and-direction port check,
  if re-measuring on the current tree confirms the bytes P29 attributes to it.
- **`riscv64` feature identifier** (#248). Native runtimes and the Chez driver both report it.
- **Handoff task parsing** (#212). `tools/release-handoff.sh` no longer counts a Markdown link
  bullet as an unchecked task.
- **Conditional** (#270, #255). Profile the REPL's per-form cost and the large-body compile curve
  before regeneration. A fix rides in this change only if the profile finds a local cause.
  Otherwise the profile is recorded on the issue.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `core-language`:
  - New requirement: literal strings, vectors, and bytevectors are immutable, and mutating one is
    reported.
  - New requirement: variadic `string-append` is linear in total input.
  - In-place string mutation: changes "mutating a string literal is undefined" to "is reported".
- `aot-codegen`:
  - "Flonum and symbol literals are built at most once" is replaced by a requirement covering
    strings, vectors, and bytevectors as well. Its "string literals keep their current behaviour"
    scenario is withdrawn.
  - New requirements: constant lowering is linear in datum size, and an explicit optional argument
    builds no rest list.
- `interactive-repl`: new requirement that a group initializes its procedure definitions before its
  other definitions.
- `module-system`: features reports `riscv64` on riscv64 hosts.
- `release-handoff`: the preflight task check recognizes only task checkboxes, not Markdown link
  bullets.

## Impact

- **Compiler sources** (inside the regen barrier):
  - `src/emit.ss`: constant encoder, static literal globals, the minimum + 1 entry.
  - `src/parse.ss`: the `string-append` value form.
  - `src/repl-core.ss`: group ordering.
  - `src/prelude.scm`: optional-port procedures, the mutating library procedures, reader early
    rejection, port check folding.
  - Possibly `src/core.ss` and `src/passes/*.ss`, if #255 or #270 qualifies.
- **Runtime**, `src/runtime/runtime.c`:
  - an immutable flag in the extended header, masked in `ext_hdr` and `is_ext`;
  - checks in `rt_string_set`, `rt_vector_set`, and `rt_bytevector_u8_set`;
  - an uncollectable codepoint index for immutable strings;
  - `rt_string_append_list`;
  - the `riscv64` identifier.
- **Chez driver**, `src/compile.ss`: the `rv64` machine type maps to `riscv64`.
- **Tools**: `tools/release-handoff.sh` and `test/release-handoff-tests.sh`.
- **Docs**:
  - `docs/PERFORMANCE.md`: P14, P18, P26, P28, P29, P34, and P12 updated with measurements.
  - `docs/return-values.md`: literal mutation moves from "unspecified" to "reported".
  - `docs/MODULES.md`: the #269 known-gap note is removed.
  - `CHANGELOG.md`: a migration note.
- **Compatibility**: a program that mutates a literal now gets an error where it used to modify a
  private copy. Before 1.0 that is a minor bump: `VERSION` goes to 0.23.0.
- **Issues**:
  - Fixes #265, #261, #254, #259, #269, #263, #248, and #212.
  - #258 is fixed, or closed with a measured no-go.
  - #253 is partially fixed: general one-time initialization for symbol- and pair-bearing literals
    stays open on it.
  - #270 and #255 are fixed or updated with profile findings.
