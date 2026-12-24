#!/usr/bin/env bash
# Hot-path overheads (change remove-hot-path-overheads, docs/PERFORMANCE.md P30-P36).
#
# 1. Every fixture in test/performance/hot-paths/ prints its NAME.expected (taken from
#    Chez Scheme 10.4.1) on `emit run` and on an `emit build` executable.
# 2. Structural checks, one section per overhead, that the generated code or the linked
#    executable no longer pays it.  No timing is checked here; tools/performance-measure.py
#    does that by hand (test/performance/README.md).
#
# Usage: test/hot-path-tests.sh [NAME...]   (NAME limits part 1 to those fixtures and skips
#        part 2, unless HOT_PATH_STRUCTURE=1)
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
DIR="$ROOT/test/performance/hot-paths"
TMP="$(mktemp -d)"

# A watchdog.  This suite twice stopped making progress on a macOS CI runner and held the
# job for hours (pull request #292), and never did locally.  Past HOT_PATH_LIMIT seconds
# it records every process the suite is running, with a stack sample of each on macOS,
# then kills them, so the suite fails at once and its log says where it was.
LIMIT="${HOT_PATH_LIMIT:-600}"
descendants() {  # PID -> every descendant PID, one per line
  ps -A -o pid= -o ppid= | awk -v root="$1" '
    { parent[$1] = $2 }
    END { for (p in parent) { q = p
            while ((q in parent) && q != root && q > 1) q = parent[q]
            if (q == root && p != root) print p } }'
}
watchdog() {
  set +e +o pipefail  # a diagnosis that fails partway must still report and kill
  local self skip pid stuck=""
  self="$(exec sh -c 'echo $PPID')"
  sleep "$LIMIT"
  skip=" $(echo $(descendants "$self")) $self "
  for pid in $(descendants "$$"); do
    case "$skip" in *" $pid "*) continue ;; esac
    case "$(ps -o comm= -p "$pid" 2>/dev/null)" in *bash|*sh|sleep|*timeout|"") continue ;; esac
    stuck="$stuck $pid"
  done
  {
    echo "hot-path: still running after ${LIMIT}s; the suite's processes:"
    for pid in $stuck; do
      ps -o pid= -o etime= -o command= -p "$pid"
      if command -v sample > /dev/null 2>&1; then
        # Every thread but the collector's markers, 40 lines each.
        sample "$pid" 1 2>/dev/null | awk '
          /^Call graph:/ { on = 1; next }
          /^Total number in stack/ { on = 0 }
          !on { next }
          /^    [0-9]+ Thread_/ { show = ($0 !~ /GC-marker/); n = 0 }
          show && n++ < 40'
      elif [ -r "/proc/$pid/wchan" ]; then
        echo "  state $(awk '{print $3}' "/proc/$pid/stat") wchan $(cat "/proc/$pid/wchan")"
      fi
    done
  } > "$TMP/watchdog.txt" 2>&1
  for pid in $stuck; do kill -9 "$pid" 2>/dev/null; done
}
watchdog &
WATCHDOG=$!

