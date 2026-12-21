#!/usr/bin/env bash
# file-ports.sh EMIT OUT_DIR [SIZE_MIB...]: wall clock and peak RSS of built executables
# that read files through open-input-file and open-binary-input-file (#289, task 1.2).
#
# Builds first-line, count-lines, first-bytes and sum-bytes with `EMIT build`, generates
# the lines and bytes fixtures in OUT_DIR at each size (default 1 64 256 MiB), and runs
# each program once per fixture.  A program's result is checked against a reference
# computed outside Emit.  Narration on stderr; data rows on stdout, tab separated:
#   run PROGRAM SIZE_MIB RESULT WALL_S PEAK_BYTES
set -euo pipefail
emit=$1; out=$2; shift 2
[ $# -gt 0 ] && sizes=("$@") || sizes=(1 64 256)
bench="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$out"
for prog in first-line count-lines first-bytes sum-bytes; do
  start=$(date +%s)
  "$emit" build "$bench/$prog.scm" -o "$out/$prog" >/dev/null 2>"$out/$prog.build.err" \
    || { cat "$out/$prog.build.err" >&2; exit 1; }
  printf 'build %s -> %s  [%s bytes, %ss]\n' "$prog.scm" "$out/$prog" \
    "$(wc -c <"$out/$prog" | tr -d ' ')" "$(( $(date +%s) - start ))" >&2
done

measure() { # measure EXE FILE: prints "RESULT WALL PEAK"
  python3 - "$@" <<'PY'
import os, platform, subprocess, sys, time
t0 = time.time()
p = subprocess.Popen(sys.argv[1:], stdout=subprocess.PIPE)
data = p.stdout.read()
_, status, ru = os.wait4(p.pid, 0)
wall = time.time() - t0
peak = ru.ru_maxrss if platform.system() == "Darwin" else ru.ru_maxrss * 1024
if os.waitstatus_to_exitcode(status) != 0:
    sys.exit(f"file-ports: {sys.argv[1]} failed")
print(data.decode().strip(), f"{wall:.3f}", peak)
PY
}

for mib in "${sizes[@]}"; do
  bytes=$((mib * 1048576))
  lines="$out/lines-$mib.txt"; blob="$out/bytes-$mib.bin"
  [ -f "$lines" ] || python3 "$bench/gen-fixtures.py" lines "$bytes" >"$lines"
  [ -f "$blob" ] || python3 "$bench/gen-fixtures.py" bytes "$bytes" >"$blob"
  want_lines=$(wc -l <"$lines" | tr -d ' ')
  want_sum=$(python3 -c "import sys; print(sum(open(sys.argv[1], 'rb').read()))" "$blob")
  for prog in first-line count-lines first-bytes sum-bytes; do
    case $prog in first-line|count-lines) file=$lines ;; *) file=$blob ;; esac
    case $prog in
      first-line) want=99 ;; count-lines) want=$want_lines ;;
      first-bytes) want=100 ;; sum-bytes) want=$want_sum ;;
    esac
    read -r result wall peak < <(measure "$out/$prog" "$file")
    [ "$result" = "$want" ] || { echo "file-ports: $prog on $mib MiB gave $result, want $want" >&2; exit 1; }
    printf 'run\t%s\t%s\t%s\t%s\t%s\n' "$prog" "$mib" "$result" "$wall" "$peak"
    printf 'run %s <- %s MiB  [%s, %ss, peak %s MB]\n' "$prog" "$mib" "$result" "$wall" \
      "$(( peak / 1048576 ))" >&2
  done
done
