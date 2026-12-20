# Spec Delta

## MODIFIED Requirements

### Requirement: Expansion depth is bounded per chain of expansions

The depth limit that reports a non-terminating macro SHALL count the expansions along one chain,
where each step expands the previous step's result. The number of macro uses that appear side by
side in a body, a `begin`, or a program's top level SHALL NOT count toward it. A transformer whose
expansion never terminates SHALL still be reported as before, on every compilation path.

#### Scenario: Many sibling macro uses at top level

- **WHEN** a program's top level holds twice as many uses of a one-step macro as the depth limit
  (2,000 at the limit of 1,000), followed by a `display`
- **THEN** it compiles and runs under `emit run`, `emit repl`, an `emit build` executable, and
  the Chez-hosted driver

#### Scenario: Many sibling macro uses in a body

- **WHEN** a `(let () ...)` body holds twice as many uses of a one-step macro as the depth limit
  (2,000 at the limit of 1,000), followed by a final expression
- **THEN** the program compiles and the body returns the final expression's value

#### Scenario: A large test group

- **WHEN** a program puts 1,000 `test-equal` forms in one SRFI 64 `test-group`
- **THEN** it compiles, and all 1,000 tests pass

#### Scenario: A runaway macro is still reported

- **WHEN** a program uses a macro whose expansion contains another use of itself
  (`(define-syntax loop (syntax-rules () ((_ x) (loop (x)))))`), at top level and inside a body
- **THEN** compilation fails with "macro expansion did not terminate (depth limit exceeded)"
