# Spec Delta

## ADDED Requirements

### Requirement: The AOT link generates code for the toolchain's baseline target features

`emit build` SHALL generate the machine code for Scheme units with the same target
features the toolchain's C compiler uses by default for the C runtime, so that Scheme code
and the runtime share one ABI and instruction baseline. This applies wherever link-time
code generation would otherwise pick a baseline that lacks features the target's ABI
requires.

#### Scenario: A riscv64 float program links and runs

- **WHEN** `demos/mandelbrot.scm` is delivered through `emit build` on a riscv64 Linux host
- **THEN** the link succeeds with no soft-float library calls (`__adddf3`, `__subdf3`) and
  no "Hard-float 'd' ABI" warning, and the executable's output is byte-identical to
  `demos/mandelbrot.expected`

#### Scenario: The AOT path passes the demo suite on riscv64

- **WHEN** `demos/run-tests.sh` runs on a riscv64 Linux host with the `emit build` runner
- **THEN** every demo passes

#### Scenario: The link names the features it applies

- **WHEN** `emit build` applies target features to link-time code generation and the
  verbosity is verbose
- **THEN** the narration names the feature string and where it came from (the toolchain C
  compiler)

#### Scenario: Hosts that were not affected keep the same link command and executables

- **WHEN** `emit build` delivers a program on an aarch64 or x86-64 host
- **THEN** the link command line is the same as before this requirement, and the delivered
  executable is byte-identical to one built before it

#### Scenario: Emitted IR is unchanged

- **WHEN** this requirement is implemented
- **THEN** the emitter's textual IR and the committed `bootstrap/*.ll` are byte-identical to
  before on every host, because the target features act only at link-time code generation
