#!/usr/bin/env bash
# measure.sh LABEL EMIT EMIT_BOOT SRC_ROOT OUT_DIR
# The workloads of tasks 5.1 and 8.2, run with one compiler: EMIT (an installed or checkout
# emit), EMIT_BOOT (the batch runner for the self-compile), and SRC_ROOT (the compiler
# source whose Chez-hosted pass times are taken).  Writes OUT_DIR/LABEL-*.md tables with
# every raw sample; narration on stderr.  Run from the checkout root.  PARTS selects the
# sections (default: run group siblings self chez).
set -euo pipefail
label=$1
abs() { (cd "$(dirname "$1")" && printf '%s/%s\n' "$PWD" "$(basename "$1")"); }
emit="$(abs "$2")"; boot="$(abs "$3")"; src="$(cd "$4" && pwd)"
mkdir -p "$5"; out="$(cd "$5" && pwd)"
bench="$(cd "$(dirname "$0")" && pwd)"
root="$PWD"
fx="$root/build/ctlb"
mkdir -p "$fx"
export EMIT_CACHE="$fx/cache-$label"
common="--manifest $root/emit-libs.scm --no-manifest-chain -L $root/lib"
alt() { python3 "$bench/alternate.py" "$@"; }
parts=" ${PARTS:-run group siblings self chez} "
want() { case "$parts" in *" $1 "*) return 0 ;; *) return 1 ;; esac; }
for k in macro defs; do for n in 2000 4000; do [ -f "$fx/$k$n.scm" ] || "$bench/gen.sh" $k $n "$fx/$k$n.scm"; done; done
for n in 250 500 1000; do [ -f "$fx/group$n.scm" ] || "$bench/gen.sh" group $n "$fx/group$n.scm"; done
for n in 2000 5000; do [ -f "$fx/siblings$n.scm" ] || "$bench/gen.sh" siblings $n "$fx/siblings$n.scm"; done
printf '(import (scheme base) (scheme write))\n(display "hello")\n(newline)\n' > "$fx/hello.scm"
cd "$fx"

if want run; then
echo "measure [$label] emit run: macro and definitions fixtures" >&2
alt --runs 3 --warmups 1 \
  "macro2000=$emit run $common macro2000.scm" "macro4000=$emit run $common macro4000.scm" \
  "defs2000=$emit run $common defs2000.scm" "defs4000=$emit run $common defs4000.scm" \
  "hello=$emit run $common hello.scm" > "$out/$label-run.md"
fi

if want group; then
echo "measure [$label] SRFI 64 group under run and build" >&2
alt --runs 3 --warmups 1 \
  "group250-run=$emit run $common group250.scm" "group500-run=$emit run $common group500.scm" \
  "group1000-run=$emit run $common group1000.scm" \
  "group250-build=$emit build group250.scm $common -o g250.exe" \
  "group500-build=$emit build group500.scm $common -o g500.exe" \
  "group1000-build=$emit build group1000.scm $common -o g1000.exe" > "$out/$label-group.md"
fi

if want siblings; then
echo "measure [$label] expansion-depth siblings at 2,000 and 5,000" >&2
alt --runs 3 --warmups 0 \
  "siblings2000-run=$emit run $common siblings2000.scm" \
  "siblings2000-repl=$emit repl $common < siblings2000.scm" \
  "siblings2000-build=$emit build siblings2000.scm $common -o s2000.exe" \
  "siblings5000-run=$emit run $common siblings5000.scm" \
  "siblings5000-repl=$emit repl $common < siblings5000.scm" \
  "siblings5000-build=$emit build siblings5000.scm $common -o s5000.exe" > "$out/$label-siblings.md"
fi

if want self; then
echo "measure [$label] self-compile: $boot --emit < build/embed.scm" >&2
alt --runs 3 --warmups 0 "self-compile=$boot --emit < $root/build/embed.scm" > "$out/$label-self.md"
fi

if want chez; then
echo "measure [$label] Chez-hosted pass times from $src" >&2
# The slowest call of each pass in the run: the program's own, not a library's.
slowest() { printf '%s\n' "$1" | awk -v p="$2" '$1=="pass" && $2==p && $3>m {m=$3} END {print m+0}'; }
{
  printf '| fixture | run | collect-toplevel | expand | convert-assignments | simplify | total wall |\n'
  printf '|---|---:|---:|---:|---:|---:|---:|\n'
  for f in macro2000 macro4000 defs2000 defs4000 group500 group1000; do
    for r in 1 2 3; do
      t0=$(python3 -c 'import time; print(time.time())')
      lines="$(cd "$src" && EMIT_CACHE="$fx/chez-cache-$label" bash "$bench/time-stages.sh" . -- \
        "$fx/$f.scm" --manifest "$root/emit-libs.scm" -L "$root/lib" -o "$fx/$f-chez.exe" 2>&1)"
      t1=$(python3 -c 'import time; print(time.time())')
      printf '| %s | %s | %.3f | %.3f | %.3f | %.3f | %.2f |\n' "$f" "$r" \
        "$(slowest "$lines" collect-toplevel)" "$(slowest "$lines" frontend-expand-forms)" \
        "$(slowest "$lines" convert-assignments)" "$(slowest "$lines" simplify)" \
        "$(python3 -c "print($t1-$t0)")"
    done
  done
} > "$out/$label-chez-passes.md"
fi
echo "measure [$label] -> $out" >&2
