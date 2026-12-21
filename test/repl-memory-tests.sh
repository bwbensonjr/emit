#!/usr/bin/env bash
# repl-memory-tests.sh -- packed JIT memory: forms that share pages still run correctly.
#
# Change repl-memory-and-streaming-file-ports, task 2.5 (issue #288).  Covers the
# interactive-repl scenarios "Code from many forms still runs after it shares memory" and
# "Cached native libraries load alongside packed forms", including a native admit that
# fails after its object was accepted as valid, which removes its resource tracker.  Also
# runs the host-side arena check (test/jit-memory-arena-check.cpp) and the policy switch.
# The memory bound itself is measured by the change's bench/repl-rss.py (design D3).
set -u
cd "$(dirname "$0")/.."

make emit >/dev/null 2>&1 || { echo "failed to build build/emit"; exit 1; }
unset EMIT_SHARED_CACHE EMIT_JIT_MEMORY
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
pass=0
fail=0
ok() { echo "  [OK  ] $1"; pass=$((pass + 1)); }
bad() { echo "  [FAIL] $1"; fail=$((fail + 1)); }

# repl NAME [ENV...] < input: run a quiet session, values to NAME.out, stderr to NAME.err.
repl() {
  local name="$1"; shift
  env EMIT_VERBOSITY=quiet "$@" build/emit repl -O1 -L test/native-cache-lib \
    >"$tmp/$name.out" 2>"$tmp/$name.err"
}

echo "arena unit check"
if ${CXX:-c++} -std=c++17 test/jit-memory-arena-check.cpp -o "$tmp/arena-check" 2>"$tmp/arena-build.err" \
   && "$tmp/arena-check" 2>"$tmp/arena.err"; then
  ok "arenas place, align, reuse and reprotect ($(head -1 "$tmp/arena.err" | sed 's/^check arena -> //'))"
else
  cat "$tmp/arena-build.err" "$tmp/arena.err"
  bad "arena unit check"
fi

echo "code from many forms still runs after it shares memory"
{
  for i in $(seq 0 3999); do echo "(define (g$i x) (+ x $i))"; done
  echo "(g0 1)"
  echo "(g2000 1)"
  echo "(g3999 1)"
  # A procedure compiled before the redefinition, holding the previous g10.
  echo "(define old-g10 g10)"
  echo "(define (call-old) (old-g10 1))"
  echo "(define (g10 x) (* x 100))"
  echo "(g10 1)"
  echo "(call-old)"
} >"$tmp/many.scm"
for policy in packed pages; do
  repl "many-$policy" EMIT_JIT_MEMORY=$policy <"$tmp/many.scm"
done
expected="$(printf '1\n2001\n4000\n100\n11')"
[ "$(cat "$tmp/many-packed.out")" = "$expected" ] && ! grep -q 'error' "$tmp/many-packed.err" \
  && ok "4,000 packed definitions: (g0 1) (g2000 1) (g3999 1) = 1 2001 4000; captured g10 kept" \
  || { bad "4,000 packed definitions"; head -c 2000 "$tmp/many-packed.err"; }
cmp -s "$tmp/many-packed.out" "$tmp/many-pages.out" \
  && ok "packed and EMIT_JIT_MEMORY=pages sessions print the same values" \
  || bad "packed and pages sessions differ"

