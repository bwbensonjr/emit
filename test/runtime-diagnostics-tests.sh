#!/usr/bin/env bash
# Runtime diagnostics (change: add-static-error-context): an uncaught error names the
# procedure an arity error was raised for, where that procedure is defined, and which
# top-level form was running -- reported exactly once, and identically by emit run, an
# emit build executable, and emit repl's load.
#
# Fixtures are written into a temporary directory and every command runs from inside
# it with RELATIVE paths, because a recorded file name is the path as the user gave it;
# that keeps the expected bytes below the same on every machine.
set -uo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain runtime diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
unset EMIT_SHARED_CACHE
LIBS=(--no-manifest-chain --manifest "$ROOT/emit-libs.scm" -L "$ROOT/lib" -L lib)
pass=0
fail=0
ok() { pass=$((pass + 1)); say "ok   $*"; }
bad() { fail=$((fail + 1)); say "FAIL $*"; }
cd "$TMP" || exit 1
mkdir -p lib/aoc

say "runtime diagnostics: fixtures -> $TMP [emit run, emit build, emit repl]"

# expect NAME GOT-FILE EXPECTED-TEXT: byte comparison with a diff on failure
expect() {
  printf '%s' "$3" > "$2.expected"
  if cmp -s "$2.expected" "$2"; then ok "$1"
  else bad "$1"; diff "$2.expected" "$2" >&2; fi
}

# run_and_build NAME FILE: emit run FILE, then build it and run the executable; both
# stderrs land beside each other and must be byte-identical, with a non-zero exit.
run_and_build() {
  "$EMIT" run "${LIBS[@]}" "$2" > "$1.run.out" 2> "$1.run.err"
  local run_status=$?
  "$EMIT" build "${LIBS[@]}" -o "$1.bin" "$2" > "$1.build.log" 2>&1 || {
    bad "emit build $2"; cat "$1.build.log" >&2; return; }
  "./$1.bin" > "$1.bin.out" 2> "$1.bin.err"
  local bin_status=$?
  if [ "$run_status" != 0 ] && [ "$bin_status" != 0 ] && cmp -s "$1.run.err" "$1.bin.err"; then
    ok "$2: emit run and the built executable fail with byte-identical stderr"
  else
    bad "$2: run exit $run_status, build exit $bin_status, stderr differs:"
    diff "$1.run.err" "$1.bin.err" >&2
  fi
}

# --- an arity error names its callee and where it is defined ------------------------
cat > arity.scm <<'EOF'
(import (scheme base) (scheme write))

(define (f a b c) (+ a b c))
(display "start")
(newline)

(apply f (list 1 2))
EOF
run_and_build arity arity.scm
expect "arity error names f, its defining form, and the running form" arity.run.err \
'f: arity error: expected 3 argument(s), got 2
  f is defined at arity.scm:3
  while evaluating the top-level form at arity.scm:7
'
if [ "$(cat arity.run.out)" = start ]; then ok "program output before the error is kept"
else bad "program output before the error"; cat arity.run.out >&2; fi

# --- reported exactly once; no `emit run: trap:` line ------------------------------
cat > car.scm <<'EOF'
(import (scheme base))
(define (g x) (car x))
(g 5)
EOF
run_and_build car car.scm
expect "a primitive error is reported once with its running form" car.run.err \
'car: not a pair: got a fixnum
  while evaluating the top-level form at car.scm:3
'
if grep -q 'emit run: trap:' car.run.err arity.run.err; then bad "emit run still prints its trap line"
else ok "emit run prints no 'emit run: trap:' line"; fi

# --- a form spanning several lines reports its first line --------------------------
cat > span.scm <<'EOF'
(import (scheme base))
(define (two a b) (list a b))
(define result
  (let ((xs (list 1 2 3)))
    (map (lambda (x)
           x)
         (apply two xs))))
