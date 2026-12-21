#!/usr/bin/env bash
# Measure issue #282's reproduction and the change's other baselines (task 1.1, 5.1).
#
# Usage: bench/measure.sh EMIT [RUNS]
#   EMIT  an emit binary; run from the repository root so the standard library resolves
#   RUNS  samples per point (default 3); the median is reported
#
# For N in 1,000, 2,000 and 4,000 it times `emit repl < groupN.scm` (the whole group piped
# as one form) and `(load "groupN.scm")` typed at the prompt. It then times the 4,000-line
# form with a non-ASCII comment on its first line, reads build/embed.scm with the reader
# natively (bench/read-time.scm), and builds a hello-world executable with build/emit and
# reports its size.
# Narration goes to stderr; the tables go to stdout.
set -euo pipefail
emit=$1
runs=${2:-3}
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

median() { sort -n | awk '{a[NR]=$1} END{print a[int((NR+1)/2)]}'; }
# secs CMD... : wall-clock seconds of one run, stdin and stdout as the caller set them
secs() {
  local t0 t1
  t0=$(python3 -c 'import time; print(time.time())')
  "$@" > "$work/out" 2> "$work/err" || true
  t1=$(python3 -c 'import time; print(time.time())')
  python3 -c "print(f'{$t1 - $t0:.2f}')"
}
piped() { secs "$emit" repl < "$1"; }
loaded() { printf '(load "%s")\n' "$1" > "$work/load.scm"; secs "$emit" repl < "$work/load.scm"; }

printf 'measure: %s, %s runs\n' "$emit" "$runs" >&2
printf '| lines in the form | piped to emit repl (s) | through load (s) |\n|---:|---:|---:|\n'
for n in 1000 2000 4000; do
  python3 "$here/gen-group.py" "$n" > "$work/group$n.scm"
  p=$(for _ in $(seq "$runs"); do piped "$work/group$n.scm"; done | median)
  l=$(for _ in $(seq "$runs"); do loaded "$work/group$n.scm"; done | median)
  printf '  group %s: piped %s s, load %s s\n' "$n" "$p" "$l" >&2
  printf '| %s | %s | %s |\n' "$n" "$p" "$l"
done
python3 "$here/gen-group.py" 4000 --nonascii > "$work/nonascii.scm"
na=$(for _ in $(seq "$runs"); do piped "$work/nonascii.scm"; done | median)
printf '  non-ASCII 4000: piped %s s\n' "$na" >&2
printf '\nnon-ASCII first line, 4,000 definitions, piped: %s s\n' "$na"

printf '\n'
"$emit" run "$here/read-time.scm"

printf '(import (scheme base) (scheme write))\n(display "hello, world")\n(newline)\n' > "$work/hello.scm"
# `emit build` links the runtime source and lib/ it finds beside build/emit, so the size
# reflects the working tree, whichever EMIT is being timed.
build/emit build "$work/hello.scm" -o "$work/hello" > /dev/null 2>&1
printf 'hello-world executable: %s bytes (%s)\n' "$(wc -c < "$work/hello" | tr -d ' ')" "$("$work/hello")"
