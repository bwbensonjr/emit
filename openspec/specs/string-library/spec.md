# string-library Specification

## Purpose

Provide searching, splitting, joining, trimming, padding, folding, and related string operations
to Scheme programs through the standard SRFI 152 interface, as an explicitly imported optional
library.

## Requirements

### Requirement: SRFI 152 is an explicit ordinary library

Emit SHALL provide `(srfi 152)` exporting every name in the SRFI 152 procedure index. It SHALL
NOT extend the implicit imports or the baked prelude.

#### Scenario: A program searches and splits after importing the library

- **WHEN** a program imports `(scheme base)`, `(scheme char)`, `(scheme write)`, and `(srfi 152)`
  and writes `(string-index "hello world" char-whitespace?)`,
  `(string-split "a,b,,c" ",")`, and `(string-join (list "a" "b" "c") ", ")`
- **THEN** it prints `5`, `("a" "b" "" "c")`, and `"a, b, c"` under `emit run`, `emit repl`, and
  an `emit build` executable alike

#### Scenario: The 44 SRFI additions are exported

- **WHEN** a program imports `(srfi 152)` and refers to each of `string-null?`, `string-every`,
  `string-any`, `string-tabulate`, `string-unfold`, `string-unfold-right`, `reverse-list->string`,
  `string-take`, `string-drop`, `string-take-right`, `string-drop-right`, `string-pad`,
  `string-pad-right`, `string-trim`, `string-trim-right`, `string-trim-both`, `string-replace`,
  `string-prefix-length`, `string-suffix-length`, `string-prefix?`, `string-suffix?`,
  `string-index`, `string-index-right`, `string-skip`, `string-skip-right`, `string-contains`,
  `string-contains-right`, `string-take-while`, `string-take-while-right`, `string-drop-while`,
  `string-drop-while-right`, `string-break`, `string-span`, `string-concatenate`,
  `string-concatenate-reverse`, `string-join`, `string-fold`, `string-fold-right`, `string-count`,
  `string-filter`, `string-remove`, `string-replicate`, `string-segment`, and `string-split`
- **THEN** every name resolves to a procedure

#### Scenario: The SRFI procedures are not available without the import

- **WHEN** a program imports only `(scheme base)` and calls `string-index`
- **THEN** compilation reports `string-index` as an unbound variable

### Requirement: The library provides the R7RS names it lists, without import conflicts

For each of the 29 R7RS procedures in the SRFI 152 procedure index, `(srfi 152)` SHALL export the
same binding that `(scheme base)` or `(scheme char)` exports. A unit importing `(srfi 152)` with
either library SHALL compile without an import conflict on every compilation path, and a program
importing `(srfi 152)` and no other string library SHALL still have all 73 names.

#### Scenario: The 29 R7RS names are the standard bindings

- **WHEN** a program imports `(scheme base)`, `(scheme char)`, and `(srfi 152)` and refers to each
  of `string?`, `make-string`, `string`, `string->vector`, `string->list`, `vector->string`,
  `list->string`, `string-length`, `string-ref`, `substring`, `string-copy`, the ten comparisons
  `string=?`, `string<?`, `string>?`, `string<=?`, `string>=?`, `string-ci=?`, `string-ci<?`,
  `string-ci>?`, `string-ci<=?`, `string-ci>=?`, then `string-append`, `string-map`,
  `string-for-each`, `read-string`, `write-string`, `string-set!`, `string-fill!`, and
  `string-copy!`
- **THEN** no import conflict is reported and each name denotes the `(scheme base)` or
  `(scheme char)` procedure

#### Scenario: Base and SRFI 152 import together

- **WHEN** a program imports `(scheme base)`, `(scheme char)`, `(scheme write)`, and `(srfi 152)`
  with no `except`, and writes `(string=? "abc" (string-take "abcdef" 3))`
- **THEN** it compiles without an import conflict and prints `#t`, under `emit run`,
  `emit repl`, and an `emit build` executable

#### Scenario: SRFI 152 alone supplies the R7RS string names

