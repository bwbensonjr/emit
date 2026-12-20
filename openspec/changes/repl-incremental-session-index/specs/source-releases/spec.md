# Spec Delta

## ADDED Requirements

### Requirement: Release version checks do not depend on pipe timing

The release version checks SHALL give the same answer for the same commit every time, whatever
the size of the input they read and however the system schedules their processes. These are the
tag check that the policy job, the tagging plan and the handoff preflight run, and the handoff's
archive check. A check SHALL fail only for the reason it names.

#### Scenario: A large changelog with the section first passes every time

- **WHEN** the tag check runs repeatedly against a commit whose `CHANGELOG.md` is larger than a
  pipe buffer and whose newest section is the version being checked
- **THEN** every run accepts the commit

#### Scenario: A missing section still fails

- **WHEN** the tag check runs against a commit whose `CHANGELOG.md` has no nonempty section for
  its `VERSION`
- **THEN** it fails with the diagnostic naming the missing changelog section, as before

#### Scenario: The archive check answers from the whole listing

- **WHEN** the handoff checks whether a change is archived in a commit whose archive directory
  listing is larger than a pipe buffer and the change's archive entry appears early in it
- **THEN** the change is reported as archived every time
