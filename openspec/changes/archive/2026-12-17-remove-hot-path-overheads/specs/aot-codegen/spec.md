# Spec Delta

## ADDED Requirements

### Requirement: Scheme units are linked for the runtime's target

`emit build` SHALL give every function the Scheme units define the `target-cpu`,
`target-features`, and, when present, `tune-cpu` that the toolchain C compiler gives the C
runtime. Scheme code and the runtime
then share one ABI and one instruction baseline, and link-time optimization can inline runtime
primitives into Scheme code. The attributes SHALL be applied only to the link's own copies of
the units.

#### Scenario: A runtime accessor inlines into a library procedure

- **WHEN** a program that calls `assq` is delivered through `emit build` and the executable is
  disassembled
- **THEN** the machine code of `scheme.base:code:assq` contains no call to `rt_car`, `rt_cdr`,
  `rt_null_p`, or `rt_eq_p`

#### Scenario: The link reports the attributes it applies

- **WHEN** `emit build` runs at verbose verbosity
- **THEN** the narration names the target CPU and the enabled target features it applied to the
  units, and says that they came from the toolchain C compiler

#### Scenario: Emitted and cached IR carry no target attributes

- **WHEN** a library is compiled with `emit lib`, cached by `emit build --stdlib`, or emitted by
  `emit run --emit`
- **THEN** its IR contains no `target-cpu` or `target-features` attribute, so the artifact stays
  portable between hosts

#### Scenario: A riscv64 float program links and runs

- **WHEN** `demos/mandelbrot.scm` is delivered through `emit build` on a riscv64 Linux host
- **THEN** the link succeeds with no soft-float library calls (`__adddf3`, `__subdf3`) and
  no "Hard-float 'd' ABI" warning, and the executable's output is byte-identical to
  `demos/mandelbrot.expected`

#### Scenario: The AOT path passes the demo suite on riscv64

- **WHEN** `demos/run-tests.sh` runs on a riscv64 Linux host with the `emit build` runner
- **THEN** every demo passes

### Requirement: A closure that captures no run-time value is a static constant

A closure whose captured values are all known at compile time SHALL be emitted as a constant
object in the executable's data, not allocated when its `lambda` is evaluated. This covers a
closure that captures nothing, and a group of mutually recursive closures from one binding
group that capture nothing except members of that group.

#### Scenario: A capture-free lambda in a loop allocates nothing

- **WHEN** a loop evaluates `(lambda (x) (+ x 1))` and passes the result to a procedure on
  every iteration
- **THEN** the emitted IR for that `lambda` contains no `rt_alloc_words` call, and the loop's
  results are unchanged

#### Scenario: A self-recursive local loop needs no allocation to start

- **WHEN** a procedure body contains a named `let` whose loop captures no variable of the
  enclosing procedure
- **THEN** entering that loop allocates no closure

#### Scenario: A closure that captures a run-time value is still allocated

- **WHEN** a `lambda` captures a parameter of its enclosing procedure
- **THEN** each evaluation allocates a fresh closure holding that value, as before

#### Scenario: Constant closures are permitted to be identical

- **WHEN** the same capture-free `lambda` expression is evaluated twice
- **THEN** the two results MAY be `eq?`, as R7RS permits, and calling either behaves the same

### Requirement: Flonum and symbol literals are built at most once

Evaluating a flonum literal SHALL NOT parse text or allocate. It SHALL yield a flonum held as a
constant in the executable's data. Evaluating a quoted symbol SHALL look the symbol up by name
at most once per occurrence in the source; later evaluations SHALL reuse that result.

#### Scenario: A flonum literal in a loop does not allocate

- **WHEN** a loop evaluates the literal `0.5` on every iteration outside any unboxed flonum
  region
- **THEN** the emitted IR refers to a constant flonum object and calls neither a parsing
  routine nor an allocator for it

#### Scenario: A quoted symbol is interned once per site

- **WHEN** a procedure that evaluates `'abc` is called many times
- **THEN** the symbol is interned on the first evaluation only, and every evaluation returns a
  symbol `eq?` to `(string->symbol "abc")`

#### Scenario: String literals keep their current behaviour

- **WHEN** a procedure evaluates the string literal `"abc"`
- **THEN** each evaluation yields a newly allocated string, as before this requirement

### Requirement: A variadic entry allocates only its rest list

When a call reaches the general entry of a procedure with a rest parameter, the only heap
allocation the entry performs SHALL be the pairs of the rest list itself. The positional
arguments it collects SHALL be staged in memory that is not heap-allocated. The convention's
guaranteed tail calls SHALL be preserved.

#### Scenario: Collecting two rest arguments allocates two pairs

- **WHEN** `(define (f . xs) xs)` is called with two arguments through its general entry
- **THEN** the emitted entry contains no `rt_alloc_words` call, and the call returns a fresh
  two-element list

#### Scenario: A variadic loop still runs in bounded stack

- **WHEN** a variadic procedure tail-calls itself ten million times
- **THEN** every such tail call is emitted as `musttail` and the program completes in
  bounded stack

## MODIFIED Requirements

### Requirement: Flonum literals are written into IR by a canonical formatter

The emitter SHALL write an inexact literal into emitted IR with a canonical formatter of its
own, never the host's number printer, at every site that renders a double: an unboxed operand
in a flonum region, and the constant flonum object a literal evaluates to. The text SHALL be
accepted by LLVM in a `double` position, byte-identical on every compilation path, and SHALL
recover the literal's exact bits. Non-finite values SHALL use the hexadecimal bit-pattern form.

#### Scenario: A literal whose shortest decimal uses an exponent compiles

- **WHEN** a program evaluating `(* 100.0 2.0)` is compiled through any path
- **THEN** it compiles successfully and yields `200.0` — the literal is emitted with a decimal
  point rather than as `1e+02`, which LLVM rejects as an integer constant in a `double` position

#### Scenario: The same literal emits identical IR on every path

- **WHEN** a program containing flonum literals — including an integral value (`100.0`), a
  large-magnitude value (`1e15`, `1e308`), and a subnormal value — is compiled by the
  Chez-hosted driver and by the self-hosted compiler, and the emitted IR of each is compared
- **THEN** the IR text is identical, including the operands of flonum arithmetic and the
  contents of every constant flonum object, because the formatter may take the host's shortest
  round-trippable digits but imposes its own sign, decimal point, and exponent framing on them

#### Scenario: Values round-trip exactly through the emitted text

- **WHEN** a program returns a flonum literal that requires all 17 significant digits to
  round-trip
- **THEN** the value it yields is bit-identical to the literal in the source

#### Scenario: Non-finite literals emit a form LLVM accepts

- **WHEN** a program contains a literal that reads as an infinity (for example `1e400`) in a
  position where the emitter renders a double
- **THEN** the emitted IR uses the hexadecimal bit-pattern form and compiles, rather than
  emitting a decimal spelling LLVM cannot parse

## REMOVED Requirements

### Requirement: The AOT link generates code for the toolchain's baseline target features

**Reason**: Two of its scenarios no longer hold. "Hosts that were not affected keep the same
link command and executables" pinned the aarch64 and x86-64 link to a command with no target
attributes, and that is what blocks the runtime from inlining (`docs/PERFORMANCE.md` P30). The
riscv64-only link option it described is replaced by one mechanism for every host.
**Migration**: Replaced by "Scheme units are linked for the runtime's target", which keeps the
riscv64 scenarios unchanged, covers aarch64 and x86-64, and keeps the emitted IR attribute-free.
