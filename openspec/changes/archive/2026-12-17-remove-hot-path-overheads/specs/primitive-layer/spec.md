# Spec Delta

## ADDED Requirements

### Requirement: A variadic primitive used as a value calls two arguments without allocating

When `+`, `-`, `*`, `/`, `=`, `<`, `>`, `<=`, `>=`, `string=?`, or `string-append` is used as a
value and that procedure is called with exactly two arguments, the call SHALL compute its result
without building a rest list or allocating a closure. Results and errors SHALL be identical to a
direct two-argument call, and every other argument count SHALL keep its current behaviour.

#### Scenario: Folding with + passed as a value allocates no rest list

- **WHEN** `(define (fold f z l) (if (null? l) z (fold f (f z (car l)) (cdr l))))` is called as
  `(fold + 0 lst)`
- **THEN** each call of `f` runs the two-argument entry of `+`, which contains no
  `rt_build_rest` or `rt_alloc_words` call, and the result is the sum of `lst`

#### Scenario: Two-argument results match direct calls

- **WHEN** each listed procedure is passed as a value and called with two arguments, over
  fixnums, flonums, mixed operands, and strings where they apply, including `(> 1 2)`,
  `(<= +nan.0 1.0)`, `(- 7 2)`, and `(/ 1 4.0)`
- **THEN** each result equals the corresponding direct call `(op a b)`

#### Scenario: Two-argument errors match direct calls

- **WHEN** `+` passed as a value is called as `(f 1 'a)`
- **THEN** it raises the same condition, with the same message, as the direct call `(+ 1 'a)`

#### Scenario: Other argument counts keep their behaviour

- **WHEN** `+` passed as a value is called with zero, one, and three arguments, `-` with one,
  and `string-append` with one
- **THEN** the results are `0`, the argument, the sum, the negation, and a newly allocated copy
  of the string, as before
