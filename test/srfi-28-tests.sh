#!/usr/bin/env bash
# Known answers for the unmodified (srfi 28) library on every execution path
# (format-strings spec, issue #223).
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain SRFI 28 diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
PROGRAM="$ROOT/test/format-strings/known-answers.scm"
COUNT="$(grep -c '^(check ' "$PROGRAM")"
EXPECTED="(srfi-28-complete $COUNT)"
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")

check_output() { # name file
  local last
  last="$(awk 'NF {last=$0} END {print last}' "$2")"
  if [ "$last" != "$EXPECTED" ]; then
    echo "SRFI 28 $1 failed: expected $EXPECTED, got $last" >&2
    cat "$2" >&2
    exit 1
  fi
  say "verify SRFI 28 $1 -> $2 [$COUNT known answers, complete]"
}

# A mismatch is reported but not counted, so a run that finishes normally must still
# come up short.  This is the check that makes a completed run evidence of correctness.
{
  sed -n '/^(import /,/^    (apply format args)$/p' "$PROGRAM"
  printf '%s\n' "    'no-error))" "(check 'intentional-failure \"a\" (format \"b\"))" \
    "(write (list 'srfi-28-negative checks))"
} > "$TMP/negative.scm"
say "verify SRFI 28 failed check -> incomplete count [negative control]"
"$EMIT" run "${COMMON[@]}" "$TMP/negative.scm" > "$TMP/negative.out" 2> "$TMP/negative.err"
grep -Fxq '(srfi-28-negative 0)' "$TMP/negative.out"
grep -Fq 'SRFI 28 known-answer mismatch: intentional-failure' "$TMP/negative.err"

say "verify format is unbound without (import (srfi 28))"
printf '%s\n' '(import (scheme base) (scheme write))' '(write (format "~a" 1))' \
  > "$TMP/unbound.scm"
if "$EMIT" run "${COMMON[@]}" "$TMP/unbound.scm" > "$TMP/unbound.out" 2> "$TMP/unbound.err"; then
  echo "SRFI 28: format was bound without the import" >&2
  exit 1
fi
grep -Fq 'unbound variable format' "$TMP/unbound.err"

say "run SRFI 28 known answers -> $TMP/run.out"
"$EMIT" run "${COMMON[@]}" "$PROGRAM" > "$TMP/run.out" 2> "$TMP/run.err" || {
  cat "$TMP/run.err" >&2; exit 1; }
check_output run "$TMP/run.out"

say "run SRFI 28 known answers -> $TMP/repl.out [REPL]"
"$EMIT" repl "${COMMON[@]}" < "$PROGRAM" > "$TMP/repl.out" 2> "$TMP/repl.err" || {
  cat "$TMP/repl.err" >&2; exit 1; }
check_output repl "$TMP/repl.out"

say "build SRFI 28 known answers -> $TMP/standalone"
"$EMIT" build "$PROGRAM" "${COMMON[@]}" -o "$TMP/standalone" > "$TMP/build.out" 2> "$TMP/build.err" || {
  cat "$TMP/build.err" >&2; exit 1; }
(cd "$TMP" && env -u EMIT_MANIFEST -u EMIT_LIBRARY_PATH PATH=/usr/bin:/bin ./standalone) \
  > "$TMP/standalone.out"
check_output standalone "$TMP/standalone.out"
say "verified SRFI 28 known answers [run, repl, standalone, 2 controls]"
