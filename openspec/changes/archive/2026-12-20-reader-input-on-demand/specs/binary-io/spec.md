# Spec Delta

## MODIFIED Requirements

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
