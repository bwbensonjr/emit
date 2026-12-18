# Tasks

## 1. Baselines, profiles, and the literal audit (no compiler edits)

- [x] 1.1 On the unmodified 0.22.0 tree, record baselines in `measurements.md` under this change, with commands, toolchain, and raw samples per `docs/PERFORMANCE-EVALUATION.md`: the 20M string-literal loop and its shared-string control; P14's repeated `'#(1 2 3)` call plus cold and warm `(scheme char)` import IR bytes and times; P18's 4k/16k/64k quoted-list lowering, warm, under Chez and Emit; P28's `(apply string-append pieces)` at 1k/2k/4k; P26's 10M explicit-port `read-char` loop with its fixed-arity control; hello-world bytes and symbols; and the `tools/gen-reader-bench.ss` corpus at JIT O0/O2 and AOT. Verify each baseline reproduces within noise on a second run
- [x] 1.2 Profile #270 (one late form in a ~1,000-definition interleaved session) and #255 (the 2,000-form macro file and a 2,000-definition file) with `sample`, and apply design D13's gate. Verify the result is either a named function and fix that changes no IL or IR, recorded as tasks under group 10, or a profile summary posted to the issue, with the item marked out of scope in `measurements.md`
- [x] 1.3 Audit the prelude, `lib/`, compiler sources, `demos/`, and `test/` for (a) a name bound to a string, vector, or bytevector literal that is later mutated, and (b) a procedure R7RS calls newly allocated that returns a nonempty literal (`number->string` returns `"0"`). Fix each with `string-copy`, `vector-copy`, or `bytevector-copy`. Verify by listing every finding and its fix in `measurements.md`, and confirm `bash tools/test.sh units` still passes

## 2. Handoff task grammar (#212)

- [x] 2.1 Change the task check in `tools/release-handoff.sh` to recognize only a bracket of at most one character that is not followed by `(`, rejecting any marker other than `x` or `X` (design D12). Verify `bash test/release-handoff-tests.sh` passes with the new cases: a linked evidence bullet beside checked tasks passes, `- [ ]` and `- [~]` fail, and `- [x]` and `- [X]` pass

## 3. riscv64 feature identifier (#248)

- [x] 3.1 Add the `__riscv && __riscv_xlen == 64` arm to `rt_platform_features` and the `rv64` machine-type mapping to `src/compile.ss`'s platform scan (design D11). Add a `(features)` and `cond-expand` check to `tools/riscv64-check.sh`. Verify the native build and `bash tools/test.sh units` pass on macOS, and, where Docker is available, that `tools/riscv64-check.sh` reports `riscv64` under `emit run` and an `emit build` executable

## 4. Runtime: the immutable flag and new entry points (additive)

- [x] 4.1 Define `HDR_IMMUTABLE`, route `is_ext` through a masking `ext_hdr`, document the flonum invariant beside the definition, and add `rt_mutable_p` and `rt_freeze` (design D1). Verify the native build passes and `bash tools/test.sh dev --changed main` passes, with no behavior change yet
- [x] 4.2 Add the immutable check after the bounds check in `rt_string_set`, `rt_vector_set`, and `rt_bytevector_u8_set`, raising the catchable `"<op>: immutable <kind>"` error (design D2). Verify with a C-level or `emit run` probe on a frozen object that each store reports and stores nothing
- [x] 4.3 Allocate the codepoint index of an immutable string as uncollectable, with a configure-time fallback when the atomic variant is missing (design D4). Verify the build under system libgc, bundled libgc, and `--static-gc`
- [x] 4.4 Add `rt_string_append_list` and the ownership-taking internal string constructor (design D6), declared but not yet called by emitted code. Verify the build, and that the seed still links (`build/emit-boot` builds from the committed bootstrap)

## 5. Prelude: mutator checks and primitives

- [ ] 5.1 Register `%mutable?` and `%string-append-list` in `src/parse.ss`'s primitive lists and `src/emit.ss`'s `prim-table` and declarations, and add the nonempty-range `(%mutable? dest)` check to `string-fill!`, `string-copy!`, `vector-fill!`, `vector-copy!`, and `bytevector-copy!` (design D2). Place any new private names in `src/prelude-surface.scm`'s partition. Verify `bash tools/test.sh units` passes, and that `tools/gen-scheme-base.sh` leaves `lib/scheme/{file,read,load}.sld` free of both new primitives (`git diff` shows no reference)

