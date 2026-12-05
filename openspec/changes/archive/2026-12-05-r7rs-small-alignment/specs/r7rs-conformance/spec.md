# Spec Delta

## ADDED Requirements

### Requirement: A conformance ledger classifies every R7RS-small name

The repository SHALL keep a conformance ledger in `docs/MODULES.md` that lists every library in
R7RS-small §7.3. For each library it SHALL record the names Emit does not bind and every deliberate
deviation, each with a cited rationale. Every listed name SHALL be bound by the library R7RS assigns
it to, or recorded as a deliberate deviation. No name SHALL be left unclassified.

#### Scenario: Every R7RS name is bound or a recorded deviation

- **WHEN** a check enumerates the §7.3 export lists and probes each name through `emit run`
- **THEN** every name is bound in its R7RS library, or appears in the ledger's deviation table with a citation

#### Scenario: A newly missing name fails the check

- **WHEN** a change removes a binding that R7RS assigns to a library, and the ledger does not record the removal
- **THEN** the default (Chez-free) suite fails, naming the library and the name

### Requirement: No exclusion is left unscheduled

After this change, every row of the exclusion manifest SHALL be `deliberate:<ref>`, `issue-NN`, or
`blocked-by` a row with one of those reasons. The `unimplemented` reason SHALL NOT appear. A reason
that names a blocking issue SHALL name an open one, and validation SHALL report any row whose cited
issue is closed.

#### Scenario: No unimplemented rows remain

- **WHEN** the exclusion manifest is validated after this change
- **THEN** no row carries the `unimplemented` reason

#### Scenario: A row citing a closed issue is reported

- **WHEN** the manifest contains `issue-79` and issue #79 is closed
- **THEN** the validation tooling reports that row as stale, without requiring network access in the default suite
