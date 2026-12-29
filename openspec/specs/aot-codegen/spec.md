# aot-codegen Specification

## Purpose

Defines the ahead-of-time code generation backend: lowering the lambda-lifted core IL to
textual LLVM IR, linking it into a native executable against the C runtime and Boehm GC,
the value representation used at runtime, and the observability of each pipeline stage.
## Requirements
### Requirement: Emit textual LLVM IR and link a native executable

The compiler SHALL lower the lambda-lifted core IL to textual LLVM IR (opaque `ptr`,
LLVM 22 syntax) and drive `clang` to compile and link that IR against the C runtime and
Boehm GC (`libgc`) into a runnable native executable.

#### Scenario: End-to-end AOT build

- **WHEN** a demo program is compiled
- **THEN** the compiler writes a `.ll` file, invokes `clang` to link it with the runtime
  and `libgc`, and the resulting executable runs and reports the program's value

#### Scenario: Values are tagged pointers with heap objects under Boehm

- **WHEN** the emitted IR and runtime represent values
- **THEN** immediates (fixnums, booleans, `()`, characters, and the unspecified value) are tagged
  inline, heap
  objects (pairs, closures, interned symbols, and header-tagged extended objects such as
  strings) are pointer-tagged and allocated through `libgc`, and closures are called
  indirectly through their `code_ptr`

#### Scenario: The unspecified value is an inline immediate with AOT/JIT parity

- **WHEN** the IR encodes the unspecified value, whether from a two-armed `if`, a no-match
  `cond`/`case`, `when`/`unless`, or a side-effecting runtime entry point
- **THEN** it is emitted as an inline **immediate** tagged constant in the same misc-immediate family
  as booleans and characters — no heap allocation, no header word, and no runtime constructor call —
  and the constant the emitter writes SHALL be bit-identical to the constant the C runtime uses, since
  the value representation is shared verbatim between the two
- **AND** the AOT and JIT paths SHALL agree: a program yielding the unspecified value SHALL produce
  the same observable result compiled to a native executable as evaluated in the embedded JIT

#### Scenario: Symbols are interned and quoted structure is materialized

- **WHEN** the IR encodes a quoted symbol or a quoted list
- **THEN** a symbol is a call to `rt_intern` on an emitted private string constant (equal
  names canonicalize to one object), and a quoted pair is materialized by emitted
  `rt_cons` code over the recursively encoded elements

#### Scenario: Strings are materialized on the header-word scheme; characters are immediate

- **WHEN** the IR encodes a string or character literal
- **THEN** a string literal is a heap object on the last primary tag whose first word is a
  type header — a call to `rt_make_string` on an emitted private byte-array constant (with
  its byte length) — while a character literal is emitted as an inline **immediate** tagged
  constant encoding the codepoint, with no heap allocation and no `rt_make_char` call
- **AND** the string header object carries, in addition to its byte length and byte pointer,
  a stored codepoint length and a nullable auxiliary codepoint→byte index pointer (built
  lazily by the runtime, `NULL` at construction); the emitted IR is unchanged — it still
  lowers to a single `rt_make_string(ptr, i64)` call and the runtime populates the extra
  header words — so the runtime/emitter value-representation contract holds without an IR
  edit

### Requirement: Each pipeline stage is independently observable

The compiler SHALL expose a debug mode that prints the intermediate language after each
named pass, so every stage of the lowering can be inspected in isolation. This includes
the top-level pass that collects the program's sequence of top-level forms and desugars
top-level `define`s into the core IL, and the `expand` pass — now a fixpoint
`syntax-rules` macro expander that rewrites user and prelude macro uses (including the
derived forms `cond`, `and`, `or`, `when`, `unless`, `let*`, and named `let`, which are
supplied as prelude macros) into core forms.

The debug mode SHALL be reachable from the **shipped compiler binary** without Chez
Scheme, and SHALL cover every compilation path the compiler takes — the whole-program
path, the modular path used when libraries are imported (including the auto-imported
`(scheme base)`), and the per-form path the REPL uses — not only the whole-program path.
Where a path runs a pass once per top-level form, each dumped stage SHALL identify the
form it belongs to.

#### Scenario: Stage dump

- **WHEN** a program is compiled with the stage-dump flag enabled
- **THEN** the compiler prints the IL after each pass — the top-level
  collection/`define`-desugaring pass, then `expand`, then `recognize-let`,
  `convert-assignments`, `convert-closures`, `lambda-lift`, and lowering — in order

