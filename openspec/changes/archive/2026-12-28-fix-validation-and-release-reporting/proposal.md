# Proposal

## Why

Source Compatibility can stop before choosing validation jobs on Python 3.15, and `release-handoff.sh follow` falsely claims publication after an unchanged-`VERSION` merge. The per-user artifact cache also grows across compiler rebuilds and distinct compilation inputs. Fixing all three in one change gives them one required CI run and one patch release.

## What Changes

- Fix the CI proof-reuse entry point and affected policy fixtures on Python 3.15 while retaining Python 3.13 coverage. This comes first because the import failure can prevent required validation from running. [Issue #301](https://github.com/bwbensonjr/emit/issues/301)
- Make `release-handoff.sh follow` report that an unchanged-`VERSION` merge produced no release. The existing successful exit and skipped stage records let callers distinguish this outcome without parsing the summary. [Issue #303](https://github.com/bwbensonjr/emit/issues/303)
- Bound the writable artifact cache to a best-effort 256 MiB budget across portable and native entries. Evict the oldest stored groups under pressure and report the files and bytes reclaimed. [Issue #256](https://github.com/bwbensonjr/emit/issues/256)

## Capabilities

### New Capabilities

### Modified Capabilities

- `development-validation` covers interpreter compatibility for proof reuse and its lightweight regression checks.
- `release-handoff` covers the successful no-release outcome in stage records and narration.
- `artifact-cache` covers bounded writable storage and transparent eviction.

## Impact

The workflow fixes extend existing lightweight fixtures. The cache fix touches the native host and extends existing artifact-cache coverage with pressure and concurrent access cases. The implementation takes one patch bump and shares required CI validation across all three fixes.

## Other Open Issues

- Remeasure the remaining Unicode and quoted-pair costs after the aggregate-literal improvements that already shipped. [Issue #253](https://github.com/bwbensonjr/emit/issues/253)
- The packed-JIT throughput regression already has a shipped fix. The remaining startup cost needs attribution, as do Malt's CPU and binary-size increases. [Issue #295](https://github.com/bwbensonjr/emit/issues/295), [issue #260](https://github.com/bwbensonjr/emit/issues/260)
- Exported macro diagnostics fail safely today and need a binding-aware design to avoid rejecting valid templates. The `define-library` diagnostic has shipped and the open question is whether the REPL should accept library definitions. [Issue #56](https://github.com/bwbensonjr/emit/issues/56), [issue #49](https://github.com/bwbensonjr/emit/issues/49)
- Bignums and exact rationals require numeric representation work. REPL disassembly is a separate feature that needs reliable function bounds. [Issue #27](https://github.com/bwbensonjr/emit/issues/27), [issue #111](https://github.com/bwbensonjr/emit/issues/111)
