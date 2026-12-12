# Spec Delta

## ADDED Requirements

### Requirement: JIT execution preserves register-passed arguments across module boundaries

When a JIT path (`emit run`, `emit repl`, or the bootstrap runner) runs code that calls a
Scheme procedure defined in another JIT module, every argument SHALL reach the callee
intact, including arguments the target passes in registers beyond the C argument registers.
Any jump stub the JIT linker places between caller and callee SHALL NOT overwrite a register
that the Scheme calling convention uses for arguments on that target.

#### Scenario: A built-in called with nine arguments receives all of them

- **WHEN** a program run through `emit run` evaluates `(list 0 1 2 3 4 5 6 7 8)` and
  `(vector 0 1 2 3 4 5 6 7 8)`, both of which call into the separately JIT-compiled
  `(scheme base)` module
- **THEN** it prints `(0 1 2 3 4 5 6 7 8)` and `#(0 1 2 3 4 5 6 7 8)`, without a corrupted
  element or a crash

#### Scenario: The REPL agrees with the batch JIT and AOT

- **WHEN** the same nine-argument calls are entered in `emit repl` and delivered through
  `emit build`
- **THEN** all three paths print the same values

#### Scenario: A riscv64 host passes the demo suite under the JIT

- **WHEN** `demos/run-tests.sh` runs on a riscv64 Linux host with the `emit run` runner
- **THEN** every demo passes, including the demos that build lists, vectors, and records
  with seven or more elements

#### Scenario: Hosts that were not affected keep the same JIT link configuration

- **WHEN** Emit is built on an aarch64 or x86-64 host
- **THEN** the JIT is constructed exactly as before this requirement: no linker plugin is
  installed and the preprocessed JIT host sources are unchanged, apart from line-number
  values
