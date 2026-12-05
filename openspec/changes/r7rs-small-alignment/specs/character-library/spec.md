# Spec Delta

## MODIFIED Requirements

### Requirement: The character standard library

Emit SHALL provide an ordinary importable `(scheme char)` library exporting
`char-alphabetic?`, `char-numeric?`, `char-whitespace?`, `char-upper-case?`,
`char-lower-case?`, `digit-value`, `char-upcase`, `char-downcase`,
`char-foldcase`, the five `char-ci` comparison procedures, `string-upcase`,
`string-downcase`, `string-foldcase`, and the five `string-ci` comparison
procedures, and nothing else. `char-general-category`, a documented Emit extension,
SHALL be exported by `(emit char)` rather than `(scheme char)`. The library SHALL work identically through the REPL, `emit run`,
user-library artifacts, and standalone executables.

#### Scenario: Import exposes the full declared surface

- **WHEN** a program imports `(scheme char)` and `(emit char)` and references every
  required standard export plus `char-general-category`
- **THEN** compilation and execution succeed through both `emit run` and an AOT
  build

#### Scenario: The extension requires its Emit library

- **WHEN** a program imports `(scheme char)` but not `(emit char)` and references `char-general-category`
- **THEN** compilation reports `char-general-category` as unbound
