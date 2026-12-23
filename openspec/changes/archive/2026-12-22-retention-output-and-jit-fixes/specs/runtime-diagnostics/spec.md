# Spec Delta

## ADDED Requirements

### Requirement: An uncaught error's report contains its whole message

The report of an uncaught error SHALL contain the error's whole message, up to at least 4,096 bytes, however long its path or prefix. Only the written irritants MAY be shortened, and a shortened irritant SHALL end in `...`. A cyclic or very large irritant SHALL still produce a report that ends. Every execution path SHALL report the same text, which `runtime-diagnostics` already requires.

#### Scenario: A load error from a long path keeps its message

- **WHEN** a program run by `emit run` loads a file whose path is more than 200 characters long, and the file contains `(list 1 #<bar> 2)`, so the read error is uncaught (`load` needs a host, so a built executable cannot run this program)
- **THEN** the report contains the whole path, the line and column, and the reader's message, which names the unrecognized syntax

#### Scenario: A long message is reported whole

- **WHEN** a program evaluates `(error (make-string 1000 #\m))` and the error is uncaught
- **THEN** the report's first line contains all 1,000 `m` characters

#### Scenario: A cyclic irritant still produces a finite report

- **WHEN** a program raises `(error "boom" x)` uncaught, where `x` is a circular list
- **THEN** the report begins `boom`, ends with `...`, and the program exits with a non-zero status

#### Scenario: The REPL reports the same whole message

- **WHEN** the long-path `load` above is evaluated at the `emit repl` prompt
- **THEN** the `!trap:` line carries the same message text as `emit run`'s report, and the session remains available
