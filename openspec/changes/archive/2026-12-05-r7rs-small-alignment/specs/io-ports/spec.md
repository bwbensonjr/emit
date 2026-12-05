# Spec Delta

## ADDED Requirements

### Requirement: write-string takes an optional port and range

`write-string` SHALL accept `(write-string string)`, `(write-string string port)`,
`(write-string string port start)`, and `(write-string string port start end)`. The port SHALL
default to the current output port. It SHALL write only the characters from `start` (inclusive) to
`end` (exclusive). An out-of-range index SHALL be reported rather than truncated.

#### Scenario: A range is written

- **WHEN** a program writes `(write-string "abcdef" out 2 4)` to a string output port
- **THEN** `(get-output-string out)` is `"cd"`

#### Scenario: The port defaults to current output

- **WHEN** a program evaluates `(write-string "hi")`
- **THEN** `hi` is written to the current output port

#### Scenario: An invalid range is reported

- **WHEN** a program evaluates `(write-string "abc" (current-output-port) 2 9)`
- **THEN** the program reports an error and writes nothing

### Requirement: A datum comment cannot stand in for a missing datum

The reader SHALL report a read error, catchable as `read-error?`, when a `#;` datum comment leaves a
dotted list without its required datum on either side of the dot, or when `#;` comments out the dot
itself. The error SHALL cover every shape the R7RS suite tests: `(#;a . b)`, `(a . #;b)`,
`(a #;. b)`, `(#;x #;y . z)`, `(#; #;x #;y . z)`, and `(#; #;x . z)`. Datum comments elsewhere SHALL
keep reading as before.

#### Scenario: Each malformed shape is a read error

- **WHEN** a program evaluates `(guard (e ((read-error? e) 'err)) (read (open-input-string "(a . #;b)")))` and the same for each listed shape
- **THEN** every result is `err`

#### Scenario: A well-formed datum comment still reads

- **WHEN** a program evaluates `(read (open-input-string "(1 . #;2 3)"))`
- **THEN** the result is `(1 . 3)`