EOF
run_and_build span span.scm
expect "a multi-line form reports the line it begins on" span.run.err \
'two: arity error: expected 2 argument(s), got 3
  two is defined at span.scm:2
  while evaluating the top-level form at span.scm:3
'

# --- names inside procedures ---------------------------------------------------------
cat > inner.scm <<'EOF'
(import (scheme base))

(define (outer x)
  (define (step y z) (+ y z))
  (let loop ((i 0))
    (if (< i 2) (loop (+ i 1)) (apply step (list x)))))

(outer 5)
EOF
run_and_build inner inner.scm
expect "an internal define keeps its source name and its enclosing form's line" inner.run.err \
'step: arity error: expected 2 argument(s), got 1
  step is defined at inner.scm:3
  while evaluating the top-level form at inner.scm:8
'
cat > loop.scm <<'EOF'
(import (scheme base))
(define (count-down n)
  (let loop ((i n))
    (if (= i 0) (apply loop (list 1 2)) (loop (- i 1)))))
(count-down 3)
EOF
run_and_build loop loop.scm
if head -1 loop.run.err | grep -q '^loop: arity error: expected 1 argument(s), got 2$'; then
  ok "a named let reports its name"
else bad "named let name"; cat loop.run.err >&2; fi

# --- an anonymous procedure's message is unchanged -----------------------------------
cat > anon.scm <<'EOF'
(import (scheme base))
(apply (lambda (x) x) (list 1 2))
EOF
run_and_build anon anon.scm
expect "an anonymous lambda keeps the old message and has no defined-at line" anon.run.err \
'arity error: expected 1 argument(s), got 2
  while evaluating the top-level form at anon.scm:2
'

