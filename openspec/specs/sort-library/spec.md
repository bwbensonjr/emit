# sort-library Specification

## Purpose

Provide list and vector sorting, merging, duplicate deletion, and selection to Scheme programs
through the standard SRFI 132 interface, as an explicitly imported optional library.

## Requirements

### Requirement: SRFI 132 is an explicit ordinary library

Emit SHALL provide `(srfi 132)` exporting all 23 SRFI 132 procedures: `list-sort`,
`list-stable-sort`, `list-sort!`, `list-stable-sort!`, `list-merge`, `list-merge!`,
`list-sorted?`, `list-delete-neighbor-dups`, `list-delete-neighbor-dups!`, the corresponding nine
`vector-` procedures, `vector-find-median`, `vector-find-median!`, `vector-select!`, and
`vector-separate!`. It SHALL NOT extend the implicit imports or the baked prelude.

#### Scenario: A program sorts after importing the library

- **WHEN** a program imports `(scheme base)`, `(scheme write)`, and `(srfi 132)` and writes
  `(list-sort < (list 3 1 2))` and `(vector-sort < (vector 5 3 9 1))`
- **THEN** it prints `(1 2 3)` and `#(1 3 5 9)` under `emit run`, `emit repl`, and an
  `emit build` executable alike

#### Scenario: Sorting is not available without the import

- **WHEN** a program imports only `(scheme base)` and calls `list-sort`
- **THEN** compilation reports `list-sort` as an unbound variable

### Requirement: Comparison-first argument order and SRFI 132 results

Every SRFI 132 procedure SHALL take the ordering or equality procedure as its first argument, and
SHALL return the results SRFI 132 specifies for its inputs, including optional start and end
indices on the vector procedures.

#### Scenario: Optional vector bounds restrict the operation

- **WHEN** a program evaluates `(vector-sort < (vector 9 4 7 1 8) 1 4)`
- **THEN** the result is `#(1 4 7)`

#### Scenario: Neighbor duplicates are removed

- **WHEN** a program evaluates `(list-delete-neighbor-dups = (list 1 1 2 3 3 3 1))`
- **THEN** the result is `(1 2 3 1)`

#### Scenario: Empty and one-element inputs

- **WHEN** a program sorts `'()`, `(list 7)`, `#()`, and `(vector 7)` with each sort procedure
- **THEN** each returns an empty or one-element result equal to its input

### Requirement: Stable sorts and merges preserve the order of equal elements

`list-stable-sort`, `list-stable-sort!`, `vector-stable-sort`, `vector-stable-sort!`, and the four
merge procedures SHALL keep elements that compare equal in their original relative order, with
elements of the first sequence placed before equal elements of the second in a merge.

#### Scenario: Equal keys keep input order

- **WHEN** a program stably sorts `(list 3 -1 1 -3 2)` with
  `(lambda (a b) (< (abs a) (abs b)))`
- **THEN** the result is `(-1 1 2 3 -3)`

### Requirement: Linear-update procedures return the result

The `!` procedures MAY reuse their argument's storage. Callers SHALL use the returned value of the
list `!` procedures. `vector-sort!` and `vector-stable-sort!` SHALL leave the sorted elements in
the argument vector, within the given bounds.

#### Scenario: In-place vector sort mutates its argument

- **WHEN** a program binds `v` to `(vector 3 1 2)`, evaluates `(vector-sort! < v)`, and then
  writes `v`
- **THEN** it prints `#(1 2 3)`

### Requirement: Long inputs do not exhaust the stack

Every SRFI 132 procedure SHALL use stack depth that does not grow linearly with the length of its
input. A program SHALL be able to sort, merge, and delete neighbor duplicates on a list of one
million elements in both `emit run` and an `emit build` executable.

#### Scenario: Stable-sorting a million-element list

- **WHEN** an `emit build` executable stably sorts a list of 1,000,000 fixnums in descending
  order with `<`
- **THEN** it exits successfully with the list in ascending order

#### Scenario: Merging two long lists

- **WHEN** a program evaluates `list-merge` on two sorted lists of 500,000 elements each
- **THEN** it returns the merged list of 1,000,000 elements without a crash

### Requirement: vector-find-median follows Emit's numeric limits

`vector-find-median` SHALL return the middle element of an odd-length vector and, by default, the
result of `(/ (+ a b) 2)` on the two middle elements of an even-length vector. Because Emit has
no exact rationals, that default SHALL be an inexact number when the sum is odd.

#### Scenario: Even-length fixnum median

- **WHEN** a program evaluates `(vector-find-median < (vector 4 1 3 2) 0)`
- **THEN** the result is `2.5`

#### Scenario: Empty vector returns the default

- **WHEN** a program evaluates `(vector-find-median < (vector) 'none)`
- **THEN** the result is the symbol `none`
