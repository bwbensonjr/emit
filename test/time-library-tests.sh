#!/usr/bin/env bash
# (scheme time) on every execution path (time-library spec, issue #217).
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain time library diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")

say "verify current-jiffy is unbound without (import (scheme time))"
printf '%s\n' '(import (scheme base) (scheme write))' '(write (current-jiffy))' > "$TMP/unbound.scm"
if "$EMIT" run "${COMMON[@]}" "$TMP/unbound.scm" > "$TMP/unbound.out" 2> "$TMP/unbound.err"; then
  echo "time library: current-jiffy was bound without the import" >&2
  exit 1
fi
grep -Fq 'unbound variable current-jiffy' "$TMP/unbound.err"

# Line 1 is deterministic: types, ordering, elapsed time, monotonicity, the jiffy rate.
# Line 2 is the wall clock in whole seconds, compared with the host's clock.
cat > "$TMP/prog.scm" <<'EOF'
(import (scheme base) (scheme write) (scheme time))
(define j0 (current-jiffy))
(define s0 (current-second))
(let wait () (if (< (- (current-second) s0) 0.2) (wait)))
(define j1 (current-jiffy))
(define elapsed (/ (- j1 j0) (jiffies-per-second)))
(define (monotonic? n)
  (let loop ((i 0) (prev (current-jiffy)))
    (if (= i n)
        #t
        (let ((now (current-jiffy))) (if (< now prev) #f (loop (+ i 1) now))))))
(write (list 'time
             (exact-integer? j0)
             (inexact? s0)
             (>= j1 j0)
             (and (>= elapsed 0.1) (<= elapsed 10))
             (monotonic? 100000)
             (jiffies-per-second)
             (eqv? (jiffies-per-second) (jiffies-per-second))))
(newline)
(write (exact (floor (current-second))))
(newline)
EOF
EXPECTED='(time #t #t #t #t #t 1000000000 #t)'

check() { # path file
  local first secs now
  first="$(awk 'NF {print; exit}' "$2")"
  secs="$(awk 'NF {n++} NF && n == 2 {print; exit}' "$2")"
  now="$(date +%s)"
  if [ "$first" != "$EXPECTED" ]; then
    echo "time library $1 failed: expected $EXPECTED, got $first" >&2; cat "$2" >&2; exit 1
  fi
  if ! [[ "$secs" =~ ^[0-9]+$ ]] || [ $((now - secs)) -gt 5 ] || [ $((secs - now)) -gt 5 ]; then
    echo "time library $1: current-second $secs is not within 5 s of the host clock $now" >&2
    exit 1
  fi
  say "verify (scheme time) $1 -> $2 [monotonic jiffies, 1e9 per second, wall clock within 5 s]"
}

say "run (scheme time) -> $TMP/run.out"
"$EMIT" run "${COMMON[@]}" "$TMP/prog.scm" > "$TMP/run.out" 2> "$TMP/run.err" || {
  cat "$TMP/run.err" >&2; exit 1; }
check run "$TMP/run.out"

say "run (scheme time) -> $TMP/repl.out [REPL]"
"$EMIT" repl "${COMMON[@]}" < "$TMP/prog.scm" > "$TMP/repl.out" 2> "$TMP/repl.err" || {
  cat "$TMP/repl.err" >&2; exit 1; }
# The REPL echoes each definition's value; keep only the program's two written lines.
grep -E '^\(time |^[0-9]+$' "$TMP/repl.out" > "$TMP/repl.lines"
check repl "$TMP/repl.lines"

say "build (scheme time) -> $TMP/standalone"
"$EMIT" build "$TMP/prog.scm" "${COMMON[@]}" -o "$TMP/standalone" > "$TMP/build.out" 2> "$TMP/build.err" || {
  cat "$TMP/build.err" >&2; exit 1; }
(cd "$TMP" && env -i PATH=/usr/bin:/bin ./standalone) > "$TMP/standalone.out"
check standalone "$TMP/standalone.out"

# A negative control: a wrong expectation must be rejected, or `check` proves nothing.
if (EXPECTED='(time #f)'; check control "$TMP/run.out") 2>/dev/null; then
  echo "time library: the output check accepted a wrong expectation" >&2
  exit 1
fi
say "verified (scheme time) [run, repl, standalone, unbound control, check control]"
