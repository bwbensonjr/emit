#!/usr/bin/env bash
# gen.sh KIND N OUT -- write one fixture for ci-time-and-large-body-compile.
#   macro    N top-level uses of a one-step macro (issue #255's macro case)
#   defs     N one-line procedure definitions (issue #255's definitions case)
#   group    one SRFI 64 test-group of N test-equal forms (test/expansion-depth-tests.sh)
#   siblings N sibling macro uses at top level and N in a body (test/expansion-depth-tests.sh)
#   body     one procedure body of N internal definitions -- constants, references to an
#            earlier binding, lambdas, and calls -- plus a set!, so its letrec group takes
#            every branch of convert-assignments' classify-letrec
set -euo pipefail
kind=$1; n=$2; out=$3
case "$kind" in
  macro)
    { echo '(import (scheme base) (scheme write))'
      echo '(define-syntax m (syntax-rules () ((_ x) x)))'
      for i in $(seq "$n"); do echo "(m $i)"; done
      echo '(write (quote done))'; } > "$out" ;;
  defs)
    { echo '(import (scheme base) (scheme write))'
      for i in $(seq "$n"); do echo "(define (f$i x) (+ x $i))"; done
      echo "(write (f$n 1))"; } > "$out" ;;
  group)
    { echo '(import (scheme base) (scheme write) (srfi 64))'
      echo '(test-begin "large-group")'; echo '(test-group "g"'
      for i in $(seq "$n"); do echo "  (test-equal \"t$i\" $i (+ $i 0))"; done
      echo ')'; echo '(define runner (test-runner-current))'
      echo '(define passes (test-runner-pass-count runner))'
      echo '(define fails (test-runner-fail-count runner))'
      echo '(test-end "large-group")'; echo "(write (list 'large-group passes fails))"
      echo '(newline)'; } > "$out" ;;
  siblings)
    { echo '(import (scheme base) (scheme write))'
      echo '(define-syntax one (syntax-rules () ((_ x) x)))'
      for i in $(seq "$n"); do echo "(one $i)"; done
      echo '(define in-body'; echo '  (let ()'
      for i in $(seq "$n"); do echo "    (one $i)"; done
      echo "    'body-done))"; echo "(write (list 'expansion-depth in-body))"
      echo '(newline)'; } > "$out" ;;
  body)
    { echo '(import (scheme base) (scheme write))'
      echo '(define (f)'
      echo '  (define a0 0)'
      for i in $(seq "$n"); do
        p=$((i - 1))
        case $((i % 4)) in
          0) echo "  (define a$i $i)" ;;
          1) echo "  (define a$i (+ a$p 1))" ;;
          2) echo "  (define a$i (lambda () a$p))" ;;
          3) echo "  (define a$i (a$p))" ;;
        esac
      done
      echo '  (set! a0 100)'
      echo "  (list a0 a$((n - n % 4))))"
      echo '(write (f))'; } > "$out" ;;
  *) echo "gen.sh: unknown kind $kind" >&2; exit 2 ;;
esac