## 6. Emitter: static immutable literals and a linear memo (#265, #253, #261)

- [x] 6.1 Replace `*const-memo*`'s association list with a per-constant `make-eq-hash-table`, and define `make-eq-hash-table`, `hash-table-ref/default`, and `hash-table-set!` over Chez hashtables in `src/compile.ss` and every other Chez entry that includes `src/emit.ss` (design D5). Verify `bash tools/test.sh units` passes, the shared-structure and cyclic-datum fixtures still produce identical IR under Chez, and P18's warm lowering times grow linearly
- [x] 6.2 Emit static-encodable strings, bytevectors, and vectors as tagged constant globals: ASCII strings `constant`, non-ASCII strings writable, identical string text shared within a unit, and nested and cyclic references through the GEP constant expression (design D3). Verify by inspecting Chez-hosted IR for `"hello"`, `'#(1 2.5 "x" #u8(7) #(3))`, and `'#0=#(1 #0#)`, with no `rt_make_string`, `rt_make_vector`, `rt_vector_set`, `rt_make_bytevector`, or `rt_bytevector_u8_set` for them
- [x] 6.3 Keep allocate-then-fill for vectors holding a symbol or pair, then call `rt_freeze`, and make strings and vectors nested in quoted pairs static or frozen (design D3). Verify Chez-hosted IR for `'#(a 1)` and `'("abc" #(1))` shows the freeze call and static strings
- [x] 6.4 Add `test/immutable-literal-tests.sh` covering every scenario of core-language's "Literal strings, vectors, and bytevectors are immutable" and "In-place string mutation" requirements under `emit run`, the REPL, and `emit build`. Include a REPL case that indexes `"αβγδ"`, forces collections with the gc-stress small heap, and re-reads it. Register the suite in `tools/test.sh` and pin it in `test/validation-coverage-tests.py`. Verify it fails on the 0.22.0 binary and is ready to pass after regeneration
- [ ] 6.5 Extend `test/hot-path-tests.sh` with IR assertions for aot-codegen's "Literals are built at most once" scenarios (string, constant vector, symbol-bearing vector, shared identical strings), replacing the withdrawn string scenario's check. Verify the suite's string-literal assertion fails before regeneration and passes after it

## 7. Variadic string-append (#254)

- [x] 7.1 Replace `string-append`'s fold eta with the `%binary-entry` marker followed by `(primcall %string-append-list gs)` in `src/parse.ss` (design D6). Verify `bash tools/test.sh units` passes, and the existing "string-append returns a newly allocated string" scenario still holds under Chez
- [ ] 7.2 Add the scenarios of core-language's "Variadic string-append is linear in its total input" to a test: lengths and contents at 1k/2k/4k, multibyte, a non-string argument, and zero and one arguments. Add the scaling check to `test/performance/` with the P28 inputs. Verify per-character time stays flat after regeneration

## 8. Optional-argument entry (#259)

- [x] 8.1 Implement D7's eligibility test and `optional-entry-label` in `src/passes/lower.ss`, the optional sixth export-row field, and known-call selection at minimum + 1 for self, local, and imported calls. Verify Chez-hosted IR for `(define (f x . r) (if (null? r) x (car r)))` shows the third entry, and that `(define (f x . r) r)` gets none
- [x] 8.2 Emit the minimum + 1 entry in `src/emit.ss` with D7's substitutions. Verify IR for a direct `(f 1 2)` call targets the new label and contains no `rt_build_rest` on that path
- [x] 8.3 Rewrite `read-char`, `peek-char`, `read-line`, `read-string`, `read`, and `char-ready?` to destructure their rest list through `%input-port-arg1`, keeping every error text unchanged, and confirm `number->string` is eligible. Verify the io-ports scenarios ("Character, line, and datum input", including too many arguments and a non-port argument) pass under Chez, and that the eligibility check accepts all seven procedures
- [ ] 8.4 Add tests for aot-codegen's "An explicit optional argument builds no rest list" scenarios, including the cross-unit case through a user library and a REPL form. Verify the explicit-port loop allocates no rest list after regeneration, and record hello-world and a port-heavy program's sizes

