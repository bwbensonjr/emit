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
# caller compiled before it, and a failed form that defined `h` before failing.  The group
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
want="$(printf '1\n4000\nnew\n10\n4000')"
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

echo
echo "  $pass passed, $fail failed"
[ "$fail" -eq 0 ]
