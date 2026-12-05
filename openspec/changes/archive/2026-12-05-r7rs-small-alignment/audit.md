# R7RS-small audit ledger (2026-12-05)

The point-in-time audit behind this change. Task 1 folds it into `docs/MODULES.md` as the
durable conformance record. After that, `test/r7rs/exclusions.tsv` stays the executable half
and this file stays the reasoning.

## Method

- **Name level.** Every identifier in the export lists of R7RS §7.3
  (`docs/r7rs/09-standard-libraries.md`) was probed through `build/emit run` (0.17.0, commit
  `251b7b1`), using a program that imports `(scheme base)` and the library under test:
  - First probe: `(define %probe (list NAME)) 0`.
  - If the first probe reported `unbound variable NAME`, a second probe compiled
    `(define (%probe) (NAME)) 0`. Any result other than `unbound variable` there counts as
    bound syntax.
  - A library that does not resolve counts as `NO-LIBRARY`.
  - The probe script is reproducible from task 1.1.
- **Behavior level.** About 90 hand-written spot checks covered §4 to §6 semantics, run
  through `emit run` and one `emit build` executable.
- **Suite level.** Every non-`deliberate:#27` row of `test/r7rs/exclusions.tsv` was
  re-read against its form in `test/r7rs/forms.tsv`.
- **Issues.** Read in full: open #27, #33, #49, #56, and #228. Also consulted: closed #18,
  #25, #76, #79, #82, #84, #85, #86, #108, #118, and #214.

## Library coverage

