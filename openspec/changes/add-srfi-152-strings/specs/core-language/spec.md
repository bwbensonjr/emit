# Spec Delta

## MODIFIED Requirements

### Requirement: String and vector interconversion and bulk string operations

The compiler SHALL provide `string->vector`, `vector->string`, `string-map`, `string-for-each`,
`string-fill!`, and `string-copy!`. `(string->vector s [start [end]])` SHALL return a fresh vector
of the characters in that range; `(vector->string v [start [end]])` SHALL return a fresh string of
the characters in that range of `v`. `(string-map f s …)` SHALL behave as the requirement
"string-map concatenates character and string results" states. `(string-for-each f s …)` SHALL
apply `f` for effect in ascending index order and return an unspecified value. `(string-fill! s
fill [start [end]])` SHALL store the character `fill` into that range in place; `(string-copy! to
at from [start [end]])` SHALL copy that range of `from` into `to` beginning at `at`, in place,
correctly when the ranges overlap in one string.

Indices SHALL be measured in codepoints, consistent with `string-ref`, and SHALL be bounds-checked.

#### Scenario: string->vector and back

- **WHEN** a program evaluates `(vector->string (string->vector "abc"))`
- **THEN** the result is the string `"abc"`

#### Scenario: string-map

- **WHEN** a program evaluates `(string-map (lambda (c) (integer->char (+ 1 (char->integer c)))) "abc")`
- **THEN** the result is the string `"bcd"`

#### Scenario: string-for-each visits in order

- **WHEN** a program applies `string-for-each` over `"abc"` accumulating each character onto a list
- **THEN** the characters were visited in ascending index order

#### Scenario: string-fill! over a sub-range

- **WHEN** a program evaluates `(let ((s (make-string 4 #\a))) (string-fill! s #\b 1 3) s)`
- **THEN** the result is the string `"abba"`

#### Scenario: Non-ASCII content survives conversion

- **WHEN** a program evaluates `(vector->string (string->vector "héllo"))`
- **THEN** the result is the string `"héllo"` (codepoint content preserved)

## ADDED Requirements

### Requirement: string-map concatenates character and string results

`(string-map f s …)` SHALL apply `f` to corresponding characters, stopping at the shortest
argument, and SHALL return a fresh string concatenating the results: a character contributes
itself and a string contributes its characters. Any other result SHALL be reported as an error.
String results are the SRFI 152 extension of a case R7RS leaves unspecified.

#### Scenario: string-map concatenates string results

- **WHEN** a program evaluates
  `(string-map (lambda (c) (if (char=? c #\-) "--" (char-upcase c))) "a-b")`
- **THEN** the result is the string `"A--B"`

#### Scenario: string-map rejects a non-character, non-string result

- **WHEN** a program evaluates `(string-map (lambda (c) 1) "ab")` inside a `guard`
- **THEN** the guard receives an error object

#### Scenario: string-map on a long string

- **WHEN** an `emit build` executable evaluates
  `(string-length (string-map char-upcase (make-string 1000000 #\a)))`
- **THEN** it prints `1000000`

### Requirement: The reader treats form feed and vertical tab as whitespace

Wherever the reader skips whitespace, it SHALL also skip form feed (U+000C) and vertical tab
(U+000B), and either character SHALL end a token. This SHALL hold for source files and their
includes, `read`, `read-from-string`, and interactive input, identically on every compilation
path. String and character literals SHALL be unaffected.

#### Scenario: A page break between top-level forms

- **WHEN** a program file contains a line holding only a form feed between two definitions
- **THEN** it compiles and runs under `emit run`, an `emit build` executable, `emit repl`, and the
  Chez-hosted driver, with the same output on each

#### Scenario: A form feed ends a token

- **WHEN** a program evaluates `(read (open-input-string "abc\xC;def"))`
- **THEN** the result is the symbol `abc`

#### Scenario: Form feed in literals is preserved

- **WHEN** a program evaluates `(string-length "a\xC;b")` and `(char->integer #\page)`
- **THEN** the results are `3` and `12`

### Requirement: Expansion depth is bounded per chain of expansions

The depth limit that reports a non-terminating macro SHALL count the expansions along one chain,
where each step expands the previous step's result. The number of macro uses that appear side by
side in a body, a `begin`, or a program's top level SHALL NOT count toward it. A transformer whose
expansion never terminates SHALL still be reported as before, on every compilation path.

#### Scenario: Many sibling macro uses at top level

- **WHEN** a program's top level holds 5,000 uses of a one-step macro, followed by a `display`
- **THEN** it compiles and runs under `emit run`, `emit repl`, an `emit build` executable, and
  the Chez-hosted driver

#### Scenario: Many sibling macro uses in a body

- **WHEN** a `(let () ...)` body holds 5,000 uses of a one-step macro, followed by a final
  expression
- **THEN** the program compiles and the body returns the final expression's value

#### Scenario: A large test group

- **WHEN** a program puts 1,000 `test-equal` forms in one SRFI 64 `test-group`
- **THEN** it compiles, and all 1,000 tests pass

#### Scenario: A runaway macro is still reported

- **WHEN** a program uses a macro whose expansion contains another use of itself
  (`(define-syntax loop (syntax-rules () ((_ x) (loop (x)))))`), at top level and inside a body
- **THEN** compilation fails with "macro expansion did not terminate (depth limit exceeded)"

### Requirement: String comparisons accept any number of strings

`string=?`, `string<?`, `string>?`, `string<=?`, and `string>=?`, and the `(scheme char)`
procedures `string-ci=?`, `string-ci<?`, `string-ci>?`, `string-ci<=?`, and `string-ci>=?`, SHALL
accept any number of string arguments, whether called directly or as values. With zero or one
argument they SHALL return `#t`. A lone argument SHALL still be evaluated. With two or more they
SHALL behave as R7RS specifies.

#### Scenario: Zero and one argument, called directly

- **WHEN** a program evaluates `(string=?)`, `(string<? "a")`, and `(string-ci=? "A")`
- **THEN** each result is `#t`

#### Scenario: Zero and one argument, through a value

- **WHEN** a program evaluates `(map (lambda (f) (and (f) (f "foo"))) (list string=? string<?
  string>? string<=? string>=? string-ci=? string-ci<? string-ci>? string-ci<=? string-ci>=?))`
- **THEN** the result is a list of ten `#t` values

#### Scenario: Two or more arguments are unchanged

- **WHEN** a program evaluates `(string<? "a" "b" "c")`, `(string<? "a" "c" "b")`, and
  `(apply string=? (list "x" "x" "x"))`
- **THEN** the results are `#t`, `#f`, and `#t`

### Requirement: string-append returns a newly allocated string

`string-append` SHALL return a newly allocated string for any number of arguments, including
exactly one, whether called directly or as a value.

#### Scenario: One argument is copied

- **WHEN** a program evaluates `(let ((s (string #\a))) (list (eq? s (string-append s)) (equal? s
  (string-append s))))`
- **THEN** the result is `(#f #t)`
