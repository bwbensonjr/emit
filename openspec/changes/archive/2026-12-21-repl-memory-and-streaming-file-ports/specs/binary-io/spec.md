# Spec Delta

## ADDED Requirements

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
