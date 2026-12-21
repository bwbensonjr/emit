# binary-io Specification

## Purpose

Binary ports and bytevector I/O as R7RS-small §6.13 defines them, so a program can read and write
bytes through ports, in memory and to files, with the same surface on every execution path.

## Requirements

### Requirement: Binary ports are a distinct kind of port

`(scheme base)` SHALL export `binary-port?`. A binary port SHALL satisfy `port?` and `binary-port?`
and SHALL NOT satisfy `textual-port?`; a textual port SHALL NOT satisfy `binary-port?`. Binary
ports SHALL obey the existing port rules for direction predicates, `close-port`, and closed-port
errors.

#### Scenario: Binary and textual ports are distinguished

- **WHEN** a program applies `binary-port?` and `textual-port?` to `(open-input-bytevector (bytevector 1))` and to `(open-input-string "a")`
- **THEN** the results are `#t #f` for the bytevector port and `#f #t` for the string port

#### Scenario: A closed binary port reports an error

- **WHEN** a program closes a bytevector input port and calls `read-u8` on it
- **THEN** the program reports an error rather than returning a byte

### Requirement: Bytevector ports read and accumulate bytes in memory

`(scheme base)` SHALL export `open-input-bytevector`, `open-output-bytevector`, and
`get-output-bytevector`. An input bytevector port SHALL deliver the bytes of its bytevector in
order, then the eof object. `get-output-bytevector` SHALL return a newly allocated bytevector of
every byte written so far.

#### Scenario: Round trip through bytevector ports

- **WHEN** a program writes bytes 1, 2, 3 to an output bytevector port with `write-u8` and calls `get-output-bytevector`
- **THEN** the result is `#u8(1 2 3)`, and reading it back through `open-input-bytevector` yields 1, 2, 3, then an eof object

### Requirement: Byte-level input and output procedures

`(scheme base)` SHALL export `read-u8`, `peek-u8`, `u8-ready?`, `write-u8`, `read-bytevector`,
`read-bytevector!`, and `write-bytevector` with R7RS arities. The port argument SHALL default to the
current input or output port, and the optional start/end ranges SHALL be honored. Applying one to a
textual port SHALL report an error.

#### Scenario: peek-u8 does not consume

- **WHEN** a program calls `peek-u8` then `read-u8` on `(open-input-bytevector (bytevector 7 8))`
- **THEN** both return `7`, and a further `read-u8` returns `8`

#### Scenario: read-bytevector returns short only at end of input

- **WHEN** a program calls `(read-bytevector 4 p)` on a port over 6 bytes, then again, then again
- **THEN** the results are a 4-byte bytevector, a 2-byte bytevector, and an eof object

#### Scenario: read-bytevector! fills a range

- **WHEN** a program calls `(read-bytevector! bv p 1 3)` with `bv` = `#u8(0 0 0 0)` and `p` over `#u8(9 9 9)`
- **THEN** it returns `2` and `bv` is `#u8(0 9 9 0)`

#### Scenario: write-bytevector honors start and end

- **WHEN** a program calls `(write-bytevector #u8(1 2 3 4) out 1 3)` on an output bytevector port
- **THEN** `get-output-bytevector` returns `#u8(2 3)`

#### Scenario: A byte procedure on a textual port is an error

- **WHEN** a program calls `read-u8` on `(open-input-string "a")`
- **THEN** the program reports an error naming the port kind

### Requirement: Port readiness predicates

`(scheme base)` SHALL export `char-ready?` and `u8-ready?`, each taking an optional input port of
the matching kind. They SHALL return `#t` whenever the next read would not block, including at end
of input; a string or bytevector port SHALL always be ready.

#### Scenario: In-memory ports are ready

- **WHEN** a program applies `char-ready?` to a string input port and `u8-ready?` to a bytevector input port, both at end of input
- **THEN** both return `#t`

#### Scenario: Standard input with nothing to read yet is not ready

- **WHEN** a program evaluates `(char-ready?)` while its standard input is an open pipe to which
  nothing has been written
- **THEN** the result is `#f`, and the call returns without waiting for input

#### Scenario: Standard input with input waiting is ready

- **WHEN** a program evaluates `(char-ready?)` after `abc\n` has been written to its standard input,
  or after the writer has closed it
- **THEN** the result is `#t`

### Requirement: Binary file ports

`(scheme file)` SHALL export `open-binary-input-file` and `open-binary-output-file`. Bytes written to
a binary output file SHALL be read back unchanged, including bytes that are not valid UTF-8. A file
that cannot be opened SHALL raise an error satisfying `file-error?`.

#### Scenario: Arbitrary bytes round-trip through a file

- **WHEN** a program writes `#u8(0 255 128 10)` to a binary output file, closes it, and reads it with `open-binary-input-file`
- **THEN** it reads exactly those four bytes followed by an eof object

#### Scenario: A missing file is a file error

- **WHEN** a program evaluates `(guard (e ((file-error? e) 'f)) (open-binary-input-file "/nonexistent/x"))`
- **THEN** the result is `f`

### Requirement: UTF-8 conversion between strings and bytevectors

`(scheme base)` SHALL export `string->utf8` and `utf8->string`, with optional start/end ranges.
`string->utf8` SHALL encode every character as UTF-8. `utf8->string` SHALL decode a well-formed range
and SHALL report an error for a malformed one rather than producing a string.

#### Scenario: Non-ASCII text round-trips

- **WHEN** a program evaluates `(utf8->string (string->utf8 "λx"))` and `(bytevector-length (string->utf8 "λ"))`
- **THEN** the results are `"λx"` and `2`

#### Scenario: Malformed UTF-8 is reported

- **WHEN** a program evaluates `(utf8->string (bytevector 255))`
- **THEN** the program reports an error

### Requirement: Binary I/O behaves identically on every execution path

The binary I/O surface SHALL behave identically under the REPL, `emit run`, user-library artifacts,
and standalone executables.

#### Scenario: Same output from emit run and emit build

- **WHEN** a program that round-trips bytes through a bytevector port and a binary file is run with `emit run` and built with `emit build`
- **THEN** both produce identical output and exit status
