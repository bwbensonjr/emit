#!/usr/bin/env bash
# Deep non-tail recursion, EMIT_STACK_SIZE, and the stack-overflow diagnostic on every
# execution path (core-language spec, issue #216).
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain stack depth diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
unset EMIT_STACK_SIZE
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")
fail() { echo "stack depth: $*" >&2; exit 1; }

# The shell's own limit stays at the platform default, so a pass shows the runtime's
# stack, not a raised ulimit.
ulimit -s 8192 2>/dev/null || true

build_exe() { # name source
  "$EMIT" build "$2" "${COMMON[@]}" -o "$TMP/$1" > "$TMP/$1.build.out" 2> "$TMP/$1.build.err" ||
    { cat "$TMP/$1.build.err" >&2; fail "emit build $2 failed"; }
}
run_exe() { # name [env assignments...]
  local name=$1; shift
  (cd "$TMP" && env -u EMIT_MANIFEST -u EMIT_LIBRARY_PATH "$@" PATH=/usr/bin:/bin "./$name")
}

cat > "$TMP/deep.scm" <<'EOF'
(import (scheme base) (scheme write))
(define (build n) (if (= n 0) '() (cons n (build (- n 1)))))
(write (length (build 1000000)))
(newline)
EOF
build_exe deep "$TMP/deep.scm"

# --- a million-deep non-tail recursion at the default stack ----------------------
say "run 1000000-deep non-tail recursion -> $TMP/deep.run.out"
"$EMIT" run "${COMMON[@]}" "$TMP/deep.scm" > "$TMP/deep.run.out" 2> "$TMP/deep.run.err" ||
  { cat "$TMP/deep.run.err" >&2; fail "emit run of the deep recursion failed"; }
grep -Fxq 1000000 "$TMP/deep.run.out" || fail "emit run printed $(cat "$TMP/deep.run.out")"
say "run 1000000-deep non-tail recursion -> $TMP/deep.repl.out [REPL]"
"$EMIT" repl "${COMMON[@]}" < "$TMP/deep.scm" > "$TMP/deep.repl.out" 2> "$TMP/deep.repl.err" ||
  { cat "$TMP/deep.repl.err" >&2; fail "emit repl of the deep recursion failed"; }
grep -Fxq 1000000 "$TMP/deep.repl.out" || fail "emit repl printed $(cat "$TMP/deep.repl.out")"
say "run 1000000-deep non-tail recursion -> $TMP/deep.exe.out [standalone]"
run_exe deep > "$TMP/deep.exe.out" 2> "$TMP/deep.exe.err" ||
  { cat "$TMP/deep.exe.err" >&2; fail "the built executable failed the deep recursion"; }
grep -Fxq 1000000 "$TMP/deep.exe.out" || fail "the executable printed $(cat "$TMP/deep.exe.out")"

# --- EMIT_STACK_SIZE, in megabytes, on emit run and the executable ----------------
expect_overflow() { # label status-file err-file
  [ "$(cat "$2")" = 1 ] || fail "$1: expected exit 1 on stack overflow, got $(cat "$2")"
  grep -Fq 'stack overflow' "$3" || { cat "$3" >&2; fail "$1: no stack overflow diagnostic"; }
}
for size in 16 2048; do
  say "run the deep recursion with EMIT_STACK_SIZE=$size [run, standalone]"
  set +e
  EMIT_STACK_SIZE=$size "$EMIT" run "${COMMON[@]}" "$TMP/deep.scm" > "$TMP/s$size.run.out" 2> "$TMP/s$size.run.err"
  echo $? > "$TMP/s$size.run.status"
  run_exe deep EMIT_STACK_SIZE=$size > "$TMP/s$size.exe.out" 2> "$TMP/s$size.exe.err"
  echo $? > "$TMP/s$size.exe.status"
  set -e
  if [ "$size" = 16 ]; then
    expect_overflow "EMIT_STACK_SIZE=16 emit run" "$TMP/s16.run.status" "$TMP/s16.run.err"
    expect_overflow "EMIT_STACK_SIZE=16 executable" "$TMP/s16.exe.status" "$TMP/s16.exe.err"
  else
    for p in run exe; do
      [ "$(cat "$TMP/s$size.$p.status")" = 0 ] && grep -Fxq 1000000 "$TMP/s$size.$p.out" ||
        { cat "$TMP/s$size.$p.err" >&2; fail "EMIT_STACK_SIZE=$size $p did not print 1000000"; }
    done
  fi
done

say "verify invalid EMIT_STACK_SIZE values are reported before Scheme runs"
printf '%s\n' '(import (scheme base) (scheme write))' '(write (quote ran))' > "$TMP/ran.scm"
build_exe ran "$TMP/ran.scm"
for bad in 0 -5 512M big; do
  for p in run exe; do
    set +e
    if [ $p = run ]; then
      EMIT_STACK_SIZE=$bad "$EMIT" run "${COMMON[@]}" "$TMP/ran.scm" > "$TMP/bad.out" 2> "$TMP/bad.err"
    else
      run_exe ran EMIT_STACK_SIZE=$bad > "$TMP/bad.out" 2> "$TMP/bad.err"
    fi
    status=$?
    set -e
    [ "$status" != 0 ] || fail "EMIT_STACK_SIZE=$bad ($p) was accepted"
    grep -Fq EMIT_STACK_SIZE "$TMP/bad.err" || { cat "$TMP/bad.err" >&2; fail "EMIT_STACK_SIZE=$bad ($p): no diagnostic"; }
    ! grep -Fq ran "$TMP/bad.out" || fail "EMIT_STACK_SIZE=$bad ($p) ran Scheme code"
  done
done

# --- unbounded recursion: exit 1, the diagnostic, earlier stdout preserved --------
cat > "$TMP/unbounded.scm" <<'EOF'
(import (scheme base) (scheme write))
(display "before")
(newline)
(define (f n) (+ 1 (f n)))
(f 0)
EOF
build_exe unbounded "$TMP/unbounded.scm"
say "verify unbounded recursion is diagnosed [run, standalone at the default stack]"
set +e
EMIT_STACK_SIZE=64 "$EMIT" run "${COMMON[@]}" "$TMP/unbounded.scm" > "$TMP/u.run.out" 2> "$TMP/u.run.err"
echo $? > "$TMP/u.run.status"
run_exe unbounded > "$TMP/u.exe.out" 2> "$TMP/u.exe.err"
echo $? > "$TMP/u.exe.status"
set -e
for p in run exe; do
  expect_overflow "unbounded recursion ($p)" "$TMP/u.$p.status" "$TMP/u.$p.err"
  grep -Fxq before "$TMP/u.$p.out" || fail "unbounded recursion ($p) lost the earlier output"
done

say "verify guard does not catch stack exhaustion"
cat > "$TMP/guarded.scm" <<'EOF'
(import (scheme base) (scheme write))
(define (f n) (+ 1 (f n)))
(guard (e (else (display "caught") (newline))) (f 0))
EOF
set +e
EMIT_STACK_SIZE=16 "$EMIT" run "${COMMON[@]}" "$TMP/guarded.scm" > "$TMP/g.out" 2> "$TMP/g.err"
echo $? > "$TMP/g.status"
set -e
expect_overflow "guarded recursion" "$TMP/g.status" "$TMP/g.err"
! grep -Fq caught "$TMP/g.out" || fail "a guard clause caught stack exhaustion"

say "verify stack exhaustion ends a REPL session with the diagnostic"
set +e
EMIT_STACK_SIZE=16 "$EMIT" repl "${COMMON[@]}" < "$TMP/unbounded.scm" > "$TMP/r.out" 2> "$TMP/r.err"
echo $? > "$TMP/r.status"
set -e
expect_overflow "REPL recursion" "$TMP/r.status" "$TMP/r.err"

# --- append and list-copy run in bounded stack ------------------------------------
cat > "$TMP/lists.scm" <<'EOF'
(import (scheme base) (scheme write))
(define (down n) (let lp ((i 0) (acc '())) (if (= i n) acc (lp (+ i 1) (cons i acc)))))
(write (length (append (down 500000) (down 500000))))
(newline)
(write (length (list-copy (down 1000000))))
(newline)
(write (list (let ((t (list 3 4))) (eq? t (cddr (append (list 1 2) t))))
             (append '() '() 5)
             (list-copy 7)
             (list-copy '(1 2 . 3))
             (let ((l (list 1 2))) (eq? l (list-copy l)))))
(newline)
EOF
printf '1000000\n1000000\n(#t 5 7 (1 2 . 3) #f)\n' > "$TMP/lists.expected"
build_exe lists "$TMP/lists.scm"
say "verify 1000000-element append and list-copy with EMIT_STACK_SIZE=8 [run, standalone]"
EMIT_STACK_SIZE=8 "$EMIT" run "${COMMON[@]}" "$TMP/lists.scm" > "$TMP/lists.run.out" 2> "$TMP/lists.run.err" ||
  { cat "$TMP/lists.run.err" >&2; fail "append/list-copy under emit run"; }
run_exe lists EMIT_STACK_SIZE=8 > "$TMP/lists.exe.out" 2> "$TMP/lists.exe.err" ||
  { cat "$TMP/lists.exe.err" >&2; fail "append/list-copy in the executable"; }
for p in run exe; do
  diff -u "$TMP/lists.expected" "$TMP/lists.$p.out" >&2 || fail "append/list-copy results ($p)"
done
say "verified stack depth [1M deep on run, repl, standalone; EMIT_STACK_SIZE; overflow diagnostics; append, list-copy]"
