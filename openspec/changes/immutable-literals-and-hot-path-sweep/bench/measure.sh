#!/usr/bin/env bash
# Paired executable measurements for immutable-literals-and-hot-path-sweep.
# Usage: measure.sh BEFORE_DIR AFTER_DIR REPORT_DIR
#   BEFORE_DIR and AFTER_DIR hold executables built from this directory's fixtures
#   (same names, no extension).  Passing the same directory twice measures noise:
#   the "after" side is a byte copy, so any delta is run-to-run variation.
set -euo pipefail
cd "$(dirname "$0")"
FIX="$PWD"
cd ../../../..
BEFORE="$1"; AFTER="$2"; OUT="$3"
mkdir -p "$OUT"
run() {  # NAME LABEL [ARG...]
  local name="$1" label="$2"; shift 2
  local after="$AFTER/$name"
  if [ "$BEFORE" = "$AFTER" ]; then cp "$BEFORE/$name" "$OUT/$name.copy"; after="$OUT/$name.copy"; fi
  local args=(); for a in "$@"; do args+=("--arg=$a"); done
  printf 'measure %s -> %s\n' "$label" "$OUT/$label.json" >&2
  EMIT_VERBOSITY=quiet python3 tools/performance-measure.py --before "$BEFORE/$name" --after "$after" \
    --fixture "$FIX/$name.scm" --pairs 10 --warmups 2 --min-seconds 0 ${args[@]+"${args[@]}"} \
    --report "$OUT/$label.json" > /dev/null
}
run str-literal str-literal
run str-shared str-shared
run vec-literal vec-literal
run read-char-port read-char-port
run optional-user optional-fixed fixed
run optional-user optional-rest rest
run apply-append apply-append-1k 1000 50
run apply-append apply-append-2k 2000 50
run apply-append apply-append-4k 4000 50
python3 - "$OUT" <<'PY'
import json, pathlib, sys
out = pathlib.Path(sys.argv[1])
print("| workload | before median wall (s) | min-max | after median wall (s) | min-max | median change |")
print("|---|---:|---|---:|---|---:|")
for p in sorted(out.glob("*.json")):
    r = json.loads(p.read_text())["summary"]
    b, a = r["before"]["process_wall_seconds"], r["after"]["process_wall_seconds"]
    bw = (b["median"]); aw = a["median"]
    print(f"| {p.stem} | {bw:.3f} | {b['minimum']:.3f}-{b['maximum']:.3f} | {aw:.3f} | "
          f"{a['minimum']:.3f}-{a['maximum']:.3f} | {100*(aw-bw)/bw:+.1f}% |")
PY
