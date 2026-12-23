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

# A run of consecutive definitions loads as ONE unit (change:
# load-fidelity-and-port-reclamation, design D3), but each procedure still reports
# its own form's line, not the line the run begins on.  The failure is an arity
# error because that is the error whose report names the callee's definition; a
# primitive's type error reports only the running form, under emit run as well.
cat > run.scm <<'EOF'
(import (scheme base))
(define (run-a x) (+ x 1))
(define (run-b x) (run-c x 1))
(define (run-c x) (run-a x))
(run-b 5)
EOF
printf '(load "run.scm")\n(+ 1 2)\n' | repl loadrun
if grep -Fq 'run-c is defined at run.scm:4' loadrun.out \
    && grep -Fq 'while evaluating the top-level form at run.scm:5' loadrun.out \
    && grep -qx 3 loadrun.out; then
  ok "a procedure in a loaded run of definitions reports its own line"
else bad "definition line inside a loaded run"; cat loadrun.out loadrun.err >&2; fi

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

# --- read errors name their file, line, and column (change: locate-read-errors) -------
# A read error happens before any form runs, so it names the place reading failed, as
# FILE:LINE:COL, and never a "while evaluating" line.  Text with no file keeps the old
# "at index N" message.
cat > readerr.scm <<'EOF'
(import (scheme base) (scheme write))
(display "hi")
(display 1))
EOF
"$EMIT" run "${LIBS[@]}" readerr.scm > readerr.run.out 2> readerr.run.err
status=$?
expect "emit run locates a stray closing parenthesis" readerr.run.err \
'emit: readerr.scm:3:12: read: no datum here
'
if [ "$status" != 0 ] && [ ! -s readerr.run.out ]; then ok "a read error runs nothing and exits non-zero"
else bad "read error: exit $status, stdout:"; cat readerr.run.out >&2; fi
rm -f readerr.bin
"$EMIT" build "${LIBS[@]}" -o readerr.bin readerr.scm > readerr.build.out 2> readerr.build.err
status=$?
if [ "$status" != 0 ] && [ ! -e readerr.bin ] \
    && grep -qx 'emit: readerr.scm:3:12: read: no datum here' readerr.build.err; then
  ok "emit build reports the same location and writes no executable"
else bad "emit build read error (exit $status)"; cat readerr.build.err >&2; fi

cat > unterm.scm <<'EOF'
(import (scheme base))
(define x 1)
(define y 2)
(display x)
(define (f x)
  (+ x 1)
EOF
"$EMIT" run "${LIBS[@]}" unterm.scm > /dev/null 2> unterm.err
expect "an unterminated list is located at its opening" unterm.err \
'emit: unterm.scm:5:1: read: unterminated list (
'

cat > token.scm <<'EOF'
(import (scheme base) (scheme write))
(display #\alarmm)
EOF
"$EMIT" run "${LIBS[@]}" token.scm > /dev/null 2> token.err
expect "a token error is located at the token and still names it" token.err \
'emit: token.scm:2:10: read: unknown character name #\alarmm
'

cat > lib/aoc/bad.sld <<'EOF'
(define-library (aoc bad)
  (import (scheme base))
  (export b)
  (begin (define b 1))))
EOF
cat > usebad.scm <<'EOF'
(import (scheme base) (aoc bad))
b
EOF
"$EMIT" run "${LIBS[@]}" usebad.scm > /dev/null 2> usebad.err
if grep -q 'aoc/bad\.sld:4:24: read: no datum here' usebad.err \
    && ! grep -q 'usebad\.scm' usebad.err; then
  ok "an imported library's read error names the .sld file"
else bad "library read error location"; cat usebad.err >&2; fi
mkdir -p badlib
"$EMIT" lib lib/aoc/bad.sld -o badlib "${LIBS[@]}" > /dev/null 2> badlib.err
status=$?
if [ "$status" != 0 ] && grep -q 'aoc/bad\.sld:4:24: read: no datum here' badlib.err; then
  ok "emit lib locates a library's read error"
else bad "emit lib read error (exit $status)"; cat badlib.err >&2; fi
rm -f lib/aoc/bad.sld

cat > part.scm <<'EOF'
(define p1 1)
(define p2 2)
(define p3 3)
(define p4 4)
(define p5 5)
(define p6 6)
(display 2))
EOF
cat > incl.scm <<'EOF'
(import (scheme base) (scheme write))
(include "part.scm")
EOF
"$EMIT" run "${LIBS[@]}" incl.scm > /dev/null 2> incl.err
if grep -q 'part\.scm:7:12: read: no datum here' incl.err && ! grep -q 'incl\.scm:' incl.err; then
  ok "an included file's read error names the included file"
else bad "include read error location"; cat incl.err >&2; fi

cat > loadbad.scm <<'EOF'
(import (scheme base) (scheme write))
(display "before")
(newline)
(define x 1))
EOF
printf '(load "loadbad.scm")\n(+ 1 2)\n' | repl loadbad
expect "a loaded file's read error is located, with no stale form line" loadbad.out \
'before
!trap: load: loadbad.scm:4:13: read: no datum here
3
'

