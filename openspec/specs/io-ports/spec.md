# io-ports Specification

## Purpose

Defines textual I/O through port objects: ports over files and strings in both directions,
the eof object, character/line/datum input, string-accumulating and file output, and the
current input, output, and error ports as parameter objects that `with-output-to-file`,
`with-input-from-file`, and `call-with-port` rebind and close over a dynamic extent.

## Requirements

### Requirement: Port objects and their predicates

The language SHALL provide **port** objects representing a source of or destination for textual
data. A port SHALL be distinguishable from every other value by the predicate `port?`, and SHALL be
further classified by `input-port?`, `output-port?`, and `textual-port?`. An input port SHALL NOT
satisfy `output-port?` and an output port SHALL NOT satisfy `input-port?`.

Ports SHALL be represented over the existing record layer rather than as a new primitive heap type,
so that a port is an ordinary first-class value: it may be passed, stored, and returned.

`close-port` SHALL close a port of either direction and return the unspecified value; `close-port`
on an already-closed port SHALL be permitted and have no further effect. An operation on a closed
port SHALL report an error rather than reading or writing.

#### Scenario: A port is recognized by its predicates

- **WHEN** a program opens an input port on a string and applies `port?`, `input-port?`,
  `output-port?`, and `textual-port?` to it
- **THEN** the results are `#t`, `#t`, `#f`, `#t` respectively

#### Scenario: A port is a first-class value

- **WHEN** a program stores a port in a list, retrieves it, and reads from the retrieved value
- **THEN** the read succeeds, so the port survived being stored and returned

#### Scenario: Reading from a closed port is an error

- **WHEN** a program opens an input port, closes it, and then calls `read-char` on it
- **THEN** the program reports an error rather than returning a character or faulting

### Requirement: The eof object

The language SHALL provide an **end-of-file object**, returned by `eof-object` and recognized by
`eof-object?`. It SHALL be distinct from every other value the language can produce — in particular
from `#f`, the empty list, and the unspecified value — so that a program can distinguish end of input
from a datum that was read.

An input operation that reaches the end of its port's input SHALL return the eof object.

#### Scenario: The eof object is distinct from other values

- **WHEN** a program evaluates `(list (eof-object? (eof-object)) (eof-object? #f)
  (eof-object? (quote ())) (eq? (eof-object) #f))`
- **THEN** the result is `(#t #f #f #f)`

#### Scenario: Reading past the end yields the eof object

- **WHEN** a program opens an input port on the string `"a"`, calls `read-char` twice, and applies
  `eof-object?` to each result
- **THEN** the first result is the character `a` and `eof-object?` of the second is `#t`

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

### Requirement: Textual output ports over files and strings

The language SHALL provide `open-output-file`, which opens a named file for textual output, and
`open-output-string` together with `get-output-string`, which accumulate written characters and
return them as a string. Both SHALL return a port satisfying `output-port?`.

A string output port SHALL preserve its accumulated text for its lifetime regardless of other
ports opened or closed after it. Internal storage growth caused by later ports MUST NOT lose,
corrupt, or redirect its output and MUST NOT terminate the process.

The cost of opening a string output port SHALL NOT depend on how many output ports are already
open. A program that opens string ports and does not close them SHALL NOT pay a cost that grows
with the number it has already opened. Closing a port is an optional act of hygiene, never a
requirement for a program to scale: a program that legitimately retains many open string ports
SHALL behave the same as one that closes each in turn.

A string output port's accumulated storage SHALL be a single allocation per port, sized by the
text written to that port, and SHALL NOT require a second per-port allocation to hold its
bookkeeping. That storage SHALL be reclaimable once the port is unreachable, as the requirement
on string output port storage lifetime states.

`flush-output-port` SHALL make any buffered output of a port visible to other readers of its
destination; `close-port` SHALL flush before closing. Output written to a file port SHALL be
complete and readable once the port is closed. `get-output-string` SHALL return the accumulated
text whether or not the port has been closed.

#### Scenario: A file written can be read back

- **WHEN** a program opens an output file port, writes text to it, closes it, then opens an input
  port on the same path and reads the contents
- **THEN** the text read back equals the text written

#### Scenario: A string port accumulates what was written

- **WHEN** a program opens an output string port, writes `"ab"` and then the character `c` to it,
  and calls `get-output-string`
- **THEN** the result is `"abc"`

#### Scenario: A retained string port survives later port growth

- **WHEN** a program retains a string output port, opens enough additional output ports to grow
  the implementation's internal port storage, writes `"captured"` to the retained port, and calls
  `get-output-string` on it
- **THEN** the result is `"captured"` and the program exits normally

#### Scenario: Opening string ports costs the same whether or not they are closed

- **WHEN** a program opens many thousands of string output ports, writing to each and taking its
  text, and does not close any of them
- **THEN** its running time is within a small constant factor of the same program closing each
  port after use
- **AND** its running time grows linearly, not quadratically, with the number of ports opened

#### Scenario: The accumulated text survives closing the port

- **WHEN** a program writes to a string output port, closes it, and then calls
  `get-output-string` on it
- **THEN** the result is the text that was written

#### Scenario: Text written to a string port is not truncated by its length

- **WHEN** a program writes text far larger than any initial internal buffer to a string output
  port and calls `get-output-string`
- **THEN** the result is exactly the text written, of exactly the expected length

### Requirement: The current ports are parameter objects

The language SHALL provide `current-output-port`, `current-input-port`, and `current-error-port` as
**parameter objects** (change: `dynamic-extent`) whose initial values are the ports for the process's
standard output, standard input, and standard error. Called with zero arguments each SHALL return its
current port, so a call site cannot tell a parameter from a plain accessor.

