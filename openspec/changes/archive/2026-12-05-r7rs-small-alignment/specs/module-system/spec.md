# Spec Delta

## ADDED Requirements

### Requirement: Standard libraries export exactly their R7RS-small names

Every shipped `(scheme ...)` library SHALL export only names that R7RS-small §7.3 assigns to it,
except that `(scheme base)` SHALL keep `display` and `write` as a ledgered deviation. Extensions
previously exported by `(scheme base)` SHALL be exported by `(emit base)`, and those previously
exported by `(scheme char)` by `(emit char)`, with unchanged behavior.

#### Scenario: An extension is unbound under an explicit standard import

- **WHEN** a program declares `(import (scheme base))` and references `fold-left`
- **THEN** compilation reports `fold-left` as unbound

#### Scenario: The extension is available from its Emit library

- **WHEN** a program declares `(import (scheme base) (emit base))` and evaluates `(fold-left + 0 '(1 2 3))`
- **THEN** the result is `6`

#### Scenario: A surface check rejects a non-R7RS export

- **WHEN** a `(scheme ...)` library's generated or hand-written export list contains a name that §7.3 does not assign to it
- **THEN** the default (Chez-free) suite fails, naming the library and the name

#### Scenario: display and write stay in (scheme base)

- **WHEN** a program declares only `(import (scheme base))` and calls `display`
- **THEN** it compiles and runs, and `(scheme write)` re-exports the same binding

### Requirement: The implicit default view includes (emit base)

A program or REPL session with no import declaration naming `(scheme base)` SHALL implicitly see
both `(scheme base)` and `(emit base)`. An explicit import of `(scheme base)` SHALL replace the
implicit view of both. In that case `(emit base)` names SHALL be visible only through an explicit
import. A library body SHALL receive neither library implicitly. `--no-prelude` SHALL omit both.

#### Scenario: A program without imports keeps its extensions

- **WHEN** a program with no `import` declaration evaluates `(void)` and `(hash-table? (make-eq-hash-table))`
- **THEN** both evaluate as they did before this change, on every path

#### Scenario: An explicit base import narrows to R7RS

- **WHEN** a program declares `(import (scheme base) (scheme write))` and defines its own `void`
- **THEN** the program's definition is the only `void` in scope, with no conflict and no shadowing diagnostic

#### Scenario: A library that needs an extension imports it

- **WHEN** a `define-library` imports only `(scheme base)` and its body references `read-from-string`
- **THEN** compiling the library reports `read-from-string` as unbound

### Requirement: The R5RS compatibility library

Emit SHALL provide `(scheme r5rs)`, exporting the R7RS §7.3 R5RS list. It SHALL re-export each
binding from its R7RS library, so each name is the same binding as the original. Its eval-family
bindings SHALL follow the runtime-evaluation rules for each execution path.

#### Scenario: An R5RS program runs through the aggregate

- **WHEN** a program declares `(import (scheme r5rs))` and uses `exact->inexact`, `force`, `caddr`, and `call-with-output-file`
- **THEN** it compiles and runs under `emit run` and `emit build`

#### Scenario: Aggregate bindings are the original bindings

- **WHEN** a program imports both `(scheme r5rs)` and `(scheme base)`
- **THEN** names exported by both resolve without an import conflict, because each is the same binding

### Requirement: features reports Unicode and platform identifiers

`features` and `cond-expand` SHALL also advertise `full-unicode`, `posix` on POSIX hosts, one
operating-system identifier (`darwin` or `linux`), and one architecture identifier (`x86-64` or
`aarch64`), all from R7RS Appendix B. They SHALL NOT advertise `ratios`, `exact-complex`, or
`exact-closed`. A standalone executable SHALL report the identifiers of its target.

#### Scenario: Unicode and platform features are advertised

- **WHEN** a program evaluates `(memq 'full-unicode (features))` and `(cond-expand (posix 'p) (else 'n))` on macOS
- **THEN** the first is a true value and the second is `p`, and `(features)` contains `darwin`

#### Scenario: Unsupported numeric features are absent

- **WHEN** a program evaluates `(memq 'ratios (features))`
- **THEN** the result is `#f`
