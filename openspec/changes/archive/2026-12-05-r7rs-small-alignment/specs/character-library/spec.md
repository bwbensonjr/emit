# Spec Delta

## MODIFIED Requirements

### Requirement: The character standard library

Emit SHALL provide an importable `(scheme char)` library that exports exactly the R7RS-small
character and string-case names: the character classification, case, and `char-ci`
comparison procedures, `digit-value`, `string-upcase`, `string-downcase`, `string-foldcase`, and
the `string-ci` comparisons. `char-general-category`, a documented Emit extension, SHALL be
exported by `(emit char)` instead. The library SHALL work identically through the REPL,
`emit run`, user-library artifacts, and standalone executables.

#### Scenario: Import exposes the full declared surface

- **WHEN** a program imports `(scheme char)` and `(emit char)` and references every
  required standard export plus `char-general-category`
- **THEN** compilation and execution succeed through both `emit run` and an AOT
  build

#### Scenario: The extension requires its Emit library

- **WHEN** a program imports `(scheme char)` but not `(emit char)` and references `char-general-category`
- **THEN** compilation reports `char-general-category` as unbound
