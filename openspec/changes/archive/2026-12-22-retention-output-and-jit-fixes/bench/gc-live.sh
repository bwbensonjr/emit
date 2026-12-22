#!/usr/bin/env bash
# Run a command with libgc statistics and report its last live-heap figure and
# its peak resident memory.  Usage: gc-live.sh CMD [ARG...]
# Prints "live_kib=N peak_rss_kib=M wall_s=S" on stdout.
set -euo pipefail
err=$(mktemp); trap 'rm -f "$err"' EXIT
if [ "$(uname)" = Darwin ]; then
  GC_PRINT_STATS=1 /usr/bin/time -l "$@" > /dev/null 2> "$err"
  rss=$(awk '/maximum resident set size/ {print int($1/1024)}' "$err")
  wall=$(awk '/ real / {print $1}' "$err")
else
  GC_PRINT_STATS=1 /usr/bin/time -v "$@" > /dev/null 2> "$err"
  rss=$(awk -F: '/Maximum resident set size/ {gsub(/ /,"",$2); print $2}' "$err")
  wall=$(awk '/Elapsed \(wall clock\)/ {n=split($NF,t,":"); s=0; for(i=1;i<=n;i++) s=s*60+t[i]; print s}' "$err")
fi
live=$(sed -n 's/^In-use heap: [0-9]*% (\([0-9]*\) KiB pointers + \([0-9]*\) KiB other).*/\1 \2/p' "$err" \
  | tail -1 | awk '{print $1+$2}')
echo "live_kib=${live:-0} peak_rss_kib=$rss wall_s=$wall"