echo "errors and escapes through packed frames"
cat >"$tmp/frames.scm" <<'EOF'
(define (c x) (car x))
(define (b x) (+ 1 (c x)))
(define (a x) (* 2 (b x)))
(a 5)
(guard (e (#t (list 'caught (error-object? e)))) (a 5))
(call-with-current-continuation (lambda (k) (dynamic-wind (lambda () #f) (lambda () (k 'escaped)) (lambda () #f))))
(define (deep n) (if (= n 0) (raise 'bottom) (+ 1 (deep (- n 1)))))
(guard (e ((symbol? e) e)) (deep 10000))
(+ 1 2)
EOF
repl frames-packed EMIT_JIT_MEMORY=packed <"$tmp/frames.scm"
repl frames-pages EMIT_JIT_MEMORY=pages <"$tmp/frames.scm"
[ "$(cat "$tmp/frames-packed.out")" = \
    "$(printf '!trap: car: not a pair: got a fixnum\n(caught #t)\nescaped\nbottom\n3')" ] \
  && cmp -s "$tmp/frames-packed.out" "$tmp/frames-pages.out" \
  && ok "an error through three packed frames reports and recovers; guard, escape and deep raise agree" \
  || { bad "errors and escapes through packed frames"; cat "$tmp/frames-packed.out" "$tmp/frames-packed.err"; }

echo "cached native libraries load alongside packed forms"
{
  for i in $(seq 0 999); do echo "(define (f$i x) (+ x $i))"; done
  echo "(import (native top))"
  echo "(top-value)"
  echo "(+ (top-value) (f999 0))"
} >"$tmp/native.scm"
cold="$tmp/cache-cold"
warm="$tmp/cache-warm"
repl native-ir EMIT_CACHE="$cold" <"$tmp/native.scm"
repl native-prime EMIT_CACHE="$warm" <"$tmp/native.scm"
env EMIT_CACHE="$warm" EMIT_VERBOSITY=verbose build/emit repl -O1 -L test/native-cache-lib \
  <"$tmp/native.scm" >"$tmp/native-hit.out" 2>"$tmp/native-hit.err"
[ "$(cat "$tmp/native-ir.out")" = "$(printf '42\n1041')" ] \
  && cmp -s "$tmp/native-ir.out" "$tmp/native-hit.out" \
  && grep -q 'native object reused for library native.top:' "$tmp/native-hit.err" \
  && ok "a native object admitted after 1,000 definitions returns what the IR admit returns" \
  || { bad "native admit after packed forms"; cat "$tmp/native-hit.out"; }

# Replace (native top)'s object with (native dep)'s, a valid object whose definitions the
# session already holds, and re-sign the entry, so the admit fails in the JIT itself and
# its tracker is removed.  The entry passes validation (no "miss" line), the admit fails,
# and the library then comes from IR ("generated") while later forms still run.
top_obj="$(ls "$warm"/native-unit-native.top:*.0.o 2>/dev/null | head -1)"
dep_obj="$(ls "$warm"/native-unit-native.dep:*.0.o 2>/dev/null | head -1)"
if [ -n "$top_obj" ] && [ -n "$dep_obj" ]; then
  cp "$dep_obj" "$top_obj"
  python3 - "$top_obj" "${top_obj%.0.o}.meta" <<'EOF'
import sys
obj, meta = sys.argv[1], sys.argv[2]
data = open(obj, "rb").read()
h = 14695981039346656037
for b in data:
    h = ((h ^ b) * 1099511628211) & 0xFFFFFFFFFFFFFFFF
lines = open(meta).read().splitlines()
lines = [f"object0={h:016x}:{len(data)}" if l.startswith("object0=") else l for l in lines]
open(meta, "w").write("\n".join(lines) + "\n")
EOF
  printf '(+ 2 3)\n' >>"$tmp/native.scm"
  env EMIT_CACHE="$warm" EMIT_VERBOSITY=verbose build/emit repl -O1 -L test/native-cache-lib \
    <"$tmp/native.scm" >"$tmp/native-bad.out" 2>"$tmp/native-bad.err"
  [ "$(cat "$tmp/native-bad.out")" = "$(printf '42\n1041\n5')" ] \
    && ! grep -q 'native object reused for library native.top:' "$tmp/native-bad.err" \
    && ! grep -q 'native object miss for library native.top:' "$tmp/native-bad.err" \
    && grep -q 'native object generated for library native.top:' "$tmp/native-bad.err" \
    && ok "a native admit that fails in the JIT removes its tracker and the session goes on" \
    || { bad "failed native admit"; cat "$tmp/native-bad.out"; tail -5 "$tmp/native-bad.err"; }
else
  bad "warm cache holds native objects for (native top) and (native dep)"
fi

echo "policy switch"
printf '(+ 1 2)\n' | env EMIT_VERBOSITY=verbose build/emit repl >/dev/null 2>"$tmp/v-packed.err"
printf '(+ 1 2)\n' | env EMIT_VERBOSITY=verbose EMIT_JIT_MEMORY=pages build/emit repl \
  >/dev/null 2>"$tmp/v-pages.err"
grep -q '^jit memory packed' "$tmp/v-packed.err" && grep -q 'jit memory r-x [0-9]* bytes' "$tmp/v-packed.err" \
  && grep -q '^jit memory pages' "$tmp/v-pages.err" \
  && ok "verbose narration names the policy and reports each arena at exit" \
  || bad "JIT memory narration"
printf '(+ 1 2)\n' | env EMIT_JIT_MEMORY=bogus build/emit repl >/dev/null 2>"$tmp/bogus.err"
status=$?
[ "$status" -ne 0 ] && grep -q "EMIT_JIT_MEMORY must be 'packed' or 'pages'" "$tmp/bogus.err" \
  && ok "an unknown EMIT_JIT_MEMORY value is refused" \
  || bad "unknown EMIT_JIT_MEMORY value"

echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