printf '())\n' > bad1.scm
cat > guardload.scm <<'EOF'
(import (scheme base) (scheme write) (scheme load))
(display (guard (e ((read-error? e) (error-object-message e))) (load "bad1.scm")))
(newline)
EOF
"$EMIT" run "${LIBS[@]}" guardload.scm > guardload.out 2> guardload.err
expect "a guard around load sees a located read-error" guardload.out \
'load: bad1.scm:1:3: read: no datum here
'

printf ' )' > stray.txt
cat > ownport.scm <<'EOF'
(import (scheme base) (scheme write) (scheme file) (scheme read))
(define (report thunk)
  (guard (e (#t (list (error-object-message e) (error-object-irritants e)))) (thunk)))
(write (report (lambda () (read (open-input-file "stray.txt")))))
(newline)
(write (report (lambda () (read (open-input-string " )")))))
(newline)
EOF
"$EMIT" run "${LIBS[@]}" ownport.scm > ownport.out 2> ownport.err
expect "a program's own file port reports like a string port, by index" ownport.out \
'("read: no datum here, at index" (1))
("read: no datum here, at index" (1))
'

# The prompt reports the reader's own diagnostic, located from the start of the form rather
# than by file and line (change: reader-input-on-demand, design D6), and goes on.
printf ')\n(+ 1 2)\n' | repl promptread
if [ "$(cat promptread.out)" = 3 ] && grep -q 'error: read: no datum here' promptread.err \
    && ! grep -q ':[0-9]*:[0-9]*: read:' promptread.err; then
  ok "a prompt read error is the reader's diagnostic and the session continues"
else bad "prompt read error"; cat promptread.out promptread.err >&2; fi

cat > fromsource.scm <<'EOF'
(import (scheme base) (scheme write) (emit base))
(define (report thunk)
  (guard (e ((read-error? e) (error-object-message e))) (thunk)))
(write (report (lambda () (read-all-from-source "(a)\n  )" "f.scm"))))
(newline)
(write (read-all-from-source-ci "(A B)" "f.scm"))
(newline)
(write (report (lambda () (read-all-from-source "(a) )" #f))))
(newline)
EOF
"$EMIT" run "${LIBS[@]}" fromsource.scm > fromsource.out 2> fromsource.err
expect "(emit base) read-all-from-source locates in the file it is given" fromsource.out \
'"f.scm:2:3: read: no datum here"
((a b))
"read: no datum here, at index"
'

printf '(begin (load "quiet.scm") (car 1))\n' | repl doneload
expect "a completed load leaves no stale form location" doneload.out \
'!trap: car: not a pair: got a fixnum
'

# --- an error's message is reported whole (issue #293) ------------------------------
# The report used to stop at 127 bytes, message included, so a read error under `load`
# from a long path lost what went wrong.  The path is relative and over 200 characters.
# `load` needs a host (emit run or emit repl), so there is no built executable here.
deep="$(printf 'x%.0s' $(seq 1 100))/$(printf 'y%.0s' $(seq 1 100))"
mkdir -p "$deep"
printf '(list 1 #<bar> 2)\n' > "$deep/bad.scm"
printf '(import (scheme base) (scheme load))\n(load "%s/bad.scm")\n' "$deep" > longpath.scm
"$EMIT" run "${LIBS[@]}" longpath.scm > /dev/null 2> longpath.run.err
longmsg="load: $deep/bad.scm:1:9: read: unrecognized syntax #<bar>"
if [ "$(head -1 longpath.run.err)" = "$longmsg" ]; then
  ok "a load error from a 201-character path keeps the path, the position, and the message"
else bad "long-path load report"; head -1 longpath.run.err >&2; fi
printf '(load "%s/bad.scm")\n(+ 1 2)\n' "$deep" | repl longpath-repl
if [ "$(grep '^!trap:' longpath-repl.out)" = "!trap: $longmsg" ] \
    && [ "$(tail -1 longpath-repl.out)" = 3 ]; then
  ok "the REPL's !trap: line carries the same whole message and the session survives"
else bad "long-path load in the REPL"; cat longpath-repl.out >&2; fi

printf '(import (scheme base))\n(error (make-string 1000 #\\m))\n' > longmsg.scm
run_and_build longmsg longmsg.scm
if [ "$(head -1 longmsg.bin.err)" = "$(printf 'm%.0s' $(seq 1 1000))" ]; then
  ok "a 1,000-character message is reported whole"
else bad "long message"; head -c 200 longmsg.bin.err >&2; fi

cat > cyclic.scm <<'EOF'
(import (scheme base))
(define x (list 1 2 3))
(set-cdr! (cddr x) x)
(error "boom" x)
EOF
run_and_build cyclic cyclic.scm
first="$(head -1 cyclic.bin.err)"
case "$first" in
  "boom (1 2 3 1 2 3"*"...") ok "a cyclic irritant still ends, in ..., within its budget (${#first} bytes)";;
  *) bad "cyclic irritant report"; head -1 cyclic.bin.err >&2;;
esac
if [ "${#first}" -le $((5 + 128)) ]; then ok "the irritant budget is 128 bytes past the message"
else bad "irritant budget: ${#first} bytes"; fi

say "runtime diagnostics: $pass passed, $fail failed"
[ "$fail" = 0 ]
