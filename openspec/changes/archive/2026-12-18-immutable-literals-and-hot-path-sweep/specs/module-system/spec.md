# Spec Delta

## MODIFIED Requirements

### Requirement: features reports Unicode and platform identifiers

`features` and `cond-expand` SHALL also advertise `full-unicode`, `posix` on POSIX hosts, one
operating-system identifier (`darwin` or `linux`), and one architecture identifier (`x86-64` or
`aarch64`, from R7RS Appendix B, or `riscv64`, which Appendix B does not name and which follows the
`uname -m` and Debian architecture name as the other two do). They SHALL NOT advertise `ratios`,
`exact-complex`, or `exact-closed`. A standalone executable SHALL report the identifiers of its
target.

#### Scenario: Unicode and platform features are advertised

- **WHEN** a program evaluates `(memq 'full-unicode (features))` and `(cond-expand (posix 'p) (else 'n))` on macOS
- **THEN** the first is a true value and the second is `p`, and `(features)` contains `darwin`

#### Scenario: Unsupported numeric features are absent

- **WHEN** a program evaluates `(memq 'ratios (features))`
- **THEN** the result is `#f`

#### Scenario: A riscv64 host reports its architecture

- **WHEN** a program evaluates `(features)` and `(cond-expand (riscv64 'rv) (else 'other))` on a
  riscv64 Linux host, under `emit run` and in an `emit build` executable
- **THEN** `(features)` contains `riscv64` and `linux`, and the `cond-expand` result is `rv`