# --- guarded errors: the handler sees the name, nothing is printed -------------------
cat > guarded.scm <<'EOF'
(import (scheme base) (scheme write))
(define (f a b c) (+ a b c))
(display (guard (e (#t (error-object-message e))) (apply f (list 1 2))))
(newline)
(display (guard (e ((error-object? e) 'caught)) (car 5)))
(newline)
EOF
"$EMIT" run "${LIBS[@]}" guarded.scm > guarded.out 2> guarded.err
status=$?
expect "a guard handler sees the named message" guarded.out \
'f: arity error: expected 3 argument(s), got 2
caught
'
if [ "$status" = 0 ] && [ ! -s guarded.err ]; then ok "a guarded error writes nothing to stderr"
else bad "guarded error wrote to stderr or failed (exit $status)"; cat guarded.err >&2; fi

# --- a caught arity error does not decorate a later, unrelated error ----------------
cat > stale.scm <<'EOF'
(import (scheme base))
(define (f a b c) (+ a b c))
(guard (e (#t #f)) (apply f (list 1 2)))
(error "boom" 1)
EOF
"$EMIT" run "${LIBS[@]}" stale.scm > /dev/null 2> stale.err
expect "a later error does not inherit a stale defined-at line" stale.err \
'boom 1
  while evaluating the top-level form at stale.scm:4
'

# --- a long name never pushes the counts out of the message --------------------------
long=$(printf 'n%.0s' $(seq 1 200))
printf '(import (scheme base))\n(define (%s a b c) a)\n(apply %s (list 1 2))\n' \
  "$long" "$long" > long.scm
"$EMIT" run "${LIBS[@]}" long.scm > /dev/null 2> long.err
if head -1 long.err | grep -q 'arity error: expected 3 argument(s), got 2$'; then
  ok "a 200-character name is cut, the counts are kept"
else bad "long name truncation"; head -1 long.err >&2; fi

# --- standard input -------------------------------------------------------------------
"$EMIT" run "${LIBS[@]}" - < car.scm > /dev/null 2> stdin.err
expect "source read from standard input is reported as <stdin>" stdin.err \
'car: not a pair: got a fixnum
  while evaluating the top-level form at <stdin>:3
'

# --- a library procedure reports its conventional path -------------------------------
cat > lib/aoc/grid.sld <<'EOF'
(define-library (aoc grid)
  (import (scheme base))
  (export cell)
  (begin
    (define size 3)

    (define (cell g r c) (vector-ref g (+ (* r size) c)))))
EOF
cat > grid.scm <<'EOF'
(import (scheme base) (aoc grid))
(define g (make-vector 9 0))
(apply cell (list g 1))
EOF
run_and_build grid grid.scm
expect "a library callee is located by its library-relative path" grid.run.err \
'cell: arity error: expected 3 argument(s), got 2
  cell is defined at aoc/grid.sld:7
  while evaluating the top-level form at grid.scm:3
'

# --- the same library compiles to the same artifact from another directory ----------
mkdir -p elsewhere here there
"$EMIT" lib lib/aoc/grid.sld -o here "${LIBS[@]}" > /dev/null 2>&1
(cd elsewhere && "$EMIT" lib ../lib/aoc/grid.sld -o ../there --no-manifest-chain \
   --manifest "$ROOT/emit-libs.scm" -L "$ROOT/lib" -L ../lib > /dev/null 2>&1)
here_ll=$(ls here/*.ll 2>/dev/null | head -1)
there_ll=$(ls there/*.ll 2>/dev/null | head -1)
if [ -n "$here_ll" ] && [ -n "$there_ll" ] && cmp -s "$here_ll" "$there_ll" \
    && grep -q 'aoc/grid.sld' "$here_ll"; then
  ok "a library artifact is byte-identical from two working directories"
else bad "library artifacts differ across working directories"; fi

# --- emit repl: load ------------------------------------------------------------------
repl() { "$EMIT" repl "${LIBS[@]}" > "$1.out" 2> "$1.err"; }
printf '(load "arity.scm")\n(+ 1 2)\n' | repl load
expect "a failed load is one !trap line with its context, and the session survives" load.out \
'start
!trap: load: arity.scm: f: arity error: expected 3 argument(s), got 2
  f is defined at arity.scm:3
  while evaluating the top-level form at arity.scm:7
3
'
if grep -q 'arity error' load.err; then bad "the REPL copied the message to stderr"; cat load.err >&2
else ok "the REPL writes no copy of the message to stderr"; fi

cat > inner-load.scm <<'EOF'
(import (scheme base))


(car 5)
EOF
cat > outer-load.scm <<'EOF'
(import (scheme base))
(load "inner-load.scm")
EOF
printf '(load "outer-load.scm")\n' | repl nested
if grep -qx '  while evaluating the top-level form at inner-load.scm:4' nested.out; then
  ok "a nested load reports the innermost file and line"
else bad "nested load location"; cat nested.out >&2; fi

cat > quiet.scm <<'EOF'
(define quiet 1)
EOF
cat > after-load.scm <<'EOF'
(import (scheme base))
(load "quiet.scm")
(car quiet)
EOF
printf '(load "after-load.scm")\n' | repl restored
if grep -qx '  while evaluating the top-level form at after-load.scm:3' restored.out; then
  ok "the running form is the outer file's again after a load returns"
else bad "location after a load returns"; cat restored.out >&2; fi

cat > defs.scm <<'EOF'
(import (scheme base))

(define (f a b c) (+ a b c))
EOF
printf '(load "defs.scm")\n(f 1 2)\n(car 5)\n' | repl prompt
expect "a prompt form is located only by its callee, and has no form line" prompt.out \
'!trap: f: arity error: expected 3 argument(s), got 2
  f is defined at defs.scm:3
!trap: car: not a pair: got a fixnum
'
if grep -q 'not a pair\|arity error' prompt.err; then bad "prompt errors copied to stderr"; cat prompt.err >&2
else ok "a prompt error is reported once"; fi

say "runtime diagnostics: $pass passed, $fail failed"
[ "$fail" = 0 ]