- **WHEN** a library imports only `(srfi 152)` and `(scheme write)`, and its body calls
  `string-length`, `string-ci=?`, and `string-copy!`
- **THEN** every name resolves and the library compiles

#### Scenario: Comparisons accept zero or one argument

- **WHEN** a program that imports `(srfi 152)` evaluates `(map (lambda (f) (and (f) (f "foo")))
  (list string=? string<? string-ci>=?))`
- **THEN** the result is `(#t #t #t)`, the same as it is without `(srfi 152)`

### Requirement: SRFI 152 procedures return the results the SRFI specifies

Every procedure SRFI 152 adds SHALL return the result SRFI 152 specifies for its inputs. That
includes the optional `start` and `end` indices, the optional pad character, trim predicate,
delimiter, and grammar arguments, and `#f` where the SRFI specifies a failed search. Indices SHALL
be counted in characters, consistent with `string-ref`.

#### Scenario: Selection, padding, and trimming

- **WHEN** a program evaluates `(string-pad "42" 5 #\0)`, `(string-pad "12345" 3)`,
  `(string-trim-both "  hi  ")`, and `(string-take-right "abcde" 2)`
- **THEN** the results are `"00042"`, `"345"`, `"hi"`, and `"de"`

#### Scenario: Searching returns an index or false

- **WHEN** a program evaluates `(string-contains "banana" "nan")`,
  `(string-contains "banana" "xyz")`, and `(string-prefix-length "abcde" "abxy")`
- **THEN** the results are `2`, `#f`, and `2`

#### Scenario: Optional bounds restrict a search

- **WHEN** a program evaluates `(string-index "a-b-c" (lambda (c) (char=? c #\-)) 2)`
- **THEN** the result is `3`

#### Scenario: Split and join grammars

- **WHEN** a program evaluates `(string-split "" ",")`,
  `(string-join (list "a" "b") ":" 'suffix)`, and `(string-segment "abcdefg" 3)`
- **THEN** the results are `()`, `"a:b:"`, and `("abc" "def" "g")`

#### Scenario: Folds and replication

- **WHEN** a program evaluates `(string-fold cons '() "abc")`,
  `(string-concatenate-reverse (list "c" "b" "a"))`, and `(string-replicate "abcdef" 2)`
- **THEN** the results are `(#\c #\b #\a)`, `"abc"`, and `"cdefab"`

#### Scenario: Non-ASCII text is indexed by character

- **WHEN** a program evaluates `(string-index "naïve café" char-whitespace?)` and
  `(string-take "héllo" 2)`
- **THEN** the results are `5` and `"hé"`

### Requirement: Invalid SRFI 152 arguments are reported as errors

When a call violates a SRFI 152 precondition, for example an index outside the string, `start`
greater than `end`, an unknown join or split grammar, a `strict-infix` join of the empty list,
or a non-positive segment size, the procedure SHALL raise an error that a `guard` can catch. It
SHALL NOT read or write outside a string.

#### Scenario: An out-of-range take is an error

- **WHEN** a program evaluates `(string-take "abc" 5)` inside a `guard` that catches every
  condition
- **THEN** the guard receives an error object and the program continues

#### Scenario: Joining nothing with the strict grammar is an error

- **WHEN** a program evaluates `(string-join '() "," 'strict-infix)` inside a `guard`
- **THEN** the guard receives an error object

### Requirement: Long SRFI 152 inputs run in bounded stack

Splitting, joining, concatenating, folding, and mapping SHALL complete on inputs with at least one
million elements or characters, on every execution path, without exhausting the stack.

#### Scenario: Joining a million strings

- **WHEN** an `emit build` executable evaluates
  `(string-length (string-join (make-list 1000000 "ab") ","))`
- **THEN** it prints `2999999`

#### Scenario: Splitting a long string

- **WHEN** an `emit build` executable splits a string of one million comma-separated `"x"`
  fields on `","` and writes the length of the result
- **THEN** it prints `1000000`
