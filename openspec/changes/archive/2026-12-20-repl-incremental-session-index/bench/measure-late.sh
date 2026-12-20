#!/usr/bin/env bash
# Measure REPL per-late-form cost against session size (issue #270).
#
# Usage: bench/measure-late.sh EMIT [RUNS] [SIZES...]
#   EMIT   an emit binary; run from the repository root so the standard library resolves
#   RUNS   samples per point (default 3); the median is reported
#   SIZES  prior-definition counts (default 0 1000 2000 4000)
#
# For each N it times `emit repl` over gen-late.py N 0 (the group alone) and N 200 (the
# group plus 200 definitions each followed by #t), with the group `load`ed. Per late form is
# (session - group) / 400. Narration goes to stderr; the table goes to stdout.
#
# LATE_SHAPE selects the session shape (design D9): plain (default), refs (each late form
# calls g0, g1 and g2), or macros (20 macros are defined after the group, in both runs).
set -euo pipefail
emit=$1
runs=${2:-3}
shift $(( $# >= 2 ? 2 : 1 ))
sizes=("$@")
[ "${#sizes[@]}" -gt 0 ] || sizes=(0 1000 2000 4000)
here=$(cd "$(dirname "$0")" && pwd)
case "${LATE_SHAPE:-plain}" in
  plain) shape=() ;;
  refs) shape=(--refs) ;;
  macros) shape=(--macros 20) ;;
  *) printf 'measure-late: unknown LATE_SHAPE %s\n' "$LATE_SHAPE" >&2; exit 2 ;;
esac
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# time_one FILE -> "seconds maxrss_bytes"
time_one() {
  /usr/bin/time -l "$emit" repl < "$1" > /dev/null 2> "$work/err" || true
  awk '/ real /{r=$1} /maximum resident set size/{m=$1} END{print r, m}' "$work/err"
}
median() { sort -n | awk '{a[NR]=$1} END{print a[int((NR+1)/2)]}'; }

printf 'measure-late: %s, %s runs, sizes %s, shape %s\n' "$emit" "$runs" "${sizes[*]}" "${LATE_SHAPE:-plain}" >&2
printf '| prior definitions | group alone (s) | session (s) | per late form (ms) | peak RSS (MB) |\n'
printf '|---:|---:|---:|---:|---:|\n'
for n in "${sizes[@]}"; do
  python3 "$here/gen-late.py" "$n" 0 "$work/group$n.scm" ${shape[@]+"${shape[@]}"} > "$work/a$n.scm"
  python3 "$here/gen-late.py" "$n" 200 "$work/group$n.scm" ${shape[@]+"${shape[@]}"} > "$work/b$n.scm"
  : > "$work/ta"; : > "$work/tb"; : > "$work/rss"
  for _ in $(seq "$runs"); do
    read -r t _ < <(time_one "$work/a$n.scm"); echo "$t" >> "$work/ta"
    read -r t m < <(time_one "$work/b$n.scm"); echo "$t" >> "$work/tb"; echo "$m" >> "$work/rss"
  done
  a=$(median < "$work/ta"); b=$(median < "$work/tb"); m=$(median < "$work/rss")
  python3 -c "print('| {:,} | {:.2f} | {:.2f} | {:.1f} | {:.0f} |'.format($n, $a, $b, ($b-$a)/400*1000, $m/1048576))"
  printf 'measure-late: N=%s done\n' "$n" >&2
done
