#!/usr/bin/env bash
# string-port-retention-tests.sh -- change: load-fidelity-and-port-reclamation, design D6
# (docs/PERFORMANCE.md P22, issue #262).
#
# THE MEMORY TWIN OF string-port-scaling-tests.sh.  That suite asserts that an
# unclosed string port does not cost the NEXT one any time (P21).  This one asserts
# that a string port the program has DROPPED does not cost the process any memory:
# its buffer is reclaimed by the collector.  Before this change the runtime's port
# table rooted every string port's buffer until exit, so a process that wrote 256 KB
# to each of N ports and kept none of them still held N x 256 KB -- 34 MB at 100
# ports and 115 MB at 400 on the machine this suite was written on.  Correct
# behavior is flat: a few MB whatever N is.
#
# So this suite asserts a shape, not a value, in the scaling suite's style (ratios
# against a control on the same machine, best of three runs):
#
#   * dropped GROWTH -- 4x the dropped ports peaks at about the same resident size.
#     Healthy is ~1.0x; the retaining runtime gave ~3.4x.  Bound: 2x.
#   * retained CONTROL -- a program that deliberately KEEPS its ports (in a list)
#     must peak far above the dropped one.  It proves the probe can see retention at
#     all, so the growth assertion cannot pass merely because RSS was unmeasurable.
#     Bound: at least 4x (healthy is ~25x at these sizes).
#
# Peak RSS comes from getrusage(RUSAGE_CHILDREN) in a fresh python3 per run, whose
# only child is the program; its unit (bytes on macOS, KB on Linux) cancels in every
# ratio.
#
# Chez-FREE.  Run from the repo root:  test/string-port-retention-tests.sh
set -u
cd "$(dirname "$0")/.."
. tools/log.sh

make emit >/dev/null 2>&1 || { echo "failed to build build/emit"; exit 1; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok ()  { echo "  [OK  ] $1"; pass=$((pass+1)); }
bad () { echo "  [FAIL] $1"; fail=$((fail+1)); }

PAYLOAD=262144     # bytes written to each port
N_SMALL=100
N_LARGE=400
GROWTH_BOUND=2     # dropped: 4x the ports, healthy ~1.0x, retaining runtime ~3.4x
CONTROL_BOUND=4    # retained vs dropped at N_LARGE: healthy ~25x

# N string ports, PAYLOAD bytes each, the text taken back from each.  KEEP decides
# whether the program holds on to every port (the control) or drops each one at the
# end of its iteration (the case under test).  Prints the characters accumulated.
gen () {                        # gen FILE N KEEP
  cat > "$1" <<EOF
(define payload (make-string $PAYLOAD #\x))
(define kept '())
(define (churn n keep)
  (let loop ((i 0) (total 0))
    (if (= i n)
        total
        (let ((p (open-output-string)))
          (write-string payload p)
          (if keep (set! kept (cons p kept)))
          (loop (+ i 1) (+ total (string-length (get-output-string p))))))))
(display (churn $2 $3))
EOF
}

manifest () {                   # manifest FILE SOURCE NAME
  cat > "$1" <<EOF
((library (emit internal) (source "$PWD/lib/emit/internal.sld"))
 (library (scheme base) (source "$PWD/lib/scheme/base.sld"))
 (program $3 (source "$2")))
EOF
}

build () {                      # build NAME N KEEP -> $TMP/NAME
  gen "$TMP/$1.scm" "$2" "$3"
  manifest "$TMP/$1-libs.scm" "$TMP/$1.scm" "$1"
  EMIT_VERBOSITY=quiet build/emit build "$1" --manifest "$TMP/$1-libs.scm" \
      -o "$TMP/$1" >"$TMP/$1.build.log" 2>&1
}

# Smallest peak resident size of three runs.
peak_rss () {                   # peak_rss EXE -> integer
  local best="" r
  for _ in 1 2 3; do
    r="$(python3 -I -c '
import resource, subprocess, sys
subprocess.run([sys.argv[1]], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
print(resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)' "$1")" || return 1
    if [ -z "$best" ] || [ "$r" -lt "$best" ]; then best="$r"; fi
  done
  echo "$best"
}

echo "string-port retention (P22: a dropped string port's buffer is reclaimed)"

for spec in "drop-small $N_SMALL #f" "drop-large $N_LARGE #f" "keep-large $N_LARGE #t"; do
  set -- $spec
  if ! build "$1" "$2" "$3"; then
    bad "build $1 (see log)"; sed 's/^/         /' "$TMP/$1.build.log"
    echo; echo "$pass passed, $((fail+1)) failed"; exit 1
  fi
done

# A retention suite that measured a broken program would be measuring nothing.
for v in drop-large keep-large; do
  got="$("$TMP/$v" 2>/dev/null)"
  [ "$got" = "$((N_LARGE * PAYLOAD))" ] \
    && ok "$v accumulated $got characters" \
    || bad "$v accumulated [$got] (expected $((N_LARGE * PAYLOAD)))"
done

drop_small="$(peak_rss "$TMP/drop-small")" || { bad "drop-small did not run"; exit 1; }
drop_large="$(peak_rss "$TMP/drop-large")" || { bad "drop-large did not run"; exit 1; }
keep_large="$(peak_rss "$TMP/keep-large")" || { bad "keep-large did not run"; exit 1; }

# 1. Four times the dropped ports peaks at about the same size.
growth="$(awk "BEGIN{printf \"%.2f\", $drop_large / $drop_small}")"
if awk "BEGIN{exit !($drop_large <= $drop_small * $GROWTH_BOUND)}"; then
  ok "4x the dropped ports peaks at ${growth}x ($drop_small -> $drop_large, bound ${GROWTH_BOUND}x)"
else
  bad "4x the dropped ports peaks at ${growth}x ($drop_small -> $drop_large, bound ${GROWTH_BOUND}x)"
fi

# 2. The probe sees retention when the program really retains.
control="$(awk "BEGIN{printf \"%.2f\", $keep_large / $drop_large}")"
if awk "BEGIN{exit !($keep_large >= $drop_large * $CONTROL_BOUND)}"; then
  ok "retained ports peak at ${control}x the dropped ones ($drop_large -> $keep_large, bound ${CONTROL_BOUND}x)"
else
  bad "retained ports peak at only ${control}x the dropped ones ($drop_large -> $keep_large, bound ${CONTROL_BOUND}x)"
fi

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