| library | R7RS names | bound | missing |
|---|---|---|---|
| `(scheme base)` | 234 (excluding `...` `_` `=>` `else`) | 217 | 17, see below |
| `(scheme case-lambda)` | 1 | 1 | none |
| `(scheme char)` | 22 | 22 | none (plus 1 extension, `char-general-category`) |
| `(scheme complex)` | 6 | 0 | library absent: **deliberate** (#27, §6.2.3 permits real-only) |
| `(scheme cxr)` | 24 | 24 | none |
| `(scheme eval)` | 2 | 0 | library absent: **scheduled** (phase 5) |
| `(scheme file)` | 10 | 8 | `open-binary-input-file`, `open-binary-output-file`: **scheduled** (phase 4) |
| `(scheme inexact)` | 12 | 12 | none |
| `(scheme lazy)` | 5 | 0 | library absent: **scheduled** (phase 5; #79 has been closed since 2026-08-14) |
| `(scheme load)` | 1 | 1 | none |
| `(scheme process-context)` | 5 | 5 | none |
| `(scheme read)` | 1 | 1 | none |
| `(scheme repl)` | 1 | 0 | library absent: **scheduled** (phase 5) |
| `(scheme time)` | 3 | 3 | none |
| `(scheme write)` | 4 | 4 | none |
| `(scheme r5rs)` | (aggregate) | none | library absent: **scheduled** (phase 5) |

### `(scheme base)`: the 17 missing names

| name(s) | class | phase |
|---|---|---|
| `let-values`, `let*-values` | derived syntax | 3 |
| `syntax-error` | derived syntax | 3 |
| `binary-port?`, `read-u8`, `peek-u8`, `u8-ready?`, `write-u8`, `read-bytevector`, `read-bytevector!`, `write-bytevector`, `open-input-bytevector`, `open-output-bytevector`, `get-output-bytevector` | binary I/O | 4 |
| `char-ready?` | port readiness | 4 |
| `utf8->string`, `string->utf8` | UTF-8 conversion | 4 |

`define-values` is *bound* (the probe sees syntax), but every R7RS binding shape is
rejected: `define-values: unsupported binding shape`. It is therefore a mismatch, not a
missing name (phase 3).

### Non-R7RS names in standard libraries (historical mismatch, phase 6)

`(scheme base)` exports 28 names R7RS does not define:

```
fold-left andmap memp list-head void unwind-all! with-parameters list->bytevector
make-hash-table make-eq-hash-table hash-table? hash-table-ref/default hash-table-contains?
hash-table-ref hash-table-set! hash-table-delete! hash-table-size hash-table->alist
hash-table-keys hash-table-values read-from-string read-all-from-string
read-all-from-string-ci port-closed? flonum? read-all-stdin
```

`(scheme char)` exports one: `char-general-category`.

Every other standard library exports exactly its R7RS names. The user's decision for this
change is that standard libraries export exactly R7RS, with the extensions moving to
`(emit base)` and `(emit char)`.

## Behavioral mismatches

| # | observed | R7RS | evidence | phase |
|---|---|---|---|---|
| B1 | `(define x 1)` as a program's last form: `collect-toplevel: program must end in an expression, not a definition` | §5.1: a program is imports followed by commands **and definitions** | `src/parse.ss:755` | 2 |
| B2 | Both `emit run` and an `emit build` executable print the final expression's value (`42`) | §5.1 says nothing of printing | probe | **deliberate, documented** (user decision: keep) |
| B3 | `(map apply ...)`: `syntax identifier used as a value apply` | §6.10: `apply` is a procedure | `src/passes/expand.ss:1758` | 2 |
| B4 | `make-list` and `make-bytevector` require their fill argument | fill is optional | suite rows `a96b8be4…`, `66c7a72e…`, `c192106a…`, `d0bc7a81…` | 2 |
| B5 | `write-string` accepts exactly 1 argument | `(write-string s [port [start [end]]])` | suite rows `12b0451f…`, `57b623b3…` | 2 |
| B6 | `define-values` rejects `(a b)`, `()`, `(x)`, `x`, and `(x y . z)`, at top level and in bodies | §5.3.3 | suite rows `48b9…` `56ef…` `6230…` `a70f…` `b41a…` `b694…` | 3 |
| B7 | `define-record-type` inside a `let` body: `unbound variable define-record-type` | §5.5: a definition, valid wherever definitions are | probe | 3 |
| B8 | `` `#(10 5 ,(square 2) ,@(map …) 1) `` returns the unquote forms literally | §4.2.8: vector quasiquote | suite row `564ef6f1…` | 3 |
| B9 | `(syntax-rules ::: () …)`: `expected a proper syntax list` | §4.3.2: custom ellipsis | suite rows `29a575b4…`, `8f9db0e8…`, `8ed99322…` | 3 |
| B10 | A handler returning from a `raise` traps the process (`trap: an-error`) instead of raising a secondary exception into the outer `guard` | §6.11 `raise` | suite rows `d93c0e24…`, `426dc7ae…` | 3 |
| B11 | `(#;a . b)`, `(a . #;b)`, `(a #;. b)`, and the three other datum-comment shapes read successfully | suite expects a read error | suite rows `24fb0a49…`, `553429e3…`, `8f281afd…`, `a1d42d57…`, `aa946d3f…` | 2 |
| B12 | `(write '|+i|)` prints `+i`, which would read back as a number | §2.1: must be written with bars | suite rows `b26cb54e…`, `d78394ce…` | 2 |
| B13 | The suite rejects `5e-324`, `1e-323`, and `2e-323` because its accepted lists have `5.0e-324`, `1.0e-323`, and `2.0e-323`. The values round-trip; only the spelling differs. The printer also carries C `printf` leftovers (`1e+300`, `1.5e-07`) | §6.2.6 requires round-trip, not a spelling | suite rows `5d671f24…`, `5749f95d…`, `d3564086…`; probe | 2 (decided 2026-12-05: adopt the IR formatter's spelling, `1.0e-323`, `1.5e-7`, `1.0e300`) |
| B14 | Three forms now pass but are still excluded, so `test/r7rs-suite-tests.sh` exits 1 | n/a | #228; rows `63a659d6…`, `b2dd8c46…`, `bd8929c5…` | 1 |
| B15 | `(features)` omits `full-unicode` although `(scheme char)` is fully Unicode, and reports no OS or architecture identifier | Appendix B | probe | 6 |
| B16 | Re-entrant `call/cc` (generators re-entering a `dynamic-wind`): `continuation invoked outside its extent` | §6.10 requires full continuations | suite row `089056c7…` | **deliberate** (escape-only; `openspec/explorations/continuations-and-control.md`) |

Checked and conforming. Each was previously open or was suspected:

- `set-car!` and `set-cdr!` (#82).
- `read-error?` and `file-error?` (#85).
- `guard` catching `(car '())` (#84).
- `raise-continuable`.
- `let-syntax`, `letrec-syntax`, and internal `define-syntax`.
- The vector, string, and bytevector range arities.
- n-ary `string<?`, `boolean=?`, `symbol=?`, and `char<?`.
- `write` and `write-shared` cycle labels.
- `#!fold-case`, `#;` in ordinary positions, `cond-expand`, `include`, and `case =>`.
- Parameter converters, `exact-integer-sqrt`, and `string->number` with a radix.
- Unicode string length and casing.

## Stale exclusion reasons (fixed in task 1)

- `(scheme time)` is tagged on 4 rows as `unimplemented`, but the library exists. The rows
  fail for other reasons: re-measure and retag them.
- `(scheme lazy) -- prelude macros once #79 is fixed` is tagged on 16 rows, but #79 is
  closed. Retag them to name this change.
- `ad20a555…` is the suite's whole `import` form. It names `(scheme lazy)`, `(scheme eval)`,
  and others, so it becomes runnable only after phase 5. Retag it.
- `f006fa5d…` is `(test-error (apply +))`. Its reason says "missing (scheme base) name", but
  the form actually depends on B3.

## Deliberate deviations after this change

| deviation | reference |
|---|---|
| No exact rationals or bignums; `1/2` is a read error; fixnum overflow traps | #27, §6.2.3 |
| No `(scheme complex)` | #27, §6.2.3 |
| Escape-only continuations | `openspec/explorations/continuations-and-control.md` |
| The final expression's value is printed | this change, design D2 |
| `s`/`f`/`d`/`l` exponent markers rejected | not R7RS-small |
| `eval`, `environment`, and `interaction-environment` unavailable in standalone executables (diagnosed at build time) | this change, design D6 |
| Programs with no import declaration see `(scheme base)` plus `(emit base)` implicitly | `module-system`, implicit default view |
