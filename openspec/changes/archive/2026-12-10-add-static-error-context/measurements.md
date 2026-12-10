# Measurements: add-static-error-context

Measured on 2026-12-09 on an 8-core M-series laptop (macOS 26.6, Homebrew LLVM 23.1.4, bdw-gc
8.2.12). The baseline is `main` at `3d43ac5` (v0.19.0), built from its committed IR in a
separate worktree with the same toolchain, so the two compilers differ only in this change.

## Binary size

| artifact | main | this change | delta |
|---|---|---|---|
| `build/emit` | 2,989,384 B | 3,108,264 B | +118,880 B (+4.0%) |
| `hello.scm` executable (prelude only) | 38,008 B | 38,192 B | +184 B (+0.5%) |
| fib/tak executable (imports base, write, process-context) | 38,712 B | 55,480 B | +16,768 B (see below) |

Section sizes of the two small executables, which show where the bytes go:

| executable | `__text` | `__cstring` | `__const` (data) | `__TEXT` segment |
|---|---|---|---|---|
| hello, main | 9,988 | 593 | 48 | 16,384 |
| hello, this change | 10,228 | 721 | 48 | 16,384 |
| fib/tak, main | 13,008 | 1,044 | 112 | 16,384 |
| fib/tak, this change | 13,592 | 1,284 | 264 | 32,768 |

The fib/tak executable's content grows by about 1 KB: the runtime's report and form-cell
code (`rt_report_uncaught`, `rt_report_context`, `rt_set_form`), one 24-byte descriptor and one
name string per surviving procedure, and the `rt_set_form` call per top-level form. The 16 KB in
its file size is the Mach-O `__TEXT` segment rounding up to the next 16 KB page: main's content
sat just under one page, and this change's sits just over it. A program that already spans
several pages pays only the ~1 KB. (Sizes are from the final tree, after library markers
were folded into their forms' init thunks.)

`build/emit` grows 4.0% because the compiler is a large program with several thousand
procedures, and each now carries a descriptor (name, file, line) and its name string. That is
the per-procedure cost the design accepts (D2); it is static data and is never touched on a
successful call.

## Call cost (spec: "A hot loop is unaffected")

A call-heavy benchmark, all within one top-level form: `(fib 38)` plus `(tak 26 18 10)`, with
the arguments derived from `(command-line)` so nothing folds at compile time. Wall-clock seconds,
seven runs each, two rounds, sorted:

| executable | round 1 | round 2 |
|---|---|---|
| main | 0.20 0.20 0.20 0.20 0.20 0.25 0.38 | 0.19 0.19 0.19 0.19 0.19 0.20 0.20 |
| this change | 0.19 0.20 0.20 0.20 0.20 0.20 0.21 | 0.19 0.19 0.19 0.19 0.19 0.19 0.20 |

No measurable difference: the arity check's success path is unchanged (the descriptor is
passed only on the failure branch), and `rt_set_form` runs once per top-level form, not per
call. The runs shared the machine with the full regression suite, which accounts for main's
round-1 outliers.

## Emitted IR across the demos

The module-scaffold baseline was refreshed with a classified before/after capture of all 82
demos (the entry is in `test/module-scaffold-baseline.sh`). Every added line is a descriptor,
a name or file string, the descriptor operand on an existing arity call, a declare, or one
`rt_set_form` call per top-level form, with one exception: in a program that assigns a
top-level name, the letrec splits and the marker bindings in the assigned group are boxed
with it. That is one allocation per marker, once at start-up (10 in four of the 82 demos),
and never on a call. Library markers fold into the `__init_N` thunk of the form they precede,
so a library's thunk count is unchanged. All 82 demos' stdout and exit status are
byte-identical before and after; the aggregate capture grows 109,643,241 -> 115,929,097
bytes (+5.7%).
