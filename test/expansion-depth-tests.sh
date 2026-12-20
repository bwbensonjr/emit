#!/usr/bin/env bash
# Expansion depth is bounded per chain of expansions, not per body (core-language
# requirement "Expansion depth is bounded per chain of expansions", issue #227).  Thousands
# of sibling macro uses at top level, in a body, and in one SRFI 64 test-group must compile
# on emit run, emit repl, an emit build executable, and the Chez-hosted driver; a macro that
# expands into itself must still be reported as non-terminating.  Before the fix about 1,000
# sibling uses in one body exceeded the limit of 1000.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain expansion-depth diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")
# The sibling count is derived from the depth limit it proves, with a margin of two: before the
# fix, sibling uses counted toward the limit, so any count above it fails.  Reading the limit
# keeps the check meaningful if the limit changes (development-validation requirement "A scaled
# regression input is sized by the bound it proves").  It was a fixed 5,000 until 0.23.1.
EXPAND_SOURCE="${EMIT_EXPAND_SOURCE:-$ROOT/src/passes/expand.ss}"
LIMIT="$(sed -n 's/^(define \*macro-depth-limit\* \([0-9][0-9]*\))$/\1/p' "$EXPAND_SOURCE")"
if ! [[ "$LIMIT" =~ ^[1-9][0-9]*$ ]]; then
  echo "expansion-depth: no positive (define *macro-depth-limit* N) in $EXPAND_SOURCE" >&2
  exit 1
fi
SIBLINGS=$((2 * LIMIT))
TESTS=1000
say "size expansion-depth from $EXPAND_SOURCE -> limit $LIMIT, $SIBLINGS siblings, $TESTS-test group"

# One program covers the top-level and body scenarios: SIBLINGS uses of a one-step macro at
# top level, then a (let () ...) body of SIBLINGS more, whose last expression is the result.
{
  echo '(import (scheme base) (scheme write))'
  echo '(define-syntax one (syntax-rules () ((_ x) x)))'
  for i in $(seq "$SIBLINGS"); do echo "(one $i)"; done
  echo '(define in-body'
  echo '  (let ()'
  for i in $(seq "$SIBLINGS"); do echo "    (one $i)"; done
  echo "    'body-done))"
  echo "(write (list 'expansion-depth in-body))"
  echo '(newline)'
} > "$TMP/siblings.scm"

# A single SRFI 64 group of TESTS test-equal forms, reported through the simple runner.
{
  echo '(import (scheme base) (scheme write) (srfi 64))'
  echo '(test-begin "large-group")'
  echo '(test-group "g"'
  for i in $(seq "$TESTS"); do echo "  (test-equal \"t$i\" $i (+ $i 0))"; done
  echo ')'
  echo '(define runner (test-runner-current))'
  echo '(define passes (test-runner-pass-count runner))'
  echo '(define fails (test-runner-fail-count runner))'
  echo '(test-end "large-group")'
  echo "(write (list 'large-group passes fails))"
  echo '(newline)'
} > "$TMP/group.scm"

# run_all name program expected-last-line
run_all() {
  local name="$1" program="$2" expected="$3" hosts="run, repl, standalone" last
  say "run $program -> $TMP/$name-run.out"
  "$EMIT" run "${COMMON[@]}" "$program" > "$TMP/$name-run.out" 2> "$TMP/$name-run.err" || {
    cat "$TMP/$name-run.err" >&2; exit 1; }
  say "run $program -> $TMP/$name-repl.out [REPL]"
  "$EMIT" repl "${COMMON[@]}" < "$program" > "$TMP/$name-repl.out" 2> "$TMP/$name-repl.err" || {
    cat "$TMP/$name-repl.err" >&2; exit 1; }
  say "build $program -> $TMP/$name-standalone"
  "$EMIT" build "$program" "${COMMON[@]}" -o "$TMP/$name-standalone" \
    > "$TMP/$name-build.out" 2> "$TMP/$name-build.err" || { cat "$TMP/$name-build.err" >&2; exit 1; }
  "$TMP/$name-standalone" > "$TMP/$name-standalone.out"
  local outs=(run repl standalone)
  if command -v chez >/dev/null; then
    say "build $program -> $TMP/$name-chez.exe [Chez-hosted driver]"
    # The driver resolves its own includes against the checkout, so it compiles from $ROOT;
    # only the executable it builds runs from $TMP.
    (cd "$ROOT" && chez --libdirs src --script src/compile.ss "$program" "${COMMON[@]}" \
      -o "$TMP/$name-chez.exe") \
      > "$TMP/$name-chez.compile.out" 2> "$TMP/$name-chez.compile.err" || {
      cat "$TMP/$name-chez.compile.err" >&2; exit 1; }
    "$TMP/$name-chez.exe" > "$TMP/$name-chez.out"
    outs+=(chez)
    hosts="$hosts, chez"
  else
    say "skip $name chez [chez not on PATH]"
  fi
  for host in "${outs[@]}"; do
    last="$(awk 'NF {last=$0} END {print last}' "$TMP/$name-$host.out")"
    if [ "$last" != "$expected" ]; then
      echo "expansion-depth $name [$host]: expected $expected, got $last" >&2
      cat "$TMP/$name-$host.out" >&2
      exit 1
    fi
  done
  say "verify expansion-depth $name -> $expected [$hosts]"
}

# The SRFI 64 simple runner writes <suite>.log into the current directory, so every
# program runs from $TMP and the checkout is left clean.
cd "$TMP"
run_all siblings "$TMP/siblings.scm" "(expansion-depth body-done)"
run_all group "$TMP/group.scm" "(large-group $TESTS 0)"

# A macro whose expansion contains a use of itself never terminates, at top level and in a
# body; both must still be rejected with the depth-limit diagnostic.
for where in top body; do
  {
    echo '(import (scheme base))'
    echo '(define-syntax loop (syntax-rules () ((_ x) (loop (x)))))'
    if [ "$where" = top ]; then echo '(loop 1)'; else echo '(define (f) (loop 1) 2)'; fi
  } > "$TMP/runaway-$where.scm"
  say "verify runaway macro rejected [$where]"
  if "$EMIT" run "${COMMON[@]}" "$TMP/runaway-$where.scm" > "$TMP/runaway-$where.out" \
       2> "$TMP/runaway-$where.err"; then
    echo "expansion-depth: a runaway macro at $where compiled" >&2
    exit 1
  fi
  grep -Fq "macro expansion did not terminate (depth limit exceeded)" "$TMP/runaway-$where.err" || {
    echo "expansion-depth: runaway at $where failed without the depth diagnostic" >&2
    cat "$TMP/runaway-$where.err" >&2; exit 1; }
done
say "verified expansion depth [limit $LIMIT: $SIBLINGS siblings at top level and in a body, $TESTS-test group, 2 runaway controls]"