The language SHALL provide `with-output-to-file` and `with-input-from-file`, rebinding the
corresponding parameter for the dynamic extent of a thunk, and `call-with-port`. Each SHALL close the
port and restore the parameter on **every** exit, including an escape or a raise.

#### Scenario: current-output-port is the default output destination

- **WHEN** a program evaluates `(display "x" (current-output-port))` and `(display "x")`
- **THEN** both write the same byte to standard output

#### Scenario: with-output-to-file redirects for the dynamic extent

- **WHEN** a program calls `with-output-to-file` on a path with a thunk that `display`s, then reads
  the file back
- **THEN** the file contains what the thunk displayed, and output after the call goes to standard
  output again

#### Scenario: The port closes when the body escapes

- **WHEN** a program escapes via a continuation out of a `call-with-port` body
- **THEN** the port is closed

### Requirement: File existence and deletion

The language SHALL provide `file-exists?`, which answers whether a named file exists, and
`delete-file`, which removes one. Both SHALL be exported by `(scheme file)`, which is where R7RS-small
places them.

`file-exists?` SHALL return `#t` or `#f` and SHALL NOT raise for a path that does not exist — the
absence of the file is its answer, not a failure.

`delete-file` SHALL remove the named file, and SHALL raise a **file error** when it cannot — a path
that does not exist, or one that cannot be removed. The raised object SHALL satisfy `file-error?`,
which is what lets a program distinguish it from an unrelated failure caught by the same `guard`.

Neither procedure SHALL report through a mechanism a `guard` cannot reach.

#### Scenario: file-exists? answers for both cases

- **WHEN** a program creates a file, calls `file-exists?` on it, deletes it, and calls `file-exists?`
  again
- **THEN** the results are `#t` and then `#f`

#### Scenario: delete-file removes a file

- **WHEN** a program writes a file, calls `delete-file` on it, and then calls `file-exists?`
- **THEN** the file is gone and `file-exists?` returns `#f`

#### Scenario: Deleting a nonexistent file raises a file error

- **WHEN** a program evaluates
  `(file-error? (guard (exn (else exn)) (delete-file " no such file")))`
- **THEN** the result is `#t`

#### Scenario: file-exists? does not raise for a missing file

- **WHEN** a program calls `file-exists?` on a path that does not exist, with no enclosing `guard`
- **THEN** it returns `#f` and the program continues

### Requirement: write-string takes an optional port and range

`write-string` SHALL accept `(write-string string)`, `(write-string string port)`,
`(write-string string port start)`, and `(write-string string port start end)`. The port SHALL
default to the current output port. It SHALL write only the characters from `start` (inclusive) to
`end` (exclusive). An out-of-range index SHALL be reported rather than truncated.

#### Scenario: A range is written

- **WHEN** a program writes `(write-string "abcdef" out 2 4)` to a string output port
- **THEN** `(get-output-string out)` is `"cd"`

#### Scenario: The port defaults to current output

- **WHEN** a program evaluates `(write-string "hi")`
- **THEN** `hi` is written to the current output port

#### Scenario: An invalid range is reported

- **WHEN** a program evaluates `(write-string "abc" (current-output-port) 2 9)`
- **THEN** the program reports an error and writes nothing

### Requirement: A datum comment cannot stand in for a missing datum

The reader SHALL report a read error, catchable as `read-error?`, when a `#;` datum comment leaves a
dotted list without its required datum on either side of the dot, or when `#;` comments out the dot
itself. The error SHALL cover every shape the R7RS suite tests: `(#;a . b)`, `(a . #;b)`,
`(a #;. b)`, `(#;x #;y . z)`, `(#; #;x #;y . z)`, and `(#; #;x . z)`. Datum comments elsewhere SHALL
keep reading as before.

#### Scenario: Each malformed shape is a read error

- **WHEN** a program evaluates `(guard (e ((read-error? e) 'err)) (read (open-input-string "(a . #;b)")))` and the same for each listed shape
- **THEN** every result is `err`

#### Scenario: A well-formed datum comment still reads

- **WHEN** a program evaluates `(read (open-input-string "(1 . #;2 3)"))`
- **THEN** the result is `(1 . 3)`

### Requirement: String output port storage lives as long as the port

Once a program holds no reference to a string output port, whether or not it was closed, the collector SHALL be able to reclaim the port's accumulated storage. The memory a process retains for string ports SHALL be bounded by the ports it still references, not by every port it has opened. A reachable port SHALL keep its text, including after `close-port` and while it is the current output port.

#### Scenario: Dropped string ports do not accumulate

- **WHEN** one process repeatedly opens a string output port, writes a large fixed payload to it,
  takes its text, and drops every reference to the port, for 4 times as many iterations as a
  control run of the same program
- **THEN** its peak resident memory stays within a small constant factor of the control run's,
  rather than growing with the number of ports opened

#### Scenario: A reachable port survives collection

- **WHEN** a program writes `"kept"` to a string output port, closes it, keeps a reference to it,
  opens and drops enough other string ports with large payloads to trigger many collections, and
  then calls
  `get-output-string` on the kept port
- **THEN** the result is `"kept"`

#### Scenario: A current output string port survives collection

- **WHEN** a program makes a string output port the current output port with `parameterize`,
  holds no other reference to it, and inside that extent alternates `display` calls with enough
  allocation to trigger collections, and the port is taken back as the extent's result
- **THEN** every write appears in the port's accumulated text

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
