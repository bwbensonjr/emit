# Spec Delta

## ADDED Requirements

### Requirement: JIT startup attribution accounts for the whole command

A startup investigation SHALL reconcile end-to-end wall and process CPU differences with measured phases through guest entry and exit. It SHALL report unexplained time and verify any claimed recovery with uninstrumented binaries.

#### Scenario: Guest compilation time is unchanged

- **WHEN** `emit run -O2` slows down while guest compilation timings remain stable
- **THEN** the report separates front-end, JIT setup, baked library loading and initialization, guest work and shutdown costs
- **AND** compares packed and page-based execution under equivalent cache conditions

### Requirement: Application traversal and renderer retention are attributed independently

Reports attributing application overhead to optional renderers SHALL distinguish traversal CPU and allocation, registration, callback execution and linked code size. They SHALL identify retained symbols and their reachability and include an application-free control.

#### Scenario: A renderer is retained but never called

- **WHEN** a tensor workload registers a renderer and completes without rendering
- **THEN** the report compares equivalent traversal with registration disabled and with a separate active rendering case
- **AND** reports bytes retained through registration separately from any measured execution cost and states which component owns each finding