cleanup() {
  local status=$?
  set +e
  # The watchdog first, so it cannot report its sleep's death; then the sleep.
  local nap; nap="$(pgrep -P "$WATCHDOG" 2>/dev/null)"
  kill "$WATCHDOG" 2>/dev/null; wait "$WATCHDOG" 2>/dev/null
  [ -n "$nap" ] && kill $nap 2>/dev/null
  if [ -s "$TMP/watchdog.txt" ]; then
    say "hot-path: FAILED -- the watchdog stopped the suite after ${LIMIT}s"
    cat "$TMP/watchdog.txt" >&2
    status=1
  fi
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain hot-path diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
  exit "$status"
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null

pass=0; failn=0
ok()   { pass=$((pass + 1)); vsay "  [PASS] $*"; }
fail() { failn=$((failn + 1)); say "  [FAIL] $*"; }

# check LABEL FILE NEEDLE: pass when FILE contains NEEDLE (fixed string).
check_has() {
  if grep -qF -- "$3" "$2"; then ok "$1"; else fail "$1: lacks $3"; fi
}
# check_lacks LABEL FILE NEEDLE: pass when FILE does not contain NEEDLE.
check_lacks() {
  if grep -qF -- "$3" "$2"; then fail "$1: contains $3"; else ok "$1"; fi
}

# build_exe NAME SRC [OPTION...]: deliver SRC to $TMP/NAME.exe, quietly.
build_exe() {
  local name="$1" src="$2"; shift 2
  EMIT_VERBOSITY=quiet "$EMIT" build "$src" -o "$TMP/$name.exe" "$@" 2> "$TMP/$name.build.err"
}

# ---- 1. fixture outputs on both execution paths ----------------------------------------
if [ "$#" -gt 0 ]; then names=("$@")
else names=(); for f in "$DIR"/*.scm; do names+=("$(basename "$f" .scm)"); done; fi
say "hot-path fixtures: ${#names[@]} programs on emit run and emit build"
for name in "${names[@]}"; do
  src="$DIR/$name.scm"
  if EMIT_VERBOSITY=quiet "$EMIT" run -L "$DIR/lib" "$src" > "$TMP/$name.run.out" 2> "$TMP/$name.run.err" \
      && cmp -s "$TMP/$name.run.out" "$DIR/$name.expected"; then ok "$name (run)"
  else fail "$name (run)"; tail -5 "$TMP/$name.run.err" >&2 || true; fi
  if build_exe "$name" "$src" -L "$DIR/lib" && "$TMP/$name.exe" > "$TMP/$name.build.out" 2>> "$TMP/$name.build.err" \
      && cmp -s "$TMP/$name.build.out" "$DIR/$name.expected"; then ok "$name (build)"
  else fail "$name (build)"; tail -5 "$TMP/$name.build.err" >&2 || true; fi
done
[ "$#" -gt 0 ] && [ -z "${HOT_PATH_STRUCTURE:-}" ] && { say "hot-path: $pass passed, $failn failed"; [ "$failn" -eq 0 ]; exit; }

# ---- 2. structural checks ---------------------------------------------------------------
. tools/llvm-env.sh > /dev/null 2>&1 || true
# A disassembler: LLVM's beside the toolchain, else one on PATH. A toolchain may ship
# without llvm-objdump (CI's LLVM 23 does), and on Linux a plain `objdump` is GNU binutils,
# which names the one-symbol option differently.
OBJDUMP=""
for c in "${EMIT_LLVM_BIN:+$EMIT_LLVM_BIN/}llvm-objdump" llvm-objdump objdump; do
  command -v "$c" > /dev/null 2>&1 && { OBJDUMP="$c"; break; }
done
if "$OBJDUMP" --version 2>/dev/null | grep -q LLVM; then ONE_SYMBOL="--disassemble-symbols="
else ONE_SYMBOL="--disassemble="; fi
say "disassembler: ${OBJDUMP:-none}"

# disasm EXE SYMBOL-SUFFIX: the disassembly of the one function whose symbol ends with
# SYMBOL-SUFFIX (Mach-O symbols carry a leading underscore, ELF ones do not).
disasm() {
  local sym
  [ -n "$OBJDUMP" ] || { echo "no disassembler"; return; }
  sym="$("$OBJDUMP" -t "$1" | awk '{print $NF}' | grep -E "^_?$2\$" | head -1)"
  [ -n "$sym" ] || { echo "no symbol $2" ; return; }
  "$OBJDUMP" -d --no-show-raw-insn "$ONE_SYMBOL$sym" "$1"
}

# P30 / design D1: units are linked for the runtime's target, so the runtime inlines.
if [ -x "$TMP/assoc.exe" ] || build_exe assoc "$DIR/assoc.scm"; then
  disasm "$TMP/assoc.exe" 'scheme\.base:code:assq' > "$TMP/assq.s"
  check_has "assq disassembled" "$TMP/assq.s" "code:assq"
  if grep -Eq '<_?rt_(car|cdr|null_p|eq_p)(@plt)?>' "$TMP/assq.s"; then
    fail "assq calls a runtime accessor out of line"; grep -E '<_?rt_' "$TMP/assq.s" >&2
  else ok "assq inlines rt_car, rt_cdr, rt_null_p, rt_eq_p"; fi
else fail "assoc does not build"; fi
EMIT_VERBOSITY=verbose "$EMIT" build "$DIR/tak.scm" -o "$TMP/tak-v.exe" > /dev/null 2> "$TMP/tak-v.err" || true
check_has "verbose build names the target CPU" "$TMP/tak-v.err" "-> target-cpu "
check_has "verbose build says the stamp came from the C compiler" "$TMP/tak-v.err" \
  "from the toolchain C compiler"
EMIT_VERBOSITY=quiet "$EMIT" run --emit "$DIR/tak.scm" > "$TMP/tak.ll" 2> /dev/null || true
check_has "emit run --emit wrote IR" "$TMP/tak.ll" "define "
check_lacks "emit run --emit IR has no target-cpu" "$TMP/tak.ll" "target-cpu"
check_lacks "emit run --emit IR has no target-features" "$TMP/tak.ll" "target-features"
mkdir -p "$TMP/lib/t"
printf '(define-library (t a) (export f) (import (scheme base))\n (begin (define (f x) (car x))))\n' \
  > "$TMP/lib/t/a.sld"
EMIT_VERBOSITY=quiet "$EMIT" lib "$TMP/lib/t/a.sld" -o "$TMP/lib-out" > /dev/null 2>&1 || true
check_has "emit lib wrote IR" "$TMP/lib-out/t.a.ll" "define "
check_lacks "emit lib IR has no target-cpu" "$TMP/lib-out/t.a.ll" "target-cpu"
cached="$(grep -rl 'target-cpu\|target-features' "$EMIT_CACHE" 2>/dev/null | head -1 || true)"
if [ -z "$cached" ]; then ok "cached IR has no target attributes"
else fail "cached IR carries target attributes: $cached"; fi

# P31 / design D2: no escape saves or restores the signal mask.  The C names map to
# different symbols per object format: on Mach-O C `setjmp` is `_setjmp` and the mask-free
# `_setjmp` is `__setjmp`; on ELF (glibc, musl) C `setjmp` is a macro for the mask-free
# `_setjmp`, and the mask-saving forms are `setjmp`, `__sigsetjmp`, `longjmp`, `siglongjmp`.
if [ "$(uname)" = Darwin ]; then
  mask_saving='^_(setjmp|longjmp|sigsetjmp|siglongjmp)$'; mask_free='^__setjmp$'
else
  mask_saving='^(setjmp|longjmp|sigsetjmp|__sigsetjmp|siglongjmp)$'; mask_free='^_setjmp$'
fi
check_jumps() {  # check_jumps LABEL BINARY
  nm -u "$2" 2>/dev/null | awk '{print $NF}' | sed 's/@.*//' > "$TMP/undef.txt"
  if grep -Eq "$mask_saving" "$TMP/undef.txt"; then
    fail "$1 references a mask-saving jump: $(grep -E "$mask_saving" "$TMP/undef.txt" | tr '\n' ' ')"
  elif ! grep -Eq "$mask_free" "$TMP/undef.txt"; then
    fail "$1 references no mask-free _setjmp"
  else ok "$1 uses only the mask-free jump pair"; fi
}
check_jumps "build/emit" "$EMIT"
check_jumps "a delivered executable" "$TMP/assoc.exe"

