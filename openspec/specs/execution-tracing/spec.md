# execution-tracing Specification

## Purpose

Lets a developer observe a running program by reporting each call of a chosen procedure with its
arguments and each return with its values, identically in the REPL, `emit run`, and a built
executable, through the ordinary `(emit trace)` library.

## Requirements

### Requirement: The (emit trace) library

Emit SHALL provide an ordinary library `(emit trace)` exporting `trace-lambda`,
`trace-case-lambda`, `trace-define`, `trace-let`, `trace`, `untrace`, `trace-procedure`,
`trace-output-port`, and `trace-print`. A program or library that does not import `(emit trace)`
SHALL NOT have any of its code linked into its executable or loaded into its session.

#### Scenario: Importing the library makes the names available

- **WHEN** a program imports `(scheme base)` and `(emit trace)` and evaluates
  `((trace-lambda add (a b) (+ a b)) 1 2)`
- **THEN** the program runs and the expression's value is `3`

#### Scenario: The names are not in (scheme base)

- **WHEN** an `emit run` program that imports only `(scheme base)` references `trace-lambda`
- **THEN** compilation reports `trace-lambda` as unbound

#### Scenario: An untraced program does not carry the library

- **WHEN** a program that does not import `(emit trace)` is built with `emit build`
- **THEN** the executable contains no code or data from `(emit trace)`

### Requirement: A traced procedure reports each call and each return

Calling a traced procedure SHALL write one call line, `(name arg ...)` with each argument rendered
by `trace-print`, before its body runs, and one return line with its result when it returns
normally. The procedure's results, effects, and arity SHALL be those of its untraced counterpart.

#### Scenario: A single call and return

- **WHEN** `(define half (trace-lambda half (x) (quotient x 2)))` is evaluated and then `(half 5)`
- **THEN** the trace output is the two lines `|(half 5)` and `|2`, and the value of `(half 5)` is `2`

#### Scenario: Arguments and results are written, not displayed

- **WHEN** a procedure traced as `greet` is called with the string `"hi"` and returns the symbol `ok`
- **THEN** the call line is `|(greet "hi")` and the return line is `|ok`

#### Scenario: An arity error still shows the call

- **WHEN** a procedure traced as `f` with one required parameter is called with no arguments
- **THEN** the call line `|(f)` is written and then the same arity error the untraced procedure
  raises is raised

### Requirement: Nesting depth is shown by a bar prefix

Each trace line SHALL begin with a prefix for its call's nesting depth d among traced calls
(outermost is 1), followed directly by the datum. For d up to 10 the prefix SHALL be the first d
characters of the repeating `| ` pattern; beyond 10 it SHALL be the first 9 - k characters of that
pattern, where k is the number of digits in d, followed by `[d]`. A return line SHALL use its call
line's prefix.

#### Scenario: Recursive calls indent

- **WHEN** `(trace-define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))` is evaluated and then
  `(fact 2)`
- **THEN** the trace output is, in order, `|(fact 2)`, `| (fact 1)`, `| |(fact 0)`, `| |1`,
  `| 1`, `|2`

#### Scenario: Deep nesting shows the depth as a number

- **WHEN** a traced call is made at nesting depth 12
- **THEN** its call line begins with `| | | |[12]` -- seven pattern characters, then `[12]` -- and
  its return line begins with the same prefix

#### Scenario: Untraced calls do not count toward depth

- **WHEN** traced procedure `a` calls untraced procedure `b`, which calls traced procedure `c`
- **THEN** `c`'s lines are at depth 2, directly under `a`'s, and nothing is written for `b`

### Requirement: Multiple and zero return values are shown on one line

A traced procedure returning several values SHALL write one return line holding every value, each
rendered by `trace-print`, separated by single spaces, and SHALL return all the values to its
caller. A procedure returning no values SHALL write the return line `*** no values ***`.

#### Scenario: Two values

- **WHEN** a procedure traced as `split` returns `(values 1 2)`
- **THEN** its return line is `|1 2` and a `call-with-values` consumer receives both `1` and `2`

#### Scenario: No values

- **WHEN** a procedure traced as `nothing` returns `(values)`
- **THEN** its return line is `|*** no values ***`

### Requirement: Calls that exit non-locally restore the depth

