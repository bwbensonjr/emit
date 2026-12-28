# Design

## Context

The Source Compatibility policy job calls `tools/ci-reuse.py` before uploading its plan. The script uses the obsolete loader first for `ci-policy.py` at startup and again for `test-classify.py` in dry-run mode. Four regression scripts use the same API, some inside individual test cases.

`follow_once` already emits `stage=tagged status=skipped` and blank publication identities when `VERSION` matches the first parent. Both that outcome and a complete publication return zero. `follow` currently uses exit status alone to select its stderr summary.

The writable artifact tiers use a flat directory of independently published files. Portable and native readers already have miss paths when files disappear. Installations can share a user cache, and each compiler identity has its own entries.

## Goals

- Keep CI planning and the affected fixtures runnable on the two Python versions from the issue report.
- Keep stdout stage records, process status, and stderr narration consistent for the two successful `follow` outcomes.
- Bound user cache growth while preserving name resolution, command results, and compiler-specific reuse within the budget.

## Decisions

- Use `spec_from_file_location`, `module_from_spec`, and `exec_module` for the affected path imports, following `tools/test-runner.py`. The explicit paths continue to support hyphenated filenames and invocations from other directories. The existing workflow step can still invoke `tools/ci-reuse.py` directly.
- For a successful `follow`, select the summary using the anchored `stage=tagged status=skipped` record in the report already captured from `follow_once`. That record gives the parent command the release outcome without a second git lookup or a new status code. Emit the summary through `say` so it follows `EMIT_VERBOSITY` and stays on stderr.
- Use the current fixture job for ongoing coverage and run the affected Python checks under 3.13 and 3.15 during implementation. The shell fixture already models both success outcomes with temporary repositories and mocked `gh`.
- Account for recognized regular cache files from every supported filename generation, charging the larger of logical bytes and 4 KiB per file. Evict whole groups by newest member modification time, oldest group first. Using publication time avoids writes on cache hits. Apply the 256 MiB budget after commands that write to the user cache and check during longer commands after each 16 MiB of writes. Skip shared preparation and exclude a user cache path that resolves to the shared tier.
- Match cache filenames by their fields and count bytes in an allocation-free directory pass. Collect and sort groups only when accounting shows they exceed the budget. After a normal command return, check the budget on the compiler thread before teardown. Scheme `exit` uses the existing process-exit callback.
- Use a shared advisory lock on the cache directory while a writer publishes a group and an exclusive lock while pruning. Readers can finish with the files they have already read or take the existing fallback. Older writers and manual cache removal do not participate in the lock, so recheck candidates before deletion and tolerate races. Allow one day for interrupted temporary writes to age out.

## Risks / Trade-offs

- A help-only smoke test misses the second dynamic import used for `--dry-run`. Exercise both the supplied-plan and dry-run command paths along with all four affected suites.
- Changing shell status or report fields would affect callers that consume `follow` programmatically. Pin both successful exit codes and the unchanged-version stage records and empty identities alongside the stderr assertions.
- A disk budget can trade reuse for space under sustained pressure. Measure portable and native growth with real artifacts, and use sparse files in the checked-in pressure fixture to keep CI coverage inexpensive.