# P35 / design D3: small objects come from the runtime's inline fast path.
# A long live list survives many collections on a small heap, on every path.
STRESS="$ROOT/test/hot-path/gc-stress.scm"
stress_ok() {  # stress_ok LABEL COMMAND...
  local label="$1"; shift
  if GC_INITIAL_HEAP_SIZE=1048576 "$@" > "$TMP/stress.out" 2> "$TMP/stress.err" \
      && cmp -s "$TMP/stress.out" "$ROOT/test/hot-path/gc-stress.expected"; then ok "$label"
  else fail "$label"; head -5 "$TMP/stress.out" "$TMP/stress.err" >&2 || true; fi
}
stress_ok "gc stress (run)" env EMIT_VERBOSITY=quiet "$EMIT" run "$STRESS"
if build_exe gc-stress "$STRESS"; then stress_ok "gc stress (build)" "$TMP/gc-stress.exe"
else fail "gc stress does not build"; fi
if build_exe gc-stress-static "$STRESS" --static-gc; then
  stress_ok "gc stress (build --static-gc)" "$TMP/gc-stress-static.exe"
else fail "gc stress does not build with --static-gc"; tail -3 "$TMP/gc-stress-static.build.err" >&2; fi
# rt_cons inlines into reverse: its fast path calls nothing in libgc, only the
# runtime's out-of-line refill.
if [ -x "$TMP/alloc.exe" ] || build_exe alloc "$DIR/alloc.scm"; then
  disasm "$TMP/alloc.exe" 'scheme\.base:code:reverse' > "$TMP/reverse.s"
  check_has "reverse disassembled" "$TMP/reverse.s" "code:reverse"
  if grep -Eq '<_?(GC_malloc|GC_malloc_atomic|GC_malloc_kind|rt_cons)(@plt)?>' "$TMP/reverse.s"; then
    fail "reverse calls the allocator out of line"; grep -E '<_?(GC_|rt_cons)' "$TMP/reverse.s" >&2
  else ok "rt_cons inlines into reverse with no libgc call"; fi
  check_has "reverse refills out of line" "$TMP/reverse.s" "rt_alloc_refill"
