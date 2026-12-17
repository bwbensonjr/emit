# runtime-allocation Specification

## Purpose

Defines how the runtime allocates heap objects for Scheme code: the inline small-object fast
path, the single-mutator condition that path relies on, and what keeps those objects visible to
the garbage collector.

## Requirements

### Requirement: Small objects are allocated without a call into the collector library

Allocation of a pair, a box, a closure record, or a flonum SHALL take an inline fast path that
completes without calling the garbage collector's library whenever a free object of that size is
already available to the runtime. The collector's library SHALL be called only to refill that
supply or to allocate objects too large for it.

#### Scenario: A pair allocation in a delivered executable makes no library call

- **WHEN** a program is delivered through `emit build` and its executable is disassembled
- **THEN** the body of `rt_cons`, as inlined into Scheme code, contains no call to a
  `GC_malloc` entry point on its fast path, only on the refill path

#### Scenario: Allocation-heavy programs produce the same results

- **WHEN** the `alloc`, `nqueens`, and `flo` performance fixtures run as delivered executables
- **THEN** each prints its expected output byte for byte

### Requirement: Allocated objects stay visible to the collector

Every object the fast path hands out SHALL be traced in full by the collector, including its
last word, and every pointer-holding object it holds in reserve SHALL be reachable from memory
the collector scans, so that no live object is reclaimed.

#### Scenario: Results survive many collections

- **WHEN** a program allocates enough to force many collections on a small heap while keeping a
  long list live and checking every element after each round
- **THEN** every element is intact and the program's output matches its expected output

### Requirement: Pointer-free objects are allocated and reserved as pointer-free

Objects that hold no pointers (flonums) SHALL be allocated as pointer-free, so that their bits
are never treated as references. A reserve of pointer-free objects, which the collector cannot
trace, SHALL be released at the start of every collection, so that no reserved object is
handed out twice.

#### Scenario: Reserved pointer-free objects are not handed out twice

- **WHEN** a program keeps many flonums live while allocating enough to force many collections
- **THEN** every kept flonum keeps its value, because no pointer-free object the runtime held
  in reserve across a collection is reclaimed and reused

#### Scenario: A flonum's bits do not retain other objects

- **WHEN** a flonum whose bit pattern equals the address of an otherwise unreachable object is
  kept live
- **THEN** the flonum is allocated in pointer-free memory, which the collector does not scan

### Requirement: Only one thread runs Scheme code and the runtime at a time

The runtime's allocation fast path is unsynchronized. Every execution path SHALL therefore run
Scheme code and call the runtime from at most one thread at a time. A host that moves Scheme
execution to another thread SHALL wait for that thread before calling the runtime again.

#### Scenario: The big-stack thread is the only mutator while it runs

- **WHEN** `emit run`, `emit repl`, or a delivered executable runs Scheme code on its large-stack
  thread
- **THEN** the starting thread makes no runtime call until that thread has finished
