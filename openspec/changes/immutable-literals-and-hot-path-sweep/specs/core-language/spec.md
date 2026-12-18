# Spec Delta

## ADDED Requirements

### Requirement: Literal strings, vectors, and bytevectors are immutable

A string, vector, or bytevector that is the value of a literal expression SHALL be immutable, as
R7RS §3.4 makes literal constants. Every procedure that would store into such an object SHALL
instead raise a catchable error naming the operation and the object, and SHALL store nothing.
Objects made by any other means, including copies of a literal, SHALL remain mutable.

#### Scenario: Setting a character of a string literal is reported

- **WHEN** a program evaluates `(define (g) "***")` and then
  `(guard (e (#t (error-object-message e))) (string-set! (g) 0 #\?))`
- **THEN** the result is a message reporting that the string is immutable, and `(g)` still
  evaluates to `"***"`

#### Scenario: Setting an element of a vector literal is reported

- **WHEN** a program evaluates `(vector-set! '#(1 2 3) 0 9)` and `(vector-set! #(1 2 3) 0 9)`
- **THEN** each reports that `vector-set!` received an immutable vector

#### Scenario: Setting a byte of a bytevector literal is reported

- **WHEN** a program evaluates `(bytevector-u8-set! #u8(1 2 3) 0 9)`
- **THEN** it reports that `bytevector-u8-set!` received an immutable bytevector

#### Scenario: A bulk mutator names itself and writes nothing

- **WHEN** a program evaluates `(define v '#(1 2 3))` and then
  `(guard (e (#t #f)) (vector-fill! v 0 1))` followed by `v`
- **THEN** the error names `vector-fill!`, and `v` is still `#(1 2 3)`. The same holds for
  `string-fill!`, `string-copy!`, `vector-copy!`, and `bytevector-copy!` with a literal destination

#### Scenario: A copy of a literal is mutable

- **WHEN** a program evaluates `(let ((s (string-copy "abc"))) (string-set! s 0 #\z) s)`
- **THEN** the result is `"zbc"`

#### Scenario: A literal inside a quoted aggregate is immutable

- **WHEN** a program evaluates `(string-set! (car '("abc")) 0 #\z)` and
  `(vector-set! (vector-ref '#(#(1 2)) 0) 0 9)`
- **THEN** each reports an immutable object

#### Scenario: A literal vector holding a symbol is immutable

- **WHEN** a program evaluates `(vector-set! '#(a b) 0 'c)`
- **THEN** it reports an immutable vector

#### Scenario: Quoted pairs stay mutable

- **WHEN** a program evaluates `(define (q) '(1 2))`, then `(set-car! (q) 9)`, then `(q)`
- **THEN** no error is reported, and the result is `(1 2)`, as before this requirement

#### Scenario: An empty range touches nothing

- **WHEN** a program evaluates `(string-fill! "abc" #\z 1 1)` and `(vector-copy! #() 0 #())`
- **THEN** neither reports an error, because neither stores into any location

#### Scenario: A newly allocated result is mutable

- **WHEN** a program evaluates `(string-set! (string-append "ab") 0 #\z)`,
  `(string-set! (substring "abc" 0 3) 0 #\z)`, and `(string-set! (number->string 0) 0 #\z)`
- **THEN** none reports an error

#### Scenario: Behaviour matches across execution paths

- **WHEN** the vector-literal scenario above runs under `emit run`, at the REPL prompt, and in an
  `emit build` executable
- **THEN** each reports the same error

### Requirement: Variadic string-append is linear in its total input

A call to `string-append` made through `apply`, or through `string-append` used as a value, SHALL
copy each argument's characters once, so its time and allocation grow linearly with the total
length of its arguments. It SHALL keep the existing results, the newly allocated result for every
argument count, and the existing argument checks.

#### Scenario: Doubling the pieces doubles the work

- **WHEN** an `emit build` executable evaluates `(apply string-append pieces)` for lists of 1,000,
  2,000, and 4,000 equal ten-character strings
- **THEN** each result has the expected length and contents, and the time per character stays
  roughly constant across the three sizes instead of growing with the piece count

#### Scenario: Multibyte pieces are joined exactly

- **WHEN** a program evaluates `(apply string-append (list "é" "x" "λ"))`
- **THEN** the result is `"éxλ"`, with `string-length` 3

#### Scenario: A non-string argument is still reported

- **WHEN** a program evaluates `(apply string-append (list "a" 1 "b"))`
- **THEN** it reports that `string-append` received something that is not a string

#### Scenario: Zero and one arguments are unchanged

- **WHEN** a program evaluates `(apply string-append '())` and
  `(let ((s (string #\a))) (eq? s (apply string-append (list s))))`
- **THEN** the results are `""` and `#f`

## MODIFIED Requirements

### Requirement: In-place string mutation

The compiler SHALL provide `string-set!` and `string-copy`. `(string-set! s i ch)` SHALL
replace the character at codepoint index `i` of string `s` with character `ch`, in place, for
any character — including one whose UTF-8 encoding differs in byte length from the character it
replaces — and SHALL preserve the identity of the string object so that all aliases observe the
change. `(string-copy s [start [end]])` SHALL return a fresh string with the content of the
codepoint range `[start, end)` — defaulting to the whole string — that can be mutated
independently of `s`. Ranges SHALL be bounds-checked on the same terms as `string-ref`, and
mutating a string literal SHALL be reported as an error, because literal strings are immutable
(use `string-copy` or `make-string` for a mutable target).

#### Scenario: Set a character in place

- **WHEN** a program evaluates `(let ((s (make-string 3 #\a))) (string-set! s 1 #\b) s)`
- **THEN** the result is the string `"aba"`

#### Scenario: Replacement changes byte length (ASCII to multibyte)

- **WHEN** a program evaluates
  `(let ((s (make-string 2 #\a))) (string-set! s 0 #\é) (list (string-length s) (string-ref s 0)))`
- **THEN** the result is `(2 #\é)` (length stays 2 codepoints; index 0 is the multibyte character)

#### Scenario: Mutation is visible through an alias

- **WHEN** a program evaluates
  `(let* ((s (make-string 1 #\x)) (t s)) (string-set! s 0 #\y) (string-ref t 0))`
- **THEN** the result is `#\y` (the alias `t` sees the mutation)

#### Scenario: string-copy is independent

- **WHEN** a program evaluates
  `(let* ((s (make-string 1 #\x)) (c (string-copy s))) (string-set! c 0 #\z) (string-ref s 0))`
- **THEN** the result is `#\x` (mutating the copy leaves the original unchanged)

#### Scenario: Copy a sub-range

- **WHEN** a program evaluates `(string-copy "abcd" 1 3)`
- **THEN** the result is the string `"bc"`

#### Scenario: An out-of-range copy is a diagnostic

- **WHEN** a program evaluates `(string-copy "ab" 0 5)`
- **THEN** the program reports a range diagnostic

#### Scenario: Mutating a string literal is reported

- **WHEN** a program evaluates `(string-set! "abc" 0 #\z)`
- **THEN** the program reports that `string-set!` received an immutable string, and the literal is
  unchanged
