#!/usr/bin/env bash
# A library procedure accepts any number of fixed parameters on run, REPL, and build
# (module-system / aot-codegen specs, issue #215).  Libraries compile at the pinned
# closure arity K = 8; parameters past the eighth arrive through the overflow vector.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain library arity diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
mkdir -p "$TMP/lib/t"
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib" -L "$TMP/lib")

cat > "$TMP/lib/t/arity.sld" <<'EOF'
(define-library (t arity)
  (export f9 f10 f12 tail10 short9)
  (import (scheme base))
  (begin
    (define (f9 a b c d e g h i j) (list a h i j))
    (define (f10 a b c d e g h i j k) (+ a b c d e g h i j k))
    (define (f12 a b c d e g h i j k l m) (list a i j k l m))
    ;; Ten fixed parameters and a rest list; the tail call passes its own ninth and
    ;; tenth parameters back and stops on the second iteration (no rest arguments).
    (define (tail10 a b c d e g h i j k . r)
      (if (null? r)
          (list 'second i j k)
          (cons (list 'first i j k r) (tail10 a b c d e g h i j k))))
    ;; A nine-parameter call from inside the library, and a short call beside it.
    (define (short9) (list (f9 1 2 3 4 5 6 7 8 9) (list 1 2 3)))))
EOF

cat > "$TMP/prog.scm" <<'EOF'
(import (scheme base) (scheme write) (t arity))
(define held f12)
(write (list (f9 1 2 3 4 5 6 7 8 9)
             (f10 1 2 3 4 5 6 7 8 9 10)
             (f12 1 2 3 4 5 6 7 8 9 10 11 12)
             (apply f12 1 2 3 (list 4 5 6 7 8 9 10 11 12))
             (held 1 2 3 4 5 6 7 8 9 10 11 12)
             (tail10 1 2 3 4 5 6 7 8 9 10 11 12)
             (short9)))
(newline)
EOF
# f9 lists parameters 1, 7, 8, 9; f12 lists 1 and 8-12; tail10 sees 8, 9, 10 twice.
EXPECTED='((1 7 8 9) 55 (1 8 9 10 11 12) (1 8 9 10 11 12) (1 8 9 10 11 12) ((first 8 9 10 (11 12)) second 8 9 10) ((1 7 8 9) (1 2 3)))'

check() { # path file
  local last
  last="$(awk 'NF {last=$0} END {print last}' "$2")"
  if [ "$last" != "$EXPECTED" ]; then
    echo "library arity $1 failed: expected $EXPECTED, got $last" >&2
    cat "$2" >&2
    exit 1
  fi
  say "verify library arity $1 -> $2 [9, 10, 12 fixed parameters; direct, apply, value, tail]"
}

say "run 9-12 parameter library procedures -> $TMP/run.out"
"$EMIT" run "${COMMON[@]}" "$TMP/prog.scm" > "$TMP/run.out" 2> "$TMP/run.err" || {
  cat "$TMP/run.err" >&2; exit 1; }
check run "$TMP/run.out"

say "run 9-12 parameter library procedures -> $TMP/repl.out [REPL]"
"$EMIT" repl "${COMMON[@]}" < "$TMP/prog.scm" > "$TMP/repl.out" 2> "$TMP/repl.err" || {
  cat "$TMP/repl.err" >&2; exit 1; }
check repl "$TMP/repl.out"

say "build 9-12 parameter library procedures -> $TMP/standalone"
"$EMIT" build "$TMP/prog.scm" "${COMMON[@]}" -o "$TMP/standalone" > "$TMP/build.out" 2> "$TMP/build.err" || {
  cat "$TMP/build.err" >&2; exit 1; }
(cd "$TMP" && env -u EMIT_MANIFEST -u EMIT_LIBRARY_PATH PATH=/usr/bin:/bin ./standalone) \
  > "$TMP/standalone.out"
check standalone "$TMP/standalone.out"

# The wrong argument count past K is the ordinary arity error.  The procedure is
# called through a variable so the call is not rejected statically.
for n in 8 10; do
  args="$(seq -s ' ' 1 "$n")"
  printf '%s\n' '(import (scheme base) (scheme write) (t arity))' "(define g f9)" "(write (g $args))" \
    > "$TMP/bad$n.scm"
  say "verify a $n-argument call to a 9-parameter library procedure -> arity error"
  if "$EMIT" run "${COMMON[@]}" "$TMP/bad$n.scm" > "$TMP/bad$n.out" 2> "$TMP/bad$n.err"; then
    echo "library arity: a $n-argument call to f9 succeeded" >&2; cat "$TMP/bad$n.out" >&2; exit 1
  fi
  grep -Fq "arity error: expected 9 argument(s), got $n" "$TMP/bad$n.err" || {
    echo "library arity: wrong diagnostic for a $n-argument call" >&2; cat "$TMP/bad$n.err" >&2; exit 1; }
done

# IR: inside the library, the nine-argument call to f9 passes an overflow vector and
# the three-argument list call beside it passes ptr null with no allocation.
say "emit library IR -> $TMP/ir"
"$EMIT" lib "$TMP/lib/t/arity.sld" -o "$TMP/ir" > /dev/null 2> "$TMP/lib.err" || {
  cat "$TMP/lib.err" >&2; exit 1; }
awk '/^define fastcc i64 @"t\.arity:code:short9"/ {p=1} p {print} p && /^}/ {exit}' \
  "$TMP/ir/t.arity.ll" > "$TMP/short9.ll"
check_ir() { # file
  local nine short
  # Match by the argc operand: the f9 call is indirect, so it carries no label.
  nine="$(grep -c 'call fastcc i64.*(i64 [^,]*, i64 9, .*ptr %t[0-9]*)' "$1" || true)"
  short="$(grep -c 'call fastcc i64.*(i64 [^,]*, i64 3, .*ptr null)' "$1" || true)"
  [ "$nine" -ge 1 ] && [ "$short" -ge 1 ]
}
if ! check_ir "$TMP/short9.ll"; then
  echo "library arity IR: expected an overflow vector on the 9-argument call and ptr null on the 3-argument call" >&2
  cat "$TMP/short9.ll" >&2
  exit 1
fi
# A short call that passed a vector must be rejected, or the check proves nothing.
sed 's/ptr null)/ptr %t1)/' "$TMP/short9.ll" > "$TMP/short9-bad.ll"
if check_ir "$TMP/short9-bad.ll"; then
  echo "library arity IR: the check accepted a short call that passes an overflow vector" >&2
  exit 1
fi
say "verified library arity [run, repl, standalone, arity errors 8 and 10, IR with negative control]"
