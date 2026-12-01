# Spec Delta

## MODIFIED Requirements

### Requirement: Character, line, and datum input

The language SHALL provide the textual input operations `read-char`, `peek-char`, `read-line`,
`read-string`, and `read`. Each SHALL take an optional port as its last argument and, when the
port is omitted, SHALL read from the value of `(current-input-port)` at the time of the call. Each
SHALL return the eof object when no input remains.

#### Scenario: peek-char does not consume

- **WHEN** a program opens an input port on `"ab"` and evaluates
  `(list (peek-char p) (read-char p) (read-char p))`
- **THEN** the result is `(#\a #\a #\b)`

#### Scenario: read-line splits on line feeds

- **WHEN** a program reads two lines from a port on `"one\ntwo"`
- **THEN** the results are `"one"` and `"two"`, neither containing a line feed

#### Scenario: read returns successive data

- **WHEN** a program opens an input port on `"(1 2) foo"` and calls `read` three times
- **THEN** the results are the list `(1 2)`, the symbol `foo`, and the eof object

#### Scenario: read skips whitespace and comments

- **WHEN** a program calls `read` on a port whose text begins with a line comment and blank lines
  before its first datum
- **THEN** the first datum is returned, and the comment is not part of it

#### Scenario: Reader directives persist on a port

- **WHEN** a program calls `read` three times on a port containing
  `#!fold-case ABC #!no-fold-case DEF ghi`
- **THEN** the results are the symbols `abc`, `DEF`, and `ghi`

#### Scenario: Datum-label bindings do not persist on a port

- **WHEN** a program reads `#0=(a)` and then `#0#` from the same port
- **THEN** the first call returns `(a)` and the second reports an unresolved-label read error

#### Scenario: Omitted port reads standard input

- **WHEN** a program with standard input `xy\n(1 2)\nrest\n` evaluates
  `(list (peek-char) (read-char) (read-line) (read) (read-string 3))` with no port arguments
- **THEN** the result is `(#\x #\x "y" (1 2) "\nre")`, under both `emit run` and an
  `emit build` executable

#### Scenario: Omitted port follows a rebound current input port

- **WHEN** a program calls `(read-line)` inside a `with-input-from-file` thunk on a file whose
  first line is `hello`
- **THEN** the result is `"hello"`, and standard input is not read

#### Scenario: Omitted port at end of input

- **WHEN** a program with empty standard input evaluates `(read-line)`
- **THEN** the result is the eof object

#### Scenario: A non-port argument is still rejected

- **WHEN** a program evaluates `(read-line 42)`
- **THEN** it reports that `read-line` received something that is not an input port

## ADDED Requirements

### Requirement: Character input consumes or peeks one character

`read-char` SHALL consume and return the next character. `peek-char` SHALL return it WITHOUT
consuming it, so an immediately following `read-char` returns the same character.

#### Scenario: Peeking at the last character

- **WHEN** a program opens an input port on `"z"` and evaluates
  `(list (peek-char p) (read-char p) (eof-object? (peek-char p)))`
- **THEN** the result is `(#\z #\z #t)`

### Requirement: read-line returns one line without its terminator

`read-line` SHALL return the characters up to, but not including, the next line feed, consuming
the line feed. A final line with no terminator SHALL be returned as-is.

#### Scenario: An empty line is an empty string

- **WHEN** a program reads lines from a port on `"a\n\nb"` until the eof object
- **THEN** the results are `"a"`, `""`, `"b"`, and then the eof object

### Requirement: read-string returns short only at end of input

`read-string` SHALL take the count as its first argument and the optional port as its second. It
SHALL consume and return up to that many characters, returning fewer only at end of input.

#### Scenario: A short final read

- **WHEN** a program calls `(read-string 3 p)` three times on a port on `"abcde"`
- **THEN** the results are `"abc"`, `"de"`, and the eof object

### Requirement: read parses one datum

`read` SHALL parse and return the next **datum**, leaving the port positioned after it. It SHALL
accept the same external representations the implementation's own reader accepts, and SHALL skip
leading whitespace, comments, and reader directives.

#### Scenario: The rest of the line stays unread

- **WHEN** a program evaluates `(list (read p) (read-line p))` on a port on `"(a) rest"`
- **THEN** the result is `((a) " rest")`

### Requirement: Reader state persists per port across read calls

An input port SHALL retain the case-folding state selected by `#!fold-case` or `#!no-fold-case`
between successive calls to `read`. Datum-label bindings SHALL instead be fresh for each call:
labels defined while reading one outermost datum SHALL NOT be visible to the next `read` from the
same port.

#### Scenario: Case folding belongs to one port

- **WHEN** a program reads from a port on `"#!fold-case A"` and then from a separate port on `"B"`
- **THEN** the results are the symbols `a` and `B`
