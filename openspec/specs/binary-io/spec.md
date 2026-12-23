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

### Requirement: Binary file input ports read on demand

A binary file input port SHALL read its file only as far as operations need, and memory held for
the port SHALL depend on how far ahead the program reads, not on the file's size. Any sequence of
binary input operations SHALL give the same results as on a bytevector port holding the file's
bytes. `read-bytevector` SHALL still return fewer bytes than asked only at end of input.

#### Scenario: Reading the first bytes of a large binary file

- **WHEN** an `emit build` executable opens a 256 MB file with `open-binary-input-file` and reads
  100 bytes with `read-bytevector`
- **THEN** it returns those 100 bytes, and the executable's peak resident memory stays below 16 MB

#### Scenario: Reading a large binary file in blocks

- **WHEN** an `emit build` executable sums every byte of a 256 MB file by calling
  `(read-bytevector 4096 p)` until the eof object
- **THEN** it reports the same sum as a reference computed outside Emit, and its peak resident
  memory stays below 32 MB

#### Scenario: A binary file reads the same as a bytevector port

- **WHEN** a file of more than 1 MiB of arbitrary bytes, including sequences that are not valid
  UTF-8, is read once through `open-binary-input-file` and once through `open-input-bytevector`
  on its bytes, using the same mix of `read-u8`, `peek-u8`, `read-bytevector` and
  `read-bytevector!`
- **THEN** both produce the same sequence of results

#### Scenario: A large block read is short only at end of input

- **WHEN** a program opens a 200,000-byte file with `open-binary-input-file` and evaluates
  `(bytevector-length (read-bytevector 100000 p))` twice and then `(read-bytevector 100000 p)`
- **THEN** the results are `100000`, `100000` and the eof object

#### Scenario: A named pipe delivers bytes before its writer closes

- **WHEN** a program opens a named pipe with `open-binary-input-file` and loops reading two bytes
  with `read-bytevector` and writing their count to standard output with a flush, and the pipe's
  writer sends two bytes, waits until the first count appears on the program's output, then sends
  two more bytes and closes
- **THEN** the program writes the first count before the second pair is sent, under both
  `emit run` and an `emit build` executable

#### Scenario: Closing a binary port releases its file

- **WHEN** a program opens a 1 MB file with `open-binary-input-file`, reads one byte and calls
  `close-port`, 10,000 times in a loop, with a descriptor limit of 256
- **THEN** the loop completes without an error

#### Scenario: A binary file port is ready while its file has input

- **WHEN** a program evaluates `(u8-ready? p)` for a port `p` opened with
  `open-binary-input-file` on a 1 MB regular file, first before any read and then after reading
  one byte
- **THEN** both results are `#t`

### Requirement: Binary file output ports write incrementally

A binary output file port SHALL hand each byte written to its file, as a textual output file port does. `flush-output-port` SHALL write only bytes not already written, and memory held for the port SHALL NOT depend on the file's size. The file SHALL be created at open, so an unwritable path is a file error there. An open port SHALL hold its file open until `close-port` or process exit.

#### Scenario: Flushing after every block takes linear time

- **WHEN** an `emit build` executable writes K blocks of 4,096 bytes to a binary output file, calling `flush-output-port` after each, for K of 2,000 and of 8,000
- **THEN** the 8,000-block run takes less than eight times as long as the 2,000-block run
- **AND** each file holds exactly the bytes written

#### Scenario: Writing a large file holds little memory

- **WHEN** an `emit build` executable writes 256 MB to a binary output file in 64 KiB blocks with `write-bytevector` and closes it
- **THEN** the file holds exactly those bytes, and the executable's peak resident memory stays below 32 MB

#### Scenario: Flushed bytes are visible to another reader before close

- **WHEN** a program writes `#u8(1 2 3)` to a binary output file, calls `flush-output-port`, and then reads the file through `open-binary-input-file` before closing the output port
- **THEN** it reads `1`, `2`, `3` and then the eof object

#### Scenario: An unwritable path fails at open

- **WHEN** a program evaluates `(guard (e ((file-error? e) 'f)) (open-binary-output-file "/nonexistent/dir/x"))`
- **THEN** the result is `f`

### Requirement: Unflushed binary output reaches the file at normal exit

Bytes written to a binary output file port that is neither flushed nor closed SHALL be in the file after the program ends normally, by returning from its last form, by `exit`, or by an uncaught error, as for a textual output file port. `emergency-exit` SHALL NOT be required to write them.

#### Scenario: A program that exits without closing keeps its bytes

- **WHEN** an `emit build` executable writes `#u8(1 2 3)` to a binary output file and ends without calling `flush-output-port` or `close-port`
- **THEN** the file holds exactly those three bytes

#### Scenario: The same holds under emit run

- **WHEN** the same program runs under `emit run`
- **THEN** the file holds exactly those three bytes

#### Scenario: An uncaught error does not lose earlier bytes

- **WHEN** a program writes `#u8(7 8)` to a binary output file, leaves the port open, and then raises an uncaught error
- **THEN** the program exits with a non-zero status and the file holds exactly those two bytes
