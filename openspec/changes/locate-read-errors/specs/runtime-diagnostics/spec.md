# Spec Delta

## ADDED Requirements

### Requirement: A read error during load reports no evaluating form

While `load` reads the next form of a file, no top-level form is running. An uncaught read error raised during that read SHALL be reported without a `while evaluating the top-level form at` context line. A load that completes SHALL NOT leave the location of its file's last form as the running form.

#### Scenario: A loaded file's read error has no stale form line

- **WHEN** a REPL session evaluates `(load "day.scm")`, the form beginning on line 200 runs, and the next read fails on line 204
- **THEN** the report contains the located read error and no line naming `day.scm:200`

#### Scenario: A completed load leaves no stale location

- **WHEN** a REPL session evaluates `(begin (load "ok.scm") (car 1))` and `ok.scm` loads without error
- **THEN** the `car` error report contains no context line naming `ok.scm`

#### Scenario: Errors raised by loaded forms keep their location

- **WHEN** a loaded file's form beginning on line 48 raises an uncaught runtime error
- **THEN** the report still contains a context line naming that file and line `48`
