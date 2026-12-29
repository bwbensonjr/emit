# character-library Specification

## Purpose

Defines the complete Unicode-aware R7RS-small `(scheme char)` library used for character classification, case conversion, and case-insensitive text operations.

## Requirements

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

### Requirement: General categories follow Unicode

`char-general-category` SHALL accept a character and return the symbol naming
that character's two-letter Unicode `General_Category` value from the Unicode
version declared by `(scheme char)`. Assigned characters SHALL retain their
specific category, including characters represented by compact ranges in the
Unicode Character Database, and supported unassigned scalar values SHALL return
`Cn`.

#### Scenario: Distinct character classes return distinct category symbols

- **WHEN** `char-general-category` is applied to representative uppercase,
  lowercase, titlecase, combining-mark, decimal-digit, space-separator, symbol,
  and private-use characters
- **THEN** it returns their corresponding `Lu`, `Ll`, `Lt`, `Mn`, `Nd`, `Zs`,
  `So`, and `Co` symbols

#### Scenario: A compact UnicodeData range retains its category

- **WHEN** `char-general-category` is applied to the first, an interior, and the
  last scalar value of a UnicodeData `First`/`Last` range
- **THEN** it returns that range's declared category for all three characters

#### Scenario: An unassigned scalar has the unassigned category

- **WHEN** `char-general-category` is applied to a supported scalar value that is
  unassigned in the declared Unicode version
- **THEN** it returns `Cn`

#### Scenario: Pitch lexer category groups are preserved

- **WHEN** Pitch classifies non-ASCII identifier initials, identifier
  continuations, and intraline whitespace by membership in its declared general
  category sets
- **THEN** `char-general-category` supplies the same category symbols as the
  declared Unicode version without reducing the classification to ASCII

### Requirement: Character properties follow Unicode

For every Unicode scalar value supported by Emit, the character property predicates SHALL follow the Unicode `Alphabetic`, `Numeric_Type=Decimal`, `White_Space`, `Uppercase`, and `Lowercase` properties required by R7RS-small. They SHALL NOT silently reduce non-ASCII characters to ASCII classifications.

#### Scenario: Pitch lexer classifications work beyond ASCII

- **WHEN** `char-alphabetic?` is applied to Greek lambda, `char-whitespace?` to a non-ASCII Unicode white-space character, and `char-numeric?` to an Arabic-Indic decimal digit
- **THEN** all three results are `#t`

#### Scenario: A non-property character is rejected

- **WHEN** each property predicate is applied to a Unicode character that lacks its corresponding property
- **THEN** it returns `#f`

### Requirement: Decimal digit values are Unicode-aware

`digit-value` SHALL return the integer from 0 through 9 for every supported Unicode character with `Numeric_Type=Decimal`, and `#f` for every other character.

#### Scenario: Digits from distinct scripts have values

- **WHEN** `digit-value` is applied to ASCII `3`, Arabic-Indic digit four, and Gujarati digit zero
- **THEN** it returns `3`, `4`, and `0` respectively

### Requirement: Simple character casing follows Unicode

`char-upcase` and `char-downcase` SHALL apply Unicode simple casing pairs, and `char-foldcase` SHALL apply Unicode simple case folding. A character with no applicable mapping SHALL be returned unchanged.

#### Scenario: Non-ASCII case mappings round-trip

- **WHEN** the character casing procedures are applied to a supported non-ASCII upper/lower pair
- **THEN** upcase, downcase, and foldcase produce the corresponding Unicode simple mappings

#### Scenario: An uncased character is unchanged

- **WHEN** any character casing procedure is applied to an uncased symbol character
- **THEN** it returns that same character

### Requirement: Case-insensitive character comparisons are n-ary

The five `char-ci` procedures SHALL behave as if `char-foldcase` were applied to every argument before the corresponding case-sensitive comparison. They SHALL accept two or more characters and apply the relation transitively across adjacent arguments.

#### Scenario: A mixed-case comparison chain succeeds

- **WHEN** `char-ci<?` receives three characters whose folded values are strictly increasing
- **THEN** it returns `#t`

#### Scenario: A broken comparison chain fails

- **WHEN** one adjacent pair in an n-ary `char-ci<=?` call is decreasing after folding
- **THEN** it returns `#f`

### Requirement: Full string casing and folding follow Unicode

`string-upcase`, `string-downcase`, and `string-foldcase` SHALL apply the Unicode full string algorithms without locale-sensitive mappings. The returned string MAY differ in length from the input where Unicode defines a multi-character mapping.

#### Scenario: A full mapping can change length

- **WHEN** string case conversion or folding is applied to text with a Unicode multi-character mapping
- **THEN** the complete mapped sequence is returned rather than a truncated simple-character mapping

#### Scenario: Pitch-style identifier folding is stable

- **WHEN** the same Unicode identifier is folded once and then folded again
- **THEN** the second result is string-equal to the first

### Requirement: Case-insensitive string comparisons use full folding

The five `string-ci` procedures SHALL behave as if `string-foldcase` were applied to every argument before the corresponding case-sensitive string comparison. They SHALL accept two or more strings and apply the relation transitively.

#### Scenario: Different spellings with the same fold compare equal

- **WHEN** two Unicode strings have equal full case-folded forms
- **THEN** `string-ci=?` returns `#t`

### Requirement: Unicode lookup data requires no per-entry construction

The case mappings in `(scheme char)` and category ranges in `(emit char)` SHALL be static data. Library initialization SHALL require no per-entry pair allocation, vector filling or symbol interning. Each library SHALL remain independently importable.

#### Scenario: Simple and full mappings use static data

- **WHEN** a cold import of `(scheme char)` is followed by uppercasing `#\a` and the string containing U+00DF
- **THEN** the results are `#\A` and `"SS"` without constructing mapping lists at import
- **AND** the library does not load the category table

#### Scenario: Numeric range data preserves symbol identity

- **WHEN** `(emit char)` is loaded from source or a warm native cache and queried for U+0041 and U+0378
- **THEN** the results are `eq?` to `'Lu` and `'Cn` respectively without interning a symbol per range at import
