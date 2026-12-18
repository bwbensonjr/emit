# Spec Delta

## ADDED Requirements

### Requirement: exact-integer-sqrt rejects arguments outside its domain

`exact-integer-sqrt` SHALL raise a catchable error, rather than return values, when its argument is not an exact nonnegative integer: a negative exact integer, an inexact number, or a non-number. The error's message SHALL name `exact-integer-sqrt` and its irritants SHALL include the argument. Arguments in the domain SHALL keep returning the root and remainder.

#### Scenario: Out-of-domain arguments raise an error

- **WHEN** a program evaluates `(exact-integer-sqrt -1)`, `(exact-integer-sqrt 2.0)`, and
  `(exact-integer-sqrt 'a)`, each inside a `guard` that returns the condition
- **THEN** each condition satisfies `error-object?`, its message names `exact-integer-sqrt`, and
  no values such as `(-1 -2)` or `(1.0 1.0)` are returned

#### Scenario: Zero and in-domain arguments are unchanged

- **WHEN** a program evaluates `(call-with-values (lambda () (exact-integer-sqrt 0)) list)` and
  `(call-with-values (lambda () (exact-integer-sqrt 17)) list)`
- **THEN** the results are `(0 0)` and `(4 1)`
