#!/usr/bin/env bash
# Measure one Emit installation on this change's fixtures and print Markdown tables.
# Usage: measure.sh EMIT WORKDIR [retention|output|jit|all]
#   EMIT     the emit binary to measure (build/emit, or an installed release)
#   WORKDIR  scratch directory for executables and output files (created)
# Narration goes to stderr, tables to stdout.  The jit group needs the reader corpus at
# WORKDIR/reader-bench.scm (`chez --script tools/gen-reader-bench.ss FILE`).
# EMIT_ARGS adds options to `emit build` and `emit run`: a checkout's build/emit needs
#   EMIT_ARGS="--no-manifest-chain --manifest ROOT/emit-libs.scm -L ROOT/lib -L lib"
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
emit="$1"; work="$2"; what="${3:-all}"
mkdir -p "$work/bin"
export EMIT_VERBOSITY=quiet
echo "measure: $("$emit" --version 2>&1 | head -1) into $work ($what)" >&2

build() {  # NAME
  ( cd "$here" && "$emit" build ${EMIT_ARGS:-} "$1.scm" -o "$work/bin/$1" )
  echo "  built $1 ($(wc -c < "$work/bin/$1" | tr -d ' ') bytes, sha256 $(shasum -a 256 "$work/bin/$1" | cut -c1-12))" >&2
}
field() {  # KEY "k=v k=v ..." -> v
  echo "$2" | tr ' ' '\n' | sed -n "s/^$1=//p"
}

if [ "$what" = retention ] || [ "$what" = all ]; then
  for f in read-loop setter-loop store-loop; do build $f; done
  echo
  echo "| probe | N | live heap (KiB) | peak RSS (KiB) |"
  echo "|---|---:|---:|---:|"
  for n in 1000000 2000000; do
    for m in readchar read rfs; do
      echo "  read-loop $n $m" >&2
      r=$("$here/gc-live.sh" "$work/bin/read-loop" $n $m)
      echo "| read-loop $m | $n | $(field live_kib "$r") | $(field peak_rss_kib "$r") |"
    done
    echo "  setter-loop $n" >&2
    r=$("$here/gc-live.sh" "$work/bin/setter-loop" $n)
    echo "| setter-loop | $n | $(field live_kib "$r") | $(field peak_rss_kib "$r") |"
    echo "  store-loop $n" >&2
    r=$("$here/gc-live.sh" "$work/bin/store-loop" $n)
    echo "| store-loop | $n | $(field live_kib "$r") | $(field peak_rss_kib "$r") |"
  done
fi

if [ "$what" = output ] || [ "$what" = all ]; then
  for f in flush-blocks write-large write-u8-loop no-close; do build $f; done
  echo
  echo "| program | size | wall (s) | peak RSS (KiB) | file bytes |"
  echo "|---|---:|---:|---:|---:|"
  for k in ${FLUSH_BLOCKS:-1000 2000 4000 8000}; do
    echo "  flush-blocks $k" >&2
    r=$("$here/gc-live.sh" "$work/bin/flush-blocks" $k "$work/fb.bin")
    echo "| flush-blocks | $k blocks | $(field wall_s "$r") | $(field peak_rss_kib "$r") | $(wc -c < "$work/fb.bin" | tr -d ' ') |"
  done
  for mb in ${WRITE_MB:-64 128 256}; do
    echo "  write-large $mb" >&2
    r=$("$here/gc-live.sh" "$work/bin/write-large" $mb "$work/wl.bin")
    echo "| write-large | $mb MB | $(field wall_s "$r") | $(field peak_rss_kib "$r") | $(wc -c < "$work/wl.bin" | tr -d ' ') |"
  done
  rm -f "$work/fb.bin" "$work/wl.bin"
  for mode in exit error; do
    rm -f "$work/nc.bin"; "$work/bin/no-close" "$work/nc.bin" $mode 2>/dev/null || true
    echo "| no-close $mode (emit build) | | | | $(wc -c < "$work/nc.bin" | tr -d ' ') |"
    rm -f "$work/nc.bin"; ( cd "$here" && "$emit" run ${EMIT_ARGS:-} no-close.scm "$work/nc.bin" $mode 2>/dev/null ) || true
    echo "| no-close $mode (emit run) | | | | $(wc -c < "$work/nc.bin" | tr -d ' ') |"
  done
fi

if [ "$what" = jit ] || [ "$what" = all ]; then
  echo
  "$here/jit-runs.sh" "$emit" "$work/reader-bench.scm" "${RUNS:-10}"
fi