else fail "alloc does not build"; fi
# Flonums are pointer-free, so their bits are never scanned as references.
sed -n '/^val rt_make_flonum/,/^}/p' "$ROOT/src/runtime/runtime.c" > "$TMP/make-flonum.c"
check_has "rt_make_flonum allocates pointer-free" "$TMP/make-flonum.c" "GC_I_PTRFREE"

# ir_of NAME: the --no-prelude IR of test/hot-path/NAME.scm, so it holds only that
# program's own code; also check that the program prints NAME.expected.
ir_of() {
  local src="$ROOT/test/hot-path/$1.scm"
  EMIT_VERBOSITY=quiet "$EMIT" run --emit --no-prelude "$src" > "$TMP/$1.ll" 2> "$TMP/$1.ir.err" || true
  if EMIT_VERBOSITY=quiet "$EMIT" run --no-prelude "$src" 2> "$TMP/$1.err" \
      | cmp -s - "$ROOT/test/hot-path/$1.expected"; then ok "$1 output"
  else fail "$1 output"; tail -3 "$TMP/$1.err" >&2 || true; fi
}
allocs() { grep -c 'call ptr @rt_alloc_words(' "$1" || true; }

# P33 / design D4: closures that capture no run-time value are constant globals.
ir_of static-lambda
if [ "$(allocs "$TMP/static-lambda.ll")" = 0 ]; then ok "a capture-free lambda in a loop allocates nothing"
else fail "a capture-free lambda in a loop calls rt_alloc_words"; fi
check_has "a capture-free lambda is a constant global" "$TMP/static-lambda.ll" "= private constant [1 x i64]"
ir_of static-loop
if [ "$(allocs "$TMP/static-loop.ll")" = 0 ]; then ok "a self-only named let allocates no closure"
else fail "a self-only named let calls rt_alloc_words"; fi
ir_of capturing-lambda
if [ "$(allocs "$TMP/capturing-lambda.ll")" -ge 1 ]; then ok "a capturing lambda still allocates"
else fail "a capturing lambda no longer allocates"; fi

# P32 / design D6: a variadic primitive used as a value has a two-argument entry.
for path in run build; do
  src="$ROOT/test/hot-path/binary-entry.scm"
  if [ "$path" = run ]; then EMIT_VERBOSITY=quiet "$EMIT" run "$src" > "$TMP/binary.$path.out" 2> "$TMP/binary.err" || true
  elif build_exe binary-entry "$src"; then "$TMP/binary-entry.exe" > "$TMP/binary.$path.out" 2> "$TMP/binary.err" || true
  else : > "$TMP/binary.$path.out"; fi
  if cmp -s "$TMP/binary.$path.out" "$ROOT/test/hot-path/binary-entry.expected"; then
    ok "two-argument results and errors match direct calls ($path)"
  else fail "two-argument results and errors ($path)"; diff "$ROOT/test/hot-path/binary-entry.expected" "$TMP/binary.$path.out" | head -5 >&2 || true; fi
done
EMIT_VERBOSITY=quiet "$EMIT" run --emit "$DIR/fold-plus.scm" > "$TMP/fold-plus.ll" 2> /dev/null || true
# Every binaryN: block, up to its foldN: successor, must neither build a rest list nor allocate.
awk '/^binary[0-9]+:/ {inb=1; n++} /^fold[0-9]+:/ {inb=0} inb' "$TMP/fold-plus.ll" > "$TMP/binary-blocks.ll"
if [ ! -s "$TMP/binary-blocks.ll" ]; then fail "fold-plus IR has no two-argument entry"
elif grep -Eq 'rt_build_rest|rt_alloc_words' "$TMP/binary-blocks.ll"; then
  fail "a two-argument entry builds a rest list or allocates"
else ok "the two-argument entry of + builds no rest list and allocates nothing"; fi

# P34 / design D5: a flonum literal is a constant object; a quoted symbol is interned once.
ir_of flonum-literal
check_has "a flonum literal in a loop is a constant object" "$TMP/flonum-literal.ll" \
  "{ i64 8, double 0.5 }"
if grep -Eq 'call [^@]*@(rt_flonum_lit|strtod|rt_make_flonum)\(' "$TMP/flonum-literal.ll"; then
  fail "a flonum literal is parsed or allocated at run time"
else ok "a flonum literal calls neither a parser nor an allocator"; fi

