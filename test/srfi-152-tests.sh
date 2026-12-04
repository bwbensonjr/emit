#!/usr/bin/env bash
# Known answers for the (srfi 152) port and the prelude's widened string-map on every
# execution path (string-library spec; core-language "string-map concatenates character
# and string results", "String comparisons accept any number of strings", and "string-append
# returns a newly allocated string").  The pinned upstream test program runs separately, in
# test/srfi-upstream-tests.sh.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain SRFI 152 diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")

# check_output label file expected-datum
check_output() {
  local last
  last="$(awk 'NF {last=$0} END {print last}' "$2")"
  if [ "$last" != "$3" ]; then
    echo "SRFI 152 $1 failed: expected $3, got $last" >&2
    cat "$2" >&2
    exit 1
  fi
  say "verify SRFI 152 $1 -> $2 [$3]"
}

# run_everywhere stem program tag  -- emit run, emit repl, and a delivered executable.
run_everywhere() {
  local stem="$1" program="$2" tag="$3" count expected
  count="$(grep -c '^(check ' "$program")"
  expected="($tag $count)"
  say "run $program -> $TMP/$stem-run.out"
  "$EMIT" run "${COMMON[@]}" "$program" > "$TMP/$stem-run.out" 2> "$TMP/$stem-run.err" || {
    cat "$TMP/$stem-run.err" >&2; exit 1; }
  check_output "$stem run" "$TMP/$stem-run.out" "$expected"
  say "run $program -> $TMP/$stem-repl.out [REPL]"
  "$EMIT" repl "${COMMON[@]}" < "$program" > "$TMP/$stem-repl.out" 2> "$TMP/$stem-repl.err" || {
    cat "$TMP/$stem-repl.err" >&2; exit 1; }
  check_output "$stem repl" "$TMP/$stem-repl.out" "$expected"
  say "build $program -> $TMP/$stem-standalone"
  "$EMIT" build "$program" "${COMMON[@]}" -o "$TMP/$stem-standalone" \
    > "$TMP/$stem-build.out" 2> "$TMP/$stem-build.err" || {
    cat "$TMP/$stem-build.err" >&2; exit 1; }
  (cd "$TMP" && env -u EMIT_MANIFEST -u EMIT_LIBRARY_PATH PATH=/usr/bin:/bin \
    "./$stem-standalone") > "$TMP/$stem-standalone.out"
  check_output "$stem standalone" "$TMP/$stem-standalone.out" "$expected"
}

PROGRAM="$ROOT/test/string-library/known-answers.scm"

# A mismatch is reported but not counted, so a run that finishes normally must still
# come up short.  This is the check that makes a completed run evidence of correctness.
{
  sed -n '/^(import /,/^        (newline err))))$/p' "$PROGRAM"
  printf '%s\n' "(check 'intentional-failure \"a\" (string-take \"ab\" 2))" \
    "(write (list 'srfi-152-negative checks))"
} > "$TMP/negative.scm"
say "verify SRFI 152 failed check -> incomplete count [negative control]"
"$EMIT" run "${COMMON[@]}" "$TMP/negative.scm" > "$TMP/negative.out" 2> "$TMP/negative.err"
grep -Fxq '(srfi-152-negative 0)' "$TMP/negative.out"
grep -Fq 'SRFI 152 known-answer mismatch: intentional-failure' "$TMP/negative.err"

say "verify string-index is unbound without (import (srfi 152))"
printf '%s\n' '(import (scheme base) (scheme char) (scheme write))' \
  '(write (string-index "a b" char-whitespace?))' > "$TMP/unbound.scm"
if "$EMIT" run "${COMMON[@]}" "$TMP/unbound.scm" > "$TMP/unbound.out" 2> "$TMP/unbound.err"; then
  echo "SRFI 152: string-index was bound without the import" >&2
  exit 1
fi
grep -Fq 'unbound variable string-index' "$TMP/unbound.err"

# A library, not just a program, imports base, char, and (srfi 152) with no except, and
# one that imports (srfi 152) alone still has the R7RS names it lists.
mkdir -p "$TMP/root/t"
printf '%s\n' '(define-library (t together)' '  (export check-together)' \
  '  (import (scheme base) (scheme char) (srfi 152))' \
  '  (begin (define (check-together) (string-ci=? "ABC" (string-take "abcdef" 3)))))' \
  > "$TMP/root/t/together.sld"
printf '%s\n' '(define-library (t alone)' '  (export check-alone)' \
  '  (import (only (scheme base) define let) (srfi 152))' \
  '  (begin (define (check-alone)' \
  '    (let ((s (make-string 3 #\a))) (string-copy! s 0 "xy")' \
  '      (string-length (string-append s (string-pad "1" 2)))))))' \
  > "$TMP/root/t/alone.sld"
printf '%s\n' '(import (scheme base) (scheme write) (t together) (t alone))' \
  '(write (list (check-together) (check-alone)))' '(newline)' > "$TMP/libraries.scm"
say "run $TMP/libraries.scm -> $TMP/libraries.out [library imports]"
"$EMIT" run "${COMMON[@]}" -L "$TMP/root" "$TMP/libraries.scm" > "$TMP/libraries.out" \
  2> "$TMP/libraries.err" || { cat "$TMP/libraries.err" >&2; exit 1; }
check_output libraries "$TMP/libraries.out" "(#t 5)"

run_everywhere srfi-152 "$PROGRAM" srfi-152-complete
run_everywhere string-map "$ROOT/test/string-library/string-map.scm" string-map-complete
run_everywhere comparisons "$ROOT/test/string-library/comparisons.scm" comparisons-complete
say "verified SRFI 152, string-map, and comparison known answers [run, repl, standalone, 3 controls]"