When a traced call exits by a continuation escape or a raised condition, no return line SHALL be
written for it, and the nesting depth SHALL be restored to its value before that call, so later
trace lines are indented correctly.

#### Scenario: An escape skips the return line

- **WHEN** traced `outer` calls traced `inner`, which escapes past `outer` with an escape
  continuation captured outside both, and then traced `outer` is called again normally
- **THEN** no return line is written for either escaped call and the later call line is at depth 1

#### Scenario: A guarded error restores depth

- **WHEN** a call to a traced procedure raises inside a `guard` that handles the condition, and a
  traced procedure is then called after the `guard`
- **THEN** the later call's line is at the depth of the `guard` expression's own context

### Requirement: Traced calls are not proper tail calls

A call to a traced procedure SHALL complete its trace bookkeeping after the procedure returns, so
it is not a proper tail call: each traced call in a chain of tail calls SHALL be shown at one
deeper level with its own return line. Calls inside a traced procedure's body to untraced
procedures SHALL keep their tail-call behavior.

#### Scenario: A traced loop nests

- **WHEN** `(trace-let loop ((i 0)) (if (< i 2) (loop (+ i 1)) 'done))` is evaluated
- **THEN** the trace output is `|(loop 0)`, `| (loop 1)`, `| |(loop 2)`, `| |done`, `| done`,
  `|done`, and the value is `done`

### Requirement: Traced binding forms

`trace-lambda`, `trace-case-lambda`, `trace-let`, and `trace-define` SHALL accept the syntax of
`lambda`, `case-lambda`, named `let`, and `define` respectively, with a name preceding the formals
where those forms have none, and SHALL behave as those forms except that the procedure they
create is traced under that name.

#### Scenario: trace-case-lambda dispatches on arity

- **WHEN** `(define area (trace-case-lambda area ((r) (* 3 r r)) ((w h) (* w h))))` is evaluated
  and then `(area 2 5)`
- **THEN** the trace output is `|(area 2 5)` and `|10`

#### Scenario: trace-define defines a procedure

- **WHEN** `(trace-define (sq n) (* n n))` is evaluated and then `(sq 4)`
- **THEN** `sq` is bound, the trace output is `|(sq 4)` and `|16`, and the value is `16`

#### Scenario: trace-define names an existing procedure value

- **WHEN** `(trace-define inc (lambda (n) (+ n 1)))` is evaluated and then `(inc 1)`
- **THEN** the trace output is `|(inc 1)` and `|2`

#### Scenario: trace-define works in a library

- **WHEN** a library exports a procedure defined with `trace-define` and a program importing that
  library calls it
- **THEN** the call and its return are traced under the defined name

### Requirement: trace wraps an owned top-level binding

`(trace name ...)` SHALL replace the value of each named top-level binding with a traced
procedure under that name and return the list of the names. Every call through the binding,
including the procedure's own recursive calls, SHALL then be traced. A name already traced SHALL
NOT be wrapped again. A binding whose value is not a procedure SHALL cause a catchable error
naming it.

#### Scenario: Tracing a definition traces its recursion

- **WHEN** `(define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))` is evaluated, then
  `(trace fact)`, then `(fact 1)`
- **THEN** `(trace fact)` returns `(fact)` and the trace output is `|(fact 1)`, `| (fact 0)`,
  `| 1`, `|1`

#### Scenario: Callers compiled earlier see the trace

- **WHEN** `(define (g x) (f x))` is evaluated after `f` is defined, then `(trace f)`, then `(g 3)`
- **THEN** the call to `f` made by `g` is traced

#### Scenario: Tracing twice does not double the output

- **WHEN** `(trace f)` is evaluated twice and `f` is called once
- **THEN** exactly one call line and one return line are written

#### Scenario: A non-procedure is refused

- **WHEN** `(define n 5)` is evaluated and then `(trace n)`
- **THEN** a catchable error is raised whose message names `n` and says its value is not a
  procedure, and `n` is still `5`

### Requirement: trace refuses bindings the program does not own

`trace` SHALL apply only to a top-level binding the current program, library body, or REPL session
defines. Naming an imported binding or a primitive SHALL be a compile-time error naming the
binding; `trace-procedure` SHALL remain available to trace such a procedure's value under a new
binding.

#### Scenario: An imported procedure is refused