## 9. REPL group ordering (#269)

- [x] 9.1 Hoist a group's new, once-defined `lambda` definitions ahead of its other pieces, after the carries, in `repl-compile-source-form` (design D8). Verify `bash tools/test.sh units` passes, including the existing "A group's redefinition starts from the value it redefines" scenarios
- [ ] 9.2 Add every scenario of interactive-repl's "A group assigns its new procedures before its other definitions run" to the REPL tests, with the loaded-file case in `test/source-load-tests.sh`, and remove the #269 known-gap note from `docs/MODULES.md`'s `load` section. Verify the new cases pass after regeneration

## 10. Reader, port check, and conditional items (#263, #258, #270, #255)

- [x] 10.1 Add the first-character early rejection to the unprefixed branch of `rd-number` (design D9). Verify the reader suites (`test/reader-datum-parity-tests.sh`, `test/reader-whitespace-tests.sh`) and the `string->number` cases in the R7RS suite pass under Chez
- [x] 10.2 Re-attribute hello-world size per design D10. If the binary-kind test still accounts for the bytes, fold it into `%check-output-port` and verify the binary-port error scenarios in `binary-io` still pass. Otherwise record the no-go attribution in P29
- [ ] 10.3 Apply any fix that task 1.2 admitted for #270 or #255. Verify it changes no IR on the self-compile (byte-identical bootstrap modules) and that the issue's reproduction scales as the fix predicts. Mark this task done with "not admitted" if 1.2 rejected both
- [ ] 10.4 Skip `rd-resolve` in `rd-finish` when the read defined no datum label, so reading a datum without labels is linear in its size (found measuring P18; see `measurements.md`, "Open scope"). Verify `test/cyclic-datum-tests.sh` and the reader suites pass under Chez, and that Emit-hosted P18 times grow linearly after regeneration

## 11. Regeneration and integrated validation

- [ ] 11.1 Run `bash tools/gen-scheme-base.sh`, confirm `lib/scheme/{file,read,load}.sld` reference no new primitive, then run `make regen` until `tools/regen.sh` reports a fixed point (iteration 2 is expected). Verify `python3 tools/source-fingerprint.py --status` reports current source
- [ ] 11.2 Refresh `test/module-scaffold-baseline.sha256` under that script's before/after protocol, explaining the IR delta (static literals, freeze calls, optional entries). Verify the scaffold baseline check passes
- [ ] 11.3 Run `bash tools/test.sh full`, the classified reference suites, `bash tools/test.sh source`, `test/hot-path-tests.sh` with gc-stress, and the REPL and `load` suites. Verify all pass, or that each failure is triaged to a commit and fixed before continuing. Rerun only the affected suites with `--suite ID` after a non-compiler fix, and rerun regeneration after any compiler-source fix

## 12. Measurements, documentation, and release metadata

- [ ] 12.1 Re-run every task 1.1 benchmark on the regenerated tree and record the after samples beside the baselines in `measurements.md`. Update `docs/PERFORMANCE.md` P12, P14, P18, P26, P28, P29, and P34 with status, numbers, and the change name. Verify each claimed improvement exceeds its recorded noise, and that any miss is written up as one
- [ ] 12.2 Update `docs/return-values.md` (literal mutation moves from unspecified to reported) and any guide that tells users literals may be mutated. Verify `grep -rn "mutat" docs/` shows no stale claim
- [ ] 12.3 Bump `VERSION` to 0.23.0 and add the `CHANGELOG.md` section, with a breaking-change migration note (copy before mutating a literal; identical literals may be `eq?`) and one line per fixed issue. Verify `tools/release-handoff.sh preflight immutable-literals-and-hot-path-sweep` passes its version, changelog, and task stages
- [ ] 12.4 Update each issue: closing references for fully fixed issues (#265, #261, #254, #259, #269, #263, #248, #212, and #258 if fixed or closed as a measured no-go), and a comment on #253 (and on #270 or #255 if not admitted) stating the remaining scope. Verify the PR body uses `Fixes #N` only for fully resolved issues

## Workflow follow-up

- Finish the change with the `emit-finish-change` skill: semantic spec sync, archive, and `tools/release-handoff.sh pr` into one pull request.
- Merging the reviewed pull request releases 0.23.0; follow it with `tools/release-handoff.sh follow`.