#### Scenario: Expand stage shows fully macro-expanded core

- **WHEN** a program that uses macros (user-defined or prelude derived forms) is compiled
  with the stage-dump flag enabled
- **THEN** the `expand` stage output contains only core forms and known primitive heads,
  with every macro use rewritten and no `define-syntax`/`syntax-rules` form remaining

#### Scenario: The stage dump needs no Chez Scheme

- **WHEN** a developer compiles a program with the stage-dump flag through the shipped
  binary on a machine with no `chez` on `PATH`
- **THEN** the IL after each named pass is printed, with the same stage names and the same
  order the Chez driver's dump produces for the same program

#### Scenario: The modular path dumps its mid-pipeline stages

- **WHEN** a program that imports a library (or is compiled with the auto-imported
  `(scheme base)`) is compiled with the stage-dump flag enabled
- **THEN** the dump includes `recognize-let`, `convert-assignments`, and
  `convert-closures` in addition to the top-level, `expand`, `parse+rename`, and lowering
  stages

#### Scenario: Per-form stages name their form

- **WHEN** the per-form path (the REPL, or a modular program's per-form lowering) dumps a
  stage that runs once per top-level form
- **THEN** each stage header identifies which top-level form it belongs to, so repeated
  stage names are unambiguous

### Requirement: Calling-convention decision for variadic application is evidence-backed and recorded

The project SHALL record a decision on the calling convention used for Scheme functions —
how dotted rest parameters, variadic `lambda`, and `apply` over arbitrary-length lists are
supported while preserving guaranteed tail calls (`musttail`) under a single uniform
function prototype — supported by a direct comparison of candidate conventions that emit
and run real LLVM IR, together with the rationale and the scoring that produced it.

#### Scenario: Candidate conventions are exercised in real IR

- **WHEN** the calling-convention decision is made
- **THEN** at least the leading candidate conventions have been implemented as throwaway
  LLVM IR experiments that compile and run
- **AND** each is shown to express a dotted-rest function and an `apply` over a
  runtime-built list longer than the fixed-argument width
- **AND** each is shown either to preserve `musttail` on a tail-recursive loop (running in
  bounded stack) or to be eliminated for failing to

#### Scenario: Decision is recorded with rationale

- **WHEN** the comparison is complete
- **THEN** the chosen convention, the scoring (correctness, `musttail` preserved,
  hot-loop overhead vs. the current fixed-arity baseline, emission complexity), and the
  rationale are recorded in the design doc
- **AND** `LLVM.md`'s "Calling convention" and "Tail calls" sections are updated to be
  consistent with the recorded decision

### Requirement: Emit the argc + overflow calling convention

Every emitted Scheme function SHALL use the single uniform prototype
`fastcc i64 (i64 self, i64 argc, i64 a0 … i64 a{K-1}, ptr overflow)` (`K` = whole-program
max fixed arity), and every emitted call SHALL pass `argc` = the number of actual
arguments and the positional arguments padded to `K`. When a call supplies more than `K`
arguments (variadic calls and `apply`), the excess arguments SHALL be passed through the
`overflow` vector; fixed-arity calls with no excess SHALL pass `ptr null`. Variadic
callees SHALL consume `argc` and `overflow` to build their rest list, and fixed-arity
callees SHALL check `argc`. The convention SHALL preserve guaranteed tail calls
(`musttail`), and the fixed-arity hot path SHALL remain allocation-free.

Argument passing SHALL be correct at **every** arity `K`, including `K` large enough that a
call's argument count (`K + 3`) exceeds the target's register-argument budget and arguments
are passed on the stack. In particular, a non-tail call SHALL preserve the caller's live
arguments across the call regardless of `K`. (The convention uses `fastcc` rather than
`tailcc` precisely because a non-tail `call tailcc` with a stack-passed argument does not
preserve the caller's live arguments on arm64; `fastcc` does, and — because every emitted
tail call is `musttail`, which `fastcc` guarantees — guaranteed tail calls are unaffected.)

#### Scenario: Widened prototype and call shape

- **WHEN** a program is compiled to LLVM IR
- **THEN** each Scheme function is defined with the `fastcc (self, argc, a0 … a{K-1},
  overflow)` prototype, and each call site passes the actual-argument count as `argc`, the
  padded positional arguments, and either `ptr null` (no excess) or an `overflow` vector
  (excess args)

#### Scenario: Overflow carries excess arguments

- **WHEN** a variadic procedure or `apply` is called with more than `K` arguments
- **THEN** the first `K` arguments occupy the positional slots and the remainder are passed
  through the `overflow` vector, and the callee reconstructs the full argument sequence

#### Scenario: Tail calls remain guaranteed

- **WHEN** a tail-recursive loop (e.g. the 10M-iteration `countdown` / named-`let` loop)
  is compiled under the convention
- **THEN** the tail call is emitted as `musttail`, the program runs in bounded stack, and
  the loop allocates nothing on its hot path

#### Scenario: High arity preserves caller arguments across non-tail calls

- **WHEN** a program whose whole-program max fixed arity is `K ≥ 6` (so a call passes at least
  9 arguments and at least one is stack-passed) compiles a function that makes a non-tail
  closure call and then uses one of its own arguments after the call returns
- **THEN** the caller's argument is preserved and the function computes the correct result
  (e.g. `(define (big a1 a2 a3 a4 a5 a6) (+ a1 a2)) (define (helper x) (+ x 100))
  (define (f a b) (+ (helper a) b)) (f 10 20)` evaluates to `130`), with no corruption,
  hang, or crash

### Requirement: An empty-rest variadic fast entry is benchmark-gated

Before changing production code generation, the compiler project SHALL measure a prototype entry
for statically known calls that pass exactly a variadic procedure's minimum arity. The prototype
SHALL use the uniform Scheme function prototype, bind the rest parameter to `()`, and bypass the
ordinary variadic entry's argument-count check, positional-slot spill, and rest-list construction.

The fast entry SHALL be retained only if alternating before/after samples of P9's existing
3,000,000-call `number->string` benchmark show a median elapsed-time improvement of at least 5% at
the timer's recorded resolution. If the gate is not met, the prototype SHALL be removed, production
call behavior SHALL remain unchanged, and the measured no-go result SHALL be recorded.

When retained, the fast entry SHALL be selected only where the callee and the exact minimum argument
count are statically known. Calls with additional arguments, calls through `apply`, value-position
calls, and calls without eligible static callee information SHALL continue through the ordinary
variadic closure entry and SHALL construct the same rest list as before. Both entries SHALL preserve
the existing uniform ABI, observable behavior, and guaranteed tail calls. The fast entry's generated
label SHALL occupy a namespace disjoint from every ordinary code label so a legal Scheme procedure
name cannot create a duplicate LLVM definition.

#### Scenario: A passing prototype becomes the minimum-arity path

- **WHEN** the prototype improves the P9 benchmark's median elapsed time by at least 5%
- **THEN** the retained compiler targets the fast entry for a statically known one-argument call to
  variadic `number->string`, and that entry binds its rest parameter to `()` without calling the
  generic rest builder

#### Scenario: A prototype in the noise is not retained

- **WHEN** the prototype improves the P9 benchmark's median elapsed time by less than 5%
- **THEN** its compiler-source changes are removed and the project records the measured result
  without changing the production call interface

#### Scenario: Additional arguments use the ordinary variadic entry

- **WHEN** a statically known variadic procedure with minimum arity one is called with two arguments
- **THEN** the call uses the ordinary variadic entry and the callee receives a one-element rest list

#### Scenario: Dynamic calls retain variadic behavior

- **WHEN** the same procedure is invoked through `apply` or through a first-class procedure value
- **THEN** its closure's ordinary entry validates the argument count and constructs the same rest
  list as before

#### Scenario: A tail call through the fast entry remains guaranteed

- **WHEN** an eligible exact-minimum call occurs in tail position
- **THEN** the emitted call is still a guaranteed tail call under the uniform function prototype and
  runs in bounded stack

#### Scenario: A Scheme name resembling the fast-entry convention does not collide

- **WHEN** one unit defines a variadic procedure named `foo` and another procedure named `foo.min`
- **THEN** their ordinary entries and `foo`'s generated fast entry have three distinct LLVM labels
  and the unit compiles and links without a duplicate definition

### Requirement: Emission order is independent of host evaluation order

The emitter SHALL produce the same textual IR — identical temporary numbering and instruction
order — regardless of the host's unspecified argument-evaluation order. Where a form emits two
or more independently-emitting sub-parts (e.g. a call's callee and its operands), the emitter
SHALL sequence them explicitly (rather than relying on the order in which a host evaluates
procedure-call arguments), so that the compiler run under the bootstrap host (Chez) and the
same compiler compiled to native `schemec` emit byte-identical IR for the same program. This is
the determinism the self-hosting fixed point (byte-identical stage-1/stage-2 IR) depends on.

#### Scenario: schemec and the host-hosted compiler agree byte-for-byte

- **WHEN** a program that emits calls, nested calls, closures, and recursion (e.g.
  `demos/fact.scm`) is compiled to IR by the Chez-hosted compiler and by the native `schemec`
- **THEN** the two IR outputs are byte-identical (not merely semantically equivalent)

#### Scenario: Callee and operands emit in a fixed order

- **WHEN** the emitter lowers a call `(f a b)` (or `(apply f … lst)`), which emits both the
  callee reference and the operand expressions
- **THEN** the sub-parts are emitted in a fixed, host-independent order, so temporary numbering
  does not depend on whether the host evaluates arguments left-to-right or right-to-left

### Requirement: Fixnum numeric primitives lower to an inline fast path

The emitter SHALL inline guarded fixnum and flonum arithmetic and comparisons with identical runtime semantics. It SHALL delegate unsupported operand types and exact arithmetic overflow to the runtime primitives. Proven flonum intermediates SHALL remain unboxed until an escape, including across eligible local self-tail iterations.

#### Scenario: Inline fast path emitted for fixnum arithmetic

- **WHEN** a program containing `(+ a b)`, `(- a b)`, `(= a b)`, or `(< a b)` is compiled to
  LLVM IR
- **THEN** the emitted IR contains a native arithmetic/compare instruction
  (`add`/`sub`/`icmp`) reached under a fixnum-tag guard, with a call to the corresponding
  `rt_*` primitive on the non-fixnum path

#### Scenario: The arithmetic fast path detects overflow and delegates

- **WHEN** a program containing `(+ a b)`, `(- a b)`, or `(* a b)` is compiled to LLVM IR
- **THEN** the emitted fast path tests whether the operation overflowed and, when it did,
  branches to the same `rt_*` call the fixnum-tag test branches to — so an overflowing
  both-fixnum operation reaches the runtime primitive rather than producing a wrapped value
  inline
- **AND** the overflow test identifies every overflow and no in-range result, adding no arithmetic beyond
  the test, and the existing runtime primitive alone decides the overflow behavior
- **AND** fixnum comparisons keep their guard without an overflow test

#### Scenario: Results are identical to the runtime primitive

- **WHEN** the demo suite (which exercises n-ary `+ - *` and chained `< = > <= >=`) is compiled
  and run
- **THEN** every demo produces exactly the same value it produced under the previous
  runtime-call lowering

#### Scenario: N-ary and chained forms are covered

- **WHEN** a program uses n-ary arithmetic `(+ a b c)` or a chained comparison `(< a b c)`
- **THEN** each reduced binary operation is lowered through the same inline fast path (the
  reduction to binary forms happens before emission), producing the correct result
- **AND** `>`, `>=`, and `<=` reduce to binary `<` and `=` using the same fast paths

#### Scenario: Runtime remains the single definition of semantics

- **WHEN** an operand is not a fixnum or flonum at run time, or a both-fixnum operation
  overflows, or a mixed fixnum/flonum case has no specialized fast path
- **THEN** the emitted code calls the corresponding runtime primitive, so the runtime alone determines
  tower arithmetic, comparison, or errors in those cases
- **AND** a change to exact-integer overflow semantics can be made entirely in the runtime primitives

#### Scenario: Flonum fast path emitted for flonum arithmetic

- **WHEN** a program compiles `(+ 1.0 2.0)`, `(* zx zx)`, or `(< d 4.0)` where the operands are
  proven or guarded flonums
- **THEN** the emitted IR contains a native floating-point instruction (`fadd`/`fmul`/`fcmp`) on
  unboxed `f64` values, producing the same result the corresponding `rt_*` primitive would
- **AND** floating-point overflow follows IEEE 754 without a separate overflow test
- **AND** type evidence comes from literals, `exact->inexact`, prior flonum operations, or a checked
  loop entry and every recursive update. Flonum arrays keep their existing representation

#### Scenario: Intra-expression flonum intermediates stay unboxed

- **WHEN** a flonum-producing operation's result feeds directly into another flonum operation
  within one expression tree (e.g. the `(+ (* zx zx) (* zy zy))` subexpression)
- **THEN** the intermediate flonum stays in an `f64` register and NO `rt_make_flonum` allocation
  is emitted for it, with every `rt_make_flonum` immediately followed by `flo_val` cancelled

#### Scenario: Flonum boxed at escape points

- **WHEN** a flonum result is stored into a pair, vector, record, or box, returned into a `val` slot,
  passed to a `val`-typed call, consumed by a `val`-only operation such as `display`, or assigned to a
  type-unstable variable
- **THEN** the emitter constructs a boxed flonum (`rt_make_flonum`) at that point, so the value
  crosses the boundary as a canonical `val`

#### Scenario: Loop back-edge still boxes the loop-carried flonum

- **WHEN** a self-recursive loop passes a computed flonum through an ordinary boxed recursive call because another edge can change the parameter's type
- **THEN** the value is boxed before the call and the parameter retains its Scheme representation

#### Scenario: Stable accumulator crosses iterations without a box

- **WHEN** a fixed-arity named let increments an uncaptured accumulator from `0.0` by `0.5` for one million iterations and returns it
- **THEN** the loop returns `500000.0` without allocating an accumulator box per iteration

#### Scenario: A callback supplies an operand

- **WHEN** a self-tail loop adds the result of a callback to a flonum accumulator as in `flo.scm`
- **THEN** the path with flonum results carries the accumulator unboxed and invokes the callback exactly once per iteration
- **AND** fixnum results preserve mixed arithmetic and a nonnumeric result raises the ordinary error without repeating the callback

#### Scenario: Unstable accumulator retains its Scheme value

- **WHEN** a recursive branch can replace the accumulator with an exact integer that is returned on the next iteration
- **THEN** the result remains exact and no unguarded double operation consumes the integer

#### Scenario: Dev→ship byte-identity is preserved

- **WHEN** a program exercising the flonum fast path is compiled through both the JIT and the AOT
  backend
- **THEN** the two backends emit byte-identical code and the `byte-identical-backends` demo check
  passes

#### Scenario: Division and modulo lower to runtime calls

- **WHEN** a program compiles `(/ a b)` or `(modulo a b)`
- **THEN** the emitted IR contains an out-of-line call to `rt_div` / `rt_modulo` (no inline
  fast path), with the corresponding extern declared and the primitive mapped to it

### Requirement: A function's self-call lowers to a direct call

Calls to a function's own fixed self-binding SHALL lower directly with identical behavior. Only a statically arity-correct self-call may elide the arity check. Eligible self-tail recursion may use a bounded local loop with simultaneous updates. The ordinary entry SHALL check arity, and all remaining tail calls SHALL use `musttail`.

#### Scenario: Self-recursive call is emitted as a direct call

- **WHEN** a self-recursive function such as
  `(define (ack m n) (cond ((= m 0) (+ n 1)) ((= n 0) (ack (- m 1) 1)) (else (ack (- m 1) (ack m (- n 1))))))`
  is compiled to LLVM IR
- **THEN** its recursive calls are emitted as direct `call fastcc @code_N` instructions rather
  than closure-loaded indirect calls, without the per-call `argc` guard on that path

#### Scenario: Result is unchanged

- **WHEN** `(ack 3 12)` is evaluated
- **THEN** the result is `32765`, identical to the indirect-call lowering

#### Scenario: External callers still arity-checked

- **WHEN** the same function is also called through its closure from another site with the wrong
  number of arguments
- **THEN** the function still reports an arity error (the entry arity check is preserved for
  closure-entry callers)

#### Scenario: Tail self-calls remain guaranteed tail calls

- **WHEN** a self-recursive tail call outside a specialized local loop (e.g. `(ack (- m 1) 1)` in tail position) is compiled
- **THEN** the direct self-call is still emitted as a `musttail` call and runs in bounded stack

#### Scenario: Specialized loop keeps a checked external entry

- **WHEN** a specialized function is called through a closure with a wrong argument count
- **THEN** it reports the ordinary arity error before entering the loop

### Requirement: A call into a library lowers to a direct call

When a call's operator resolves to an imported library binding whose export table records a code
label and whose recorded arity matches the call's argument count, the emitter SHALL lower it to a
direct call to that label rather than loading the code pointer from the binding's closure. The
binding's global SHALL still be read and passed as the callee's `self`, since it carries the
captured environment; only the code-pointer load is elided.

The lowering SHALL be observably identical to the indirect call. It rests on library globals being
assigned once, during the unit's initialization, and never reassigned — a property that SHALL be
stated and tested, not assumed, because its failure mode is silent misdispatch rather than a
diagnostic.

Where the recorded arity does not match, or no label is recorded, the call SHALL be lowered
indirectly as before, so that arity errors continue to trap exactly as they do today.

#### Scenario: A fixed-arity library call is emitted as a direct call

- **WHEN** a program calls an imported procedure of matching arity, such as `(zero? n)` from
  `(scheme base)`
- **THEN** the emitted IR calls that procedure's code label directly, with the loaded global passed
  as `self`, and contains no code-pointer load for that call

#### Scenario: An arity mismatch stays indirect and still traps

- **WHEN** a program calls an imported fixed-arity procedure with the wrong number of arguments
- **THEN** the call is lowered indirectly and the program traps with the same arity error as before

#### Scenario: Redefining a library name at the REPL is still observed correctly

- **WHEN** a REPL session redefines a name that `(scheme base)` also exports, and then calls both
  the redefined name and a previously-compiled procedure that used the library's binding
- **THEN** each resolves to the binding it captured, exactly as before this change

### Requirement: The AOT build optimizes the linked module (release profile)

The AOT/`emit build` command SHALL compile the linked module with an optimizing pipeline (`-O2`) rather than
the toolchain default, and SHALL additionally enable link-time optimization (`-flto`) so that the
optimizer can act across compilation-unit boundaries.

This optimization SHALL preserve observable behaviour: the delivered executable SHALL produce the
same values and errors as an unoptimized build for every program.

LTO is what makes a cross-unit direct call worth emitting: measured on a 30-million-call probe, the
direct call alone and LTO alone each change nothing, while together they are ~6× faster than
today's indirect call. Because binary size is a first-class concern for this project, the release
profile's size SHALL be measured when LTO is enabled, and a size regression SHALL be treated as a
reason to reconsider the setting rather than a cost to absorb silently.

The interactive/JIT execution path SHALL remain unoptimized; this requirement governs the ship path only.

#### Scenario: The delivered executable is built with an optimizing pipeline

- **WHEN** a program is delivered through the AOT/`emit build` command
- **THEN** the linked module is compiled at `-O2` with link-time optimization enabled
- **AND** the executable produces the same result as an unoptimized build (e.g. `(ack 3 12)` ⇒
  `32765`)

#### Scenario: Cross-unit calls are optimized across the unit boundary

- **WHEN** a program that direct-calls an imported procedure is delivered through the AOT path
- **THEN** the optimizer may inline that procedure across the unit boundary

#### Scenario: Binary size is measured against the previous release profile

- **WHEN** link-time optimization is enabled
- **THEN** the delivered executable's size is compared against a build without it, and the result
  is recorded

#### Scenario: Emitted IR and bootstrap IR are unchanged

- **WHEN** the AOT release optimization is enabled, including link-time optimization
- **THEN** the emitter's per-form textual IR and the committed `bootstrap/*.ll` are byte-identical
  to before — both `-O2` and `-flto` act at link/codegen time, not on emission — so IR
  byte-identity and self-hosting fixed-point checks still hold

### Requirement: The AOT build tree-shakes unreachable library bindings

Under the closed-world assumption of an AOT build (a sealed program with no further definitions or
redefinitions, and no `eval`/dynamic name lookup), the AOT backend SHALL omit library and prelude
bindings that are not transitively reachable from an explicit **root set**. Reachability SHALL be
computed from the root set over the general unit/export graph (the prelude is treated as one unit
among others, not special-cased). The AOT build SHALL generate initialization that constructs only
the reachable bindings, so that unreachable code becomes genuinely unreferenced and is removed from
the executable.

The root set SHALL be a parameter of the reachability computation (for an executable, the program's
entry and top-level references), so the same mechanism can later serve other roots (e.g. a
delivered library's exported interface) without change.

Root sets SHALL propagate **backward through the import graph**: a unit that another unit imports
SHALL be shaken against what its importers **retain**, and SHALL NOT be exempted from shaking on the
grounds that something imports it. To make that sound, the shipping paths SHALL finalize units in an
order in which every unit that imports a given unit is already final before that unit is shaken, and
SHALL seed each unit's root set with the program's roots together with the references still present
in those finalized importers. Consequently a unit's eligibility for shaking SHALL NOT depend on
whether the program imports it **directly**: every unit in the program's import closure is subject
to the same computation.

This transform SHALL apply to **every** path that delivers a native executable, and the paths SHALL
share one implementation of it rather than each computing reachability its own way. A delivered
executable's size SHALL NOT depend on which path produced it: for the same program and the same
compiler, the shipping paths SHALL retain the same set of library bindings.

This transform SHALL NOT apply to the interactive/REPL or to in-process execution, which
continue to provide the full library units (open world — any binding may be referenced by a later
form), and all paths SHALL share one compiler core. Tree-shaking SHALL preserve observable behavior:
a program's result SHALL be identical to a non-shaken build.

#### Scenario: Unused library bindings are dropped from the executable

- **WHEN** a program that references only a small subset of `(scheme base)` (e.g. only `car`) is
  built for AOT
- **THEN** library bindings not transitively reachable from the program are absent from the linked
  executable, and the binary is smaller than one linking the full library

#### Scenario: Reachable bindings and behavior are preserved

- **WHEN** a program that transitively uses a library binding (directly or through another reachable
  binding) is built for AOT
- **THEN** that binding is retained and the program produces the same result as a non-shaken build

#### Scenario: Both shipping paths deliver the same shaken program

- **WHEN** the same program is built with `emit build` and with the Chez batch driver's AOT path, at
  the same commit
- **THEN** both executables retain the same library bindings and are of the same order of size,
  rather than differing by the whole unshaken standard library

#### Scenario: Growing the standard library does not grow an unrelated executable

- **WHEN** procedures are added to `(scheme base)` and a program referencing none of them is built
  with `emit build`
- **THEN** the delivered executable does not grow by the added bindings

#### Scenario: the REPL keeps the full library

- **WHEN** the same library is loaded through the interactive/REPL
- **THEN** every binding remains available regardless of what any single form references (open
  world), and behavior matches the AOT build for programs that use the same bindings

#### Scenario: Reachability is root-set-driven

- **WHEN** the reachability computation is invoked with an explicit root set
- **THEN** exactly the bindings transitively reachable from that root set are retained, so a
  different root set (e.g. a library's exports rather than a program entry) selects a different
  retained set through the same mechanism

#### Scenario: A library imported by another library is shaken, not kept whole

- **WHEN** a program that reaches only a small subset of `(scheme base)` is built, and `(scheme
  base)` imports the `(emit internal)` substrate
- **THEN** the substrate is pruned to what the **shaken** `(scheme base)` still references, rather
  than being linked whole because something imports it, and substrate bindings no importer retains
  (such as the in-language reader's) are absent from the delivered executable

#### Scenario: A transitively imported unit is shaken even though the program does not import it

- **WHEN** a program imports a library that in turn imports a second library, and the program
  imports the second library nowhere itself
- **THEN** the second library is shaken to what the first retains, rather than being exempt from
  shaking for not being a direct import of the program

#### Scenario: A binding an importer still reaches is retained through the chain

- **WHEN** a program uses a procedure of one library that is implemented in terms of a binding in a
  library it imports
- **THEN** that binding is retained in the imported unit, the executable links, and the program
  produces the same result as a non-shaken build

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

### Requirement: Fixed parameters beyond the pinned arity arrive through overflow

When a unit is compiled at a pinned closure arity `K` (library, REPL, and baked units), a procedure
with more than `K` fixed parameters SHALL compile, and the callee SHALL bind parameters `K` and above
from the `overflow` vector, in order. Its entry arity check SHALL be unchanged. Calls passing at most
`K` arguments SHALL keep `ptr null` overflow and allocate nothing.

#### Scenario: A nine-parameter library procedure binds every parameter

- **WHEN** a library compiled at `K` = 8 defines `(define (f a b c d e g h i j) (list a i j))` and a
  program calls `(f 1 2 3 4 5 6 7 8 9)`
- **THEN** the result is `(1 8 9)`

#### Scenario: Overflow parameters survive a tail call and a rest list

- **WHEN** a library procedure with ten fixed parameters and a rest parameter is called with twelve
  arguments, and passes its ninth and tenth parameters and its rest list to itself in a tail call
  that terminates on the second iteration
- **THEN** both iterations see the correct ninth and tenth parameters and the two-element rest list

#### Scenario: The wrong argument count past K is an arity error

- **WHEN** a nine-parameter library procedure is called with eight or ten arguments
- **THEN** the call reports an arity error, as it would for a procedure within `K`

#### Scenario: Calls within K stay allocation-free

- **WHEN** the IR for a library call passing eight or fewer arguments is inspected
- **THEN** it passes `ptr null` as `overflow` and contains no overflow allocation

### Requirement: Bounded caller storage for fixed library arguments

A direct non-tail call to a known fixed-arity library procedure with one excess argument and a proven nonescaping overflow pointer SHALL pass that argument without heap allocation. Caller storage SHALL remain bounded across iterations and valid through consumption. Emitted tail calls and uncertain lifetimes SHALL retain heap overflow storage for excess arguments.

#### Scenario: Ninth argument survives nested calls

- **WHEN** a loop repeatedly calls a separately compiled nine-parameter procedure at K = 8 in non-tail position with an argument computed by another such call
- **THEN** both calls receive all arguments in order, neither allocates a heap overflow vector and stack use stays bounded

#### Scenario: Tail forwarding outlives the caller

- **WHEN** a nine-parameter library procedure tail-calls another with a fresh ninth argument at K = 8
- **THEN** the `musttail` call passes heap overflow storage and the callee receives the ninth value intact

#### Scenario: Execution paths agree

- **WHEN** a program combines a stable flonum loop with a non-tail nine-argument library call under `emit run`, `emit repl` and `emit build`
- **THEN** results and observable side effects agree across all three paths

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

### Requirement: Quoted pair graphs are constructed once per reached site

Sites owned by a standalone program, an `emit run` execution, or a loaded library instance SHALL construct each quoted pair graph on first evaluation and reuse the complete graph thereafter. Sharing, cycles, symbol identity and safe heap stores SHALL be preserved. Incrementally compiled expressions without such an owner SHALL NOT install persistent literal cache roots.

#### Scenario: An unused branch stays cold

- **WHEN** a procedure returns `'(a b)` only on one branch and callers never select it
- **THEN** no pairs are allocated for that site

#### Scenario: A shared cycle survives collection

- **WHEN** a procedure returning `'#(#1=(a . #1#) #1#)` is called repeatedly with garbage collection between calls
- **THEN** both elements refer to the same pair, its tail refers to itself and its head is `eq?` to `'a`
- **AND** calls after the first allocate no pairs for that graph

#### Scenario: Runtime construction remains fresh

- **WHEN** a procedure returns `(cons 1 '(2))` twice and the first outer pair is mutated
- **THEN** the second outer pair remains unchanged

### Requirement: JIT literal roots follow their owner

A cached graph SHALL remain live while its owning program or library instance can execute. Discarding an owner SHALL release its literal cache roots without affecting other owners or independently reachable graph values. A fresh instance SHALL have empty caches even when it reuses a native object artifact.

#### Scenario: An instance is discarded and admitted again

- **WHEN** a JIT instance is discarded after reaching a literal, and a fresh instance is admitted from the same native artifact
- **THEN** the discarded instance's cache no longer retains its graph, and the fresh instance first constructs its own graph on evaluation

#### Scenario: A saved REPL procedure survives redefinition

- **WHEN** a prompt-defined procedure containing a quoted pair is saved, its binding is redefined, and the saved procedure is called after collection
- **THEN** the saved procedure still works under the existing REPL semantics
- **AND** repeated prompt definitions and calls create no persistent literal cache roots

### Requirement: Statically known library-local call targets

An ordinary call at matching arity to a library's own unassigned fixed-arity procedure SHALL use its known code label. The call SHALL still evaluate the closure and check that it is callable, preserving errors if a library initializer reaches the call before the callee is initialized. Calls through assignable bindings SHALL observe the currently installed procedure.

#### Scenario: Library procedures call one another

- **WHEN** a procedure calls a same-library fixed-arity binding initialized to a lambda and never assigned
- **THEN** the emitted code calls the known label without loading the closure's code pointer
- **AND** a call before that binding's initializer still reports the ordinary call error
