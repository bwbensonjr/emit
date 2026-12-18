# Performance backlog triage

Reviewed the catalog against Emit 0.21.2 at `121ff8c`, related archive outcomes, and GitHub's open and closed issues. Issue links identify the work retained after triage. The recorded timings remain historical baselines.

| Entry | Disposition and evidence |
| --- | --- |
| P1 | Resolved by `aot-release-profile`. The AOT release profile drops unreachable library bindings. P8 and P10 cover the later shipping paths. |
| P2 | Resolved by `immediate-characters`. Characters use an immediate tag. |
| P3 | Resolved by `baked-set-artifact-cache` and `chez-free-unit-pipeline`. `native-library-object-cache` and `prebuilt-shared-stdlib-cache` cover native reuse; #148 is closed. See P23 for the remaining table cost. |
| P4 | Resolved by `codepoint-string-indexing`. Indexing uses the implemented sparse offsets. |
| P5 | Resolved by `inline-fixnum-arith-and-self-calls` and `cross-unit-direct-calls`, with the overflow follow-up recorded in the catalog. |
| P6 | Resolved by `simplify-known-calls` and the subsequent known-call lowering. The shipped pass folds constants and simplifies known calls. |
| P7 | Resolved as a compiler follow-on to P6. Storage decisions distinguish mutable bindings before closure lowering. |
| P8 | Resolved by `chez-free-unit-pipeline`. #112 covered stale documentation after the fix. |
| P9 | Resolved by `cross-unit-variadic-direct-calls` and `variadic-min-arity-fast-entry`. Above-minimum calls are a separate case under P26. |
| P10 | Resolved by `import-dag-tree-shaking`. #133 covered stale documentation after the fix. |
| P11 | Declined. The historical 0.16-second front-end saving did not justify the shipped-artifact contract change. The record retains the local-cache option if the cost becomes material. |
| P12 | [#263](https://github.com/bwbensonjr/emit/issues/263) keeps the JIT reader-specific classifier cost. Per-module optimization shipped in P13, with essentially unchanged reader time. |
| P13 | Resolved by `jit-dev-optimization-profile`. Its per-module optimization behavior and measurements are preserved. |
| P14 | [#253](https://github.com/bwbensonjr/emit/issues/253) tracks repeated aggregate construction and the large Unicode-table case in P23. `encode-const*` still builds runtime aggregates. |
| P15 | Measured and accepted in `checked-indexed-access`. The recorded results warrant no follow-up. |
| P16 | Measured and accepted in `checked-primitive-arguments`. Preserve the timing and size trade-off. The historical record explicitly deferred follow-up unless size pressure justifies it. |
| P17 | [#256](https://github.com/bwbensonjr/emit/issues/256) covers the writable user cache. The shared installation cache already replaces its contents on preparation. |
| P18 | [#261](https://github.com/bwbensonjr/emit/issues/261) scopes the remaining host-neutral identity lookup. `eq-keyed-hash-tables` supplied one host's prerequisite and `const-memo-ref` still calls `assq`. |
| P19 | Resolved. `rt_intern` switched to a hash set. |
| P20 | Resolved. The runtime writes same-width replacements in place. |
| P21 | Resolved by `buffer-backed-string-ports`. #113 fixed a subsequent slot-growth defect. P22 covers retained storage. |
| P22 | [#262](https://github.com/bwbensonjr/emit/issues/262) covers output bytes rooted through `port_slots`, while preserving get-after-close behavior. |
| P23 | Deferred initialization and native caching shipped; #101 and #148 are closed. [#253](https://github.com/bwbensonjr/emit/issues/253) tracks the independent cold cost of materializing the Unicode table. |
| P24 | [#267](https://github.com/bwbensonjr/emit/issues/267) covers per-suite setup CPU. [#266](https://github.com/bwbensonjr/emit/issues/266) covers possible cold producer overlap across independent workflows. `streamline-build-and-test` and `reuse-validation-by-tree` cover shipped scheduling and proof reuse. |
| P25 | [#260](https://github.com/bwbensonjr/emit/issues/260) investigates Emit's contribution to tensor traversal and retained renderer code using the upstream fixtures. `improve-writer-performance` already addressed generic outermost traversal; deeper callback pooling stays in the record contingent on a representative workload. |
| P26 | [#259](https://github.com/bwbensonjr/emit/issues/259) covers the one-element rest list for explicit input ports. #214 fixed the R7RS optional-argument behavior. |
| P27 | [#264](https://github.com/bwbensonjr/emit/issues/264) covers overflow allocation in the pinned library ABI. #215 fixed the definition limit and #246 fixed the separate RISC-V cross-module correctness failure. |
| P28 | [#255](https://github.com/bwbensonjr/emit/issues/255) follows the residual large-body scaling. [#254](https://github.com/bwbensonjr/emit/issues/254) follows the independent user-level append cost. The emitter join shipped in `remove-hot-path-overheads`; #227 fixed false expansion-depth failures. |
| P29 | [#258](https://github.com/bwbensonjr/emit/issues/258) follows the measured size increase and rechecks attribution on the current compiler. The binary port distinction remains in the prelude. |
| P30 | Resolved by `remove-hot-path-overheads` D1 and the clang 23 target tuning follow-up in `f7d216e`. |
| P31 | Resolved by `remove-hot-path-overheads` D2. Escape frames use the shared jump-buffer policy. |
| P32 | Resolved by `remove-hot-path-overheads` D6. Variadic primitive adapters avoid the former hot-path allocation. |
| P33 | Resolved by `remove-hot-path-overheads` D4. Capture-free closures are emitted as static globals. |
| P34 | Flonums and symbols resolved by `remove-hot-path-overheads` D5. [#265](https://github.com/bwbensonjr/emit/issues/265) tracks string copies and their observable mutation behavior. |
| P35 | Resolved by `remove-hot-path-overheads` D3. Small allocations use runtime free lists with collection coordination. |
| P36 | Resolved by `remove-hot-path-overheads` D7. Variadic entries put their temporary positional spill on the stack. |
| P37 | [#257](https://github.com/bwbensonjr/emit/issues/257) covers boxed loop-carried values after the December hot-path fixes. |
