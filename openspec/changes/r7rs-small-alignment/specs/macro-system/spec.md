# Spec Delta

## ADDED Requirements

### Requirement: Multiple-value binding forms

`(scheme base)` SHALL provide `let-values` and `let*-values` as specified in R7RS §4.2.2. Every
formals shape SHALL be accepted: a proper list, a dotted list, or a single identifier. `let*-values`
SHALL bind sequentially, so a later initializer sees earlier bindings.

#### Scenario: let-values with list and rest formals

- **WHEN** a program evaluates `(let-values (((a b) (values 1 2)) ((c . d) (values 3 4 5))) (list a b c d))`
- **THEN** the result is `(1 2 3 (4 5))`

#### Scenario: let*-values sees earlier bindings

- **WHEN** a program evaluates `(let*-values (((root rem) (exact-integer-sqrt 32))) (* root rem))`
- **THEN** the result is `35`

#### Scenario: Empty let-values

- **WHEN** a program evaluates `(let-values () 'ok)`
- **THEN** the result is `ok`

### Requirement: define-values in every binding shape

`define-values` SHALL accept every R7RS §5.3.3 formals shape: `()`, `(x)`, `(x y z)`, `x`, and
`(x y . z)`. It SHALL be accepted at a program's top level, in a library body, and in a body's
definition group. Each identifier SHALL become a definition in that scope.

#### Scenario: Each shape in a body

- **WHEN** a program evaluates `(let () (define-values (x y . z) (values 1 2 3 4)) (+ x y (length z)))` and `(let () (define-values x (values 1 2)) (apply + x))`
- **THEN** the results are `5` and `3`

#### Scenario: Top-level define-values

- **WHEN** a program begins with `(define-values (a b) (values 1 2))` and then displays `(+ a b)`
- **THEN** it prints `3` on every path

#### Scenario: A value-count mismatch is reported

- **WHEN** a program evaluates `(define-values (a b) (values 1))`
- **THEN** the program reports an error rather than binding `b` to an arbitrary value

### Requirement: syntax-error reports at expansion time

`(scheme base)` SHALL provide `syntax-error`. When expansion reaches `(syntax-error message args ...)`,
compilation SHALL fail with a diagnostic containing the message string and the `args` data. It
SHALL NOT produce a program that fails at runtime.

#### Scenario: A syntax-rules clause reports a custom error

- **WHEN** a macro's fallback clause expands to `(syntax-error "bad form" x)` and a program uses that clause
- **THEN** compilation fails with a diagnostic containing `bad form` and the offending datum

### Requirement: define-record-type is valid wherever definitions are

`define-record-type` SHALL be accepted in a body's definition group and in a library body, as well
as at top level. The bindings it introduces SHALL be scoped to that body. Two bodies that define
same-named record types SHALL create distinct types.

#### Scenario: A record type local to a let body

- **WHEN** a program evaluates `(let () (define-record-type p (mk a) p? (a pa)) (pa (mk 3)))`
- **THEN** the result is `3`

#### Scenario: Local record types are distinct

- **WHEN** a procedure that defines a local record type is called twice, and a predicate from the first call is applied to an instance from the second
- **THEN** the predicate returns `#f`

### Requirement: syntax-rules accepts a custom ellipsis identifier

`(syntax-rules ellipsis (literal ...) rule ...)` SHALL use `ellipsis` as the repetition marker in
that transformer's patterns and templates. Within that transformer, `...` SHALL then be an ordinary
identifier. The `(... ...)` escape SHALL keep working for the default ellipsis.

#### Scenario: A custom ellipsis repeats

- **WHEN** a program defines `(define-syntax my-or (syntax-rules ::: () ((_ e :::) (or e :::))))` and evaluates `(my-or #f 3)`
- **THEN** the result is `3`

#### Scenario: A macro-defining macro uses a custom ellipsis

- **WHEN** the R7RS suite's `be-like-begin3` macro defines `sequence3` with a custom ellipsis, and a program evaluates `(sequence3 2 3 4 5)`
- **THEN** the result is `5`

### Requirement: Quasiquote unquotes inside vector templates

A quasiquoted vector template SHALL honor `unquote` and `unquote-splicing` at depth 1, building a
fresh vector. Nested quasiquote depth SHALL be respected exactly as it is for lists.

#### Scenario: Vector quasiquote with unquote and splicing

- **WHEN** a program evaluates `` `#(10 5 ,(square 2) ,@(map square '(4 3)) 8) ``
- **THEN** the result is `#(10 5 4 16 9 8)`

#### Scenario: A vector without unquotes stays literal

- **WHEN** a program evaluates `` `#(a b) ``
- **THEN** the result is `#(a b)`
