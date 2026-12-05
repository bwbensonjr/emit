# Spec Delta

## MODIFIED Requirements

### Requirement: Flonums print in round-trippable inexact form

`display`, `write`, and `number->string` SHALL render a flonum as decimal text
that the reader reads back to an equal flonum and that is visually distinguishable
from an exact integer: the rendering SHALL always contain a decimal point or an
exponent (e.g. `0.0`, `2.5`, `-1.25`, `100.0`). A flonum reaching the final-value
printer SHALL render safely rather than crashing or misprinting. Non-finite
flonums SHALL render as `+inf.0`, `-inf.0`, and `+nan.0`.

**Positional notation SHALL be preferred to exponent notation** wherever the value's decimal
exponent lies within the implementation's stated positional range, so `(display 100.0)` writes
`100.0` and not `1e+02`. Shortest-round-tripping digit selection is unchanged; what changes is that
a value whose shortest rendering *could* use an exponent is written positionally when it fits. A
value outside that range SHALL use exponent notation, and the range SHALL be wide enough to cover
the magnitudes ordinary programs print. The round-trip property SHALL hold for whichever form is
chosen — a positional rendering that does not read back as the same flonum SHALL NOT be emitted.

**Exponent notation SHALL have one fixed spelling:**
- one nonzero digit, a `.`, and at least one fraction digit (`0` when the shortest digits need
  no more);
- then `e`, then the decimal exponent with a `-` sign only when it is negative, no `+`, and no
  leading zeros.

So the printer writes `1.0e-323`, `5.0e-324`, `1.5e-7`, `1.0e300`, and `-1.7976931348623157e308`,
not `1e-323`, `1.5e-07`, or `1e+300`. Shortest-round-trip digit selection and the positional range
are unchanged. This is the same spelling the emitter's canonical formatter already uses for flonum
literals in generated IR, so printed text and IR text agree.

All three renderings SHALL agree, since a value must not print one way through `write` and another
through `number->string`.

#### Scenario: display and write of a flonum

- **WHEN** a program evaluates `(number->string 2.5)`, and displays `0.0` and
  `-1.25`
- **THEN** the string is `"2.5"`, and the displayed text is `0.0` and `-1.25`
  (each with a decimal point)

#### Scenario: A round flonum prints positionally

- **WHEN** a program evaluates `(number->string 100.0)` and displays `1000.0` and `0.001`
- **THEN** the outputs are `"100.0"`, `1000.0`, and `0.001` — none in exponent form

#### Scenario: Flonum output round-trips through the reader

- **WHEN** a program evaluates `(= x (read-from-string (number->string x)))` for a
  flonum `x` such as `2.5`, `-1.25`, `100.0`, or `1e300`
- **THEN** the result is `#t` in every case

#### Scenario: A magnitude outside the positional range keeps exponent form

- **WHEN** a program displays a flonum such as `1e300`
- **THEN** the output uses exponent notation, and reads back as the same flonum

#### Scenario: write and number->string agree

- **WHEN** a program writes a flonum and also evaluates `number->string` on it
- **THEN** the two texts are identical

#### Scenario: A flonum is distinguishable from an integer in output

- **WHEN** a program displays `(/ 6 3)` and `(/ 7 2)`
- **THEN** the outputs are `2` (an integer) and `3.5` (a flonum, with a decimal
  point)

#### Scenario: Exponent form always carries a fraction digit

- **WHEN** a program evaluates `(number->string 1e-323)`, `(number->string 5e-324)`, and `(number->string 1e300)`
- **THEN** the results are `"1.0e-323"`, `"5.0e-324"`, and `"1.0e300"`

#### Scenario: Exponent form has no plus sign or zero padding

- **WHEN** a program writes `1.5e-7` and `-1.7976931348623157e308`
- **THEN** the output is `1.5e-7` and `-1.7976931348623157e308`, and each reads back as the same flonum

## ADDED Requirements

### Requirement: A program may end in a definition

A program SHALL be accepted when its last top-level form is a definition (`define`, `define-values`,
`define-record-type`, or a macro use that expands to definitions). Such a program SHALL run its
forms in order and exit with status 0. Because no final expression exists, it SHALL print no value.
An empty program SHALL still be reported.

#### Scenario: A trailing definition runs

- **WHEN** a program consists of `(display "hi") (define x 1)` and is run with `emit run` and built with `emit build`
- **THEN** both print `hi`, print no value afterwards, and exit 0

#### Scenario: A definitions-only program is accepted

- **WHEN** a program consists only of `(define (f) 1)`
- **THEN** it compiles on every path and exits 0 with no output

### Requirement: The final expression's value is printed as a documented deviation

When a program's last top-level form is an expression, `emit run` and a standalone executable SHALL
continue to print that expression's value. The behavior SHALL be recorded as a deliberate R7RS
deviation in the conformance ledger. A final value that is the unspecified value SHALL print nothing.

#### Scenario: A final expression's value is printed

- **WHEN** a program's last form is `(+ 40 2)`
- **THEN** `emit run` and the built executable both print `42`

### Requirement: apply is a first-class procedure

`apply` SHALL be an ordinary procedure binding exported by `(scheme base)`. It SHALL be usable as a
value, passed to higher-order procedures, and rebindable like any other procedure. A direct call
`(apply f args ...)` MAY keep a specialized lowering, but its results and diagnostics SHALL be the
same as calling the procedure value.

#### Scenario: apply passed to map

- **WHEN** a program evaluates `(map apply (list + *) '((1 2) (3 4)))`
- **THEN** the result is `(3 12)`

#### Scenario: apply with too few arguments is catchable

- **WHEN** a program evaluates `(guard (e (#t 'err)) (apply +))`
- **THEN** the result is `err`

#### Scenario: apply can be shadowed

- **WHEN** a program evaluates `(let ((apply (lambda args 'mine))) (apply + '(1)))`
- **THEN** the result is `mine`

### Requirement: make-list and make-bytevector take an optional fill

`make-list` SHALL accept `(make-list k)` and `(make-list k fill)`. `make-bytevector` SHALL accept
`(make-bytevector k)` and `(make-bytevector k byte)`. Without a fill, the contents SHALL be
unspecified but valid: list elements of some value, bytes in 0 to 255.

#### Scenario: One-argument forms

- **WHEN** a program evaluates `(length (make-list 5))` and `(bytevector-length (make-bytevector 1024))`
- **THEN** the results are `5` and `1024`

#### Scenario: Fill forms are unchanged

- **WHEN** a program evaluates `(make-list 2 'a)` and `(make-bytevector 2 7)`
- **THEN** the results are `(a a)` and `#u8(7 7)`
