# Spec Delta

## REMOVED Requirements

### Requirement: Flonum and symbol literals are built at most once

**Reason**: Its scenario "String literals keep their current behaviour" pinned a newly allocated
string on every evaluation of a string literal. Literal strings, vectors, and bytevectors are now
immutable (core-language), so they are built at most once too, and that scenario is wrong.

**Migration**: Replaced by "Literals are built at most once" below. It carries the flonum and
symbol scenarios over unchanged and adds string, vector, and bytevector scenarios. A program that
relied on a fresh string per evaluation must call `string-copy` on the literal.

## ADDED Requirements

### Requirement: Literals are built at most once

Evaluating a flonum, string, or bytevector literal SHALL NOT parse text, copy, or allocate; it
SHALL yield a constant object in the executable's data. So SHALL a vector literal whose elements
are all such constants, immediates, or such vectors. A quoted symbol SHALL be looked up by name at
most once per occurrence; later evaluations reuse that result.

#### Scenario: A flonum literal in a loop does not allocate

- **WHEN** a loop evaluates the literal `0.5` on every iteration outside any unboxed flonum
  region
- **THEN** the emitted IR refers to a constant flonum object and calls neither a parsing
  routine nor an allocator for it

#### Scenario: A quoted symbol is interned once per site

- **WHEN** a procedure that evaluates `'abc` is called many times
- **THEN** the symbol is interned on the first evaluation only, and every evaluation returns a
  symbol `eq?` to `(string->symbol "abc")`

#### Scenario: A string literal in a loop does not allocate

- **WHEN** a procedure that returns the literal `"hello"` is called many times
- **THEN** the emitted IR refers to a constant string object and contains no `rt_make_string`
  call for it, and every call returns the same object

#### Scenario: A vector of constants is static data

- **WHEN** a procedure returns `'#(1 2.5 "x" #u8(7) #(3))`
- **THEN** the emitted IR holds the vector, its flonum, its string, its bytevector, and its inner
  vector as constant objects, and contains no `rt_make_vector`, `rt_vector_set`,
  `rt_make_bytevector`, or `rt_bytevector_u8_set` call for them

#### Scenario: A vector holding a symbol is still built at run time

- **WHEN** a procedure returns `'#(a 1)`
- **THEN** each evaluation builds the vector at run time, and the result is immutable

#### Scenario: Identical string literals in one unit may be one object

- **WHEN** a unit contains two occurrences of the literal `"abc"`
- **THEN** they MAY evaluate to `eq?` objects, as R7RS permits, and each is immutable

#### Scenario: A non-ASCII string literal supports indexed access

- **WHEN** a program indexes every character of the literal `"αβγδ"` with `string-ref`, under
  `emit run`, at the REPL prompt, and in an `emit build` executable
- **THEN** each access returns the right character, and the literal survives garbage collection
  with its contents intact

#### Scenario: A cyclic vector literal is preserved

- **WHEN** a program evaluates `(let ((v '#0=#(1 #0#))) (eq? v (vector-ref v 1)))`
- **THEN** the result is `#t`

### Requirement: Constant lowering is linear in the size of the datum

Lowering a quoted datum to IR SHALL take time proportional to the number of objects in it. It SHALL
keep the existing graph semantics: an object reached twice through datum labels is lowered once and
shared, a cycle is preserved, and structurally equal but distinct objects are not merged.

#### Scenario: Quadrupling a quoted list's size quadruples lowering time

- **WHEN** the compiler lowers quoted lists of 4,000, 16,000, and 64,000 pairs, warm, in the same
  host
- **THEN** the lowering time grows roughly linearly with the pair count, and the emitted IR grows
  linearly too

#### Scenario: Shared structure stays shared

- **WHEN** a program evaluates `(let ((x '(#0=(a) #0#))) (eq? (car x) (cadr x)))`
- **THEN** the result is `#t`

#### Scenario: Equal but distinct objects stay distinct

- **WHEN** a program evaluates `(let ((x '((a) (a)))) (eq? (car x) (cadr x)))`
- **THEN** the result is `#f`

### Requirement: An explicit optional argument builds no rest list

A procedure with one fixed-arity optional trailing argument, written as a rest parameter used only
to test for and take that one argument, SHALL accept a call that supplies the argument without
allocating a rest list. This covers `read-char`, `peek-char`, `read-line`, `read-string`, `read`,
`char-ready?`, and `number->string`.

#### Scenario: An explicit-port read-char loop allocates no rest list

- **WHEN** an `emit build` executable reads ten million characters with `(read-char p)` from a
  string port `p`
- **THEN** no call allocates a rest list, and the program reads the same characters as before

#### Scenario: Behaviour is unchanged for every arity

- **WHEN** a program calls `(read-char)`, `(read-char p)`, and `(read-char p 1)`
- **THEN** the first reads the current input port, the second reads `p`, and the third reports too
  many arguments, as before

#### Scenario: A rest parameter that escapes keeps the general entry

- **WHEN** a program defines `(define (f x . r) r)` and calls `(f 1 2)`
- **THEN** the result is a fresh list `(2)`, built as before

#### Scenario: Optional-argument calls agree across units

- **WHEN** a user program, a user library, and a REPL form each call `(number->string 255 16)` and
  `(peek-char p)`
- **THEN** each result is the same as before this requirement
