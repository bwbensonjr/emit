# Design

## Context

The existing catalog combines long-lived measurements, sequencing decisions, and a live status table. Some entries cover multiple independent costs or retain evidence from work already shipped. The contributor instructions accessed through `AGENTS.md` and `CLAUDE.md` share the same underlying file.

## Goals / Non-Goals

**Goals**

- Account for every existing P entry and give each actionable remainder an issue URL.
- Preserve stable anchors for references from source, documentation, and archived specifications.

**Non-Goals**

- Implementing the optimizations identified during migration.
- Recreating historical issue records for completed work.

## Decisions

### Triage by remaining work

Read each entry's outcome alongside current source and relevant OpenSpec changes. Search open and closed GitHub issues by symptom, component, and P identifier. Record the disposition and evidence for every entry in the change's review record. An entry can yield multiple issues when its remaining parts can be fixed independently. Multiple entries can link to one issue when they describe the same remaining cost. A finding with incomplete measurements can become an investigation issue if it still merits attention.

Use P34 to verify that a completed table row can have a residual concern. Isolate literal string rebuilding and its mutation semantics from the shipped flonum and symbol changes. Review P11's recorded trade-off before deciding whether to reopen that decision. Check P23, P24, P25, and P28 against subsequent work so their original descriptions do not become the scope of a new issue by default.

### Put status in GitHub and evidence in the repository

Use one `performance` label for discovery, including memory and size work. Reuse equivalent issues and add missing links or evidence. Write concise reports with the symptom, affected execution or compilation path, available reproducer, baseline and provenance, suspected cause, and remaining question or fix sketch. Identify historical or missing measurements explicitly. Link to the existing anchor for detailed evidence and to related issues where sequencing matters.

Replace the live table with a link to the filtered open issue list. Keep P headings and deep links, as well as historical sequencing and shared benchmark reports. Preserve durable reasons for declining work or choosing an approach. Maintain current dependencies and closure state through the corresponding issues.

### Carry issue references through OpenSpec and pull requests

Link relevant issues when proposing an OpenSpec change and reference the change from the issue. Use a closing reference on a pull request that resolves the issue's scope, following the repo's existing `Fixes #N` convention. For partial work, link the pull request and update the open issue with the residual scope. Keep the evaluation skill anchored to the shared guide.

## Risks / Trade-offs

- **Duplicate issues after an interrupted migration.** Record issue URLs as they are obtained and check the tracker again before retrying an uncertain creation.
- **Stale facts in historical baselines.** Preserve the original evidence and its date. Identify an unverified value in the issue and scope remeasurement to cases where it affects the next decision.
- **A broken link during cutover.** Use existing anchors for issue backlinks so they resolve before the documentation lands. Verify those anchors and the label filter after drafting the documentation changes.

## Migration Plan

1. Reconcile the catalog and the issue tracker, capturing the disposition of each P entry.
2. Create or reuse the label and issues, and record verified issue URLs.
3. Replace the live status table and update the contributor instructions, evaluation guide, and documentation indexes together.
4. Check traceability in both directions before finishing the change. If filing stops midway, retain valid issues and the existing documentation until the issue mapping can be completed.
