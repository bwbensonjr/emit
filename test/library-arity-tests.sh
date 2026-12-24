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
  (export f8 f9 f10 f12 f17 tail10 short9 pressure9 deep9)
  (import (scheme base))
  (begin
    (define (f8 a b c d e g h i) i)
    (define (f17 a b c d e g h i j k l m n o p q r) r)
    (define (f9 a b c d e g h i j) (list a h i j))
    (define (f10 a b c d e g h i j k) (+ a b c d e g h i j k))
    (define (f12 a b c d e g h i j k l m) (list a i j k l m))
    (define (pressure9 a b c d e g h i j)
      (let loop ((n 4) (blocks '()))
        (if (= n 0)
            (list a h i (car (vector-ref (car blocks) 0)))
            (loop (- n 1) (cons (make-vector 256 j) blocks)))))
    (define (deep9 n b c d e g h i j)
      (if (= n 0) (list b i j)
          (deep9 (- n 1) b c d e g h i (+ j 1))))
    ;; Ten fixed parameters and a rest list; the tail call passes its own ninth and
    ;; tenth parameters back and stops on the second iteration (no rest arguments).
    (define (tail10 a b c d e g h i j k . r)
      (if (null? r)
          (list 'second i j k)
          (cons (list 'first i j k r) (tail10 a b c d e g h i j k))))
    ;; A nine-parameter call from inside the library, and a short call beside it.
    (define (short9) (list (f9 1 2 3 4 5 6 7 8 9) (list 1 2 3)))))
EOF

cat > "$TMP/lib/t/forward.sld" <<'EOF'
(define-library (t forward)
  (export forward9)
  (import (scheme base) (t arity))
  (begin
    (define (forward9 a b c d e g h i j)
      (f9 a b c d e g h i (+ j 1)))))
EOF

cat > "$TMP/prog.scm" <<'EOF'
(import (scheme base) (scheme write) (t arity) (t forward))
(define held f12)
(write (list (f9 1 2 3 4 5 6 7 8 9)
             (f10 1 2 3 4 5 6 7 8 9 10)
             (f12 1 2 3 4 5 6 7 8 9 10 11 12)
             (apply f12 1 2 3 (list 4 5 6 7 8 9 10 11 12))
             (held 1 2 3 4 5 6 7 8 9 10 11 12)
             (tail10 1 2 3 4 5 6 7 8 9 10 11 12)
             (short9)
             (f8 1 2 3 4 5 6 7 8)
             (f9 10 2 3 4 5 6 7 8 (car (f9 11 2 3 4 5 6 7 8 9)))
             (forward9 1 2 3 4 5 6 7 8 9)
             (f17 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17)))
(newline)
EOF
# f9 lists parameters 1, 7, 8, 9; f12 lists 1 and 8-12; tail10 sees 8, 9, 10 twice.
EXPECTED='((1 7 8 9) 55 (1 8 9 10 11 12) (1 8 9 10 11 12) (1 8 9 10 11 12) ((first 8 9 10 (11 12)) second 8 9 10) ((1 7 8 9) (1 2 3)) 8 (10 7 8 11) (1 7 8 10) 17)'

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

say "emit imported call sites -> $TMP/prog.ll [fixed, nested, indirect, tail, above cap]"
"$EMIT" run --emit "${COMMON[@]}" "$TMP/prog.scm" > "$TMP/prog.ll"
awk '/^define i64 @scheme_entry/ {p=1} p {print} p && /^}/ {exit}' \
  "$TMP/prog.ll" > "$TMP/entry.ll"
awk '/^define fastcc i64 @"t\.forward:code:forward9"/ {p=1} p {print} p && /^}/ {exit}' \
  "$TMP/prog.ll" > "$TMP/forward9.ll"

# These single-call cases exercise all paths that must keep the existing ABI.
grep -Eq 'call fastcc i64 @"t\.arity:code:f8".*ptr null\)' "$TMP/entry.ll"
grep -Eq 'call fastcc i64 *%t[0-9]+\(i64 [^,]+, i64 12, .*ptr %t[0-9]+\)' "$TMP/entry.ll"
grep -Eq 'call ptr @rt_alloc_words\(i64 9\)' "$TMP/entry.ll"
grep -Eq 'call fastcc i64 @"t\.arity:code:f17".*ptr %t[0-9]+\)' "$TMP/entry.ll"
grep -Eq 'call ptr @rt_alloc_words\(i64 1\)' "$TMP/forward9.ll"
grep -Eq 'musttail call fastcc i64 @"t\.arity:code:f9".*ptr %t[0-9]+\)' "$TMP/forward9.ll"

# The three direct non-tail f9 calls share an entry slot with f10 and f12.
# The largest eligible call, f12, needs four overflow words.
scratch_calls="$(grep -Ec 'call fastcc i64 @"t\.arity:code:f9".*ptr %callspill\)' "$TMP/entry.ll" || true)"
if [ "$scratch_calls" != 3 ] \
    || [ "$(grep -Ec '%callspill = alloca i64, i64 4' "$TMP/entry.ll" || true)" != 1 ] \
    || ! grep -Eq 'call fastcc i64 @"t\.arity:code:f12".*ptr %callspill\)' "$TMP/entry.ll"; then
  echo "library arity IR: expected three non-tail f9 calls to share one caller stack slot" >&2
  cat "$TMP/entry.ll" >&2
  exit 1
fi
say "verified library overflow storage [null, shared stack, indirect, tail, above cap]"

cat > "$TMP/pressure.scm" <<'EOF'
(import (scheme base) (scheme write) (t arity) (t forward))
(write
  (let loop ((i 0) (checksum 0))
    (if (= i 30000)
        checksum
        (let* ((live (cons i (+ i 1)))
               (inner (pressure9 1 2 3 4 5 6 7 8 (cons i #f)))
               (outer (pressure9 10 2 3 4 5 6 17 18 (cons (car inner) #f)))
               (forward (forward9 1 2 3 4 5 6 7 8 i)))
          (if (and (equal? inner (list 1 7 8 i))
                   (equal? outer '(10 17 18 1))
                   (equal? forward (list 1 7 8 (+ i 1)))
                   (= (cdr live) (+ i 1)))
              (loop (+ i 1) (+ checksum (car live)))
              (error "bad overflow arguments" i inner outer forward live))))))
(newline)
(write (deep9 100000 2 3 4 5 6 7 8 9))
(newline)
EOF
printf '449985000\n(2 8 100009)\n' > "$TMP/pressure.expected"
say "run overflow pressure and forwarding -> $TMP/pressure.out [512 KiB stack]"
"$EMIT" build "${COMMON[@]}" "$TMP/pressure.scm" -o "$TMP/pressure" > "$TMP/pressure.build.out"
(ulimit -s 512; "$TMP/pressure") > "$TMP/pressure.out"
diff -u "$TMP/pressure.expected" "$TMP/pressure.out"

# Clear stack roots even when LLVM can prove the caller no longer reads them.
[ "$(grep -c 'store volatile i64 0' "$TMP/entry.ll")" -ge 4 ]
say "verified library overflow roots and tail forwarding [30,000 iterations, 100,000 tail calls]"
