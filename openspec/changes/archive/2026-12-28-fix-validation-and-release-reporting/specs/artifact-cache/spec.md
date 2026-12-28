# Artifact Cache Delta

## ADDED Requirements

### Requirement: Writable artifact retention has a size budget

Emit SHALL apply a best-effort 256 MiB budget across recognized portable and native artifacts in the writable cache. It SHALL account for at least 4 KiB per cache file, remove the oldest stored entry groups under pressure, and constrain growth during long-running writes. Eviction SHALL preserve shared and explicit artifacts, unrelated files, and in-progress publications by cooperating writers.

#### Scenario: Multiple installations fit in the writable cache

- **WHEN** two compiler identities populate the same writable cache below the budget
- **THEN** each can reuse its own entries on a subsequent invocation

#### Scenario: A write exceeds the budget

- **WHEN** a writable-cache publication leaves recognized artifacts over budget
- **THEN** maintenance removes older groups of entry files until the cache fits or eviction cannot make further progress
- **AND** verbose stderr reports the directory and the files and bytes reclaimed

#### Scenario: Maintenance overlaps a cache lookup or publication

- **WHEN** commands share a writable cache while maintenance runs
- **THEN** lookups yield a valid hit or use the ordinary fallback
- **AND** maintenance does not delete files mid-publication for another cooperating writer
- **AND** command results are independent of whether maintenance succeeds