ir_of symbol-literal
calls="$(grep -c 'call i64 @rt_intern(' "$TMP/symbol-literal.ll" || true)"
guarded="$(grep -c '^intern[0-9]*:' "$TMP/symbol-literal.ll" || true)"
if [ "$calls" -ge 1 ] && [ "$calls" = "$guarded" ]; then
  ok "every rt_intern call sits behind its slot test ($calls sites)"
else fail "rt_intern calls ($calls) are not all behind a slot test ($guarded)"; fi
check_has "a quoted symbol has a cache slot" "$TMP/symbol-literal.ll" "@.sym.slot."

# Change immutable-literals-and-hot-path-sweep, design D3: string, bytevector, and constant
# vector literals are static immutable objects, built at most once.
ir_of string-literal
check_lacks "a string literal in a loop calls no rt_make_string" "$TMP/string-literal.ll" \
  "call i64 @rt_make_string("
check_has "a string literal is a constant immutable string object" "$TMP/string-literal.ll" \
  "{ i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5,"
objs="$(grep -c '^@\.str\.obj\.[0-9]* = ' "$TMP/string-literal.ll" || true)"
if [ "$objs" = 1 ]; then ok "two occurrences of one string literal share one object"
else fail "two occurrences of \"hello\" produced $objs string objects"; fi

ir_of vector-literal
if grep -Eq 'call i64 @rt_(make_vector|vector_set|make_bytevector|bytevector_u8_set)\(' "$TMP/vector-literal.ll"; then
  fail "a vector of constants is built at run time"
else ok "a vector of constants, and the bytevector and vector inside it, are static data"; fi
check_has "a constant vector refers to its flonum, string, bytevector, and inner vector" \
  "$TMP/vector-literal.ll" "[7 x i64] [i64 65538, i64 5, i64 8, i64 ptrtoint (ptr getelementptr (i8, ptr @.flo."

ir_of symbol-vector
check_has "a vector holding a symbol is built at run time" "$TMP/symbol-vector.ll" "call i64 @rt_make_vector("
check_has "a vector holding a symbol is frozen once filled" "$TMP/symbol-vector.ll" "call i64 @rt_freeze("

# Design D6: string-append used as a value joins its argument list in one runtime walk, and a
# non-string argument is still reported as a string-append error.
ir_of string-append-list
check_has "string-append as a value calls rt_string_append_list" "$TMP/string-append-list.ll" \
  "call i64 @rt_string_append_list("
printf '%s\n' '(display (guard (e ((error-object? e) (error-object-message e))) (apply string-append (list "a" 1 "b"))))' \
  > "$TMP/append-error.scm"
EMIT_VERBOSITY=quiet "$EMIT" run "$TMP/append-error.scm" > "$TMP/append-error.out" 2>&1 || true
check_has "apply string-append reports a non-string argument" "$TMP/append-error.out" "string-append: not a string"

# P36 / design D7: a variadic entry stages its positional arguments on the stack.
ir_of variadic
# Each function with a rest spill, whole: none may heap-allocate.  (A CALL's overflow
# vector still does, which is P27, so the check is confined to the entries.)
awk '/^define/ {buf=""; f=1} f {buf=buf $0 "\n"} /^}/ && f {if (buf ~ /%restspill = alloca/) printf "%s", buf; f=0}' \
  "$TMP/variadic.ll" > "$TMP/variadic-entries.ll"
if [ ! -s "$TMP/variadic-entries.ll" ]; then fail "no variadic entry spills to the stack"
elif grep -q 'call ptr @rt_alloc_words(' "$TMP/variadic-entries.ll"; then
  fail "a variadic entry heap-allocates its argument spill"
else ok "a variadic entry allocates only its rest list"; fi
check_has "a variadic self tail call is musttail" "$TMP/variadic.ll" "musttail call fastcc"

# P37: the checked path carries a double through an allocation-free back edge.
"$EMIT" run --emit "$DIR/flo-literal.scm" > "$TMP/flo-literal.ll"
if awk '/ = fadd double / {add=1; next}
        add && /br label %floloop[0-9]+$/ {found=1}
        {add=0}
        END {exit !found}' "$TMP/flo-literal.ll"; then
  ok "the literal recurrence branches directly with its native double"
else fail "the literal recurrence boxes at the back edge"; fi
check_has "the loop keeps a checked generic entry" "$TMP/flo-literal.ll" "label %loopgeneric"
check_has "the generic self call is musttail" "$TMP/flo-literal.ll" "musttail call fastcc"

say "hot-path: $pass passed, $failn failed  [${#names[@]} fixtures]"
[ "$failn" -eq 0 ]
