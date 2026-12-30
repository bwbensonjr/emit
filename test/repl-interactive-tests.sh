#!/usr/bin/env bash
# End-to-end tests for the interactive REPL driver (change: interactive-repl,
# Group 5): `compile.ss --repl` driving emit repl as a co-process.  Feeds a
# scripted session on stdin and checks the values echoed on stdout (prompts and
# diagnostics go to stderr, so stdout is values only).
# Run from the repo root: test/repl-interactive-tests.sh
set -u
cd "$(dirname "$0")/.."
. tools/log.sh

# Rebuild the host if the runtime/host sources changed (not just if it is
# missing): make no-ops when it is already up to date.
make emit >/dev/null || { echo "host build failed"; exit 1; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0

check_command () {  # name expected-newline-joined command... <<session
  local name="$1" want="$2"
  shift 2
  local got status start=$SECONDS
  vsay "run REPL case $name -> $TMP/$name.{out,err,status}"
  "$@" >"$TMP/$name.out" 2>"$TMP/$name.err"
  status=$?
  printf '%s\n' "$status" >"$TMP/$name.status"
  got="$(<"$TMP/$name.out")"
  if [ "$status" -eq 0 ] && [ "$got" = "$want" ]; then
    echo "  [OK  ] $name"; pass=$((pass+1))
    vsay "run REPL case $name -> complete [exit $status, $((SECONDS-start))s]"
  else
    echo "  [FAIL] $name"
    echo "         exit: $status (expected 0)"
    echo "         got:  $(printf '%s' "$got" | tr '\n' '|')"
    echo "         want: $(printf '%s' "$want" | tr '\n' '|')"
    sed 's/^/         stderr: /' "$TMP/$name.err"
    fail=$((fail+1))
    return 1
  fi
}

check () {  # name flags expected-newline-joined <<session
  local name="$1" flags="$2" want="$3"
  check_command "$name" "$want" \
    chez --libdirs src --script src/compile.ss --repl $flags
}

echo "interactive REPL end-to-end tests"

# Check the same capture/assertion helper with a child that prints the right
# value but fails. Run in a subshell so the expected failure does not count as
# a failed REPL case, and verify its diagnostic rather than only its status.
failed_child () { printf '42\n'; printf 'child diagnostic\n' >&2; return 7; }
if (check_command status-control 42 failed_child) >"$TMP/control.log" 2>&1; then
  echo "  [FAIL] harness accepted a nonzero child"; fail=$((fail+1))
elif grep -q 'exit: 7 (expected 0)' "$TMP/control.log" && \
     grep -q 'stderr: child diagnostic' "$TMP/control.log" && \
     [ "$(<"$TMP/status-control.status")" = 7 ]; then
  echo "  [OK  ] harness rejects matching stdout with nonzero exit"; pass=$((pass+1))
else
  echo "  [FAIL] harness lost child evidence"; cat "$TMP/control.log"; fail=$((fail+1))
fi

# --- core model, no prelude (fast) ---
# NB: a top-level `define` echoes NOTHING (change: unspecified-value -- its value is the
# unspecified value, which the REPL suppresses), so the expectations below carry only the
# values of the non-define forms.  Each define's EFFECT is still asserted, by the form
# that follows it.
check earlier-define --no-prelude "42" <<'EOF'
(define x 41)
(+ x 1)
EOF

check redefinition --no-prelude "4" <<'EOF'
(define y 1)
(define y 2)
(+ y y)
EOF

# --- a redefinition stores into the existing session global (change:
# repl-redefinition-in-place, issue #306).  Earlier procedures and macros see the new
# definition; a value saved first keeps the old one; a shadowed import keeps the library's
# binding only for forms compiled before the shadow.
check redefinition-reaches-earlier-forms "" "(2 2 1 2)" <<'EOF'
(define (step) 1)
(define (run) (step))
(define saved step)
(define-syntax call-step (syntax-rules () ((_) (step))))
(define (step) 2)
(list (run) (step) (saved) (call-step))
EOF
check redefinition-of-shadowed-import "" "(3 1 1)" <<'EOF'
(define (f x) (abs x))
(define (abs x) 0)
(define (g x) (abs x))
(define (abs x) 1)
(list (f -3) (g -3) (abs -3))
EOF
# A redefinition whose initializer traps leaves the previous value (#310, its
# redefinition half), and an initializer may read the value it replaces (#312).
check redefinition-trap-keeps-value "" "$(printf '!trap: car: not a pair: got the empty list\n1')" <<'EOF'
(define x 1)
(define x (car '()))
x
EOF
check redefinition-reads-previous-value "" "2" <<'EOF'
(define x 1)
(define x (+ x 1))
x
EOF

check heap-persist --no-prelude "1" <<'EOF'
(define p (cons 1 2))
(car p)
EOF

check error-recovery --no-prelude "$(printf '25\n36')" <<'EOF'
(define (sq n) (* n n))
(sq 5)
(nope 1)
(sq 6)
EOF

check arity-trap-survives --no-prelude "$(printf '!trap: f: arity error: expected 1 argument(s), got 2\n81')" <<'EOF'
(define (f n) (* n n))
(f 1 2)
(f 9)
EOF

# spec: forward references are rejected (a referenced to b before b exists),
# and the session recovers so later forms work
check forward-ref-rejected --no-prelude "11" <<'EOF'
(define a (+ b 1))
(define b 10)
(+ b 1)
EOF

# issue #5: `set!` on a global defined earlier in the session.  Referencing one
# always worked; assigning it was rejected as unbound, because resolve-globals'
# set! arm assumed every target was a renamed local.  The store must hit the SAME
# slot the define created, so a closure compiled before the set! sees the new value.
check set-global --no-prelude "$(printf '5\n7\n7\n8')" <<'EOF'
(define n 5)
n
(define (get) n)
(set! n 7)
n
(get)
(set! n (+ n 1))
n
EOF

# ... and a define AFTER a set! still allocates a fresh generation
check set-then-redefine --no-prelude "40" <<'EOF'
(define n 1)
(set! n 2)
(define n 30)
(set! n 40)
n
EOF

# issue #5: what `set!` must still REFUSE.  An unbound name is an error as before;
# an IMPORTED binding is refused because a unit's globals are written only by its
# own __init, which is what cross-unit direct calls rest on (design D4 of
# cross-unit-direct-calls) -- and the session recovers either way.
check set-unbound-rejected --no-prelude "9" <<'EOF'
(set! nope 1)
(define ok 9)
ok
EOF

check set-imported-rejected "" "$(printf '3\n3')" <<'EOF'
(define (use-len xs) (length xs))
(use-len (quote (1 2 3)))
(set! length 1)
(use-len (quote (1 2 3)))
EOF

# spec: interned symbols stay eq? across forms (shared symbol table)
check symbol-eq-persist --no-prelude "#t" <<'EOF'
(define s (quote foo))
(eq? s (quote foo))
EOF

# --- with prelude: macros, library, user macros, the in-language reader ---
check cond-macro "" "$(printf 'neg\npos')" <<'EOF'
(define (classify n) (cond ((< n 0) (quote neg)) (else (quote pos))))
(classify -3)
(classify 7)
EOF

check library-map "" "$(printf '(1 4 9 16)')" <<'EOF'
(map (lambda (x) (* x x)) (quote (1 2 3 4)))
EOF

# define-syntax acknowledges on stderr; stdout carries only the two values
check user-macro "" "$(printf '42\n10')" <<'EOF'
(define-syntax twice (syntax-rules () ((_ e) (+ e e))))
(twice 21)
(twice 5)
EOF

check in-language-reader "" "$(printf '(a (b c) 42)')" <<'EOF'
(read-from-string "(a (b c) 42)")
EOF

# Reader directives belong to the interactive source, not merely to the one
# host-sliced form that contains them.  The first directive therefore folds the
# next two data, the second restores case, and a directive inside a list carries
# into the following top-level datum.  Datum labels also have to survive the
# completeness scan and reach the compiler reader with their full extent.
check reader-state-and-labels "" "$(printf 'abc\ndef\nGHI\n(A b)\nc\n#t')" <<'EOF'
#!fold-case
'ABC
'DEF
#!no-fold-case
'GHI
(list 'A #!fold-case 'B)
'C
(let ((x '#0=(a . #0#))) (eq? x (cdr x)))
EOF

# spec (error-and-guard-conditions): (error who msg irritant) reports the
# who/message/irritant diagnostic (echoed as !trap: ...) and the session
# survives, so the following form still yields its value (7).
check error-reports-and-survives "" "$(printf '!trap: parse: bad expression x\n7')" <<'EOF'
(define (boom) (error 'parse "bad expression" 'x))
(boom)
(+ 3 4)
EOF

# change: catchable-errors-with-kinds.  A runtime trap now travels a LONGER route to
# the host's rt_trap frame -- it is raised into the handler chain first, and only an
# UNHANDLED one reaches the host -- so the REPL's survival path is worth re-pinning
# from both sides.  Trap, recover, trap again: the second must be reported too (the
# in-flight flag is cleared where the longjmp lands, design D4), and a trap CAUGHT by
# a guard must reach neither the report nor the session's end.
check trap-recover-trap "" "$(printf '!trap: +: not a number\n5\n!trap: car: not a pair: got a fixnum\n11')" <<'EOF'
(+ 1 'a)
(+ 2 3)
(car 7)
(+ 5 6)
EOF

check trap-caught-does-not-reach-the-host "" "$(printf 'caught\n12\ncaught\n13')" <<'EOF'
(guard (e (#t 'caught)) (+ 1 'a))
(+ 5 7)
(guard (e (#t 'caught)) (vector-ref (vector 1) 9))
(+ 6 7)
EOF

# spec (interactive-repl): a form whose result is THE unspecified value echoes NOTHING --
# no value and no newline -- so side-effecting forms stay quiet at the prompt (change:
# unspecified-value).  Only the two `(+ ...)` forms and `display`'s own "hi" reach stdout;
# the four unspecified-valued forms between them contribute nothing at all.
check unspec-echo-suppressed "" "$(printf '1\nhi2')" <<'EOF'
(+ 0 1)
(if #f #f)
(void)
(display "hi")
(vector-set! (make-vector 2 0) 0 1)
(+ 1 1)
EOF

# ... but #f and () are LEGITIMATE results and must still print: they are exactly the two
# values Emit used to conflate with "unspecified", which is why the new value is distinct
# from both.  An explicit (write (if #f #f)) also still prints -- suppression is a REPL
# display policy, not a property of the value.
check unspec-suppression-is-narrow "" "$(printf '#f\n()\n#<unspecified>')" <<'EOF'
(null? 1)
(list)
(write (if #f #f))
EOF

# --- comments typed across lines -------------------------------------------------
# The prompt reads each form from standard input with the reader, which takes another
# line only while the form is unfinished (change: reader-input-on-demand, design D6).
# Each of these is typed across lines, so it produces a value only if the reader asked
# for the next line at every point the text so far ends inside a comment or a form --
# a comment inside a form, and a `#;` whose datum is on the next line, included.
check block-comment-across-lines --no-prelude "3" <<'EOF'
#| a block comment
   spanning several
   lines, with a #| nested |# one inside |#
(+ 1 2)
EOF

check block-comment-inside-a-form --no-prelude "3" <<'EOF'
(+ 1 #| inline
      and continued on the next line |# 2)
EOF

check datum-comment-across-lines --no-prelude "4" <<'EOF'
(+ 1
   #;
   99
   3)
EOF

check datum-comment-before-close --no-prelude "1" <<'EOF'
(+ 1 #;99)
EOF

# ... and a session RECOVERS: the forms after a comment are evaluated normally, which is
# what says the comment was consumed rather than swallowing the rest of the input.
check comments-then-more-forms --no-prelude "$(printf '3\n7')" <<'EOF'
#| one |#
(+ 1 2)
#| two |# (+ 3 4)
EOF

# a bar-quoted identifier is a datum extent like a string, at the prompt too
check bar-quoted-identifier "" '"a b"' <<'EOF'
(symbol->string (quote |a b|))
EOF

# --- a list and a string typed across lines ------------------------------------------
# The reader reports an unterminated list or string only at the end of the input (change:
# reader-input-termination, issue #66).  At the prompt that end is the end of standard
# input, not the end of a line, so each form below is read across its lines.
check list-across-lines --no-prelude "(1 2)" <<'EOF'
(display (cons 1
               (cons 2 (quote ()))))
EOF

check nested-list-across-lines --no-prelude "6" <<'EOF'
(+ 1
   (+ 2
      3))
EOF

check string-across-lines --no-prelude "$(printf 'a\nb')" <<'EOF'
(display "a
b")
EOF

# ...and forms after one typed across lines are read as usual.
check error-then-more-forms --no-prelude "$(printf '3\n7')" <<'EOF'
(+ 1 2)
(+ 3 4)
EOF

# A MULTI-BYTE character before a form must not shorten the form.  The host once sliced
# forms out of a byte buffer by a codepoint count, which truncated every form preceded by
# non-ASCII text by exactly (bytes - codepoints); demos/prelude.scm, with one em-dash in a
# comment, was the case in the tree.  The prompt now hands the host each form's text, so
# there is no count to convert, and these cases keep it that way.
check multibyte-comment-before-form --no-prelude "3" <<'EOF'
; an em dash — two bytes, one codepoint
(+ 1
   2)
EOF

# Two of them, and inside a string rather than a comment, so the count is what matters and
# not where the bytes came from.
# (display emits no newline, so the two forms' output runs together as "αβ3".)
check multibyte-string-before-form "" "αβ3" <<'EOF'
(display "αβ")
(+ 1
   2)
EOF

# --- a group's redefinition starts from the value it redefines --------------------
# (change: load-fidelity-and-port-reclamation, design D4).  A top-level `begin` is
# one form compiled as one unit; a piece that reads a name before the group's own
# `define` of it used to get the new, still-empty generation and trap.
check group-reads-before-redefining "" "(10 20)" <<'EOF'
(define (ev) 10)
(begin (define saved ev) (define (ev) 20))
(list (saved) (ev))
EOF
check group-mutual-recursion "" "6" <<'EOF'
(begin (define (f x) (g x)) (define (g x) (* x 2)))
(f 3)
EOF
check group-redefinition-reaches-new-definitions "" "2" <<'EOF'
(begin (define (f) (g)) (define (g) 1))
(begin (define (f) (g)) (define (g) 2))
(f)
EOF
check group-defined-twice-is-one-variable "" "(1 2)" <<'EOF'
(begin (define x 1) (define y x) (define x 2))
(list y x)
EOF
# A group's redefinition stores into the existing session global, so a procedure compiled
# earlier sees it (change: repl-redefinition-in-place).
check group-earlier-forms-observe-redefinition "" "2" <<'EOF'
(define (g) 1)
(define (h) (g))
(begin (define (g) 2))
(h)
EOF
# The prior value of an IMPORTED name carries too: old-abs is the library's abs.
check group-carries-imported-binding "" "(3 0)" <<'EOF'
(begin (define old-abs abs) (define (abs x) 0))
(list (old-abs -3) (abs -3))
EOF

# --- a group assigns its new procedures before its other definitions run ------------
# (change: immutable-literals-and-hot-path-sweep, design D8; issue #269).  A new, once-defined
# lambda-valued definition is hoisted ahead of the group's other pieces, as the batch top
# level binds procedures first; a carried or twice-defined name keeps its source order.
check group-value-calls-later-procedure "" "2" <<'EOF'
(begin (define a (f 1)) (define (f x) (+ x 1)))
a
EOF
check group-hoists-plain-define-lambda "" "10" <<'EOF'
(begin (define a (f 1)) (define f (lambda (x) (* x 10))))
a
EOF
check group-defined-twice-keeps-source-order "" "1" <<'EOF'
(begin (define x 1) (define y x) (define x (lambda () 2)))
y
EOF
# A value definition is never hoisted: `a` still reads `b`'s slot before it is assigned.
check group-value-forward-reference-unchanged "" "(0 1)" <<'EOF'
(begin (define a b) (define b 1))
(list a b)
EOF

# --- the prompt reads with the reader from standard input -------------------------
# (change: reader-input-on-demand, design D5 and D6; issues #282 and #283.)  The REPL reads
# each form from the standard input port and stops at its end, so the input after a form
# is there for the code the form runs, and a reader error is reported with the reader's
# own diagnostic.  Checks of standard error follow the check of a case's values, on the
# stderr file it left.
stderr_has () {  # name what fixed-string -- the case's stderr contains the string
  if grep -qF -- "$3" "$TMP/$1.err"; then
    echo "  [OK  ] $1: stderr $2"; pass=$((pass+1))
  else
    echo "  [FAIL] $1: stderr $2"; echo "         wanted: $3"
    sed 's/^/         stderr: /' "$TMP/$1.err"; fail=$((fail+1))
  fi
}
# The prompts on a case's stderr: each "> " not part of a narration arrow ("->").
prompts_are () {  # name count
  local got
  got="$(perl -ne '$n += () = /(?<!-)> /g; END { print $n + 0 }' "$TMP/$1.err")"
  if [ "$got" = "$2" ]; then
    echo "  [OK  ] $1: $2 prompts"; pass=$((pass+1))
  else
    echo "  [FAIL] $1: $got prompts, wanted $2"
    sed 's/^/         stderr: /' "$TMP/$1.err"; fail=$((fail+1))
  fi
}

check several-forms-on-one-line --no-prelude "$(printf '3\n7')" <<'EOF'
(+ 1 2) (+ 3 4)
EOF

check bar-identifier-across-lines "" "3" <<'EOF'
(string-length (symbol->string (quote |a
b|)))
EOF

check directive-applies-to-later-forms "" "1" <<'EOF'
#!fold-case
(define ABC 1)
abc
EOF

# End of input inside a form: reported, not evaluated, and the session ends cleanly.
check eof-inside-a-form --no-prelude "" <<'EOF'
(+ 1
EOF
stderr_has eof-inside-a-form "reports the unterminated list" "unterminated list ("

# Issue #283: a line typed after a form that reads it goes to that form, and the forms
# after it are still read and evaluated.
check read-line-reads-the-next-line "" "$(printf '"hello world"\n3\n7')" <<'EOF'
(read-line)
hello world
(+ 1 2)
(+ 3 4)
EOF

check read-line-reads-the-rest-of-the-line "" '" tail"' <<'EOF'
(read-line) tail
EOF

check comment-after-the-form-is-consumed "" '"Ada"' <<'EOF'
(read-line) ; ask for a name
Ada
EOF

check read-takes-the-next-datum "" "$(printf '(a b)\n3')" <<'EOF'
(import (scheme read))
(read)
(a b)
(+ 1 2)
EOF

# The prompt is printed while the REPL waits for a form: before `(read-line)`, and at end of
# input after `hello`.  Not for `hello`, which the running code reads.
check waiting-code-prints-no-prompt "" '"hello"' <<'EOF'
(read-line)
hello
EOF
prompts_are waiting-code-prints-no-prompt 2

# A read error reports the reader's diagnostic and the session continues on the next line.
check read-error-then-next-line "" "3" <<'EOF'
(list 1 #<bar>)
(+ 1 2)
EOF
stderr_has read-error-then-next-line "names the token" "#<bar>"

check stray-close-is-reported "" "7" <<'EOF'
)
(+ 3 4)
EOF
stderr_has stray-close-is-reported "reports the unexpected close" "error: read: no datum here"

# The error is on the first line, so the second is read afresh: `2` is a form, and its `)`
# is reported as unexpected.
check error-inside-a-form-cascades "" "$(printf '2\n11')" <<'EOF'
(list 1 #<bar>
  2)
(+ 5 6)
EOF
stderr_has error-inside-a-form-cascades "names the token" "#<bar>"
stderr_has error-inside-a-form-cascades "reports the unexpected close" "error: read: no datum here"

# Between forms the port drops the text it has read once that passes 4,096 characters.  A
# form longer than that, ending its line, leaves nothing to keep: the next form is read into
# an emptied buffer.
{ echo '(+'; for i in $(seq 1500); do echo '   1'; done; echo '   0)'; echo '(+ 1 2)'; } \
  > "$TMP/long-form.scm"
check long-form-then-more --no-prelude "$(printf '1500\n3')" < "$TMP/long-form.scm"

# spec: end-of-input ends the session cleanly (exit code 0)
check eof-clean-exit --no-prelude 3 <<'EOF'
(+ 1 2)
EOF

echo
echo "  $pass passed, $fail failed"
[ "$fail" -eq 0 ]
