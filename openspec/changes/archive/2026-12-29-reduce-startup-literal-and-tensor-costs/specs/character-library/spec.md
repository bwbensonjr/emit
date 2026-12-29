# Spec Delta

## ADDED Requirements

### Requirement: Unicode lookup data requires no per-entry construction

The case mappings in `(scheme char)` and category ranges in `(emit char)` SHALL be static data. Library initialization SHALL require no per-entry pair allocation, vector filling or symbol interning. Each library SHALL remain independently importable.

#### Scenario: Simple and full mappings use static data

- **WHEN** a cold import of `(scheme char)` is followed by uppercasing `#\a` and the string containing U+00DF
- **THEN** the results are `#\A` and `"SS"` without constructing mapping lists at import
- **AND** the library does not load the category table

#### Scenario: Numeric range data preserves symbol identity

- **WHEN** `(emit char)` is loaded from source or a warm native cache and queried for U+0041 and U+0378
- **THEN** the results are `eq?` to `'Lu` and `'Cn` respectively without interning a symbol per range at import
