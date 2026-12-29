#!/usr/bin/env bash
# immutable-literal-tests.sh -- change immutable-literals-and-hot-path-sweep (issue #265):
# literal strings, vectors, and bytevectors are immutable (R7RS 3.4), and in-place string
# mutation keeps working on every string made any other way.
#
# Covers every scenario of core-language's "Literal strings, vectors, and bytevectors are
# immutable" and "In-place string mutation" requirements:
#   1. each scenario as an `emit run` program;
#   2. the vector-literal scenario, and indexed access to a non-ASCII literal, under
#      `emit run`, at the REPL prompt, and in an `emit build` executable;
#   3. a REPL session that indexes "αβγδ", forces collections on a small heap, and indexes it
#      again: the literal's codepoint index must survive (design D4).
#
# Needs build/emit (LLVM and libgc); no Chez.  Run from the repo root:
#   bash test/immutable-literal-tests.sh
set -u
cd "$(dirname "$0")/.."
. tools/log.sh

make emit >/dev/null 2>&1 || { echo "failed to build build/emit"; exit 1; }

TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain immutable-literal diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
pass=0; fail=0
ok ()  { vsay "  [OK  ] $1"; pass=$((pass+1)); }
bad () { say "  [FAIL] $1"; fail=$((fail+1)); }

# Every program starts with this: MSG runs a thunk and returns the caught error's message, or
# the symbol `stored` when nothing was raised.
PRE='(define (msg thunk) (guard (e (#t (if (error-object? e) (error-object-message e) e))) (thunk) (quote stored)))'

# check NAME PROGRAM EXPECTED: PROGRAM's stdout under `emit run` is EXPECTED.
check () {
  local name="$1" want="$3" got
  printf '%s\n%s\n' "$PRE" "$2" > "$TMP/$name.scm"
  got="$(EMIT_VERBOSITY=quiet build/emit run "$TMP/$name.scm" 2>"$TMP/$name.err")"
  if [ "$got" = "$want" ]; then ok "$name (run) => $got"
  else bad "$name (run) => [$got], expected [$want]"; sed 's/^/         /' "$TMP/$name.err" | tail -5; fi
}

# check_build NAME: the program check NAME wrote prints the same under an `emit build` executable.
check_build () {
  local name="$1" want="$2" got
  if EMIT_VERBOSITY=quiet build/emit build "$TMP/$name.scm" -o "$TMP/$name.exe" 2>"$TMP/$name.build.err"; then
    got="$("$TMP/$name.exe" 2>>"$TMP/$name.build.err")"
    if [ "$got" = "$want" ]; then ok "$name (build) => $got"
    else bad "$name (build) => [$got], expected [$want]"; tail -5 "$TMP/$name.build.err" | sed 's/^/         /'; fi
  else bad "$name (build): did not build"; tail -5 "$TMP/$name.build.err" | sed 's/^/         /'; fi
}

# trap_msg NAME PROGRAM SUBSTRING: PROGRAM stops with a diagnostic containing SUBSTRING.
trap_msg () {
  local name="$1" rc
  printf '%s\n' "$2" > "$TMP/$name.scm"
  EMIT_VERBOSITY=quiet build/emit run "$TMP/$name.scm" >"$TMP/$name.out" 2>"$TMP/$name.err"; rc=$?
  if [ "$rc" -eq 0 ]; then bad "$name: no diagnostic; printed $(cat "$TMP/$name.out")"
  elif [ "$rc" -ge 128 ]; then bad "$name: died on a signal (exit $rc)"
  elif grep -qF -- "$3" "$TMP/$name.err"; then ok "$name => $(grep -m1 -F -- "$3" "$TMP/$name.err")"
  else bad "$name: diagnostic lacks '$3': $(tail -1 "$TMP/$name.err")"; fi
}

# repl NAME EXPECTED [ENV...] <<forms: the REPL's stdout (values only) is EXPECTED.
repl () {
  local name="$1" want="$2" got; shift 2
  cat > "$TMP/$name.repl"
  got="$(env "$@" EMIT_VERBOSITY=quiet build/emit repl < "$TMP/$name.repl" 2>"$TMP/$name.repl.err")"
  if [ "$got" = "$want" ]; then ok "$name (repl)"
  else
    bad "$name (repl)"
    printf '         got:\n%s\n         want:\n%s\n' "$got" "$want"
    tail -5 "$TMP/$name.repl.err" | sed 's/^/         /'
  fi
}

