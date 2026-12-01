# Proposal

## Why

Two gaps show up in ordinary portable programs. Emit has no sort procedure on any library
surface, so `(sort ...)` is unbound (#213). The textual input procedures also require their port,
so the common R7RS stdin-filter idiom `(read-line)` compiles and then traps with an arity error
(#214). Both block small programs that run unchanged on other R7RS implementations, and neither
needs new runtime machinery.

## What Changes

- Ship SRFI 132 (Sort Libraries) as an optional `(srfi 132)` library under `lib/srfi/`, imported
  explicitly like the other bundled SRFIs. It exports all 23 SRFI 132 procedures: the list and
  vector sorts, the `!` variants, merges, `sorted?` predicates, neighbor-duplicate deletion, and
  vector selection and median.
- The library is an **Emit port** of the SRFI 132 reference implementation (Olin Shivers' SRFI 32
  code as adapted by John Cowan and William Clinger, repository commit `3e94af4`), because no
  snow-fort package exists and the reference cannot be used unmodified:
  - Its `132.sld` holds two `define-library` forms. Emit requires exactly one per file.
  - Its `%vector-merge!` takes nine fixed parameters, one more than Emit's library arity limit
    (#215).
  - Its list merges and `list-delete-neighbor-dups` recurse once per element. Emit has no
    stack-overflow handling, so recursion past about 100,000 frames segfaults (#216). The port
    makes those loops iterative, so sorting long lists stays bounded.
- Record the pristine reference, a reproducible patch, and its digests, the same way the SRFI 64
  port is recorded. Run the upstream test program as acceptance.
- Make the port argument optional on `read-char`, `peek-char`, `read-line`, `read-string`, and
  `read`. When it is omitted, the procedure reads from `(current-input-port)`, as R7RS section
  6.13.2 specifies. Calls that pass the port keep their current behavior.
- Bump `VERSION` from 0.13.0 to 0.14.0 (a new optional library is a minor bump) and add a
  `CHANGELOG.md` section.

## Capabilities

### New Capabilities

- `sort-library`: the `(srfi 132)` procedure surface, its stability and in-place guarantees,
  bounded stack use on long inputs, and Emit's numeric limits for `vector-find-median`.

### Modified Capabilities

- `io-ports`: "Character, line, and datum input" changes from "each taking a port" to an
  optional port that defaults to the current input port. Its description was already past
  strict validation's 500-character limit, so at the maintainer's request the per-procedure
  rules and the per-port reader state move unchanged into five ADDED requirements, each with
  a new scenario. Every existing scenario stays under the original requirement.
- `distribution`: "Selected SRFIs ship as optional ordinary libraries" adds `(srfi 132)`.
  "Installed SRFI sources preserve their complete source closure" adds the SRFI 132 port's
  pristine reference and patch record and its nested includes.

## Impact

- **Compiler input:** `src/prelude.scm` changes, which crosses the `make regen` barrier. The
  generated `lib/scheme/base.sld` and `lib/scheme/read.sld` change with it.
- **New sources:** `lib/srfi/132.sld`, `lib/srfi/132/*.scm`, and a license notice.
  `lib/srfi/README.md` gains a provenance paragraph.
- **Test tree:** a pristine reference under `test/snow/packages/`, an adaptation patch, digests,
  and the upstream test program split into an Emit-runnable form, plus I/O default-port tests.
- **Install payload:** gains the `(srfi 132)` sources. A program that doesn't import it is
  unaffected.
- **Docs:** `docs/PRIMITIVES.md` (input defaults, and the slurping of stdin on first read).
- **Not in scope:** fixing #215 or #216 themselves, `char-ready?`, and binary input (#33).
