# Proposal

## Why

Short `emit run` programs still pay a startup penalty after the packed JIT placement fix. Quoted pairs and Unicode tables still generate constructor work, and the cost of Malt's record-backed tensors remains unattributed. Measuring each independently lets us fix the costs Emit controls without trading away memory savings or Scheme semantics.

## What Changes

- [#295](https://github.com/bwbensonjr/emit/issues/295): Account for the remaining hello-world startup delay and remove the measured excess work. Preserve packed execution speed, REPL memory savings and the `pages` control.
- [#260](https://github.com/bwbensonjr/emit/issues/260): Separate tensor traversal CPU and allocation from renderer retention on pinned Malt workloads. Fix demonstrated Emit overhead and route package-specific findings upstream with evidence.
- [#253](https://github.com/bwbensonjr/emit/issues/253): Reuse quoted pair graphs in standalone programs, `emit run` programs, and loaded libraries whose lifetimes already have an owner. Incremental REPL forms keep their existing literal construction and redefinition behavior. Generate static numeric Unicode tables for both character libraries and measure construction, IR size and first import separately.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `aot-codegen`: Bound repeated construction of quoted pair graphs for program- and library-owned sites, and tie JIT cache roots to those owners.
- `character-library`: Keep case mappings and category ranges in static data without per-entry initialization.
- `performance-evaluation`: Require startup phase accounting and separate evidence for traversal and retained renderer code.

## Impact

Targets `src/emit.cpp`, `src/emit.ss`, the runtime, the Unicode generator and character libraries. Additional optimizer work depends on attribution. Compiler changes require bootstrap regeneration. Malt is an external benchmark dependency only. REPL binding semantics stay as specified; [#306](https://github.com/bwbensonjr/emit/issues/306) tracks a separate evaluation.
