# Tasks

Phases follow design D1. The whole change is one branch, one pull request, and one minor
`VERSION` bump (0.18.0, task 7.4). Phases are commit boundaries: no phase bumps `VERSION`. Each
phase adds its entries to a single `## Unreleased` section in `CHANGELOG.md` as it goes, so the
release notes accumulate with the work. Within a phase, finish every compiler-input edit before
`make regen`, and commit the regenerated bootstrap on its own.
After it, run `bash tools/test.sh full`, `bash tools/test.sh units`, `bash tools/test.sh source`,
and the classified reference suites. B-numbers refer to `audit.md`.

## 1. Ledger and stale exclusions (no compiler inputs)

- [x] 1.1 Commit the audit probe as `tools/r7rs-surface-probe.sh`. It parses the §7.3 export lists from `docs/r7rs/09-standard-libraries.md`, probes each name through `build/emit run`, and narrates per `docs/OUTPUT.md`. Wire it into the Chez-free default suite. Verify it reproduces the ledger's counts (`(scheme base)` 217/234) on the current tree.
- [x] 1.2 Add a ledger section to `docs/MODULES.md`: the library coverage table, the deliberate-deviation table with citations (B2, B16, #27, exponent markers), and the eval-in-AOT and implicit-view rows. Make the probe read its allowed-deviation list from one data file the doc cites. Verify the probe fails when a deviation row is deleted.
- [x] 1.3 Delete the three stale rows from `test/r7rs/exclusions.tsv` (`63a659d6…`, `b2dd8c46…`, `bd8929c5…`, #228). Find which change made them pass using `git log -S` on `src/passes/expand.ss`. Verify `bash test/r7rs-suite-tests.sh` exits 0, and reference #228 in the commit (`Fixes #228`).
- [x] 1.4 Retag the stale reasons:
  - The `(scheme lazy)` rows: #79 is closed.
  - The `(scheme time)` rows: re-run each and record its real failure.
  - `f006fa5d…`: it depends on B3.
  - `ad20a555…`: the suite's import form, which needs phase 5.

  Keep the closed-set tag `unimplemented` on rows this change schedules. Rewrite only their
  free-text reason column to name `r7rs-small-alignment` and the phase. Verify the suite passes
  and the reasons match `audit.md`.
- [x] 1.5 Extend the exclusion validator to reject `unimplemented`. Allow it to reject an `issue-NN` row whose number appears in a committed closed-issue list (refreshed by hand, so no network access in the default suite). Gate the `unimplemented` rejection behind a flag until task 7.2 turns it on. Verify with a fixture manifest that each rule fires.
- [x] 1.6 Update #27 to say `rationalize` has landed and only the tower remains. Comment on #33 that this change carries the rest of its audit, phrased without a closing keyword. Verify both with `gh issue view`.

## 2. Program shape, apply, arities, reader and writer (regen barrier)

- [x] 2.1 `collect-toplevel` (`src/parse.ss`): a trailing definition builds a program whose result is the unspecified value (B1). Add a unit test, and native tests for `emit run` and `emit build` covering trailing `define`, `define-record-type`, and a definitions-only program, each with no printed value and exit 0.
- [x] 2.2 Define `apply` as a `(scheme base)` procedure. Restrict the expander special case to call sites whose operator resolves to that binding (B3). Verify the `core-language` scenarios (`map apply`, `(apply +)` caught, shadowing). Add an IR test that a direct `(apply f lst)` still lowers to the specialized form.
- [x] 2.3 Add one-argument `*integrable*` entries for `make-list` and `make-bytevector`, base arity first (B4). Give `write-string` optional port, start, and end with range checking (B5). Verify the `core-language` and `io-ports` scenarios, and un-exclude suite rows `a96b8be4…`, `66c7a72e…`, `c192106a…`, `d0bc7a81…`, `12b0451f…`, `57b623b3…`.
- [x] 2.4 Reader: report the six datum-comment-around-dot shapes as read errors (B11). Verify `read-error?` catches each and `(1 . #;2 3)` still reads. Un-exclude the five `test-read-error` rows.
- [x] 2.5 Writer: bar any symbol whose bare spelling `string->number` accepts, or that is empty (B12). Reuse the reader's numeric classifier rather than a second grammar. Verify the `write-library` scenarios and un-exclude `b26cb54e…` and `d78394ce…`.
  - Implementation note: the reader's classifier could not be reused. Emit's reader has no complex numbers, so it reads `+i` as a symbol, and the spec requires every R7RS number spelling to be barred. `sym_needs_bars` follows R7RS 7.1.1's `<peculiar identifier>` grammar instead, with the `+i`/`-i`/infnan exceptions. It errs toward bars, which also un-excluded `357bdf74…` (`|+NaN.0abc|`).
- [x] 2.6 Change `flonum_format` in `src/runtime/runtime.c` so exponent form uses the canonical spelling (design D4a): a fraction digit always, no `+`, and no leading zeros (`1.0e-323`, `5.0e-324`, `1.5e-7`, `1.0e300`). Keep the strtod round-trip guard on the rewritten text.
  - Update every exponent-form expectation found by grepping `test/`, `demos/`, and `docs/` for `[0-9]e[+-]`. Known cases are in `test/numeric-conformance-tests.sh`.
  - Verify the two new `core-language` scenarios, a round-trip property test over random doubles including subnormals, `test/self-emit-equiv.sh` (IR byte-equality unchanged), and `test/dump-parity-tests.sh`.
  - Un-exclude suite rows `5d671f24…`, `5749f95d…`, and `d3564086…` (B13).
  - Found in implementation: the two `±1.7976931348623157e+308` precision rows accept only chibi's `e+` spelling. They are now `deliberate:r7rs-small-alignment-D4a` (design D4a).
- [x] 2.7 Run `make format`, `make regen`, then the full validation set. Record hello-world executable size before and after for the pull request description.
  - Recorded: hello-world `(write 42)` executable 37,160 -> 37,112 bytes. Regen converged in 525 s; full 80/80 after refreshing the scaffold baseline (drift classified in `test/module-scaffold-baseline.sh`), units 17/17, source passed.
- [x] 2.8 Update `docs/MODULES.md` (ledger rows B1, B3 to B5, B11 to B13 move to implemented; `docs/PRIMITIVES.md` notes the printer spelling) and add the phase's entries under `## Unreleased` in `CHANGELOG.md`. Verify `bash tools/release-handoff.sh preflight` reports the bump as deferred.

## 3. Derived syntax and exceptions (regen barrier)

- [x] 3.1 Add `let-values` and `let*-values` as prelude `syntax-rules` macros in `(scheme base)`. Verify the `macro-system` scenarios and un-exclude the `let-values`/`let*-values` suite rows.
  - Implementation note: four of the un-excluded `let*-values` rows apply `exact-integer-sqrt` beyond the fixnum range. They are now `deliberate:#27` (no bignums), not `let*-values` failures.
- [x] 3.2 Lower `define-values` in all five shapes at top level, in library bodies, and in body definition groups, with a value-count check (B6). Remove the parse-level rejection. Update the frontend-diagnostics tests: malformed and duplicate formals are reported, and the dotted shape is accepted (`frontend-diagnostics` delta, including REPL recovery). Un-exclude rows `48b9…`, `56ef…`, `6230…`, `a70f…`, `b41a…`, `b694…`.
- [x] 3.3 Implement `syntax-error` as an expander form that fails compilation with its message and irritants. Verify on `emit run`, `emit build`, `emit lib`, and the REPL (where the session survives).
- [x] 3.4 Lower `define-record-type` in body definition groups and library bodies (B7). Verify the local-record and distinct-type scenarios on every path.
- [x] 3.5 Make the `syntax-rules` ellipsis a per-transformer parameter, with the custom ellipsis taken from the optional identifier (B9). Verify the `my-or` and `be-like-begin3` scenarios, that `(... ...)` is unchanged, and the existing macro tests. Un-exclude `29a575b4…`, `8f9db0e8…`, `8ed99322…`.
  - Implementation note: the custom ellipsis travels as a leading `(%ellipsis ID)` element of the transformer's literals list and is compared by key. The transformer record and saved compile-time interfaces keep their shape.
- [x] 3.6 Make vector templates in the quasiquote rewriter honor unquote and splicing at depth 1 (B8). Verify the `macro-system` scenarios and un-exclude `564ef6f1…`.
- [x] 3.7 In `raise`, raise a secondary error object in the handler's dynamic environment when the handler returns (B10, design D6). Verify the `dynamic-extent` scenarios and un-exclude `d93c0e24…` and `426dc7ae…`.
- [x] 3.8 Run `make format`, `make regen`, then the full validation set. Record executable size. Update the ledger rows and add the phase's entries under `## Unreleased`.
  - Recorded: hello-world 37,112 -> 37,112 bytes (unchanged). Regen converged in 532 s; full 80/80 after refreshing the scaffold baseline (only `raise` changed), units 17/17, source passed; R7RS suite 1025 assertions, 150 exclusions.

## 4. Binary I/O (regen barrier plus runtime)

- [x] 4.1 Runtime (`src/runtime/runtime.c`): add `%read-file-bytes`, a byte-level file writer, `string->utf8`, and `utf8->string`. Malformed UTF-8 goes through the catchable wrong-typed-argument trap. Document them in `docs/PRIMITIVES.md`. Verify with runtime unit tests, including non-UTF-8 bytes and a malformed sequence.
  - The primitives are `%read-file-bytes`, `%write-file-bytes`, `%string->utf8`, and `%utf8->string`. Malformed UTF-8 traps with "utf8->string: malformed UTF-8 at byte N", which `guard` catches. Covered by `test/r7rs-alignment/binary-io.scm`.
- [x] 4.2 Add the binary port kind to the port record (design D7), and make `binary-port?` and `textual-port?` test it. Byte procedures on a textual port, and character procedures on a binary port, report an error naming the port kind. Verify the predicate and closed-port scenarios.
- [x] 4.3 Add bytevector ports and the byte procedures (`read-u8`, `peek-u8`, `write-u8`, `read-bytevector`, `read-bytevector!`, `write-bytevector`) with default ports and ranges. Export them from `(scheme base)` through the partition declaration. Verify every `binary-io` scenario.
- [x] 4.4 Add `char-ready?` and `u8-ready?` (always `#t` for the fully buffered ports, design D7). Add `open-binary-input-file` and `open-binary-output-file` to `lib/scheme/file.sld`, with `file-error?` on failure. Verify the readiness, file round-trip, and missing-file scenarios.
  - A binary file port's buffered bytes are written by `close-port` and `flush-output-port`. A failed write raises a plain `error`, not a `file-error?` condition; only opening reports `file-error?`.
- [x] 4.5 Verify the fidelity scenario: one byte round-trip program gives identical output under `emit run` and an `emit build` executable. Un-exclude every "binary ports and bytevector I/O" row and `0aded7f0…` (`char-ready?`).
- [x] 4.6 Run `make format`, `make regen`, then the full validation set. Record executable size. Update the `docs/MODULES.md` `(scheme file)` text ("still absent" goes away), the ledger, and add the phase's entries under `## Unreleased`.
  - Recorded with phase 5, since the two phases shared one staged regen: pass A baked the new primitives, the eight-field port record, and `%make-binary-port` while keeping the generator-loaded `read.sld`, `file.sld`, and `load.sld` byte-identical to the seed's (the generator runs on the seed and reads them from disk); pass B landed the full prelude and converged at iteration 2 (549 s). Hello-world 37,112 -> 37,968 bytes (+856, +2.3%, from the binary-port checks on the output path). Full 80/80, units 17/17, source passed; scaffold baseline refreshed.

## 5. Lazy, eval, repl, and r5rs libraries

- [x] 5.1 Write `lib/scheme/lazy.sld` from the R7RS reference implementation (design D8). Add it to `emit-libs.scm` and the installed payload. Verify every `lazy-evaluation` scenario on `emit run` and `emit build`, including the 1,000,000-step `delay-force` loop. Un-exclude the `(scheme lazy)` rows.
- [x] 5.2 Add the `%host-eval` hook. The runtime holds a function pointer that is null in standalone executables. `src/emit.cpp` installs it for `emit run` and `emit repl` and routes it through the shared per-form compile-and-load entry (design D9). Verify with a host test that a standalone executable never references the compiler symbols, by inspecting `nm`.
  - As built, no new primitive: `(scheme eval)` reuses `(scheme load)`'s host channel `%load-request` (design D9 updated). The standalone check in `test/r7rs-alignment-tests.sh` inspects the built `(scheme r5rs)` executable with `nm` for the host hooks and with `strings` for a compiler-only message.
- [x] 5.3 Write `lib/scheme/eval.sld` (`environment`, `eval`) and `lib/scheme/repl.sld` (`interaction-environment`) with persistent per-environment top levels and catchable compile errors. Verify every `runtime-evaluation` scenario under `emit run` and the REPL. Un-exclude the `(scheme eval)` rows.
  - As built, every environment shares the one interaction scope rather than having its own top level. The spec scenarios hold. The deviation is recorded in design D9 and the `docs/MODULES.md` ledger.
- [x] 5.4 Make `emit build` refuse a program whose resolved references include an eval-family binding, naming the binding, its library, and `emit run`. Verify the refusal scenario, and that the `(scheme r5rs)` program using only `car` and `display` builds.
- [x] 5.5 Write `lib/scheme/r5rs.sld` as a re-export aggregate with `null-environment` and `scheme-report-environment` (design D10). Verify the `module-system` r5rs scenarios, including importing it alongside `(scheme base)` without conflict.
- [x] 5.6 Un-exclude `ad20a555…` (the suite's import form) and re-run the whole suite. File an issue for any newly exposed wrong answer and retag it `issue-NN`. Update the ledger and add the phase's entries under `## Unreleased`.
  - The import form `ad20a555…` stays excluded, retagged `deliberate:#27`: it names `(scheme complex)`, and its `(chibi test)` is the harness. The harness now imports `(scheme lazy)`, `(scheme eval)`, `(scheme repl)`, and `(scheme r5rs)`. Two `blocked-by` rows on a now-passing lazy form were removed. Suite: 1069 assertions passed, 0 failed, 103 exclusions, none stale; no new wrong answers, so no issues filed. Surface probe: every name bound except the six `(scheme complex)` names (in `(scheme complex)` and in `(scheme r5rs)`).

## 6. Standard-library surface (BREAKING, regen barrier)

- [x] 6.1 Find which of the 28 base extensions are referenced by `(scheme base)` exports or derived-macro templates, starting with `with-parameters` from `parameterize`. Record the list in this task's commit message, and use it to home each name per design D11.
  - As built: the extensions `(scheme base)` reaches are `with-parameters` (from the `parameterize` template), `void` and `list->bytevector` (bodies of base procedures), and `unwind-all!` (through the wind stack, from `exit` in `(scheme process-context)`). The wind substrate (`*winds*`, `%unwind-to`) is homed in `(emit internal)`.
- [x] 6.2 Add the `(emit base)` partition member to `src/prelude-surface.scm`. Home the template-reachable extensions in `(emit internal)` and re-export them from `(emit base)`. Home the rest in `(emit base)`. Regenerate with `bash tools/gen-scheme-base.sh`. Verify `lib/scheme/base.sld` exports no non-R7RS name, that `(emit base)` exports all 28, and that the generator's rot checks pass.
- [x] 6.3 Write `lib/emit/char.sld` exporting `char-general-category`, and remove that name from `lib/scheme/char.sld`. Verify the `character-library` scenarios.
- [x] 6.4 Change the implicit default view in `src/core.ss` to `(scheme base)` plus `(emit base)`. An explicit `(scheme base)` import set replaces both, and `--no-prelude` omits both. Bake `(emit base)`. Verify the `module-system` implicit-view scenarios on the Chez driver, `emit run`, `emit build`, and the REPL, and the `dynamic-extent` scenario (`parameterize` under a standard-only import).
- [x] 6.5 Add the surface check that fails when any `(scheme ...)` library exports a name §7.3 does not assign to it, allow-listing only `display` and `write` in `(scheme base)` (a ledgered deviation, design D11). Verify with a fixture that adds a stray export.
- [x] 6.6 Migrate users: add `(import (emit base))` wherever a shipped library (`lib/emit`, `lib/srfi`), demo, test, or pinned package suite imports `(scheme base)` explicitly and uses an extension. Verify that `bash tools/test.sh full`, including the pinned package suites, passes.
- [x] 6.7 Add `full-unicode` and the runtime-reported platform identifiers to `features` and `cond-expand` (design D12). Verify the `features` scenarios on macOS and in CI on Linux.
  - As built: `rt_platform_features` reports `posix`, `darwin` or `linux`, and `x86-64` or `aarch64`. The Chez driver derives the same list from `machine-type`. Verified on macOS; Linux is verified by CI on the pull request.
- [x] 6.8 Run `make format`, `make regen`, then the full validation set and `bash tools/test.sh source`. Record executable size.
  - As built: pass B converged at fixed-point iteration 2 with three baked members. hello-world is 38,000 bytes (was 37,968 after phases 4 and 5, and 37,112 before the change), recorded as P29 in `docs/PERFORMANCE.md`. Full 80/80 (the last count fixture fixed and rerun alone), units 17/17, source passed.
- [x] 6.9 Documentation:
  - `docs/MODULES.md`: replace the extension-tier text with the `(emit base)` and `(emit char)` libraries and the implicit-view rule.
  - `CHANGELOG.md`: a **BREAKING** subsection under `## Unreleased` listing the 29 moved names and the import that restores them.

  Verify `bash tools/release-handoff.sh preflight` still reports the bump as deferred.

## 7. Integration

- [ ] 7.1 Run `bash tools/r7rs-surface-probe.sh`. Verify every §7.3 name is bound in its R7RS library or is a ledger deviation, and that no `(scheme ...)` library exports an extension.
- [ ] 7.2 Run `bash test/r7rs-suite-tests.sh` and turn on the `unimplemented` rejection added in task 1.5. Verify the suite exits 0 and every remaining exclusion is `deliberate:*`, `issue-NN` (open), or `blocked-by` one of those.
- [ ] 7.3 Run `bash tools/test.sh reference` once for the release. Verify it passes.
- [ ] 7.4 Release bump: set `VERSION` to the next minor (0.18.0, or the next minor if `main` has moved), and rename `## Unreleased` to its `## X.Y.Z` heading with the **BREAKING** subsection first. Rebase onto `main` and re-run `bash tools/test.sh full` if it moved. Verify `bash tools/release-handoff.sh preflight` passes with an advancing bump, and that the pull request body closes #33 and #228 with `Fixes #33` and `Fixes #228`.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: preflight, spec sync, archive, and pull request.
- After merge, follow the release with `tools/release-handoff.sh status` and `follow`.
