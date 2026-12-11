# Tasks

## 1. Baseline the unlocated messages

- [x] 1.1 Before any source edit, capture every `rd-report` arm's message and irritants for anonymous text. Pin them in `test/read-all-tests.ss`, using one input per arm through `read-from-string`, `read-all-from-string`, `read-all-from-string-ci`, and `read` on a string port. Verify that `bash tools/test.sh units` passes against the unchanged source.
- [x] 1.2 Write the failing fixtures in `test/runtime-diagnostics-tests.sh`, one per scenario in both delta specs: program (`emit run`, `emit build`), unterminated list, token arm, imported library, `include`, `emit lib`, `load` with a stray `)`, `guard` around `load`, the program's own file port, the prompt form, the stale form line, a completed load, and a located runtime error after a load. Verify that the new cases fail and the existing ones pass on the current `build/emit`.

## 2. Pass A: prelude, partition, runtime

- [x] 2.1 In `src/prelude.scm`, give `rd-report` the `file` argument (design D1). Each arm states its stem once. `#f` builds today's `who`/index form, and a file builds `FILE:LINE:COL: read: STEM`, with LINE and COL computed from `p` on the failure path only. Update the callers (`read-from-string`, `rd-all`, `read`) to pass `#f`. Verify that `bash tools/test.sh units` passes, including the 1.1 baseline.
- [x] 2.2 Give `rd-all` the `file` argument. `read-all-from-string` and `-ci` pass `#f`. Verify with a units case that `(rd-all text #f "f.scm")` raises `f.scm:L:C: read: ...` for a stray `)` and an unterminated string, and with 1.1 that the public procedures are unchanged.
- [x] 2.3 Factor `read`'s body into `%read-port p file`, with `read` calling it with `#f`. Make `load` call `(%read-port port path)` and evaluate `(%form-location "" 0)` before each read. Make `%load-reraise` add only `load: ` when the message begins with `PATH:` (design D3, D4). Verify that units still pass.
- [x] 2.4 In `src/prelude-surface.scm`, add the `%read-port` share list (`(scheme read)` and `(scheme load)`, private), add `((scheme load) private)` to `rd-report`, `%read-error`, and `%raise-kinded`, and update the comments that name the members. Run `chez --script tools/gen-scheme-base.ss` and `bash tools/gen-scheme-base.sh`. Verify that `test/scheme-base-gen-check.sh` passes and that `lib/scheme/load.sld` uses no primitive or substrate name the seed lacks.
- [x] 2.5 In `src/runtime/runtime.c`, print the form context line only when `rt_current_form_file` is non-null and non-empty, and say why in the header comment. Verify with `make` and the runtime-diagnostics suite's existing cases.
- [x] 2.6 Finish every pass-A edit, then run `make regen` (expect convergence at iteration 2), `bash tools/test.sh source`, and `bash tools/test.sh --suite runtime-diagnostics`. Verify that the `load`, `guard`, prompt, own-port, stale-line, completed-load, and runtime-after-load fixtures from 1.2 now pass, while the `emit run`/`build`/`lib`/library/include fixtures still fail. Commit pass A on its own.

## 3. Pass A2: the (emit base) export

- [x] 3.1 Add `read-all-from-source` and `read-all-from-source-ci` to `src/prelude.scm` over `rd-all`, and to `*emit-base-procs*` and `*scheme-base-elsewhere*` in `src/prelude-surface.scm` (design D2). Regenerate the partition with both generators. Verify that `test/scheme-base-gen-check.sh` and `test/scheme-base-surface-check.sh` pass, that only `lib/emit/base.sld` changes among the generated members, and that the new `test/read-all-tests.ss` cases pass.
- [x] 3.2 Run `make regen` (pass A2), then `make`, `bash tools/test.sh units`, and `bash tools/test.sh source`. Add a `test/runtime-diagnostics-tests.sh` case that runs `read-all-from-source` from a program. Verify that it passes, and that the pass A fixtures still pass. Commit pass A2 on its own.

## 4. Pass B: compiler call sites

- [x] 4.1 Add `(read-source-forms text)` to `src/core.ss`, calling `(read-all-from-source text (source-location-file))`. Use it at the file-reading sites: `compile-program-text`, `repl-source-imports*`, `repl-load-library-text`, `repl-library-identity`, and `repl-library-exports-text` in `src/repl-core.ss`, and the user-source reads of the batch entries in `src/core.ss`, which have no source home and stay unlocated. Leave the prompt, manifest, and artifact-metadata reads on `read-all-from-string`, and note why at the helper (design D2). Verify by inspection that the host sets the source home before modes 4, 7, 11, 12, and 18 (`src/emit.cpp`).
- [x] 4.2 In `src/include-reader.ss`, read included text with `read-all-from-source` or `-ci`, using the resolved path. Verify that the `include` fixture names the included file.
- [x] 4.3 In `src/compile.ss`, and in the Chez-hosted unit tests that supply their own reader stand-ins (`test/artifact-cache-core-tests.ss`, `test/baked-library-source-tests.ss`, `test/repl-import-bindings-tests.ss`), add Chez shims for the two exports that ignore `file`. Verify that `chez --libdirs src --script src/compile.ss` compiles and runs a test program, and that `bash tools/test.sh units` passes.
- [x] 4.4 Run `make regen`, then `bash tools/test.sh full`, `bash tools/test.sh units`, the classified reference suites, and `bash tools/test.sh source`. Verify that every 1.2 fixture passes, that `emit run` and `emit build` stderr match byte for byte on the program fixture, and that the advent-of-code day-06 stray `)` reports `day-06.scm:204:` from both `emit run` and `load`. Refresh `test/module-scaffold-baseline.sha256` per its header protocol only if emitted IR moved, and explain the delta.

## 5. Documentation and release

- [x] 5.1 In `docs/PROJECTS.md`, under "When a program fails", add a paragraph on syntax errors: the `FILE:LINE:COL: read:` shape, that it holds for `emit run`/`build`/`lib`, libraries, includes, and `load`, and that a read error has no "while evaluating" line. List the two new exports in `docs/MODULES.md`. Verify that the documented example matches the fixture output.
- [ ] 5.2 Bump `VERSION` to `0.21.0` (minor: the new exports) and add a `CHANGELOG.md` section describing the located read errors, the new exports, the unchanged anonymous-text messages, and the stale-line fix (`Fixes #241`). Verify that `release-handoff.sh preflight` accepts the version and changelog pair.
- [x] 5.3 Run `make format-check` on the touched Scheme sources. Verify that it is clean, and that any reformat was made before the pass it belongs to, never interleaved with a regen.

## Workflow follow-up

- Finish with the `emit-finish-change` skill: sync the specs, archive, and open the pull request referencing `Fixes #241`.
