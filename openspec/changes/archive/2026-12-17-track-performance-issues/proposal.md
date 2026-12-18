# Proposal

## Why

Emit tracks performance debt alongside benchmark evidence and design history in `docs/PERFORMANCE.md`. The status table can obscure partially resolved work, and the split between the document and GitHub makes it harder to find and triage outstanding issues in one place.

## What Changes

- Triage the performance backlog against the current tree, completed OpenSpec changes, and existing GitHub issues. Identify the remaining scope of partially resolved entries and record why historical, superseded, or declined work stays out of the active queue.
- File or reuse labeled GitHub issues for actionable speed, memory, binary-size, and related resource or build-time work. Link existing entries and issues in both directions where applicable.
- Make GitHub Issues the source of truth for open performance work. Retire the manually maintained backlog status table and preserve the existing section anchors, measurements, and design rationale.
- Update contributor guidance to cover filing, starting an OpenSpec change, and closing issues when the tracked scope is resolved.

## Capabilities

### New Capabilities

### Modified Capabilities

- `performance-evaluation` gains a shared workflow for tracking follow-up work and linking it to evaluation evidence.

## Impact

The change updates the GitHub issue tracker for `bwbensonjr/emit`, contributor instructions, and performance documentation. It is a documentation and process change under the repository's trivial-change versioning rule.
