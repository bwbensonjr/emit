#!/bin/bash
# rv64-smoke.sh -- the riscv64 smoke test of task 2.8, run in the riscv64 container in /work/cand
# (built by linux-build.sh).  Checks that the packed manager and the t1 call stubs of #246 are
# both installed, the ninth fastcc argument across a module boundary under emit run and emit
# repl with both policies, and a 1,000-definition session with both policies.
set -u
cd /work/cand
pass=0; fail=0
ok() { echo "  [OK  ] $1"; pass=$((pass + 1)); }
bad() { echo "  [FAIL] $1"; fail=$((fail + 1)); }
t=/tmp/rv64-smoke; rm -rf $t; mkdir -p $t

echo "host notes (EMIT_VERBOSITY=verbose emit run demos/nine-arg-list.scm)"
EMIT_VERBOSITY=verbose build/emit run demos/nine-arg-list.scm >$t/notes.out 2>$t/notes.err
grep -i 'jit memory\|stub' $t/notes.err | sed 's/^/    /'
grep -q 'packed' $t/notes.err && ok "packed JIT memory manager installed" || bad "packed manager note missing"
grep -qi 'stub' $t/notes.err && ok "riscv64 t1 call stubs installed on the packed layer" || bad "stub note missing"

echo "ninth fastcc argument across a module boundary (#246)"
for policy in packed pages; do
  for d in list vector; do
    want='(0 1 2 3 4 5 6 7 8)'; [ $d = vector ] && want='#(0 1 2 3 4 5 6 7 8)'
    got=$(EMIT_JIT_MEMORY=$policy build/emit run demos/nine-arg-$d.scm 2>$t/run.err)
    [ "$got" = "$want" ] && ok "emit run nine-arg-$d, $policy: $got" || { bad "emit run nine-arg-$d, $policy: got '$got'"; head -5 $t/run.err; }
  done
  got=$(printf '(list 0 1 2 3 4 5 6 7 8)\n(vector 0 1 2 3 4 5 6 7 8)\n(define (f a b c d e g h i j) (list a b c d e g h i j))\n(f 0 1 2 3 4 5 6 7 8)\n' \
        | EMIT_JIT_MEMORY=$policy EMIT_VERBOSITY=quiet build/emit repl 2>$t/repl.err | tr '\n' ' ')
  want='(0 1 2 3 4 5 6 7 8) #(0 1 2 3 4 5 6 7 8) (0 1 2 3 4 5 6 7 8) '
  [ "$got" = "$want" ] && ok "emit repl nine-argument calls, $policy" || { bad "emit repl, $policy: got '$got'"; head -5 $t/repl.err; }
done

echo "1,000-definition session"
{
  for i in $(seq 0 999); do echo "(define (g$i a b c d e f g h i) (list a i $i))"; done
  echo "(g0 0 1 2 3 4 5 6 7 8)"
  echo "(g500 0 1 2 3 4 5 6 7 8)"
  echo "(g999 0 1 2 3 4 5 6 7 8)"
  echo "(define (sum n acc) (if (= n 0) acc (sum (- n 1) (+ acc (car (cddr (g$((RANDOM % 1000)) 0 1 2 3 4 5 6 7 8)))))))"
} >$t/defs.scm
want="$(printf '(0 8 0)\n(0 8 500)\n(0 8 999)')"
for policy in packed pages; do
  /usr/bin/time -f '%e %M' -o $t/rss-$policy env EMIT_JIT_MEMORY=$policy EMIT_VERBOSITY=quiet \
    build/emit repl <$t/defs.scm >$t/defs-$policy.out 2>$t/defs-$policy.err
  read secs rss <$t/rss-$policy
  if [ "$(cat $t/defs-$policy.out)" = "$want" ] && ! grep -qi error $t/defs-$policy.err; then
    ok "$policy: 1,000 nine-argument definitions; g0 g500 g999 = $(tr '\n' ' ' <$t/defs-$policy.out)(${secs%.*} s, peak RSS $rss KB)"
  else
    bad "$policy 1,000 definitions"; head -c 1500 $t/defs-$policy.err; cat $t/defs-$policy.out
  fi
done
EMIT_VERBOSITY=verbose build/emit repl <$t/defs.scm 2>&1 >/dev/null | grep -i 'arena\|jit memory' | sed 's/^/    /'

echo "passed=$pass failed=$fail"
[ $fail = 0 ]
