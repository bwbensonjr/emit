# Spec Delta

## ADDED Requirements

### Requirement: A session's memory grows with the code it keeps, not the pages it touches

Each form entered at the prompt SHALL add to the session's memory roughly the size of the code and
data it compiles to, plus fixed bookkeeping, and not a whole memory page per section of its module.
The bound SHALL hold on every supported platform, whatever its page size. A form's values, printed
results, diagnostics, emitted IR and redefinition behavior SHALL be the same as before this
requirement was met.

#### Scenario: Definitions grow memory by a few kilobytes each

- **WHEN** separate `emit repl` sessions each read N one-line definitions `(define (fI x) (+ x I))`
  from standard input, for N of 1,000 and 8,000, and each reports its peak resident memory
- **THEN** the difference in peak resident memory divided by 7,000 is at most 8 KB per definition

#### Scenario: Expressions grow memory by a few kilobytes each

- **WHEN** separate `emit repl` sessions each read N one-line expressions `(+ I 1)` from standard
  input, for N of 1,000 and 8,000, and each reports its peak resident memory
- **THEN** the difference in peak resident memory divided by 7,000 is at most 4 KB per expression

#### Scenario: Code from many forms still runs after it shares memory

- **WHEN** a session holding 4,000 definitions `g0` to `g3999` enters `(g0 1)`, `(g2000 1)` and
  `(g3999 1)`, then redefines `g10` and calls a procedure compiled before the redefinition that
  captured the previous `g10`
- **THEN** the calls evaluate to `1`, `2001` and `4000`, and the captured procedure still calls the
  previous `g10`

#### Scenario: Cached native libraries load alongside packed forms

- **WHEN** a session admits a library from a cached native object after entering 1,000
  definitions, and a later form calls one of its exports
- **THEN** the call returns the same result as in a session that admitted the library from LLVM IR

#### Scenario: Emitted IR is unchanged

- **WHEN** the same session transcript is compiled form by form, and each form's IR module is
  captured, before and after this requirement is met
- **THEN** each form's IR module is byte-identical
