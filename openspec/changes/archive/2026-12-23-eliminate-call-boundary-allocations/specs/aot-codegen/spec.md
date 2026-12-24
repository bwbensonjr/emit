## MODIFIED Requirements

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

## ADDED Requirements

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
