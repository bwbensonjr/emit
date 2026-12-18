# Tasks

## 1. Triage the catalog

- [x] 1.1 Confirm the `bwbensonjr` account with `gh auth status` and verify read access to issues and labels in `bwbensonjr/emit`.
- [x] 1.2 Review P1 through P37 against their outcome notes, relevant current source and OpenSpec changes, and open and closed GitHub issues. Record a disposition for every P identifier in the change's review record, with evidence for resolved, superseded, or declined entries and the exact residual scope for actionable entries. Check the mixed and deferred examples in the design explicitly.

## 2. Reconcile and file GitHub issues

- [x] 2.1 Reuse or create the `performance` label and confirm it is available in the target repository.
- [x] 2.2 Reuse matching issues or file one per distinct actionable scope. Include the symptom, available reproduction and baseline, uncertainty, next step, and backlinks to the relevant P entries and evidence. Verify the open issue URL and label for every actionable disposition. Record URLs as issues are filed so the work can resume without duplicates.

## 3. Update the documentation and process

- [x] 3.1 Convert `docs/PERFORMANCE.md` to an evidence and design record. Replace its live status table and maintenance rules with the filtered issue link and per-entry migration links or dispositions. Compare the original P headings, design notes, and benchmark evidence with the updated document to verify they survived the cutover.
- [x] 3.2 Update `CLAUDE.md` through the existing `AGENTS.md` symlink relationship, `docs/PERFORMANCE-EVALUATION.md`, `docs/DESIGN-PRINCIPLES.md`, `docs/README.md`, and affected references in `docs/PROJECTS.md` and `docs/COMPLEXITY.md`. Check that the shared guidance covers discovery and filing, OpenSpec links, and partial and complete fixes. Verify that the evaluation skill still points to that guidance and that historical source and documentation references still resolve.

## 4. Verify the cutover

- [x] 4.1 Reconcile the P-entry review record against the filtered open issue list and migrated documents. Verify both directions of each link, confirm no actionable scope is orphaned or duplicated, and search contributor-facing docs for instructions that still direct new debt to the old backlog. Run strict OpenSpec validation and `git diff --check`.

## Workflow follow-up

- Finish with the `emit-finish-change` skill to sync and archive the change and prepare its pull request. Apply the repository's trivial-change versioning rule.
