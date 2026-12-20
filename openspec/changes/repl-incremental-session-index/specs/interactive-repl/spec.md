# Spec Delta

## ADDED Requirements

### Requirement: A form's compile cost does not grow with the session's definitions

Compiling one form at the prompt, or one form compiled on its own by `load`, SHALL take time that
does not grow with the number of definitions the session already holds. The form's values,
printed results, diagnostics and emitted IR SHALL be the same as before this requirement was met.

#### Scenario: Late forms cost the same after many definitions

- **WHEN** a session enters a group of 1,000, then 2,000, then 4,000 definitions, and then 200
  definitions each followed by `#t`, one form at a time
- **THEN** the time per late form stays roughly constant across the three session sizes instead
  of growing with the number of prior definitions

#### Scenario: Late forms in a session with macros cost the same after many definitions

- **WHEN** a session enters a group of 1,000, then 4,000 definitions, then 20 `define-syntax`
  forms, and then 200 definitions each followed by `#t`, one form at a time
- **THEN** the time per late form stays roughly constant across the two session sizes

#### Scenario: Referencing early definitions does not grow with the session

- **WHEN** after 1,000, then 4,000 definitions, each late form calls the three oldest
  definitions
- **THEN** the time per late form stays roughly constant across the two session sizes

#### Scenario: A late form still sees every earlier definition

- **WHEN** a session holding 4,000 definitions `g0` to `g3999` enters `(g0 1)` and `(g3999 1)`
- **THEN** they evaluate to `1` and `4000`

#### Scenario: Redefinition after many definitions resolves to the newest

- **WHEN** a session holding 4,000 definitions redefines `g10` as `(define (g10 x) 'new)` and then
  enters `(g10 0)`
- **THEN** the result is `new`, and a procedure compiled before the redefinition that captured the
  previous `g10` still calls the previous definition

#### Scenario: A failed form leaves a large session unchanged

- **WHEN** a session holding 4,000 definitions enters a form that defines `h` and then fails to
  compile, followed by `(g3999 1)` and then a reference to `h`
- **THEN** the failure is reported, `(g3999 1)` evaluates to `4000`, and the reference to `h`
  reports an unbound variable, as if the failed form had never been entered

#### Scenario: Emitted IR is unchanged

- **WHEN** the same session transcript is compiled form by form, and each form's IR module is
  captured, before and after this requirement is met
- **THEN** each form's IR module is byte-identical
