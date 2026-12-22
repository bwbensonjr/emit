# runtime-diagnostics Specification

## Purpose

Defines what an uncaught runtime error reports about where it happened, meaning the procedure's
name and the source locations known at compile time. The report is the same across `emit run`,
`emit repl` (including `load`), and built executables.

## Requirements

### Requirement: An arity error names a named callee

When a call passes the wrong number of arguments to a procedure that has a source name, the
condition's message SHALL begin with that name followed by `: `. A procedure has a source name
when it is bound by a top-level or internal definition, a `letrec` or `letrec*` binding, or a
named `let`. Any compiler-introduced renaming SHALL NOT appear in the name. The condition's kind
and irritants SHALL be unchanged.

#### Scenario: A defined procedure called with too few arguments

- **WHEN** a program defines `(define (f a b c) (+ a b c))` and calls `f` indirectly with two arguments
- **THEN** the error message is `f: arity error: expected 3 argument(s), got 2`

#### Scenario: A named let loop

- **WHEN** a named `let` called `loop` with one variable is re-entered with two arguments
- **THEN** the error message begins with `loop: arity error:`

#### Scenario: An internal definition keeps its source name

- **WHEN** a procedure defined by an internal `define` named `step` inside another procedure is
  called with the wrong number of arguments
- **THEN** the error message begins with `step: arity error:` and contains no compiler-generated
  suffix

#### Scenario: A guard handler sees the named message

- **WHEN** a `guard` catches an arity error raised by calling a named procedure `f` through `apply`
- **THEN** `error-object-message` of the condition begins with `f: ` and the condition is
  classified as it was before this change

### Requirement: An anonymous procedure's arity error is unchanged

A procedure with no source name, such as a `lambda` passed directly as an argument, SHALL report
an arity error with the message text it reports today, with no name prefix.

#### Scenario: An anonymous lambda

- **WHEN** `(apply (lambda (x) x) (list 1 2))` is evaluated
- **THEN** the error message is `arity error: expected 1 argument(s), got 2`

### Requirement: An uncaught error reports the executing top-level form's location

When a runtime error is not caught and the top-level form running at that moment was read from a
source file, the error report SHALL include a context line naming that file and the 1-based line
on which the form begins. The line SHALL be that of the outermost top-level form, not of a
subexpression or call site.

#### Scenario: emit run reports the form's line

- **WHEN** `emit run b.scm` runs a file whose line 3 is `(g 5)`, and `g` applies `car` to its
  argument
- **THEN** stderr contains the `car` error message and a context line naming `b.scm` and line `3`,
  and the exit status is non-zero

#### Scenario: A form spanning several lines reports its first line

- **WHEN** the failing top-level form begins on line 10 and the failing call is on line 14 inside it
- **THEN** the context line names line `10`

#### Scenario: A loaded file reports its own path and line

- **WHEN** a REPL session evaluates `(load "day-06.scm")` and the form beginning on line 48 of
  `day-06.scm` raises an uncaught error
- **THEN** the report contains a context line naming `day-06.scm` and line `48`, and the session
  remains available for the next input

#### Scenario: A nested load reports the innermost file

- **WHEN** `outer.scm` loads `inner.scm` and a form beginning on line 5 of `inner.scm` raises an
  uncaught error
- **THEN** the context line names `inner.scm` and line `5`

#### Scenario: A form typed at the prompt has no file location

- **WHEN** a form entered at the REPL prompt raises an uncaught error
- **THEN** the report contains no file-and-line context line for that form

#### Scenario: The executing form is restored after a load returns

- **WHEN** a file's form on line 2 is `(load "lib.scm")`, the load completes, and that file's form
  on line 3 then raises an uncaught error
- **THEN** the context line names the outer file and line `3`

### Requirement: An arity error reports where the callee is defined

When an uncaught arity error's callee has a source name and was compiled from a source file, the
error report SHALL include a context line naming the callee, its file, and the 1-based line of the
top-level form that contains its definition.

