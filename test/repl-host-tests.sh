#!/usr/bin/env bash
# End-to-end tests for the persistent ORC/LLJIT REPL host (changes:
# interactive-repl Group 4, repl-embedded-incremental).  The host now A-links the
# EMBEDDED compiler and compiles each entered form itself, so a session's raw
# source text is fed straight to the host on stdin (no Chez, no frame protocol)
# and we check the newline-separated values it prints.  This exercises real
# incremental persistence: cross-form global resolution, closures called across
# forms, heap survival, and trap isolation -- all Chez-free.  --no-prelude keeps
# these core-model tests fast; they define everything they use (rest are prims).
# Run from the repo root: test/repl-host-tests.sh
set -u
cd "$(dirname "$0")/.."

HOST="build/emit repl"
# Rebuild the host if the runtime/host/embedded-compiler sources changed (not
# just if it is missing): make no-ops when it is already up to date.
make emit >/dev/null || { echo "emit build failed"; exit 1; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0

check () {  # name  expected-newline-joined  <<forms
  local name="$1" want="$2"
  cat > "$TMP/$name.scm"
  local got
  got="$($HOST --no-prelude < "$TMP/$name.scm" 2>/dev/null)"
  if [ "$got" = "$want" ]; then
    echo "  [OK  ] $name"; pass=$((pass+1))
  else
    echo "  [FAIL] $name"
    echo "         got:  $(echo "$got" | tr '\n' '|')"
    echo "         want: $(echo "$want" | tr '\n' '|')"
    fail=$((fail+1))
  fi
}

# The same, with the standard library: for cases that need `list`, `abs`, or a macro.
check_prelude () {  # name  expected-newline-joined  <<forms
  local name="$1" want="$2"
  cat > "$TMP/$name.scm"
  local got
  got="$($HOST < "$TMP/$name.scm" 2>/dev/null)"
  if [ "$got" = "$want" ]; then
    echo "  [OK  ] $name"; pass=$((pass+1))
  else
    echo "  [FAIL] $name"
    echo "         got:  $(echo "$got" | tr '\n' '|')"
    echo "         want: $(echo "$want" | tr '\n' '|')"
    fail=$((fail+1))
  fi
}

echo "REPL persistent-host end-to-end tests"

# NB: a top-level `define` echoes NOTHING (change: unspecified-value), so expectations
# below carry only the non-define forms' values.  Where the old define echo was the only
# evidence for what a test asserts (the heap-survival pair), an explicit bare-name form
# was added to keep that evidence.
check earlier-define "42" <<'EOF'
(define x 41)
(+ x 1)
EOF

check redefinition "4" <<'EOF'
(define y 1)
(define y 2)
(+ y y)
EOF

# --- a redefinition stores into the existing session global (change:
# repl-redefinition-in-place, issue #306).  Earlier procedures and macros see the new
# definition; a value saved first keeps the old one; a shadowed import keeps the library's
# binding only for forms compiled before the shadow.
check_prelude redefinition-reaches-earlier-forms "(2 2 1 2)" <<'EOF'
(define (step) 1)
(define (run) (step))
(define saved step)
(define-syntax call-step (syntax-rules () ((_) (step))))
(define (step) 2)
(list (run) (step) (saved) (call-step))
EOF
check_prelude redefinition-of-shadowed-import "(3 1 1)" <<'EOF'
(define (f x) (abs x))
(define (abs x) 0)
(define (g x) (abs x))
(define (abs x) 1)
(list (f -3) (g -3) (abs -3))
EOF
# A redefinition whose initializer traps leaves the previous value (#310, its
# redefinition half), and an initializer may read the value it replaces (#312).
check_prelude redefinition-trap-keeps-value "$(printf '!trap: car: not a pair: got the empty list\n1')" <<'EOF'
(define x 1)
(define x (car '()))
x
EOF
check_prelude redefinition-reads-previous-value "2" <<'EOF'
(define x 1)
(define x (+ x 1))
x
EOF

check cross-module-recursion "720" <<'EOF'
(define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))
(fact 6)
EOF

check heap-survival "$(printf '(1 . 2)\n1')" <<'EOF'
(define p (cons 1 2))
p
(car p)
EOF

check nested-heap "$(printf '(1 . 2)\n((1 . 2) 1 . 2)\n1')" <<'EOF'
(define p (cons 1 2))
(define q (cons p p))
p
q
(car (cdr q))
EOF

check symbol-eq-persist "#t" <<'EOF'
(define s (quote a))
(define t (quote b))
(eq? (quote a) s)
EOF

check trap-isolation "$(printf '25\n!trap: f: arity error: expected 1 argument(s), got 2\n81')" <<'EOF'
(define (f n) (* n n))
(f 5)
(f 1 2)
(f 9)
EOF

# A session holding 4,000 definitions (issue #270; change: repl-incremental-session-index,
# spec interactive-repl, "A form's compile cost does not grow with the session's
# definitions").  The session's lookup tables are kept between forms now, so this checks
# what they must still answer: the oldest and newest definitions, a redefinition with a
# caller compiled before it (which sees the redefinition, change: repl-redefinition-in-place),
# and a failed form that defined `h` before failing.  The group
# is `load`ed, which needs the prelude.
for i in $(seq 0 3999); do printf '(define (g%d x) (+ x %d))\n' "$i" "$i"; done > "$TMP/large-group.scm"
{
  printf '(load "%s")\n' "$TMP/large-group.scm"
  cat <<'EOF'
(define (call-g10) (g10 0))
(g0 1)
(g3999 1)
(define (g10 x) 'new)
(g10 0)
(call-g10)
(begin (define (h) 1) (undefined-thing))
(g3999 1)
h
EOF
} > "$TMP/large-session.scm"
got="$($HOST < "$TMP/large-session.scm" 2> "$TMP/large-session.err")"
want="$(printf '1\n4000\nnew\nnew\n4000')"
if [ "$got" = "$want" ] && grep -q 'unbound variable undefined-thing' "$TMP/large-session.err" \
    && grep -q 'unbound variable h' "$TMP/large-session.err"; then
  echo "  [OK  ] large-session"; pass=$((pass+1))
else
  echo "  [FAIL] large-session"
  echo "         got:    $(echo "$got" | tr '\n' '|')"
  echo "         want:   $(echo "$want" | tr '\n' '|')"
  echo "         stderr: $(tr '\n' '|' < "$TMP/large-session.err")"
  fail=$((fail+1))
fi

# The #306 program gives one answer on every compilation path (change:
# repl-redefinition-in-place, spec scenario "The prompt agrees with a built program"): typed
# form by form, loaded with `load`, run with `emit run`, and built with `emit build`.
cat > "$TMP/fidelity-body.scm" <<'EOF'
(define (step) 1)
(define (run) (step))
(define saved step)
(define-syntax call-step (syntax-rules () ((_) (step))))
(define (step) 2)
EOF
final='(list (run) (step) (saved) (call-step))'
{
  echo '(import (scheme base) (scheme write))'
  cat "$TMP/fidelity-body.scm"
  echo "(write $final)"
  echo '(newline)'
} > "$TMP/fidelity-prog.scm"
{ cat "$TMP/fidelity-body.scm"; echo "$final"; } > "$TMP/fidelity-typed.scm"
printf '(load "%s")\n%s\n' "$TMP/fidelity-body.scm" "$final" > "$TMP/fidelity-load.scm"
typed="$(build/emit repl < "$TMP/fidelity-typed.scm" 2>/dev/null)"
loaded="$(build/emit repl < "$TMP/fidelity-load.scm" 2>/dev/null)"
ran="$(build/emit run "$TMP/fidelity-prog.scm" 2>/dev/null)"
built=""
if build/emit build "$TMP/fidelity-prog.scm" -o "$TMP/fidelity-prog" >/dev/null 2>&1; then
  built="$("$TMP/fidelity-prog" 2>/dev/null)"
fi
if [ "$typed" = "(2 2 1 2)" ] && [ "$loaded" = "(2 2 1 2)" ] && [ "$ran" = "(2 2 1 2)" ] \
    && [ "$built" = "(2 2 1 2)" ]; then
  echo "  [OK  ] redefinition-fidelity"; pass=$((pass+1))
else
  echo "  [FAIL] redefinition-fidelity"
  echo "         typed: $typed  load: $loaded  run: $ran  build: $built"
  echo "         want:  (2 2 1 2) on every path"
  fail=$((fail+1))
fi

echo
echo "  $pass passed, $fail failed"
[ "$fail" -eq 0 ]
