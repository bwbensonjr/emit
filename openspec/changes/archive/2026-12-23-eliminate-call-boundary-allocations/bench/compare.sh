#!/usr/bin/env bash
# Usage: compare.sh BEFORE_CHECKOUT AFTER_CHECKOUT OUTPUT_DIRECTORY WORKLOAD...
set -euo pipefail
bench_dir="$(cd "$(dirname "$0")" && pwd)"
repo="$(git -C "$bench_dir" rev-parse --show-toplevel)"
. "$repo/tools/log.sh"
before="$(cd "$1" && pwd)"
after="$(cd "$2" && pwd)"
mkdir -p "$3"
result="$(cd "$3" && pwd)"
shift 3
fixture_dir="$repo/test/performance/hot-paths"

fixture() {
  if [ -f "$fixture_dir/$1" ]; then printf '%s\n' "$fixture_dir/$1"
  else printf '%s\n' "$bench_dir/$1"; fi
}

for side in before after; do
  if [ "$side" = before ]; then compiler="$before"; else compiler="$after"; fi
  mkdir -p "$result/$side"
  for workload in "$@"; do
    src="$(fixture "$workload.scm")"
    say "build $src -> $result/$side/$workload"
    (cd "$compiler" && EMIT_CACHE="$result/$side.cache" build/emit build \
      -L "$fixture_dir/lib" "$src" -o "$result/$side/$workload")
  done
done

for start in before after; do
  for workload in "$@"; do
    src="$(fixture "$workload.scm")"
    oracle="$(fixture "$workload.expected")"
    digest="$(shasum -a 256 "$oracle" | awk '{print $1}')"
    expected="$(jq -n --arg sha "$digest" --argjson bytes "$(wc -c < "$oracle" | tr -d ' ')" \
      '{stdout_sha256: $sha, stdout_bytes: $bytes}')"
    say "measure $workload -> $result/$workload.$start.json [10 pairs, starting $start]"
    EMIT_VERBOSITY=quiet python3 "$repo/tools/performance-measure.py" \
      --before "$bench_dir/batch.py" --after "$bench_dir/batch.py" \
      --before-arg "$result/before/$workload" --before-arg "$oracle" --before-arg '{iterations}' \
      --after-arg "$result/after/$workload" --after-arg "$oracle" --after-arg '{iterations}' \
      --oracle-field stdout_sha256 --oracle-field stdout_bytes --expected-oracle "$expected" \
      --fixture "$src" --fixture "$oracle" --fixture "$fixture_dir/lib/bench/arity.sld" \
      --fixture "$result/before/$workload" --fixture "$result/after/$workload" \
      --metric-field elapsed_seconds --iterations 1 --pairs 10 --min-seconds 0.5 --warmups 1 --start "$start" \
      --report "$result/$workload.$start.json" > /dev/null
    jq -r --arg work "$workload" --arg start "$start" \
      '[ $work, $start, .status, .iterations, .summary.before.metric_seconds.median,
         .summary.after.metric_seconds.median ] | @tsv' "$result/$workload.$start.json"
  done
done
