# Spec Delta

## ADDED Requirements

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
