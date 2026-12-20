#!/usr/bin/env bash
# ir-identity.sh BEFORE_ROOT AFTER_ROOT OUT_DIR
# Compile one corpus to LLVM IR under Chez with two compiler checkouts and compare the
# bytes (design D4, task 6.1; method from the sweep's measurements.md section 10.3).
# The corpus: every import-free demos/*.scm program with its prelude, import-free
# macro, definition, sibling, and internal-definition fixtures at two sizes.  The compiler's own source cannot go
# through the Chez driver's --emit-ir filter, which resolves no imports or baked
# libraries; its identity is checked natively after regeneration (task 8.1).  Programs
# that import libraries -- the SRFI 64 groups and every demo with an import -- go through
# the driver's -o path instead, with a private library cache per side, and every .ll it
# writes (the program and each pruned library unit) is compared.  An input that fails on
# both sides is reported, not counted as identical.
set -uo pipefail
before="$(cd "$1" && pwd)"; after="$(cd "$2" && pwd)"; mkdir -p "$3"; out="$(cd "$3" && pwd)"
bench="$(cd "$(dirname "$0")" && pwd)"
root="$PWD"
corpus="$out/corpus"
mkdir -p "$corpus" "$out/before" "$out/after"
for f in "$root"/demos/*.scm; do
  grep -q '^(import' "$f" || cp "$f" "$corpus/demo-$(basename "$f")"
done
for n in 500 2000; do
  "$bench/gen.sh" macro "$n" "$corpus/macro$n.scm"
  "$bench/gen.sh" defs "$n" "$corpus/defs$n.scm"
  "$bench/gen.sh" siblings "$n" "$corpus/siblings$n.scm"
  "$bench/gen.sh" body "$n" "$corpus/body$n.scm"
done
# The generated fixtures import (scheme base) and (scheme write); the prelude supplies both.
sed -i.bak '/^(import /d' "$corpus"/macro*.scm "$corpus"/defs*.scm "$corpus"/siblings*.scm "$corpus"/body*.scm
rm -f "$corpus"/*.bak
same=0; differ=0; failed=0; total=0
for f in "$corpus"/*.scm; do
  name="$(basename "$f" .scm)"; total=$((total + 1))
  for side in before after; do
    dir="$before"; [ "$side" = after ] && dir="$after"
    (cd "$dir" && EMIT_VERBOSITY=quiet chez --libdirs src --script src/compile.ss --emit-ir \
       < "$f" > "$out/$side/$name.ll" 2> "$out/$side/$name.err")
    echo $? > "$out/$side/$name.status"
  done
  if [ "$(cat "$out/before/$name.status")" != 0 ] && [ "$(cat "$out/after/$name.status")" != 0 ]; then
    failed=$((failed + 1)); echo "FAILED-BOTH $name"
  elif cmp -s "$out/before/$name.ll" "$out/after/$name.ll" && \
       [ "$(cat "$out/before/$name.status")" = "$(cat "$out/after/$name.status")" ]; then
    same=$((same + 1))
  else
    differ=$((differ + 1)); echo "DIFFERENT $name"
  fi
done
mkdir -p "$corpus/imports"
for f in "$root"/demos/*.scm; do
  grep -q '^(import' "$f" && cp "$f" "$corpus/imports/demo-$(basename "$f")"
done
for n in 250 1000; do "$bench/gen.sh" group "$n" "$corpus/imports/group$n.scm"; done
for f in "$corpus"/imports/*.scm; do
  name="$(basename "$f" .scm)"; total=$((total + 1))
  for side in before after; do
    dir="$before"; [ "$side" = after ] && dir="$after"
    mkdir -p "$out/$side/$name"
    (cd "$dir" && EMIT_VERBOSITY=quiet EMIT_CACHE="$out/$side-cache" chez --libdirs src --script \
       src/compile.ss "$f" --manifest "$root/emit-libs.scm" -L "$root/lib" \
       -o "$out/$side/$name/prog" > "$out/$side/$name.log" 2>&1)
    echo $? > "$out/$side/$name.status"
  done
  if [ "$(cat "$out/before/$name.status")" != 0 ] && [ "$(cat "$out/after/$name.status")" != 0 ]; then
    failed=$((failed + 1)); echo "FAILED-BOTH $name"
  elif [ "$(cat "$out/before/$name.status")" = "$(cat "$out/after/$name.status")" ] && \
       diff -r -q -x prog "$out/before/$name" "$out/after/$name" > /dev/null && \
       ls "$out/before/$name"/*.ll > /dev/null 2>&1; then
    same=$((same + 1))
  else
    differ=$((differ + 1)); echo "DIFFERENT $name"
  fi
done
echo "ir-identity: $same of $total identical, $differ different, $failed failed on both sides" >&2
[ "$differ" = 0 ]
