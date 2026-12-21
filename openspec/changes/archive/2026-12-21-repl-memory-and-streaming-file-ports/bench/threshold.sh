#!/usr/bin/env bash
# threshold.sh EMIT_ROOT OUT_DIR [RUNS]: time reading a file whole against streaming it
# (task 5.5, design D5's threshold).
#
# Makes two scratch roots beside OUT_DIR, each a copy of EMIT_ROOT's build/emit, tools and
# runtime.c with the whole-read limit of %file-source-open changed: "whole" reads every
# regular file whole, "stream" streams every file.  `emit build` links the runtime.c beside
# its binary, so each root's executables differ only in that limit.  For each size from
# 4 KiB to 8 MiB, a textual program reads the file by read-line and a binary one by
# (read-bytevector 4096), each opening it enough times to read 64 MiB in all; the two roots'
# executables alternate under alternate.py.  Narration on stderr; data rows on stdout:
#   size KIND SIZE_BYTES WHOLE_MEDIAN STREAM_MEDIAN RATIO
set -euo pipefail
root=$(cd "$1" && pwd); out=$2; runs=${3:-5}
bench="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$out"
for variant in whole stream; do
  r="$out/root-$variant"
  rm -rf "$r"; mkdir -p "$r/build" "$r/src/runtime" "$r/tools"
  cp "$root/build/emit" "$r/build/emit"
  cp "$root/tools/llvm-env.sh" "$root/tools/log.sh" "$root/tools/pkg.scm" "$r/tools/"
  case $variant in whole) limit='((intptr_t)1 << 40)' ;; stream) limit='((intptr_t)-1)' ;; esac
  sed "s/if (regular \&\& st.st_size <= INBUF_CHUNK)/if (regular \&\& st.st_size <= $limit)/" \
    "$root/src/runtime/runtime.c" > "$r/src/runtime/runtime.c"
  grep -q "st.st_size <= $limit" "$r/src/runtime/runtime.c" \
    || { echo "threshold: the whole-read test was not found in runtime.c" >&2; exit 1; }
  printf 'root %s -> %s  [whole-read limit %s]\n' "$variant" "$r" "$limit" >&2
done

total=$((64 * 1048576))
for size in 4096 16384 65536 262144 1048576 4194304 8388608; do
  python3 - "$out/text-$size.txt" "$out/bin-$size.bin" "$size" <<'PY'
import random, sys
size = int(sys.argv[3])
line = b"x" * 99 + b"\n"
open(sys.argv[1], "wb").write((line * (size // 100 + 1))[:size])
open(sys.argv[2], "wb").write(random.Random(size).randbytes(size))
PY
  reps=$((total / size))
  cat > "$out/text-$size.scm" <<SCM
(import (scheme base) (scheme write) (scheme file))
(define (lines p n) (if (eof-object? (read-line p)) n (lines p (+ n 1))))
(let loop ((i 0) (n 0))
  (if (< i $reps)
      (loop (+ i 1) (+ n (lines (open-input-file "$out/text-$size.txt") 0)))
      (begin (write n) (newline))))
SCM
  cat > "$out/bin-$size.scm" <<SCM
(import (scheme base) (scheme write) (scheme file))
(define (blocks p n) (let ((b (read-bytevector 4096 p))) (if (eof-object? b) n (blocks p (+ n (bytevector-length b))))))
(let loop ((i 0) (n 0))
  (if (< i $reps)
      (loop (+ i 1) (+ n (blocks (open-binary-input-file "$out/bin-$size.bin") 0)))
      (begin (write n) (newline))))
SCM
  for kind in text bin; do
    for variant in whole stream; do
      (cd "$root" && "$out/root-$variant/build/emit" build "$out/$kind-$size.scm" \
        -o "$out/$kind-$size-$variant" > /dev/null 2> "$out/$kind-$size-$variant.err") \
        || { cat "$out/$kind-$size-$variant.err" >&2; exit 1; }
    done
    table=$(python3 "$bench/alternate.py" --runs "$runs" --warmups 1 --same-output \
      "whole=$out/$kind-$size-whole" "stream=$out/$kind-$size-stream")
    printf '%s\n' "$table" > "$out/$kind-$size.md"
    w=$(printf '%s\n' "$table" | awk -F'|' '$2 ~ /whole/ {gsub(/ /, "", $3); print $3; exit}')
    s=$(printf '%s\n' "$table" | awk -F'|' '$2 ~ /stream/ {gsub(/ /, "", $3); print $3; exit}')
    ratio=$(python3 -c "import sys; print('%.3f' % (float(sys.argv[2]) / float(sys.argv[1])))" "$w" "$s")
    printf 'size\t%s\t%s\t%s\t%s\t%s\n' "$kind" "$size" "$w" "$s" "$ratio"
    printf 'time %s %s bytes x %s opens  [whole %ss, stream %ss, stream/whole %s]\n' \
      "$kind" "$size" "$reps" "$w" "$s" "$ratio" >&2
  done
done
