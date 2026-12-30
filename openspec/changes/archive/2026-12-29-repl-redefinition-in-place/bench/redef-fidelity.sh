#!/usr/bin/env bash
# The #306 program through every compilation path (change: repl-redefinition-in-place, task 1.1).
# Usage: redef-fidelity.sh [EMIT]   (default build/emit; run from the repository root)
# Prints one line per path: PATH PROFILE RESULT.  Narration on stderr, results on stdout.
set -euo pipefail
EMIT="${1:-build/emit}"
TMP=$(mktemp -d "${TMPDIR:-/tmp}/redef-fidelity.XXXXXX")
trap 'rm -rf "$TMP"' EXIT
echo "redef-fidelity: $EMIT -> $TMP" >&2
defs() {
  printf '%s\n' '(define (step) 1)' '(define (run) (step))' '(define saved step)' \
    '(define-syntax call-step (syntax-rules () ((_) (step))))' "$1"
}
defs '(define (step) 2)' > "$TMP/body.scm"
{ echo '(import (scheme base) (scheme write))'; cat "$TMP/body.scm"
  echo '(write (list (run) (step) (saved) (call-step)))'; echo '(newline)'; } > "$TMP/prog.scm"
final='(list (run) (step) (saved) (call-step))'
repl() { EMIT_VERBOSITY=quiet "$EMIT" repl "$@" 2>/dev/null | tail -1; }
for O in -O0 -O2; do
  printf 'typed %s %s\n' "$O" "$({ defs '(define (step) 2)'; echo "$final"; } | repl "$O")"
  printf 'typed-set! %s %s\n' "$O" "$({ defs '(set! step (lambda () 2))'; echo "$final"; } | repl "$O")"
  printf 'load %s %s\n' "$O" "$(printf '(load "%s")\n%s\n' "$TMP/body.scm" "$final" | repl "$O")"
  printf 'run %s %s\n' "$O" "$(EMIT_VERBOSITY=quiet "$EMIT" run "$O" "$TMP/prog.scm" 2>/dev/null)"
done
EMIT_VERBOSITY=quiet "$EMIT" build "$TMP/prog.scm" -o "$TMP/prog" 2>/dev/null
printf 'build release %s\n' "$("$TMP/prog")"
