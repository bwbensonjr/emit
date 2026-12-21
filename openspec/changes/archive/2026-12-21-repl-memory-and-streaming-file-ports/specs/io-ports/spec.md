# Spec Delta

## MODIFIED Requirements

### Requirement: Textual input ports over files and strings

The language SHALL provide `open-input-file`, which opens a named file for textual input, and
`open-input-string`, which makes an input port delivering the characters of a string. Both SHALL
return a port satisfying `input-port?`, and both kinds SHALL support every input operation
identically, so that code reading from a port need not know which it was given.

`open-input-file` on a path that cannot be opened SHALL raise a **file error** rather than returning
a port — an error object for which `file-error?` is true, so that a program can tell an unopenable
file from every other failure it might catch in the same `guard`.

A string input port SHALL hold its whole source when opened. A file input port reads on demand,
as the requirement "File input ports read on demand" states.

#### Scenario: A file port and a string port behave identically

- **WHEN** the same text is read once through `open-input-string` and once through
  `open-input-file` on a file containing it, using the same sequence of operations
- **THEN** both produce the same sequence of results

#### Scenario: Opening a nonexistent file is an error

- **WHEN** a program calls `open-input-file` on a path that does not exist
- **THEN** the program reports an error rather than returning a port or faulting

#### Scenario: The error from opening a nonexistent file is a file error

- **WHEN** a program evaluates
  `(file-error? (guard (exn (else exn)) (open-input-file "no such file")))`
- **THEN** the result is `#t`

## ADDED Requirements

### Requirement: File input ports read on demand

A textual file input port SHALL read its file only as far as operations need, and memory held for
the port SHALL depend on how far ahead the program reads, not on the file's size. Any sequence of
input operations SHALL give the same results as on a string port holding the file's text. Whether
text written to the file after it is opened is seen SHALL be unspecified.

#### Scenario: Reading the first line of a large file

- **WHEN** an `emit build` executable opens a 256 MB file of 100-byte lines with `open-input-file`
  and reads one line
- **THEN** it returns that line, and the executable's peak resident memory stays below 16 MB

#### Scenario: Reading a large file line by line

- **WHEN** an `emit build` executable counts the lines of a 256 MB file of 100-byte lines by
  calling `read-line` until the eof object
- **THEN** it reports 2,684,354 lines, and its peak resident memory stays below 32 MB

#### Scenario: A large file with multi-byte characters reads the same as a string port

- **WHEN** a file of more than 1 MiB whose text has multi-byte UTF-8 characters throughout is read
  once through `open-input-file` and once through `open-input-string` on its text, using the same
  mix of `read-char`, `peek-char`, `read-line`, `read-string` and `read`
- **THEN** both produce the same sequence of results

#### Scenario: A named pipe delivers a line before its writer closes

- **WHEN** a program opens a named pipe with `open-input-file` and loops reading a line with
  `read-line` and writing it to standard output with a flush, and the pipe's writer sends `a\n`,
  waits until `a` appears on the program's output, then sends `b\n` and closes
- **THEN** the program writes `a` before `b` is sent and then writes `b`, under both `emit run`
  and an `emit build` executable

#### Scenario: Closing a port releases its file

- **WHEN** a program opens a 1 MB file, reads one line and calls `close-port`, 10,000 times in a
  loop, with a descriptor limit of 256
- **THEN** the loop completes without an error

#### Scenario: Reading to the end releases the file without close-port

- **WHEN** a program opens a 1 MB file and reads it to the eof object without calling
  `close-port`, 10,000 times in a loop, with a descriptor limit of 256
- **THEN** the loop completes without an error

#### Scenario: An abandoned port does not exhaust descriptors

- **WHEN** a program opens a 1 MB file, reads one line and drops the port without closing it,
  10,000 times in a loop, with a descriptor limit of 256
- **THEN** the loop completes without an error

#### Scenario: A file port is ready while its file has input

- **WHEN** a program evaluates `(char-ready? p)` for a port `p` opened on a 1 MB regular file,
  first before any read and then after reading one line
- **THEN** both results are `#t`