say "immutable literals: the stores refuse literals (emit run)"
check string-literal \
  '(define (g) "***")
   (write (msg (lambda () (string-set! (g) 0 #\?))))
   (write (g))' \
  '"string-set!: immutable string""***"'
check vector-literal \
  '(write (list (msg (lambda () (vector-set! (quote #(1 2 3)) 0 9)))
               (msg (lambda () (vector-set! #(1 2 3) 0 9)))))' \
  '("vector-set!: immutable vector" "vector-set!: immutable vector")'
check bytevector-literal \
  '(write (msg (lambda () (bytevector-u8-set! #u8(1 2 3) 0 9))))' \
  '"bytevector-u8-set!: immutable bytevector"'
check bulk-mutators \
  '(define v (quote #(1 2 3)))
   (define s "abc")
   (define b #u8(1 2 3))
   (write (list (msg (lambda () (vector-fill! v 0 1))) v
                (msg (lambda () (string-fill! s #\z))) s
                (msg (lambda () (string-copy! s 0 "xy"))) s
                (msg (lambda () (vector-copy! v 0 #(7 8)))) v
                (msg (lambda () (bytevector-copy! b 0 #u8(7 8)))) b))' \
  '("vector-fill!: immutable vector" #(1 2 3) "string-fill!: immutable string" "abc" "string-copy!: immutable string" "abc" "vector-copy!: immutable vector" #(1 2 3) "bytevector-copy!: immutable bytevector" #u8(1 2 3))'
check copy-is-mutable \
  '(write (let ((s (string-copy "abc"))) (string-set! s 0 #\z) s))' \
  '"zbc"'
check nested-literals \
  '(write (list (msg (lambda () (string-set! (car (quote ("abc"))) 0 #\z)))
               (msg (lambda () (vector-set! (vector-ref (quote #(#(1 2))) 0) 0 9)))))' \
  '("string-set!: immutable string" "vector-set!: immutable vector")'
check symbol-vector \
  '(write (msg (lambda () (vector-set! (quote #(a b)) 0 (quote c)))))' \
  '"vector-set!: immutable vector"'
check quoted-pairs \
  '(define (q) (quote (1 2)))
   (let ((value (q)))
     (set-car! value 9)
     (write value))' \
  '(9 2)'
say "quoted pair cache: shared cyclic graph and fresh cons (run and build)"
check quoted-pair-cache "$(cat test/hot-path/quoted-pair-cache.scm)" '(#f #t #t #t #t 7 3)'
check_build quoted-pair-cache '(#f #t #t #t #t 7 3)'
cat > "$TMP/quoted-pair-owner.scm" <<'EOF'
(define (pick use?) (if use? '(1 2) '(3 4)))
(pick #t)
(pick #t)
0
EOF
for policy in packed pages; do
  if EMIT_JIT_MEMORY="$policy" EMIT_JIT_TEST_TRACE=1 EMIT_VERBOSITY=quiet \
      build/emit run --no-prelude "$TMP/quoted-pair-owner.scm" \
        > "$TMP/quoted-pair-owner.out" 2> "$TMP/quoted-pair-owner.err" &&
      [ "$(cat "$TMP/quoted-pair-owner.out")" = 0 ] &&
      [ "$(grep '^jit literal cache:' "$TMP/quoted-pair-owner.err")" = \
        'jit literal cache: released 1 roots' ]; then
    ok "quoted-pair cache released only the reached site ($policy)"
  else
    bad "quoted-pair cache ownership ($policy)"
    tail -5 "$TMP/quoted-pair-owner.err"
  fi
done
mkdir -p "$TMP/lib/literal"
cat > "$TMP/lib/literal/live.sld" <<'EOF'
(define-library (literal live)
  (import (scheme base))
  (export kept)
  (begin (define (kept) '(kept . live))))
EOF
cat > "$TMP/lib/literal/broken.sld" <<'EOF'
(define-library (literal broken)
  (import (scheme base) (literal live))
  (export failed)
  (begin
    (define (reached) '(before . failure))
    (reached)
    (kept)
    (define failed (error "literal initializer failed"))))
EOF
cat > "$TMP/library-owner.repl" <<'EOF'
(import (literal live))
(define saved (kept))
(import (literal broken))
(eq? saved (kept))
EOF
for policy in packed pages; do
  cache="$TMP/library-cache-$policy"
  for state in cold warm fallback; do
    if [ "$state" = fallback ]; then
      for object in "$cache"/native-unit-literal.broken:*.o; do
        [ -f "$object" ] && printf 'truncated' > "$object"
      done
    fi
    case "$state" in
      cold|fallback) native_event='generated' ;;
      warm) native_event='reused' ;;
    esac
    if EMIT_CACHE="$cache" EMIT_SHARED_CACHE='' EMIT_JIT_MEMORY="$policy" \
        EMIT_JIT_TEST_TRACE=1 EMIT_VERBOSITY=verbose build/emit repl -L "$TMP/lib" \
          < "$TMP/library-owner.repl" > "$TMP/library-owner.out" 2> "$TMP/library-owner.err" &&
        [ "$(cat "$TMP/library-owner.out")" = '#t' ] &&
        grep -q "native object $native_event for library literal.broken:" "$TMP/library-owner.err" &&
        grep -q 'library init trap: literal initializer failed' "$TMP/library-owner.err" &&
        [ "$(grep '^jit literal cache:' "$TMP/library-owner.err")" = \
          "$(printf 'jit literal cache: released 1 roots\njit literal cache: released 1 roots')" ]; then
      ok "quoted-pair library owners survive init failure and release at exit ($policy, $state)"
    else
      bad "quoted-pair library ownership ($policy, $state)"
      tail -10 "$TMP/library-owner.err"
    fi
  done
done
repl prompt-quoted-pairs '(#t #f 2)' <<'EOF'
(define (q) '(1 2))
(define saved q)
(define (q) '(2 3))
(list (equal? (saved) '(1 2)) (eq? (saved) (saved)) (car (q)))
EOF
check empty-range \
  '(write (list (msg (lambda () (string-fill! "abc" #\z 1 1)))
               (msg (lambda () (vector-copy! #() 0 #())))))' \
  '(stored stored)'
check fresh-results \
  '(write (list (msg (lambda () (string-set! (string-append "ab") 0 #\z)))
               (msg (lambda () (string-set! (substring "abc" 0 3) 0 #\z)))
               (msg (lambda () (string-set! (number->string 0) 0 #\z)))))' \
  '(stored stored stored)'
check fresh-empty-append \
  '(write (list (eq? (string-append) (string-append)) (string-length (string-append))))' \
  '(#f 0)'

say "in-place string mutation (emit run)"
check set-in-place \
  '(write (let ((s (make-string 3 #\a))) (string-set! s 1 #\b) s))' \
  '"aba"'
check width-change \
  '(write (let ((s (make-string 2 #\a))) (string-set! s 0 #\é) (list (string-length s) (string-ref s 0))))' \
  '(2 #\é)'
check alias-sees-change \
  '(write (let* ((s (make-string 1 #\x)) (t s)) (string-set! s 0 #\y) (string-ref t 0)))' \
  '#\y'
check copy-independent \
  '(write (let* ((s (make-string 1 #\x)) (c (string-copy s))) (string-set! c 0 #\z) (string-ref s 0)))' \
  '#\x'
check copy-sub-range \
  '(write (string-copy "abcd" 1 3))' \
  '"bc"'
trap_msg copy-out-of-range '(write (string-copy "ab" 0 5))' "out of range"
check literal-unchanged \
  '(define (lit) "abc")
   (write (list (msg (lambda () (string-set! (lit) 0 #\z))) (lit)))' \
  '("string-set!: immutable string" "abc")'

say "the same error and the same characters on every execution path"
check_build vector-literal '("vector-set!: immutable vector" "vector-set!: immutable vector")'
check nonascii-index \
  '(define u "αβγδ")
   (write (list (string-ref u 0) (string-ref u 1) (string-ref u 2) (string-ref u 3)))' \
  '(#\α #\β #\γ #\δ)'
check_build nonascii-index '(#\α #\β #\γ #\δ)'
repl vector-literal '"vector-set!: immutable vector"' <<'EOF'
(guard (e (#t (error-object-message e))) (vector-set! (quote #(1 2 3)) 0 9))
EOF

# The literal's codepoint index is built on the first indexed access, then collections run on
# a 1 MiB initial heap; the index is uncollectable for an immutable string (design D4), so the
# second pass reads the same characters.
repl nonascii-gc "$(printf '#\\γ\n"αβγδ"\n"αβγδ"')" GC_INITIAL_HEAP_SIZE=1048576 <<'EOF'
(define u "αβγδ")
(string-ref u 2)
(list->string (list (string-ref u 0) (string-ref u 1) (string-ref u 2) (string-ref u 3)))
(define (churn n) (if (> n 0) (begin (make-vector 64 n) (churn (- n 1)))))
(churn 400000)
(list->string (list (string-ref u 0) (string-ref u 1) (string-ref u 2) (string-ref u 3)))
EOF

say "immutable-literal: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
