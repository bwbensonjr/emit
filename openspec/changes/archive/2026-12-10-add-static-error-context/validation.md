# Validation: add-static-error-context

Run on 2026-12-09 and 2026-12-10, macOS 26.6 arm64, Homebrew LLVM 23.1.4
(`LLVM_CONFIG=/opt/homebrew/opt/llvm/bin/llvm-config`), against the final compiler sources.

## Regeneration

`make regen` was run six times in all, because validation found compiler defects that needed
source fixes. Each defect was fixed in the compiler source, then the barrier was crossed again:

1. initial implementation;
2. the `emit build` shake path located library bodies, and REPL sessions bound `%form-location`;
3. the REPL recognized a loaded form's `(begin MARKER FORM)` wrapper;
4. library markers fold into the following form's `__init_N` thunk instead of costing a thunk
   each;
5. and 6. a lambda stored into an assigned variable's box is named for that variable, so a
   procedure wrapped by `trace` reports the same arity error as untraced. Regen 5 read the
   wrong operand; the Chez units and an 82-demo Chez sweep found it, and regen 6 fixed it.

Every run exited 0 and converged. Afterward `python3 tools/source-fingerprint.py --status`
reports `matching`.

## Suites

| profile | result |
|---|---|
| `bash tools/test.sh full` | 82 suites; 81 passed on the final compiler. The 82nd, `cli-interface-help-final-value` (`test/emit-cli-tests.sh`), was then fixed in the test only and passes alone, 143/143 |
| `bash tools/test.sh units` | 18/18 suites passed, including the new `static-error-context-units-chez` (35 checks) |
| `bash tools/test.sh source` | passed: `source-consistency`, an isolated snapshot regenerated and compared module by module (537 s) |
| classified reference suites (`--classify main`) | `dump-parity`, `render-datum`, `custom-writers-source`, `self-emission`: all passed |
| `python3 test/validation-coverage-tests.py` | OK |
| `test/runtime-diagnostics-tests.sh` | 28/28 |
| `test/execution-tracing-tests.sh` | 15/15, with the arity scenario extended to traced and untraced messages |
| `test/module-scaffold-baseline.sh check` | 82/82 after the classified refresh recorded in its header |

Expectations changed in existing suites, each for a behavior this change makes on purpose:

- `repl-host-tests.sh`, `repl-interactive-tests.sh`, `catchable-errors-tests.sh`: the arity
  message now starts with `f: `.
- `srfi-27-tests.sh`: the REPL negative control reads the failure from its `!trap:` line on
  stdout, because the REPL no longer copies it to stderr.
- `modules-run-tests.sh`, `prelude-base-run-tests.sh`: the `emit run --emit` side of a byte
  comparison with the Chez driver names the file rather than piping it, so both record the same
  source file.
- `emit-cli-tests.sh`: the interpreter-line comparison uses a same-named copy whose first line
  is blank, so the forms keep their line numbers.
- `execution-tracing/core.*.expected`: two message lines and one trace line for the new case.
- `library-body-declarations-tests.sh` needed no change: its thunk count holds once markers are
  folded into their forms' thunks.

One host defect surfaced and was fixed: `manifest_mode_text` in `src/emit.cpp` had relied on
the runtime's stderr copy for a manifest error's message, so under the ownership rule it now
prints the message itself (`every-command-in-a-user-project` and
`installed-layout-libraries-support-files`).

## Parity

A three-form program compiled by the Chez driver and by `build/emit` has the same three
markers (lines 1, 3, 4) in both stage dumps, and the same program body in the emitted IR.
All 82 demos compiled by the Chez driver from the final source print the same output and exit
status as `main`'s `emit run`, and all 82 under the regenerated `build/emit` match `main`'s
stdout and exit status.