- **WHEN** a program evaluates `(trace list-tail)`
- **THEN** compilation reports an error naming `list-tail` as a binding that cannot be assigned,
  and the program does not run

#### Scenario: trace-procedure wraps any procedure value

- **WHEN** `(define my-tail (trace-procedure 'list-tail list-tail))` is evaluated and then
  `(my-tail '(a b c) 1)`
- **THEN** the trace output is `|(list-tail (a b c) 1)` and `|(b c)`

### Requirement: untrace restores the untraced value

`(untrace name ...)` SHALL restore the pre-trace value of each named binding that is currently
traced, ignore names that are not, and return the list of names it restored. `(untrace)` SHALL
restore every currently traced binding. `(trace)` SHALL return the list of currently traced names.
A binding assigned a new value since it was traced SHALL no longer count as traced.

#### Scenario: untrace stops the output

- **WHEN** `f` is traced, then `(untrace f)` is evaluated, then `f` is called
- **THEN** `(untrace f)` returns `(f)` and the call writes no trace lines

#### Scenario: untrace with no names restores everything

- **WHEN** `f` and `g` are traced and `(untrace)` is evaluated
- **THEN** both are restored, the result lists both names, and `(trace)` then returns `()`

#### Scenario: A reassigned binding is no longer traced

- **WHEN** `f` is traced and then `(set! f (lambda (x) x))` is evaluated
- **THEN** `(trace)` does not list `f`, and `(untrace f)` returns `()` and leaves the new value

#### Scenario: A previously captured traced value stays traced

- **WHEN** `f` is traced, `(define h f)` is evaluated, then `(untrace f)`, then `(h 1)`
- **THEN** the call through `h` is still traced, because tracing wraps the value, not the name

### Requirement: Trace output goes to standard error by default

Trace lines SHALL be written to the port in `trace-output-port`; when that parameter is `#f`, its
default, they SHALL go to the value of `(current-error-port)` at the time each line is written.
Each line SHALL end with a newline and be flushed before the traced procedure's body runs or its
caller resumes. Trace output SHALL NOT be written to standard output unless the program selects it.

#### Scenario: Standard output carries only program data

- **WHEN** a traced program is run with `emit run` and prints its result with `display`
- **THEN** standard output holds only the displayed result and standard error holds the trace lines

#### Scenario: Trace output can be captured

- **WHEN** a traced call is made inside `(parameterize ((trace-output-port sp)) ...)` with `sp` a
  string output port
- **THEN** the trace lines are in `sp`'s accumulated string and nothing is written to standard error

#### Scenario: Output survives a crash

- **WHEN** a traced procedure is called and its body then terminates the process with an uncaught
  error
- **THEN** the call line is already present on standard error

### Requirement: trace-print selects how data are rendered

`trace-print` SHALL be a parameter holding a procedure of a datum and a port, defaulting to
`write`. Each argument and each return value SHALL be rendered by calling it; the call-line
parentheses, separating spaces, prefix, and newline SHALL be written by the tracer.

#### Scenario: The default renders with write

- **WHEN** a traced procedure is called with a list containing a string and a character
- **THEN** the call line shows them as `write` does, with quotes and `#\` syntax

#### Scenario: A custom printer abbreviates values

- **WHEN** a traced call is made inside `(parameterize ((trace-print (lambda (x p) (display "#" p)))) ...)`
  with two arguments
- **THEN** the call line is `|(name # #)` and the return line is `|#`

#### Scenario: Cyclic data do not hang the tracer

- **WHEN** a traced procedure is called with a circular list
- **THEN** the call line renders it with datum labels, as `write` does, and the call completes

### Requirement: Tracing behaves identically across execution paths

A program using `(emit trace)` SHALL write byte-identical trace output and standard output when
run with `emit run`, built with `emit build` and executed, and entered form by form into
`emit repl`, apart from the REPL's own echo of form values.

#### Scenario: run and build agree

- **WHEN** one traced program is executed with `emit run` and as an `emit build` executable
- **THEN** the two standard-error streams are byte-identical and the two standard-output streams
  are byte-identical

#### Scenario: The REPL agrees with the batch paths

- **WHEN** the same program's forms are entered into `emit repl`
- **THEN** the trace lines written to standard error are those of the `emit run` execution