#### Scenario: The callee's defining form is reported

- **WHEN** `emit run day-06.scm` calls `f`, defined by the top-level form on line 3, with the wrong
  number of arguments from the form on line 8
- **THEN** the report contains the message `f: arity error: expected 3 argument(s), got 2`, a
  context line naming `f`, `day-06.scm`, and line `3`, and a context line naming `day-06.scm` and
  line `8`

#### Scenario: An internal procedure reports its enclosing top-level form

- **WHEN** an internal procedure `step` is defined inside the top-level `define` that begins on
  line 20 and is called with the wrong number of arguments
- **THEN** the context line for `step` names line `20`

#### Scenario: A callee loaded earlier is located from the prompt

- **WHEN** a REPL session loads `day-06.scm`, which defines `f` on line 3, and then `(f 1 2)` is
  typed at the prompt
- **THEN** the report names `f` at `day-06.scm` line `3` and has no context line for the typed form

### Requirement: Diagnostics agree across execution paths

The stderr written for the same uncaught error in the same program SHALL be byte-identical under
`emit run` and under the executable `emit build` produces. In `emit repl`, the error SHALL carry
the same message and context lines, framed as the REPL's result line. Recorded file names SHALL be
the path as given to the command or `load`, or relative to the library search root for library
sources, and never an absolute path the user did not supply.

#### Scenario: Run and build agree

- **WHEN** the same failing program is run with `emit run b.scm` and built with `emit build b.scm`
  and then executed
- **THEN** the two runs write byte-identical stderr, holding the message followed by the context
  lines with no `emit run:` prefix, and both exit non-zero

#### Scenario: The REPL frames the same report

- **WHEN** a REPL session evaluates `(load "b.scm")` and the program's error is uncaught
- **THEN** the result line is `!trap: load: b.scm: ` followed by the message `emit run b.scm`
  reports, and the context lines follow it

#### Scenario: Artifacts stay reproducible

- **WHEN** the same library source is compiled to an artifact from two different working
  directories through the same search root
- **THEN** the two artifacts are byte-identical

### Requirement: An uncaught error is reported exactly once

Each uncaught runtime error SHALL produce exactly one report of its message on every execution
path. A built executable reports it on stderr. `emit run` reports it on stderr with no line of its
own. `emit repl` reports it as one `!trap:` result line, and no copy of the message SHALL appear on
stderr. A condition caught by a handler SHALL produce no report.

#### Scenario: emit run prints the message once

- **WHEN** `emit run b.scm` runs a program whose `(car 5)` is uncaught
- **THEN** stderr contains the line `car: not a pair: got a fixnum` exactly once, contains no line
  beginning `emit run: trap:`, and the exit status is non-zero

#### Scenario: A built executable prints the message once

- **WHEN** the executable built from the same program is run
- **THEN** stderr contains `car: not a pair: got a fixnum` exactly once and the exit status is non-zero

#### Scenario: A failed load in the REPL is reported once

- **WHEN** a REPL session evaluates `(load "day-06.scm")` and a form in it raises an uncaught arity error
- **THEN** the output holds one `!trap: load: day-06.scm: ...` line, no other line repeats the
  message on either stream, and the session remains available

#### Scenario: A form typed at the prompt is reported once

- **WHEN** a form typed at the REPL prompt raises an uncaught error
- **THEN** exactly one `!trap:` line carries its message and stderr holds no copy of it

#### Scenario: A guarded error prints nothing

- **WHEN** an error is raised inside a `guard` whose handler accepts it
- **THEN** nothing about the error is written to stdout or stderr

### Requirement: Diagnostics cost nothing on successful calls

Recording procedure names and source locations SHALL NOT add work to a procedure call that
succeeds. The only per-execution cost SHALL be recording the executing top-level form when each
top-level form begins.

#### Scenario: A hot loop is unaffected

- **WHEN** a benchmark that makes many calls to named procedures within one top-level form is
  timed before and after this change
- **THEN** its run time does not change beyond measurement noise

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
