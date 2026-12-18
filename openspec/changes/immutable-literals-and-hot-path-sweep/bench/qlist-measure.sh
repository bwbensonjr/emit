#!/usr/bin/env bash
# P18: time --emit of one quoted list of 4k/16k/64k fixnums under Emit and the Chez driver.
# Usage: qlist-measure.sh EMIT OUTDIR   (run from the repository root)
set -euo pipefail
E="$1"; OUT="$2"; B="$(dirname "$0")"
mkdir -p "$OUT"
args=()
for n in 4000 16000 64000; do
  [ -f "$OUT/qlist-$n.scm" ] || bash "$B/gen-quoted-list.sh" "$n" > "$OUT/qlist-$n.scm"
  args+=("emit-$n=$E run --no-prelude --emit $OUT/qlist-$n.scm > $OUT/emit-$n.ll")
  args+=("chez-$n=chez --libdirs src --script src/compile.ss --emit-ir --no-prelude < $OUT/qlist-$n.scm > $OUT/chez-$n.ll")
done
python3 "$B/alternate.py" --runs 3 "${args[@]}"
wc -c "$OUT"/*.ll
