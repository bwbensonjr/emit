#!/usr/bin/env bash
# repl-ir-identity.sh BEFORE AFTER OUT_DIR
# Compile a REPL transcript corpus form by form under Chez with two compiler trees and
# compare every form's status and IR module (change repl-incremental-session-index,
# design D8, task 1.4).  `emit repl` has no --emit, so bench/repl-ir-dump.ss drives the
# compile entry directly.
#
# BEFORE and AFTER are compiler trees (directories holding src/ and lib/) or git revisions;
# a revision is extracted with `git archive` into OUT_DIR, never checked out.  Run from the
# repository root.  The corpus is bench/transcripts/*.scm, generated late-form sessions in
# the three D9 shapes (with the group inline, since the driver has no `load`), and every
# import-free demos/*.scm program read as a transcript.  Narration goes to stderr; the
# summary line goes to stdout.  Exit status is nonzero if any transcript differs.
set -uo pipefail
before_arg=$1; after_arg=$2; out=$3
root=$PWD
bench="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$out"; out="$(cd "$out" && pwd)"

tree() { # tree SIDE ARG -> echoes a directory holding src/ and lib/
  if [ -d "$2/src" ]; then (cd "$2" && pwd); return; fi
  local dir="$out/$1-tree"
  rm -rf "$dir"; mkdir -p "$dir"
  git -C "$root" archive "$2" src lib emit-libs.scm | tar -x -C "$dir"
  printf 'repl-ir-identity: extracted %s -> %s\n' "$2" "$dir" >&2
  echo "$dir"
}
before=$(tree before "$before_arg"); after=$(tree after "$after_arg")

corpus="$out/corpus"
rm -rf "$corpus"; mkdir -p "$corpus"
cp "$bench"/transcripts/*.scm "$corpus/"
python3 "$bench/gen-late.py" 300 20 > "$corpus/late-plain.scm"
python3 "$bench/gen-late.py" 300 20 --refs > "$corpus/late-refs.scm"
python3 "$bench/gen-late.py" 300 20 --macros 20 > "$corpus/late-macros.scm"
for f in "$root"/demos/*.scm; do
  grep -q '^(import' "$f" || cp "$f" "$corpus/demo-$(basename "$f")"
done
count=$(ls "$corpus"/*.scm | wc -l | tr -d ' ')
printf 'repl-ir-identity: %s transcripts, before %s, after %s\n' "$count" "$before" "$after" >&2

for side in before after; do
  dir=$before; [ "$side" = after ] && dir=$after
  rm -rf "$out/$side"; mkdir -p "$out/$side"
  start=$(date +%s)
  (cd "$dir" && chez --script "$bench/repl-ir-dump.ss" "$out/$side" "$corpus"/*.scm \
     > "$out/$side.log" 2>&1) || printf 'repl-ir-identity: %s driver failed; see %s\n' \
       "$side" "$out/$side.log" >&2
  printf 'repl-ir-identity: %s compiled in %ss\n' "$side" "$(( $(date +%s) - start ))" >&2
done

same=0; differ=0; forms=0
for f in "$corpus"/*.scm; do
  name=$(basename "$f" .scm)
  n=$(grep -c '^=== ' "$out/after/$name.ir" 2>/dev/null || echo 0)
  forms=$((forms + n))
  if [ -s "$out/before/$name.ir" ] && cmp -s "$out/before/$name.ir" "$out/after/$name.ir"; then
    same=$((same + 1))
  else
    differ=$((differ + 1))
    first=$(diff "$out/before/$name.ir" "$out/after/$name.ir" 2>&1 | head -n 1)
    printf 'repl-ir-identity: DIFFERENT %s (%s)\n' "$name" "$first" >&2
  fi
done
printf 'repl-ir-identity: %s transcripts, %s forms: %s identical, %s different\n' \
  "$count" "$forms" "$same" "$differ"
[ "$differ" -eq 0 ]
