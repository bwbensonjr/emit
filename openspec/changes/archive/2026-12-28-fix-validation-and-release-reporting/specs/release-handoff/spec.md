# Release Handoff Delta

## MODIFIED Requirements

### Requirement: Reports distinguish the release lifecycle stages

Handoff and follow reports SHALL use the stages implementation complete, ready for review, merged,
tagged, source published, and channel available, where channel available is reported per channel.
A channel SHALL be reported available only when its published pointer names the release.

The final `follow` summary SHALL reflect the stage outcomes.

#### Scenario: The tap pull request has not merged

- **WHEN** the source release is published and the Homebrew promotion pull request is open
- **THEN** the report shows source published and Homebrew pending, and does not report a Homebrew release

#### Scenario: The tap formula lands

- **WHEN** the tap's `main` formula names the release archive and checksum
- **THEN** the report shows Homebrew available for that version

#### Scenario: A merge leaves VERSION unchanged

- **WHEN** `follow` observes a merged commit whose `VERSION` matches its first parent's `VERSION`
- **THEN** it exits successfully and marks tagging, source publication, and every channel as skipped on stdout
- **AND** the release and channel identity fields are empty
- **AND** its final stderr summary says the merge produced no release

#### Scenario: A versioned release reaches every channel

- **WHEN** `follow` confirms the source release and availability on every channel
- **THEN** it exits successfully and its final stderr summary reports publication and channel availability
