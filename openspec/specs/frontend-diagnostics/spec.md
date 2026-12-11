# frontend-diagnostics Specification

## Purpose

Defines recoverable frontend diagnostics that identify malformed and unsupported expression and definition forms without exposing compiler-internal pair-access failures.

## Requirements

### Requirement: Frontend rejection preserves interactive usability

A malformed or unsupported form submitted to the REPL SHALL report its frontend error and leave the session available for subsequent input. Rejected input SHALL NOT publish partial definitions, transformer bindings, or import bindings. Equivalent source on different compilation paths SHALL identify the same offending form and reason.

#### Scenario: The REPL accepts input after rejection

- **WHEN** a session receives malformed local syntax or malformed `define-values` formals, then evaluates `(+ 1 2)`
- **THEN** it reports the first form's diagnostic, returns `3` for the next form, and retains earlier valid bindings

#### Scenario: Batch and interactive diagnostics agree

- **WHEN** the same malformed binding or transformer is compiled by Chez, `emit run`, `emit build`, `emit lib` in a library body, and `emit repl`
- **THEN** each diagnostic names the same syntax and rejection reason, allowing host-specific location and presentation differences

### Requirement: Malformed frontend forms are identified by their offending syntax

The frontend SHALL validate the structure of recognized expression, binding, definition, and transformer forms before destructuring them. Rejection SHALL identify the offending form and the malformed shape or unsupported feature through a frontend diagnostic, rather than an internal accessor failure or signal. Batch commands SHALL fail with nonzero status and a diagnostic on stderr.

#### Scenario: A malformed local syntax binding is identified

- **WHEN** `let-syntax` or `letrec-syntax` receives an improper binding list, a binding without a transformer, duplicate keywords, or an invalid `syntax-rules` transformer
- **THEN** compilation reports the relevant form and structural problem without `car: not a pair`, `cdr: not a pair`, or a signal

#### Scenario: Malformed define-values formals are identified

- **WHEN** the frontend receives `(define-values (x 1) (values 1 2))` or `(define-values (x x) (values 1 2))`
- **THEN** it reports `define-values` and its malformed or duplicate formals, without an internal accessor error

#### Scenario: Dotted define-values is accepted

- **WHEN** the frontend receives `(define-values (x y . z) (values 1 2 3 4))`
- **THEN** it binds `x`, `y`, and `z` as R7RS specifies, with no unsupported-shape diagnostic

#### Scenario: Existing case-lambda support remains valid

- **WHEN** an imported `case-lambda` contains an earlier dotted clause accepting one or more arguments and later clauses, or a rest-only clause
- **THEN** valid calls continue to select the first matching clause and compile successfully
- **AND** malformed clauses produce a frontend diagnostic identifying `case-lambda`, rather than an internal accessor error

#### Scenario: Local recursive syntax is accepted

- **WHEN** the `letrec-syntax` reproduction from issue #91 supplies a valid `syntax-rules` transformer and body
- **THEN** it expands and evaluates as local recursive syntax instead of reporting an unsupported form or an accessor failure

### Requirement: A read error in a source file names its file, line, and column

When source read from a known file cannot be read, the report SHALL name that file and the 1-based line and column of the failure as `FILE:LINE:COL: read: <message>`, with no character index. Columns count characters. This SHALL hold for a program compiled by `emit run`, `emit build`, or `emit lib`, a library's `.sld`, an `include` or `include-ci` file, and a `load`ed file. The error SHALL remain catchable as `read-error?`.

#### Scenario: emit run locates a stray closing delimiter

- **WHEN** `t.scm` contains `(display "hi")`, `(newline)`, and `(display 1))` on lines 1 to 3, and `emit run t.scm` runs
- **THEN** nothing is printed to stdout, stderr contains `t.scm:3:12: read: no datum here` and no `at index`, and the exit status is non-zero

#### Scenario: emit build and emit run report the same location

- **WHEN** `emit build t.scm -o t` compiles the same file
- **THEN** stderr contains `t.scm:3:12: read: no datum here`, the exit status is non-zero, and no executable is written

#### Scenario: An unterminated form is located at its opening

- **WHEN** a program file's line 5 begins `(define (f x)` and the file ends before that list is closed
- **THEN** the report names that file, line `5`, column `1`, and `unterminated list (`

#### Scenario: A token error is located at the token

- **WHEN** line 2 of a program file is `(display #\alarmm)`
- **THEN** the report names that file, line `2`, and the column where `#\alarmm` begins, and still says `unknown character name` and names the token `#\alarmm`

#### Scenario: A library file names its own path

- **WHEN** a program imports a library whose `.sld` file has a read error on line 4
- **THEN** the report names that `.sld` file's path and line `4`, not the importing program

#### Scenario: An included file names its own path

- **WHEN** a program's line 1 is `(include "part.scm")` and `part.scm` has a read error on line 7
- **THEN** the report names `part.scm` and line `7`

#### Scenario: A loaded file's read error is located

- **WHEN** a REPL session evaluates `(load "day.scm")` and line 204 of `day.scm` ends with one closing parenthesis too many
- **THEN** the forms before it have run, the report contains `load: day.scm:204:` followed by the column and `read: no datum here`, it does not name `day.scm` twice, and the session accepts the next form

#### Scenario: A guard sees a read error

- **WHEN** a program evaluates `(guard (e ((read-error? e) (display (error-object-message e)))) (load "bad.scm"))` and `bad.scm` contains a stray `)` at line 1, column 3
- **THEN** it displays a message containing `bad.scm:1:3: read: no datum here`

### Requirement: A read error in text with no file keeps its message

A read error in text with no file SHALL keep its current message, including any `at index N`, byte for byte. This SHALL hold for `read-from-string`, `read-all-from-string`, `read-all-from-string-ci`, `read` on a string port or on a port the program opened with `open-input-file`, and a form typed at the REPL prompt.

#### Scenario: read-from-string reports an index

- **WHEN** a program catches the error from `(read-from-string " )")` with `guard` and inspects the error object
- **THEN** its message is `read: no datum here, at index` and its irritants are `(1)`, as before this change

#### Scenario: A program's own file port is not located

- **WHEN** a program opens a file with `open-input-file` and `read` fails on that port
- **THEN** the error's message and irritants are the same as for the same text read from a string port

#### Scenario: A prompt form is not located

- **WHEN** `)` is typed at the `emit repl` prompt
- **THEN** the report is the same as before this change, and the session accepts the next form

### Requirement: (emit base) offers a located whole-source read

`(emit base)` SHALL export `read-all-from-source` and `read-all-from-source-ci`. Each takes source text and the name of the file it came from, and returns the text's forms as `read-all-from-string` and `read-all-from-string-ci` do. A read error SHALL be reported with that file's location, as the compiler reports one. Given `#f` for the file, each SHALL behave exactly like its `-from-string` twin.

#### Scenario: The located read names the file given

- **WHEN** a program evaluates `(read-all-from-source "(a)\n  )" "f.scm")` inside a `guard` and displays the error object's message
- **THEN** it displays `f.scm:2:3: read: no datum here`, and the object answers `read-error?`

#### Scenario: Without a file it is the unlocated read

- **WHEN** a program evaluates `(read-all-from-source "(a) )" #f)` inside a `guard`
- **THEN** the message is `read: no datum here, at index` and the irritants are `(4)`

#### Scenario: The case-folding twin folds and locates

- **WHEN** a program evaluates `(read-all-from-source-ci "(A B)" "f.scm")`
- **THEN** the result is `((a b))`
