# Tracing procedure calls

`(emit trace)` shows a program running: every call of a procedure you choose, with its arguments,
and every return, with its values. It follows Chez Scheme's tracing package, so the forms and the
output will look familiar if you have used that. Like any other library, it is compiled only into
programs that import it, and it prints the same lines from `emit repl`, `emit run`, and an
`emit build` executable.

```scheme
(import (scheme base) (emit trace))

(trace-define (fact n)
  (if (= n 0) 1 (* n (fact (- n 1)))))

(fact 3)
```

```
|(fact 3)
| (fact 2)
| |(fact 1)
| | (fact 0)
| | 1
| |1
| 2
|6
```

Each call line shows the procedure's name and its arguments. The matching return line appears at
the same indentation when the call returns. Indentation grows by one character for each traced
call still in progress; untraced calls in between add nothing. Past ten levels the depth is shown
as a number, as in `| | | |[12](fact 1)`.

## At the REPL

An `emit repl` session has `trace` and `untrace` without an import, so you can trace a definition
you have just typed:

```
> (define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))
> (trace fact)
(fact)
> (fact 2)
|(fact 2)
| (fact 1)
| |(fact 0)
| |1
| 1
|2
2
> (untrace fact)
(fact)
```

Trace lines go to standard error, and the session's result (`2` above) goes to standard output.
For the other forms below, `(import (emit trace))`.

## The forms

| form | what it does |
|---|---|
| `(trace-lambda name formals body ...)` | a `lambda` whose calls are traced as `name` |
| `(trace-case-lambda name clause ...)` | a `case-lambda` whose calls are traced as `name` |
| `(trace-define (name . formals) body ...)` | a traced procedure definition; its recursion is traced |
| `(trace-define name expr)` | defines `name` as the procedure `expr`, traced |
| `(trace-let name ((var init) ...) body ...)` | a named `let` whose iterations are traced |
| `(trace name ...)` | trace existing top-level procedures; returns the names |
| `(trace)` | the names currently traced |
| `(untrace name ...)` | restore the untraced procedures; returns the names restored |
| `(untrace)` | restore every traced name |
| `(trace-procedure name proc)` | a traced copy of any procedure value |

`trace` replaces a top-level binding's value with a traced copy, using an ordinary `set!`. Every
call made through that binding is then traced, including the procedure's own recursive calls and
calls from code compiled earlier. Tracing a name that is already traced does nothing. If the
binding's value is not a procedure, `trace` raises an error.

Because `trace` assigns the binding, it works only for definitions your program, library, or REPL
session owns. Naming an imported procedure such as `list-tail` is a compile-time error: that
binding belongs to another library. To watch one, wrap its value under a new name:

```scheme
(define my-tail (trace-procedure 'list-tail list-tail))
(my-tail '(a b c) 1)
```
```
|(list-tail (a b c) 1)
|(b c)
```

Only calls made through `my-tail` are traced.

## Values, escapes, and errors

- Arguments and values are printed with `write`, so strings keep their quotes and characters use
  `#\` syntax. A circular structure is printed with datum labels instead of looping forever.
- A procedure that returns several values shows them on one line, `|1 2`. One that returns no
  values shows `|*** no values ***`.
- A call that exits by a continuation or a raised condition writes no return line, and later lines
  are indented correctly.
- Each line is written and flushed before the procedure's body runs. If a traced call crashes the
  program, the last line on standard error shows that call and its arguments.

## Where the output goes

Two parameter objects control the output:

- `trace-output-port`: the port trace lines go to. When it is `#f`, the default, they go to
  whatever `(current-error-port)` is at the moment the line is written.
- `trace-print`: a procedure of a datum and a port that prints each argument and value. The
  default is `write`.

```scheme
(define log (open-output-string))
(parameterize ((trace-output-port log))
  (fact 2))
(get-output-string log)   ; => "|(fact 2)\n| (fact 1)\n..."

;; abbreviate large arguments
(parameterize ((trace-print (lambda (x p) (if (pair? x) (display "<list>" p) (write x p)))))
  (my-tail '(a b c) 1))
```

Trace output does not depend on `EMIT_VERBOSITY`. That variable controls what Emit's tools say
about themselves, and trace lines are output your program asked for.

## Differences from Chez Scheme

- **Traced calls are not tail calls.** A traced procedure has to regain control after each call
  to print its return line, so a traced loop nests one level per iteration and uses stack:

  ```scheme
  (trace-let loop ((i 0)) (if (< i 2) (loop (+ i 1)) 'done))
  ```
  ```
  |(loop 0)
  | (loop 1)
  | |(loop 2)
  | |done
  | done
  |done
  ```

  Chez prints that loop flat, because it can tell when a call is in tail position. Emit's
  continuations cannot. Calls from a traced procedure to untraced ones keep their tail calls.
- **One line per value**, printed by `write`. Emit has no pretty printer. Use `trace-print` to
  abbreviate.
- **`trace` names only bindings you own.** Chez rebinds an imported name and warns. Emit refuses at
  compile time, and `trace-procedure` covers that case.
- **The bracketed depth is the actual depth.** Chez prints one less.
- **Redefinition at the REPL.** A later `(define (fact ...))` replaces the traced value with the
  new, untraced definition, for every caller, including procedures entered earlier. `(trace)` may
  still list `fact`. Run `(trace fact)` again to trace the new definition.

Tracing wraps a value, not a name. A traced procedure you saved elsewhere, as in
`(define saved fact)`, stays traced after `(untrace fact)`.
