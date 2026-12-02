# format-strings Specification

## Purpose

Provide basic string formatting to Scheme programs through the standard SRFI 28 `format`
procedure, as an explicitly imported optional library.

## Requirements

### Requirement: SRFI 28 is an explicit ordinary library

Emit SHALL provide `(srfi 28)` exporting `format`. It SHALL NOT extend the implicit imports or the
baked prelude, and SHALL NOT add a global feature identifier. The library SHALL behave the same
under `emit run`, `emit repl`, and an `emit build` executable.

#### Scenario: A program formats after importing the library

- **WHEN** a program imports `(scheme base)`, `(scheme write)`, and `(srfi 28)` and displays
  `(format "~a scored ~a~%" "alice" 17)`
- **THEN** it prints `alice scored 17` followed by a newline under `emit run`, `emit repl`, and an
  `emit build` executable alike

#### Scenario: format is not available without the import

- **WHEN** a program imports only `(scheme base)` and `(scheme write)` and calls `format`
- **THEN** compilation reports `format` as an unbound variable

### Requirement: format returns a string built from its directives

`(format format-string obj ...)` SHALL return a new string. Characters other than `~` SHALL be
copied unchanged. `~a` SHALL insert the next argument as `display` writes it, `~s` as `write`
writes it, `~%` a newline, and `~~` a single tilde. Arguments left over after the template SHALL
be ignored.

#### Scenario: Each directive produces its documented output

- **WHEN** a program evaluates `(format "~a|~s|~%|~~" "hi" "hi")`
- **THEN** the result is the string of the characters `hi|"hi"|`, a newline, then `|~`

#### Scenario: A template without directives is copied

- **WHEN** a program evaluates `(format "plain text")`
- **THEN** the result is a string equal to `"plain text"`

#### Scenario: Extra arguments are ignored

- **WHEN** a program evaluates `(format "~a" 1 2)`
- **THEN** the result is `"1"` and no error is raised

### Requirement: Malformed format requests raise catchable errors

`format` SHALL raise a catchable error object naming `format` when the template ends with a lone
`~`, when a `~` is followed by any character other than `a`, `s`, `%`, or `~`, or when `~a` or
`~s` has no argument left to consume.

#### Scenario: Each malformed request is caught by guard

- **WHEN** a program evaluates `(format "~a")`, `(format "abc~")`, and `(format "~q" 1)`, each
  inside a `guard` with an `error-object?` clause
- **THEN** each is caught as an error object, its message identifies the failure, and the program
  continues

### Requirement: SRFI 28 is the pinned unmodified snow-fort source

The `(srfi 28)` source SHALL be the unmodified snow-fort package `lassi.io/lassi/srfi/28` 0.9,
pinned by digest like the other unmodified SRFI sources. Its copyright and MIT license notice
SHALL remain in the source, and the SRFI sources README SHALL name its origin.

#### Scenario: The pinned digest matches the shipped source

- **WHEN** the SRFI provenance check compares `lib/srfi/28.sld` with its pinned digest
- **THEN** the digests agree, and any edit to the file fails the check
