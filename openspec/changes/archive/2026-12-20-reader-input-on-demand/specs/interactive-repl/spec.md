# Spec Delta

## ADDED Requirements

### Requirement: The prompt reads each form with the reader from standard input

The REPL SHALL read each form from the standard input port with the same reader that `read` and
`load` use, taking further input only while the form is unfinished. A form SHALL be able to span
any number of lines, and several forms on one line SHALL each be evaluated in order. A reader
directive SHALL apply to the forms after it, as it does on any port. End of input inside a form
SHALL report the unfinished construct and end the session.

#### Scenario: A list typed across lines is evaluated

- **WHEN** a session is given `(display (list 1` and then `2))` on the next line
- **THEN** the form is read across the two lines and evaluated, printing `(1 2)`

#### Scenario: Strings, comments and quoted identifiers span lines

- **WHEN** a session is given, each across two or more lines, a string literal inside `display`, a
  nested block comment followed by `(+ 1 2)`, a `#;` whose datum is on the next line inside
  `(+ 1 #; 99 3)`, and a bar-quoted identifier inside `symbol->string`
- **THEN** each form evaluates as the same text does in a file run with `emit run`

#### Scenario: Multi-byte text before a form does not shorten it

- **WHEN** a session is given a comment containing a multi-byte character and then `(+ 1` and `2)`
  on two lines
- **THEN** the form evaluates to `3`

#### Scenario: Several forms on one line

- **WHEN** a session is given `(+ 1 2) (+ 3 4)` on one line
- **THEN** it prints `3` and then `7`

#### Scenario: A directive applies to later forms

- **WHEN** a session is given `#!fold-case`, then `(define ABC 1)`, then `abc`, each on its own line
- **THEN** the last form evaluates to `1`

#### Scenario: End of input inside a form

- **WHEN** a session's input ends after `(+ 1` with no closing parenthesis
- **THEN** the REPL reports the unterminated list, does not evaluate it, and ends the session

### Requirement: Reading a form at the prompt costs time linear in its length

Reading a form at the prompt SHALL cost time proportional to the form's length, whether the form
is typed or piped. Earlier lines of the form SHALL NOT be scanned again as later lines arrive.

#### Scenario: Doubling a piped form's length doubles its reading time

- **WHEN** a session is given a `begin` of 2,000 one-line definitions and, separately, of 4,000,
  each piped to `emit repl`
- **THEN** the second session takes roughly twice as long as the first rather than four times as
  long, and each takes no more than about the time the same group takes through `load`

### Requirement: Code at the prompt reads the input that follows its form

Input after a form on standard input SHALL be available to the code the form runs, and the REPL
SHALL NOT read beyond the form before running it. When the rest of the form's line holds only
whitespace or a comment, it SHALL be consumed with the form. Forms the code does not read SHALL
still be read and evaluated afterwards. The prompt SHALL be printed only while the REPL waits for a
form.

#### Scenario: A line typed after a reading form goes to the code

- **WHEN** a session is given `(read-line)`, then `hello world`, then `(+ 1 2)`, then `(+ 3 4)`,
  each on its own line
- **THEN** it prints `"hello world"`, then `3`, then `7`

#### Scenario: Text after the form on its line goes to the code

- **WHEN** a session is given `(read-line) tail` on one line
- **THEN** it prints `" tail"`

#### Scenario: A comment after the form is consumed with it

- **WHEN** a session is given `(read-line) ; ask for a name` and then `Ada` on the next line
- **THEN** it prints `"Ada"`

#### Scenario: A datum read at the prompt

- **WHEN** a session is given `(read)`, then `(a b)`, then `(+ 1 2)`, each on its own line
- **THEN** it prints `(a b)` and then `3`

#### Scenario: Waiting code prints no prompt

- **WHEN** a session is given `(read-line)` and then `hello` on the next line
- **THEN** standard error shows the prompt before `(read-line)` and before the form after `hello`,
  and no prompt for the line `(read-line)` itself reads

### Requirement: A read error at the prompt skips the rest of its line

When the reader rejects input at the prompt, the REPL SHALL report the reader's diagnostic, SHALL
discard the rest of the line on which the error was found, and SHALL continue the session with the
next line. Lines of an unfinished form that follow the error SHALL be read as new forms.

#### Scenario: The session continues after a read error

- **WHEN** a session is given `(list 1 #<bar>)` and then `(+ 1 2)`
- **THEN** it reports a read error naming `#<bar>` and then prints `3`

#### Scenario: A stray closing parenthesis is reported

- **WHEN** a session is given `)` and then `(+ 3 4)`
- **THEN** it reports an unexpected `)` and then prints `7`

#### Scenario: Lines after an error inside a form are read afresh

- **WHEN** a session is given `(list 1 #<bar>`, then `  2)`, then `(+ 5 6)`
- **THEN** it reports the read error on the first line, prints `2`, reports an unexpected `)`, and
  prints `11`
