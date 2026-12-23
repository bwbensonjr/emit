# Design

## Context

See `proposal.md` for why. This section records the current state of each of the four areas, as read and measured for this proposal on 2026-12-21 with 0.25.0.

**Global assignment (#291).** In a library unit, or in a REPL form, the emitter lowers both `define` and `set!` of a top-level name to `global-set!`. `src/emit.ss` (`ev`, the `global-set!` arm) emits `%t = call i64 @rt_root(i64 v)` and then stores `%t` into the global's LLVM slot. `rt_root` (`src/runtime/runtime.c`, "Persistent-global root set") appends `v` to a `GC_MALLOC_UNCOLLECTABLE` table that only grows. It exists because JIT memory is not scanned by the collector (`repl-memory-and-streaming-file-ports` design, Context). Its comment says superseded values stay rooted, "bounded by the number of top-level assignments in a session, which is negligible". That holds for `define`, but not for a library procedure that assigns a global each time it runs. Probes on 0.25.0, live heap from `GC_PRINT_STATS`:

| loop, 1,000,000 iterations | live heap |
|---|---:|
| `(read-char (open-input-string "12345"))` | 12 KiB |
| `(read (open-input-string "   "))`, no datum read | 16,395 KiB |
| `(read-from-string "1")` | 8,201 KiB |
| `(rd-set-more! #f)` via `(emit internal)` | 4,102 KiB |
| `(set-g! #f)`, a two-line user library's exported setter | 4,102 KiB |
| the same setter defined in the program itself | 11 KiB |

The live heap doubles with the iteration count. `%read-port` calls `rd-set-more!` twice per read, and `read-from-string` once. Batch compilation turns a program's own globals into locals, so only library and REPL globals are affected. One artifact serves both the REPL and `emit build`, so the AOT executable leaks too, even though its data segment is scanned anyway.

**Binary output file ports (#290).** `open-binary-output-file` (`src/prelude.scm`) truncates the file through `%write-file-bytes`, then makes a binary port record. Slot 2 holds a bytevector buffer that doubles, slot 3 the fill count, and slot 4 the path. `%flush-binary-file` calls `rt_write_file_bytes`, which reopens the path with `fopen(..., "wb")` and rewrites the whole buffer. A binary port keeps slot 0 `#f`, so the runtime refuses a textual write to it. A textual output file port instead holds a handle in slot 0 into the runtime port table (`port_slot`, `port_alloc_slot`, `rt_port_open_output_file`). Its sink is a libc `FILE`, its table entry stays strong until close, and libc flushes it at `exit`. `rt_process_exit` calls `fflush(NULL)` before `exit`, an uncaught error calls `exit(1)`, and `emergency-exit` calls `_Exit`.

**Trap report (#293).** `rt_trap_msg` is `char[128]`. `rt_raise` renders the whole error object into it with `err_write`. The `HDR_ERROR` arm copies the message with `err_put` and then writes the irritants. `err_full`, which reserves 5 bytes, bounds both, so a long message leaves no room and is cut. The bound also caps recursion depth and stops on cyclic irritants (#90, `host-runtime-corrections` D1). Other writers (`rt_trap`, `rt_trapf`, the arity and immutability errors) use `snprintf` with `sizeof rt_trap_msg`. The readers are `rt_report_uncaught`, `rt_report_context`, `rt_trap_deliver` (which makes the error object), and the host (`src/emit.cpp`: `!trap:` lines and library init and compiler traps). All of them treat it as one NUL-terminated string.

**JIT speed (#295).** `PackingMemoryManager` (`src/jit-memory.h`, `repl-memory-and-streaming-file-ports` D1) reserves 1 GiB of address space in four 256 MiB slots: read-only, read-write, code, and other. It places each segment at its arena's next address, aligned only to the segment's own alignment. Measured on 0.25.0 (raw samples in `docs/performance/performance-gains-results.md` on the `docs/performance-gains-0.25.0` branch, and in #295):

| `emit run -O2` | default (packed) | `EMIT_JIT_MEMORY=pages` |
|---|---:|---:|
| reader corpus | 0.194 s | 0.184 s |
| `str` | 0.884 s | 0.847 s |
| `alloc` | 0.628 s | 0.617 s |
| `fib` | 0.254 s | 0.252 s |
| hello-world | 0.084 s | 0.085 s (0.23.0: 0.080 s) |

The slowdown follows calls into the runtime. `fib` makes almost none, and `str` and the reader are dominated by them. The same programs under `emit build` are unchanged. The hello-world delay does not depend on the memory policy.

## Goals / Non-Goals

**Goals:**

- Each fix is measured against 0.25.0 with the method in `docs/PERFORMANCE-EVALUATION.md`, and the result is recorded.
- The four task groups stay independent. #293 and #295 are runtime or host only, need no regeneration, and land first.
- Emitted IR changes only at global stores.

**Non-Goals:**

- Making JIT memory a collector root, which would remove `rt_root` altogether (see D1, alternatives).
- Freeing REPL modules, or giving memory back to the operating system.
- Buffering binary output in Scheme, or changing bytevector ports.
- Reporting write errors on textual file ports, which report none today.
- Bounding the size of written irritants by anything other than a byte budget.

## Decisions

### D1. A global store roots its value in the global's own entry, keyed by the slot's address

The `global-set!` lowering calls a new runtime entry, `rt_root_slot(ptr slot, i64 v)`, in place of `rt_root(i64 v)`, and then stores as before. The runtime keeps an open-addressed hash table from slot address to an index in the root table. The first store to a slot takes a new index, and every later store to it overwrites that index's value. The root table therefore holds one value per global ever assigned, and a replaced value becomes garbage. `rt_root` stays in the runtime unchanged, because artifacts and cached native objects compiled by 0.25.0 and earlier call it.

The table's keys are addresses of LLVM globals (JIT memory or the executable's data segment), never heap pointers, so a moving or reclaimed object cannot invalidate a key. The table is allocated uncollectable and atomic, with the values kept in the existing scanned root table, so the collector scans only the values.

Alternatives considered:

- **A companion index global per slot**, which the store passes to the runtime: O(1) with no hashing. But a REPL global is defined in one module and assigned from later ones. Each companion would need the slot's linkage and visibility in every module that declares it, plus a matching artifact change. Hashing costs a few nanoseconds per store and changes nothing about linkage.
- **Registering JIT read-write memory as collector roots**, so globals need no rooting at all. The packed arenas would be a few `GC_add_roots` calls. But `EMIT_JIT_MEMORY=pages` gives every module its own pages, and libgc's root-set limit (2,048 by default) would fail a long session. AOT globals would also still pay for a call that does nothing. This is the better end state, and it is left for a change that owns JIT memory.
- **Skipping rooting in AOT builds.** This breaks the rule that a library compiles once to one artifact for both paths.

### D2. A binary output file port writes through a runtime file sink

`open-binary-output-file` opens its file with the existing `%port-open-output-file`, which creates and truncates it and returns a handle or `#f`, and keeps the handle in slot 4 where the path was. Slot 0 stays `#f`, so textual output to a binary port is still refused. Slot 2 becomes an empty bytevector, so `get-output-bytevector` refuses the port as before. `flush-output-port` calls `%port-flush` on the handle and `close-port` calls `%port-close`. Both already exist and are the textual port's calls. The table entry stays strong, as every file port's does. So an unreachable port that was never closed keeps its `FILE` until exit, and libc flushes it then. That is what makes the exit requirement in `binary-io` hold on every execution path, the REPL and `emit run` hosts included, without any new exit hook.

`%flush-binary-file`, `%write-file-bytes` and `rt_write_file_bytes` are no longer used by binary output. `%write-file-bytes` stays as a primitive, because generated code and older artifacts may call it.

### D3. Two new primitives write bytes to a sink

`%port-write-u8 handle byte` and `%port-write-bytes handle bv start end` write to the slot's `FILE` with `putc_unlocked` and `fwrite_unlocked` (`fwrite` where the unlocked form is missing). Only one thread runs Scheme and the runtime (`runtime-allocation` spec), so the stream lock buys nothing. Each returns `#t`, or `#f` on a write error, and the prelude raises a file error naming the procedure. `write-u8` and `write-bytevector` dispatch on slot 4: a fixnum handle goes through these primitives, and anything else through the bytevector buffer as today.

Alternatives considered: a bounded Scheme-side buffer drained with one `fwrite` per 64 KiB. It needs an exit hook to keep the exit guarantee, and it adds Scheme code to the hot path for no gain over stdio's own buffer. Raw `write(2)` with no stdio buffer costs one system call per `write-u8`.

### D4. A trap report copies the message whole and gives the irritants a fixed budget

`rt_trap_msg` grows to 4,096 + 256 bytes. In the `HDR_ERROR` arm, `err_write` copies the message with up to 4,096 bytes of room. It then writes the irritants with a cap of the current offset plus 128 bytes, so the existing `err_full` check, the `...` marker, the cyclic-structure stop and the recursion bound all apply to the irritants as before. `rt_trap_deliver`'s path, which appends one irritant to a runtime trap's message, uses the same 128-byte budget. Writers that format with `snprintf` keep using `sizeof rt_trap_msg` and simply gain room. Readers need no change. The buffer stays static, because the formatter must not allocate while a trap is delivered (`host-runtime-corrections` D1).

A report whose message is short and whose irritants are long can now carry a little more irritant text than before. Any expected-output file that captured a cut report is updated, in the task that finds it.

### D5. #295 is diagnosed against declared hypotheses before the layout changes

The pattern above, where slowdown follows calls into the runtime, points first to call distance. The hypotheses are tested in this order, each with a probe that decides it:

1. **Runtime calls go through stubs from packed code.** The packed reservation is one 1 GiB `mmap` placed wherever the kernel chooses, with code at offset 512 MiB. If packed code lies outside a direct branch's reach of the host's runtime functions (±128 MiB on arm64) while page-mode code lies inside it, JITLink keeps a stub where it could have used a direct call. Probe: print the code arena's base and `&rt_cons` under both policies, and compare the `sample` profiles of `str` for stub frames. Fix: reserve with an address hint next to the host image, order the slots so code is nearest to it, and keep the small-code-model and compact-unwind constraints of the earlier D1.

   *Amended during implementation (see `measurements.md`, task 3.2).* The hypothesis held: packed code was 8.8 GiB from the host, page-mode code 3.5 MiB. But no hint can place 1 GiB near the host. The space within 128 MiB of it holds libraries, malloc zones and the collector's heap, with free gaps of tens of MiB, and Darwin honors a hint only when the range is free. The fix is therefore a chain of small reservations (regions) in place of the one 1 GiB reservation. Each region is 8 MiB, in four 2 MiB slots that keep the old order, so the compact-unwind and small-code-model constraints still hold within a region. A region is kept where the kernel places it when its code slot is within 120 MiB of a runtime function, and otherwise goes at the first honored hint near it. All of a graph's segments come from one region. A graph goes to the newest region with room, a new region is made when none has room, and a graph larger than a slot gets a region sized to it. `emit run` and `emit repl` reserve the first region before compiling, because a long compile grows the collector's heap into the nearby gaps. A region that cannot be placed in reach still works, through stubs. Alternatives considered: one hinted reservation (no room), and slots of different sizes to bring the code slot closer to the region's base (2 MiB slots already put it within reach in every measured run).
2. **Hot code alignment.** Packed code segments start at their own alignment, and page-mode segments at a page. Probe: align code segments to 64 bytes and rerun `str`. Fix: keep that alignment, which costs at most 63 bytes per module.
3. If neither closes the gap, profile cache and TLB behavior with `sample`, record what was found on #295, and do not change the layout in this change.

Acceptance is the `compiler-embedding` requirement, run with ten alternating pairs. `test/repl-memory-tests.sh` and `test/jit-memory-arena-check.cpp` must still pass, and the per-form bounds must still hold on macOS arm64 and Linux.

### D6. The startup delay is bisected across releases before anything is changed

Hello-world `emit run -O2` takes 0.080 s on 0.23.0 and 0.084 s on 0.25.0 under either memory policy. 0.23.1, 0.23.3 and 0.24.0 are built from their release tarballs the way this proposal built 0.23.0 and 0.25.0 (`make install PREFIX=...` on the same LLVM). The release where the delay appears is then profiled. A delay with a contained cause, such as stdin setup or a new initialization at startup, is fixed here. Otherwise the finding is recorded on #295, which stays open, and the pull request uses `Refs #295`.

### D7. Regeneration is staged: runtime and host first, then two compiler passes

1. **Runtime and host, no regeneration.** D4 (`src/runtime/runtime.c`) and D5 and D6 (`src/jit-memory.h`, `src/emit.cpp`), plus the runtime functions that D1 and D3 need (`rt_root_slot`, `rt_port_write_u8`, `rt_port_write_bytes`). This is plain `make` and the classified native suites.
2. **Pass A.** Register the two primitives (`src/parse.ss`, the `src/emit.ss` primitive table and declarations), and switch the `global-set!` lowering to `rt_root_slot`. Keep `lib/scheme/{base,file,read,load}.sld` seed-compatible: `git diff` of them is empty after `tools/gen-scheme-base.sh`. Run `make regen`, which should reach its fixed point at iteration 2, because the lowering changes the compiler's own output.
3. **Pass B.** Edit the prelude's binary output port (D2, D3) and its comments, all before regenerating, because the prelude is baked in verbatim. Run `tools/gen-scheme-base.sh`, then `make regen`.

Pass A has to bake the primitives before pass B uses them: during regeneration, the partition generator is a seed-run Emit program that loads `lib/scheme/file.sld` from disk.

## Risks / Trade-offs

- [Something relied on a replaced global value staying rooted] → The `interactive-repl` scenario where a captured `g10` survives redefinition, and the new `runtime-allocation` scenario, run under forced collections (`GC_FULL_FREQUENCY` or a small heap) in the REPL, `emit run` and a built executable. Any code that holds a value only through a slot it has since overwritten would be a compiler bug that this exposes. It would be fixed, not hidden.
- [Hashing adds cost to every global store] → Measure a loop of 10,000,000 `rd-set-more!` calls and the reader corpus against 0.25.0. The gate is no more than 5% slower on the store loop, and the reader corpus no slower.
- [A freed REPL module's slot address is reused for another global] → Such a failed form's module is freed, and its address may later hold a different global's slot. The old entry then roots the new slot's values, which is still correct: one entry per address, and at most one stale value until the next store.
- [A binary output port now holds a descriptor] → BREAKING, in `CHANGELOG.md`. It is the same as textual file ports, and `close-port` releases it.
- [`write-u8` is now a runtime call per byte] → Measure 10,000,000 `write-u8` calls to a file against 0.25.0. Accept up to 10% slower per byte. That is far outweighed by removing the quadratic flush and the doubled memory, and the result is recorded either way.
- [Longer reports change expected outputs] → `test/runtime-diagnostics-tests.sh` and the suites that compare stderr are searched for reports near 127 bytes, and any update is explained in its commit.
- [A JIT layout fix regresses REPL memory, or breaks compact unwind or riscv64 stubs] → D5's gates include the memory bounds and the arena check. The riscv64 Docker check (`tools/riscv64-check.sh`) runs before merge if the reservation's placement changes.

## Migration Plan

Merging releases 0.26.0 (a minor bump: new behavior and one incompatible change). Rollback is a revert of the pull request. Library artifacts in caches are keyed by compiler version, so 0.26.0 rebuilds them rather than mixing `rt_root` and `rt_root_slot` code. Even mixed code would be correct, only leakier.

## Open Questions

- Which of D5's hypotheses holds decides only the layout fix's form, not the tasks: each hypothesis has its own probe task and fix.
- Whether the startup delay is fixed here depends on D6's bisection. Either outcome is planned for.
