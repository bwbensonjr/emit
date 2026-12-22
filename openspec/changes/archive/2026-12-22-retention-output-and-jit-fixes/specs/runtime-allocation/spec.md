# Spec Delta

## ADDED Requirements

### Requirement: Assigning a global keeps only its current value alive

Whatever the runtime does to keep a global's value visible to the collector SHALL apply only to the global's current value. A value that a later assignment replaced SHALL be reclaimable once nothing else references it. The memory that keeps globals visible SHALL grow with the number of globals, not with the number of assignments. This SHALL hold for library globals, REPL globals, and the standard libraries' own globals, on every execution path.

#### Scenario: A library setter called in a loop does not grow the heap

- **WHEN** a program imports a library that exports `(define g #f)` and `(define (set-g! v) (set! g v))`, and calls `(set-g! (cons i i))` for each `i` below N, with N of 1,000,000 and of 2,000,000
- **THEN** both runs end with the same live heap, within the collector's normal variation
- **AND** the live heap does not grow in proportion to N

#### Scenario: Reading many datums does not grow the heap

- **WHEN** a built executable evaluates `(read (open-input-string "12345"))` 2,000,000 times and reports its peak resident memory
- **THEN** its peak resident memory is within a small constant of the same program evaluating `(read-char (open-input-string "12345"))` 2,000,000 times

#### Scenario: A global's current value survives collection

- **WHEN** a library global is assigned a freshly allocated list, the program then allocates enough to force many collections, and it reads the global back
- **THEN** the list is intact

#### Scenario: A REPL redefinition keeps captured values

- **WHEN** a REPL session defines `g10`, defines a procedure that captures the current `g10` in a closure, redefines `g10`, forces collections, and calls the capturing procedure
- **THEN** the capturing procedure still calls the previous `g10`
