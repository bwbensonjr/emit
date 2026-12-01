## ADDED Requirements

### Requirement: Non-tail recursion runs on a large stack

Scheme code SHALL run on a stack of at least 1 GiB by default under `emit run`, `emit repl`,
`emit build`'s compiler, and standalone executables, independent of the operating system's
main-thread stack limit. `EMIT_STACK_SIZE`, a positive number of megabytes, SHALL set the size on
every path.

#### Scenario: A million-deep non-tail recursion completes on every path

- **WHEN** a program defines `(define (build n) (if (= n 0) '() (cons n (build (- n 1)))))` and
  writes `(length (build 1000000))`
- **THEN** `emit run`, `emit repl`, and the executable from `emit build` each print `1000000` and
  exit 0, with the shell's stack limit at its 8 MB default

#### Scenario: The stack size is configurable on every path

- **WHEN** the same program runs with `EMIT_STACK_SIZE=16`
- **THEN** it fails with the stack-overflow diagnostic on `emit run` and in the built executable,
  and with `EMIT_STACK_SIZE=2048` it prints `1000000` on both

#### Scenario: An invalid stack size is reported

- **WHEN** `EMIT_STACK_SIZE` is set to `0`, `-5`, `512M`, or `big`
- **THEN** the process reports the invalid value on stderr and exits non-zero before running any
  Scheme code

### Requirement: Stack exhaustion is reported, never a crash

When Scheme code exhausts its stack, the process SHALL print a diagnostic naming stack overflow on
stderr and exit with status 1. It SHALL NOT die from a signal. Output already written to standard
output SHALL be preserved. Stack exhaustion SHALL NOT be delivered to Scheme exception handlers.

#### Scenario: Unbounded recursion is diagnosed

- **WHEN** a program writes `before` to standard output and then evaluates
  `(define (f n) (+ 1 (f n))) (f 0)`
- **THEN** under `emit run` and as a built executable it exits with status 1, not 139, stderr names
  stack overflow, and stdout contains `before`

#### Scenario: Stack exhaustion ends a REPL session with a diagnostic

- **WHEN** an `emit repl` session evaluates unbounded non-tail recursion
- **THEN** the session prints the stack-overflow diagnostic and exits with status 1 instead of
  crashing on a signal

#### Scenario: A handler does not catch stack exhaustion

- **WHEN** unbounded recursion runs inside `guard` with an `else` clause
- **THEN** the guard clause does not run and the process reports stack overflow

### Requirement: append and list-copy run in bounded stack

`append` and `list-copy` SHALL NOT use stack proportional to the length of any argument. Their results
SHALL be unchanged: `append` SHALL return its last argument itself as the tail, as the whole result
when the other arguments are empty, and `list-copy` SHALL return a non-pair unchanged and preserve an
improper tail.

#### Scenario: Long appends and copies succeed on a small stack

- **WHEN** a program running with `EMIT_STACK_SIZE=8` builds lists with a tail-recursive loop and
  writes the length of appending two 500000-element lists and of copying a 1000000-element list
- **THEN** it prints `1000000` twice

#### Scenario: append shares its last argument

- **WHEN** a program evaluates `(let ((t (list 3 4))) (eq? t (cddr (append (list 1 2) t))))` and
  `(append '() '() 5)`
- **THEN** the results are `#t` and `5`

#### Scenario: list-copy keeps its R7RS edge cases

- **WHEN** a program evaluates `(list-copy 7)`, `(list-copy '(1 2 . 3))`, and
  `(let ((l (list 1 2))) (eq? l (list-copy l)))`
- **THEN** the results are `7`, `(1 2 . 3)`, and `#f`
