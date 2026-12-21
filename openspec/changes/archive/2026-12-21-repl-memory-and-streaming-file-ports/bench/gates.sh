#!/usr/bin/env bash
# gates.sh BASE_ROOT CAND_ROOT OUT_DIR [RUNS]: design D11's file-port gates (task 5.6).
#
# Builds count-lines.scm and sum-bytes.scm, and a hello world, with each tree's build/emit (run
# from that tree, since `emit build` links the runtime beside its binary).  For each size from
# 64 KiB to 256 MiB, times reading the lines fixture whole by read-line and the bytes fixture
# whole by (read-bytevector 4096), alternating the two trees' executables RUNS times each under
# alternate.py with the same output required.  Narration on stderr; data on stdout:
#   gate KIND SIZE_MIB BASE_MEDIAN CAND_MEDIAN CAND/BASE
#   hello BASE_BYTES CAND_BYTES GROWTH
set -euo pipefail
base=$(cd "$1" && pwd); cand=$(cd "$2" && pwd); out=$3; runs=${4:-10}
bench="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$out"
printf '(display "hello")(newline)\n' > "$out/hello.scm"
for side in base cand; do
  root=$base; [ "$side" = cand ] && root=$cand
  for prog in count-lines sum-bytes; do
    (cd "$root" && build/emit build "$bench/$prog.scm" -o "$out/$prog-$side" > /dev/null 2>&1)
  done
  (cd "$root" && build/emit build "$out/hello.scm" -o "$out/hello-$side" > /dev/null 2>&1)
  printf 'build %s programs -> %s  [%s]\n' "$side" "$out" "$root" >&2
done
hb=$(wc -c < "$out/hello-base" | tr -d ' '); hc=$(wc -c < "$out/hello-cand" | tr -d ' ')
printf 'hello\t%s\t%s\t%s\n' "$hb" "$hc" "$((hc - hb))"
printf 'hello world executable -> base %s bytes, candidate %s bytes  [%+d]\n' "$hb" "$hc" "$((hc - hb))" >&2
for spec in 64:65536 1024:1048576 16384:16777216 262144:268435456; do
  kib=${spec%%:*}; bytes=${spec#*:}
  lines="$out/lines-$kib.txt"; blob="$out/bytes-$kib.bin"
  [ -f "$lines" ] || python3 "$bench/gen-fixtures.py" lines "$bytes" > "$lines"
  [ -f "$blob" ] || python3 "$bench/gen-fixtures.py" bytes "$bytes" > "$blob"
  for kind in count-lines sum-bytes; do
    file=$lines; [ "$kind" = sum-bytes ] && file=$blob
    table=$(python3 "$bench/alternate.py" --runs "$runs" --warmups 1 --same-output \
      "base=$out/$kind-base $file" "cand=$out/$kind-cand $file")
    printf '%s\n' "$table" > "$out/$kind-$kib.md"
    b=$(printf '%s\n' "$table" | awk -F'|' '$2 ~ /base/ {gsub(/ /, "", $3); print $3; exit}')
    c=$(printf '%s\n' "$table" | awk -F'|' '$2 ~ /cand/ {gsub(/ /, "", $3); print $3; exit}')
    ratio=$(python3 -c "import sys; print('%.3f' % (float(sys.argv[2]) / float(sys.argv[1])))" "$b" "$c")
    printf 'gate\t%s\t%s\t%s\t%s\t%s\n' "$kind" "$kib" "$b" "$c" "$ratio"
    printf 'time %s %s KiB  [base %ss, candidate %ss, candidate/base %s]\n' "$kind" "$kib" "$b" "$c" "$ratio" >&2
  done
done
