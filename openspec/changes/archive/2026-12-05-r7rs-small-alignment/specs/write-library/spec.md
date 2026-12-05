# Spec Delta

## ADDED Requirements

### Requirement: Symbols that would read as numbers are written with bars

`write`, `write-shared`, and `write-simple` SHALL write a symbol inside vertical bars whenever its
bare spelling would not read back as the same symbol. This includes every spelling that is valid
number syntax, such as `+i`, `-i`, `+inf.0`, `-inf.0`, `+nan.0`, `2`, `+3`, and `-.4`, as well as the
empty symbol. A symbol whose bare spelling reads back as itself SHALL be written bare. `display` SHALL
write the bare spelling.

#### Scenario: Number-like symbols are barred

- **WHEN** a program writes `'|+i|`, `'|-i|`, `'|+inf.0|`, and `'|2|` with `write`
- **THEN** the output is `|+i|`, `|-i|`, `|+inf.0|`, and `|2|`

#### Scenario: An ordinary symbol stays bare

- **WHEN** a program writes `'|a|` with `write`
- **THEN** the output is `a`

#### Scenario: display does not bar

- **WHEN** a program displays `'|+i|`
- **THEN** the output is `+i`
