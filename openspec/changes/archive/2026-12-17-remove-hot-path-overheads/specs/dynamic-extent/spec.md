# Spec Delta

## ADDED Requirements

### Requirement: Escapes leave the signal mask alone

Entering and leaving an escape frame, as `call/cc`, `guard`, raising, and the delivery of a
runtime error to a host do, SHALL NOT save, restore, or otherwise change the process's signal
mask. Escapes SHALL therefore make no system call. No signal handler may unwind into an escape
frame, which is what makes leaving the mask alone correct.

#### Scenario: The runtime uses no mask-saving jump

- **WHEN** the runtime and the host are built and their undefined symbols are listed
- **THEN** neither references the mask-saving `setjmp`, `longjmp`, `sigsetjmp`, or
  `siglongjmp`, and each reference to an escape jump is to the mask-free form

#### Scenario: Escapes behave as before

- **WHEN** the `dynamic-extent`, `guard`, and catchable-error test suites run on every
  execution path
- **THEN** each passes unchanged, including escapes through `dynamic-wind` and errors caught
  after a runtime trap

#### Scenario: Stack exhaustion still reports and exits

- **WHEN** a program exhausts its stack
- **THEN** it prints the stack-overflow diagnostic and exits with status 1, as before, because
  that handler exits rather than unwinding into an escape frame
