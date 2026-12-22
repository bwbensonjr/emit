# Spec Delta

## ADDED Requirements

### Requirement: JIT code runs as fast under the default memory policy as under page memory

Code that `emit run` and `emit repl` compile SHALL run as fast under the default JIT memory policy as under `EMIT_JIT_MEMORY=pages`: the median wall time of a workload SHALL be within 2% of its median under `pages`, over alternating runs of the same binary. Meeting this SHALL NOT give up the per-form memory bound that `interactive-repl` requires.

#### Scenario: The reader corpus runs at page-memory speed

- **WHEN** `emit run -O2` reads the 200,000-token reader corpus from standard input with `read-all-from-string`, over ten alternating pairs with and without `EMIT_JIT_MEMORY=pages`
- **THEN** the default policy's median is within 2% of the `pages` median

#### Scenario: String processing runs at page-memory speed

- **WHEN** `emit run -O2` runs the `str` hot-path fixture over ten alternating pairs with and without `EMIT_JIT_MEMORY=pages`
- **THEN** the default policy's median is within 2% of the `pages` median, and both print the expected output

#### Scenario: The REPL memory bound still holds

- **WHEN** the definition and expression sessions of the `interactive-repl` memory requirement are measured after this requirement is met
- **THEN** they stay within 8 KB per definition and 4 KB per expression
