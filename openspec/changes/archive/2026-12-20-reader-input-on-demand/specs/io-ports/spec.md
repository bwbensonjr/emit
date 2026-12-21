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

A file or string input port SHALL read its whole source when opened; standard input reads on
demand. A consequence, which SHALL be documented rather than treated as a defect, is that later
writes to a file are not observed and a file too large for memory cannot be read.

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

### Requirement: The standard input port reads on demand

The standard input port SHALL read from the process's standard input only as far as each
operation needs, and SHALL return as soon as that input has arrived rather than waiting for end of
input. Input it has not delivered SHALL remain available to later reads. Any sequence of input
operations SHALL give the same results it gives on a string port holding the same text. This
SHALL hold under `emit run`, in an `emit build` executable, and at the `emit repl` prompt.

#### Scenario: A line is delivered before the next one is written

- **WHEN** a program loops reading a line with `(read-line)` and writing it to standard output
  with a flush, and its standard input is a pipe whose writer sends `a\n`, waits until `a` appears
  on the program's output, then sends `b\n` and closes
- **THEN** the program writes `a` before `b` is sent and then writes `b`, under both `emit run`
  and an `emit build` executable, rather than waiting for the pipe to close

#### Scenario: Standard input reads the same as a string port

- **WHEN** a program evaluates
  `(list (read-char) (read-line) (read) (peek-char) (read-string 4) (read-line) (read-line))` with
  standard input `xy\n(1\n 2) rest\nlast\n`, and the same expression on a string port holding
  that text
- **THEN** both results are `(#\x "y" (1 2) #\space " res" "t" "last")`

#### Scenario: A datum spanning lines is read from standard input

- **WHEN** a program with standard input `(a\n b\n c)\n(d)\n` evaluates `(list (read) (read))`
- **THEN** the result is `((a b c) (d))`

#### Scenario: Reading the rest of standard input after a partial read

- **WHEN** a program with standard input `first\nsecond\nthird\n` evaluates `(read-line)` and then
  `(display (read-all-stdin))`
- **THEN** the output is `second\nthird\n`: the text the port has not delivered, and nothing the
  port already returned

#### Scenario: End of input after on-demand reads

- **WHEN** a program with standard input `only\n` evaluates `(list (read-line) (read-line))`
- **THEN** the result is `("only" #<eof>)`, the second element being the eof object
