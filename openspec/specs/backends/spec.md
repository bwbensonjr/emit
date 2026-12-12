# backends Specification

## Purpose

Defines the "one frontend, many backends" property: the same emitted modular artifact set
(the program module plus its linked libraries, including the auto-imported `(scheme base)`)
drives three interchangeable whole-program exits — a native executable (AOT), in-process
batch JIT execution via `lli`, and a bitcode artifact — the requirement that the three
produce identical results (verified by a standing regression harness), and an additional
interactive exit that adds per-form modules to a persistent LLVM ORC/LLJIT host.

## Requirements

### Requirement: One emitted IR drives AOT, JIT, and bitcode exits

The compiler SHALL take the same emitted modular artifact set — the program module plus its linked
libraries (the transitive import closure, including the auto-imported `(scheme base)` when the
prelude is enabled) — to three interchangeable whole-program exits: a native executable (AOT),
in-process batch JIT execution via `lli`, and a bitcode artifact, without changes to the emitted IR
or the C runtime between exits. All three exits SHALL resolve the prelude through `(scheme base)`
and program imports through the manifest identically — there is one compilation path, not a
per-backend one; JIT and bitcode SHALL NOT prepend the prelude or fail on `import` forms. A
library-free program compiled `--no-prelude` legitimately reduces to a single self-contained module
on every exit. AOT SHALL remain the default exit. In addition, the compiler SHALL support an
interactive exit in which per-form IR modules are added incrementally to a single long-lived LLVM
ORC/LLJIT host process (see the `interactive-repl` capability); this interactive exit is distinct
from the batch `lli` exit, which runs one whole-program module set and terminates. A REPL session
and a batch build SHALL produce the same value for the same sequence of forms.

#### Scenario: JIT execution via lli

- **WHEN** a demo program is built with the batch JIT backend selected
- **THEN** the compiler links the runtime and every unit of the modular set (the program plus its
  libraries, including `(scheme base)`) at the IR level and runs it via `lli` (resolving `libgc`),
  and the run reports the program's value — the same value the AOT executable reports

#### Scenario: Bitcode emission

- **WHEN** a demo program is built with the bitcode backend selected
- **THEN** the compiler writes a `.bc` bitcode artifact from the same emitted modular set,
  suitable for inspection and `opt`

#### Scenario: AOT remains the default

- **WHEN** a program is compiled with no backend explicitly selected
- **THEN** the compiler produces a native executable exactly as before this change

#### Scenario: JIT and bitcode re-home the prelude and resolve imports

- **WHEN** a prelude-using program, and a program with a top-level `(import …)`, are each built with
  `--backend jit` and with `--backend bitcode`
- **THEN** each build resolves the prelude through the auto-imported `(scheme base)` and the import
  through the manifest — linking the library units alongside the program — rather than prepending
  the prelude or failing on the `import` form, and produces the same value the AOT backend produces

#### Scenario: Interactive exit matches batch value

- **WHEN** a sequence of top-level forms is evaluated form-by-form in the interactive
  ORC/LLJIT REPL, and the same sequence is compiled and run as a single whole-program
  batch build
- **THEN** the value reported for the final form is identical between the two exits

### Requirement: Backends produce identical results (regression harness)

The project SHALL provide a regression harness that runs every demo through all three
backends and asserts identical results, operationalizing the "one frontend, many
backends" thesis as a standing check.

#### Scenario: Cross-backend equivalence across the demo suite

- **WHEN** the backend regression harness is run over the demo suite (including the
  allocation-heavy and 10M-iteration tail-recursion demos)
- **THEN** for each demo the AOT, JIT, and bitcode backends produce byte-identical
  standard output, and the harness fails if any backend diverges or errors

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
