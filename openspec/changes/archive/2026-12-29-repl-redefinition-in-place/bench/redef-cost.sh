#!/usr/bin/env bash
# Cost of repeated redefinition at the prompt (change: repl-redefinition-in-place, tasks 1.2/5.1).
# Usage: redef-cost.sh [EMIT] [RUNS]   (default build/emit, 3; run from the repository root)
# For N in 1000 and 4000, one session defines f and a caller, redefines f N times, then calls the
# caller 1,000,000 times.  Prints per N the median of RUNS of: session seconds, peak RSS (MB), the
# generation slots the session defined, nanoseconds per caller call, and the JIT's own report of
# code (r-x) and data (rw-) bytes, which `EMIT_VERBOSITY=verbose` prints at session end.
# Narration on stderr, the table on stdout.
set -euo pipefail
EMIT="${1:-build/emit}"; RUNS="${2:-3}"; CALLS=1000000
TMP=$(mktemp -d "${TMPDIR:-/tmp}/redef-cost.XXXXXX"); trap 'rm -rf "$TMP"' EXIT
session() {
  echo '(import (scheme time))'
  echo '(define (f) 0)'
  echo '(define (caller) (f))'
  for i in $(seq 1 "$1"); do echo "(define (f) $i)"; done
  echo '(define (spin n acc) (if (= n 0) acc (spin (- n 1) (+ acc (caller)))))'
  echo "(define t0 (current-jiffy))"
  echo "(define r (spin $CALLS 0))"
  echo "(define t1 (current-jiffy))"
  echo "(list 'calls r (quotient (* (- t1 t0) 1000000000) (* (jiffies-per-second) $CALLS)))"
}
median() { sort -n | awk '{a[NR]=$1} END{print a[int((NR+1)/2)]}'; }
printf 'N\tseconds\trss_mb\tslots\tns_per_call\tjit_code_bytes\tjit_data_bytes\tresult\n'
for N in 1000 4000; do
  session "$N" > "$TMP/s$N.scm"
  echo "redef-cost: $EMIT repl < $N redefinitions, $RUNS runs" >&2
  : > "$TMP/sec"; : > "$TMP/rss"; : > "$TMP/ns"
  for r in $(seq 1 "$RUNS"); do
    s0=$(python3 -c 'import time; print(time.time())')
    EMIT_VERBOSITY=quiet /usr/bin/time -l "$EMIT" repl < "$TMP/s$N.scm" > "$TMP/out" 2> "$TMP/err"
    s1=$(python3 -c 'import time; print(time.time())')
    python3 -c "print(round($s1 - $s0, 3))" >> "$TMP/sec"
    awk '/maximum resident set size/ {printf "%.1f\n", $1/1048576}' "$TMP/err" >> "$TMP/rss"
    line=$(grep '(calls' "$TMP/out" | tail -1)
    echo "$line" | sed 's/.*(calls \([0-9]*\) \([0-9]*\)).*/\2/' >> "$TMP/ns"
    result=$(echo "$line" | sed 's/.*(calls \([0-9]*\) .*/\1/')
  done
  # Distinct generation slots the session defined, from the lower stage of one dumped run.
  EMIT_VERBOSITY=quiet "$EMIT" repl --dump < "$TMP/s$N.scm" 2> "$TMP/dump" > /dev/null || true
  slots=$(awk '/==== after lower/ {low=1; next} /==== after/ {low=0} low' "$TMP/dump" \
    | grep -o 'global-set! [^ ()]*\.g[0-9][0-9]*' | sort -u | wc -l | tr -d ' ')
  EMIT_VERBOSITY=verbose "$EMIT" repl < "$TMP/s$N.scm" 2> "$TMP/verbose" > /dev/null || true
  code=$(awk '/^jit memory r-x/ {print $4}' "$TMP/verbose")
  data=$(awk '/^jit memory rw-/ {print $4}' "$TMP/verbose")
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$N" "$(median < "$TMP/sec")" "$(median < "$TMP/rss")" \
    "$slots" "$(median < "$TMP/ns")" "$code" "$data" "$result"
done
