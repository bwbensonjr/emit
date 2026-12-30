# Proposal

## Why

Definitions typed one at a time at the prompt behave differently from the same definitions in a
file. For the program in [#306](https://github.com/bwbensonjr/emit/issues/306), `emit run`,
`emit build`, and `load` at the prompt all print `(2 2 1 2)`, as do Chez Scheme, Guile, and Racket.
Typed form by form, the prompt prints `(1 2 1 1)`: a procedure compiled before a redefinition keeps
calling the old one. This breaks dev-to-ship fidelity in the edit loop it most affects, and the
R7RS text checked in at `docs/r7rs/06-program-structure.md` describes REPL definitions as
assignments.

## What Changes

- **BREAKING**: A top-level `define` of a name the session already owns stores into that name's
  existing slot instead of allocating a new generation. Earlier compiled forms, including a
  procedure's callers and a macro's definition-site references, see the new value. A value saved
  elsewhere, as in `(define saved f)`, keeps the procedure it holds.
- A `define` of a name the session does not own, such as an imported, prelude, or primitive name,
  still creates a session binding. Earlier forms keep the imported binding, and the library's own
  slot is never written. Later redefinitions of that session binding update it in place.
- A group (a top-level `begin`, or a run of definitions that `load` compiles together) follows the
  same rule. Its redefinitions of session-owned names no longer need a copy of the previous value,
  because the slot already holds it.
- A redefinition whose initializer traps before its store leaves the previous value in place. Today
  the name reads as `0`. This fixes the redefinition half of
  [#310](https://github.com/bwbensonjr/emit/issues/310); the first-definition half stays open.
- `trace` and redefinition interact as they do in Chez: a later `define` replaces the traced value
  with an untraced one everywhere.
- Out of scope: forward references at the prompt (a form that names a procedure not yet defined)
  stay an unbound-variable error.
- Ride-along cleanup, already committed on the branch: stop tracking two scratch files that the
  r7rs-alignment tests write into the current directory.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `interactive-repl`: Redefinition updates a session-owned binding in place; the optimization and
  group-redefinition requirements are restated for that contract.
- `source-loading`: Repeated loads follow the in-place redefinition rule rather than "prospective"
  rules.

## Impact

- **Compiler**: `src/parse.ss` (`repl-env-define!`, `repl-lower-form*`, `repl-register-define!`)
  and `src/repl-core.ss` (group carries, group order, retained generations for transformer
  references). These are assembled compiler inputs, so the change crosses the `make regen` barrier.
- **Unchanged**: library slots, cross-unit direct calls, and the batch and AOT compilation paths.
  Calls to session globals already load the slot at each call, so no new per-call cost is expected.
- **Tests**: REPL suites that pin the old contract, starting with
  `test/repl-interactive-tests.sh` `group-earlier-forms-keep-capture`.
- **Docs**: `docs/TRACING.md`, `docs/PROJECTS.md`, `docs/MODULES.md`, and the living exploration
  `openspec/explorations/namespace-model.md`.
- **Release**: an incompatible change, so a minor bump to `0.27.0` with a `CHANGELOG.md` section.
