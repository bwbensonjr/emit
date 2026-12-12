#!/usr/bin/env bash
# End-to-end demo-value harness: run each demo, compare stdout to the expected
# value.  Three backends drive the SAME expected values (change:
# self-hosting-completion, design D5; fix-riscv64-jit-and-aot, design D4):
#   RUNNER=emit-run (default)   Chez-FREE: emit run compiles+runs the
#                                demo in-process (the shipped runner, no Chez).
#   RUNNER=emit-build            Chez-FREE: emit build delivers a native
#                                executable, which then runs with stdin from
#                                /dev/null (the AOT path users ship).
#   RUNNER=aot                   Chez: chez compile.ss -> native exe (dev/CI).
# EMIT_DEMO_TIMEOUT (seconds, default 60) bounds each run; raise it on slow or
# emulated hosts.
# Run from the repo root:  [RUNNER=emit-build] [EMIT_DEMO_TIMEOUT=300] demos/run-tests.sh
set -u
cd "$(dirname "$0")/.."

RUNNER="${RUNNER:-emit-run}"
TIMEOUT="${EMIT_DEMO_TIMEOUT:-60}"
case "$RUNNER" in
  emit-run|emit-build|aot) ;;
  *) echo "unknown RUNNER '$RUNNER' (expected emit-run, emit-build, or aot)" >&2; exit 2 ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

pass=0; fail=0
CE=200   # compile-error sentinel return code (distinct from any demo's exit)

# compile_and_run <name> <src>: writes the program's stdout to $TMP/$name.out and
# stderr to $TMP/$name.run; returns the run's exit code, or $CE on a compile error
# (aot and emit-build -- the emit-run runner compiles and runs in one process).
compile_and_run () {
  local name="$1" src="$2"
  if [ "$RUNNER" = aot ]; then
    if ! chez --libdirs src --script src/compile.ss "$src" -o "$TMP/$name" \
          >/dev/null 2>"$TMP/$name.err"; then
      cp "$TMP/$name.err" "$TMP/$name.run" 2>/dev/null || true
      return $CE
    fi
    timeout "$TIMEOUT" "$TMP/$name" >"$TMP/$name.out" 2>"$TMP/$name.run"; return $?
  elif [ "$RUNNER" = emit-build ]; then
    if ! timeout "$TIMEOUT" build/emit build "$src" -o "$TMP/$name" \
          >/dev/null 2>"$TMP/$name.err"; then
      cp "$TMP/$name.err" "$TMP/$name.run" 2>/dev/null || true
      return $CE
    fi
    timeout "$TIMEOUT" "$TMP/$name" </dev/null >"$TMP/$name.out" 2>"$TMP/$name.run"; return $?
  else
    timeout "$TIMEOUT" build/emit run < "$src" >"$TMP/$name.out" 2>"$TMP/$name.run"; return $?
  fi
}

check () {  # name  source  expected
  local name="$1" src="$2" want="$3"
  compile_and_run "$name" "$src"; local rc=$?
  if [ "$rc" -eq "$CE" ]; then
    echo "  [FAIL] $name  (compile error)"; sed 's/^/         /' "$TMP/$name.err"; fail=$((fail+1)); return
  fi
  local got; got="$(cat "$TMP/$name.out")"
  if [ "$got" = "$want" ]; then
    echo "  [OK  ] $name => $got"; pass=$((pass+1))
  else
    echo "  [FAIL] $name => $got  (expected $want)"; fail=$((fail+1))
  fi
}

check_fail () {  # name  source   -- expects a clean compile but a non-zero run
  local name="$1" src="$2"
  compile_and_run "$name" "$src"; local rc=$?
  if [ "$rc" -eq "$CE" ]; then
    echo "  [FAIL] $name  (compile error)"; sed 's/^/         /' "$TMP/$name.err"; fail=$((fail+1)); return
  fi
  if [ "$rc" -ne 0 ]; then
    echo "  [OK  ] $name => exit $rc ($(head -1 "$TMP/$name.run"))"; pass=$((pass+1))
  else
    echo "  [FAIL] $name => exit 0  (expected non-zero, arity error)"; fail=$((fail+1))
  fi
}

check_file () {  # name  source  expected-file  -- compare stdout to a committed file
  local name="$1" src="$2" expfile="$3"
  compile_and_run "$name" "$src"; local rc=$?
  if [ "$rc" -eq "$CE" ]; then
    echo "  [FAIL] $name  (compile error)"; sed 's/^/         /' "$TMP/$name.err"; fail=$((fail+1)); return
  fi
  if diff -q "$expfile" "$TMP/$name.out" >/dev/null 2>&1; then
    echo "  [OK  ] $name => matches $expfile ($(wc -l < "$expfile" | tr -d ' ') lines)"; pass=$((pass+1))
  else
    echo "  [FAIL] $name => stdout differs from $expfile"; diff "$expfile" "$TMP/$name.out" | head -6 | sed 's/^/         /'; fail=$((fail+1))
  fi
}

# The Chez-free default needs the shipped runner (links committed IR; no Chez).
[ "$RUNNER" = aot ] || make emit >/dev/null 2>&1 || { echo "failed to build emit"; exit 1; }

echo "core-lambda-slice demos"
check fact      demos/fact.scm      120
check length    demos/length.scm    3
check counter   demos/counter.scm   3
check countdown demos/countdown.scm 999   # 10M tail iterations in bounded stack
check toplevel  demos/toplevel.scm  102   # multi-define program (letrec desugar)
check square    demos/square.scm    1156  # simplify: single-use helper inlined + folded to a constant
check foldbound demos/fold-boundary.scm '(#t #t #t #t #t)'  # a fold must agree with the runtime it replaced (issue #7 boundary)
check fixlits   demos/fixnum-literals.scm '(72057594037927936 144115188075855872 576460752303423488 1152921504606846975 -576460752303423488 -1152921504606846975)'  # literals across the top of the fixnum range (issue #7)
check redefine  demos/redefine-function.scm '(1 2 (10 20) 100 300 300)'  # set! on a letrec-bound name (issue #8)
check letrecinit demos/letrec-init.scm 'ab(1 10 5 7 3 120)'  # letrec with non-lambda initializers (issue #9)
check letrecstar demos/letrec-star.scm 'ab(1 7 #t 3 9)'  # letrec* (R7RS-small 4.2.2)
check derived   demos/derived.scm   180   # cond/and/or/when/unless/let*/named-let
check casecxr   demos/case-cxr.scm  1511  # case derived form + cxr combinators (caar..cadar)
check intdef    demos/internal-define.scm '(30 100 105)'  # internal (body) defines, letrec* semantics
check namedloop demos/named-let-loop.scm 42  # named-let tail loop, bounded stack
check ackermann demos/ackermann.scm 8189  # (ack 3 10): non-tail recursion + fixnum arith (P5)
check naryarith demos/nary-arith.scm 43  # n-ary + - *, unary negation, identities
check narycmp   demos/nary-compare.scm 11111101  # n-ary/chained < = > <= >=, single-eval
check eqnot     demos/eq-not.scm 1100110101  # n-ary eq?/eqv? + not primitive
check charintern demos/char-intern.scm 1101111  # interned chars: eq?/eqv? + survive GC

echo "variadic / apply demos"
check varrest  demos/variadic-rest.scm "(3 4)"   # dotted rest parameter
check varall   demos/variadic-all.scm  "(1 2 3)" # all-args variadic (bare symbol param)
check apply    demos/apply.scm         45        # apply over a list longer than K
check values   demos/values.scm        65        # (values x) identity + call-with-values spread into n-ary +
check cwv      demos/call-with-values.scm '(none 49 (1 2 3 4))'  # zero / one / many values into matching consumers
check_fail arityerr demos/arity-error.scm        # fixed-arity mismatch aborts non-zero
check_fail errorabort demos/error-abort.scm      # (error ...) aborts non-zero standalone

echo "symbols / quote demos"
check qsym    demos/quote-symbol.scm   hello       # quoted symbol prints by name
check symeq   demos/symbol-eq.scm      "#t"        # interned symbols: eq? identity
check qlist   demos/quote-list.scm     "(a (b c) 1)"  # materialized nested structure
check qtrav   demos/quote-traverse.scm "(b c)"     # car/cdr over quoted structure
check symgc   demos/symbol-gc.scm      "#t"        # intern table survives GC

echo "strings / characters demos"
check strlit  demos/string-lit.scm     '"hello"'          # self-evaluating string literal
check charlit demos/char-lit.scm       '#\a'              # self-evaluating char literal
check strchar demos/string-char.scm    '(a "b" #\c)'      # strings/chars in quoted structure
check unicode demos/unicode.scm        '("héllo 日本語" #\λ)'  # UTF-8 string + char round-trip

echo "string / char operations demos"
check strops  demos/string-ops.scm     '(65 3 #\b "ell" foo)'  # char->integer/length/ref/substring/->symbol
check strsym  demos/string-symbol.scm  '#t'                    # string->symbol interns (eq? to literal)
check struni  demos/string-unicode.scm '(5 #\é "日本")'         # codepoint-indexed ops over non-ASCII
check utf84   demos/utf8-4byte.scm      '("a😀b" grin😀)'         # 4-byte UTF-8 codepoint escaping (emit-cstring-in-language)
check strchlib demos/string-char-lib.scm '(#t #f #t #f "foobar" "xxx" (#\a #\b) "héllo")'  # char cmp + string ctor library
check strmut  demos/string-mutation.scm '("aba" (2 #\é) #\y #\x)'  # string-set! (splice, alias) + string-copy

echo "prelude demos"
check prelude demos/prelude.scm        '(1 4 9 6 5 4)'  # standard library: list/map/reverse/append
check equallist demos/equal-list.scm   '(1 1 0 ((2) (3)) ("b" . 2) (2 3 4) -6 (1 2 3))'  # equal? + member/assoc/filter/fold
check vectors  demos/vectors.scm       '(20 4 99 #t #f #(1 2 3) #t #f 9)'  # vector type + ops + printer + #(...) reader
check bytevectors demos/bytevectors.scm '(20 4 255 #t #f #u8(1 2 3) #t #f 9)'  # bytevector type + ops + printer + #u8(...) reader
check hashtables demos/hash-tables.scm '(1 42 2 #f 100 #t #t #t #f #t)'  # hash-table set/ref/default/overwrite/delete/grow/predicate/%hash
check eqhash demos/eq-hash.scm '(#t #t #t 1000)'  # identity hash is stable and terminates on a cyclic key
check eqhashtables demos/eq-hash-tables.scm '(2 first second 1 replaced #t pair vector #f 100 #t missing 100 100 100 1 structural-second #<hash-table 1>)'  # eq?-keyed table semantics, growth, enumeration, print
check hashprint demos/hash-print.scm   '#<hash-table 2>'  # opaque hash-table print
check records   demos/records.scm      '(3 4 #t #f #f #t 9 #t #f)'  # define-record-type: ctor/pred/accessors/mutator/disjoint/identity
check recordprint demos/record-print.scm '#<record point>'  # opaque record print

echo "reader demos"
check rdlist  demos/reader-list.scm    '(a (b c) 42)'         # read a nested list
check rdatoms demos/reader-atoms.scm   '(42 hello #t #\z "hi")'  # each atom type
check rdeq    demos/reader-eq.scm      '#t'                   # read symbol interned (eq? literal)
check rdquote demos/reader-quote.scm   '(quote x)'            # comment skipped + quote sugar
check rdlex   demos/reader-lexical.scm '(3 9 65 32 10 (a . b) (x y . z))'  # escapes, named chars, dotted pairs
check rdall   demos/read-all.scm '(((define x 1) (define y 2) (+ x y)) ((define a 1) (b c)) ())'  # read-all-from-string: whole-program read
check rdbracket demos/reader-brackets.scm '((a (b c) (d 5)))'  # [...] brackets read as (...)

echo "exceptions demos"
check exceptions demos/exceptions.scm '(boom 7 "bad thing" (1 2) (outer y))'  # guard/raise/error objects

echo "exact integer range demos"
check exactrange demos/exact-range.scm '(1152921504606846975 -1152921504606846976 1152921504606846974 -1152921504606846975 1152921504606846974 576460752303423488 0 #t #t 1000000000000000000)'  # both fixnum bounds compute, print, and round-trip exactly (change: fixnum-overflow-trap)

echo "dynamic extent demos"
check callcc  demos/call-cc.scm '(3 fell-through (before body after) (outer-before inner-before inner-after outer-after) (before after caught))'  # call/cc early exit + dynamic-wind after on normal return, escape, and raise (change: dynamic-extent)

echo "output primitives"
check display demos/display.scm '42 str z sym (1 . 2) (a b 3) done'  # display any datum (strings unquoted, chars raw), memory-safe on non-strings
check write   demos/write.scm '"hi" #\a ("a" #\b 3) done'  # write any datum in write style (strings quoted, chars #\-prefixed, recurses)
check newline demos/newline.scm "$(printf 'a\nb\ndone')"  # newline writes a line feed between displays

echo "macro demos"
check macrouser demos/macro-user.scm    '(3 10 10 11)'  # define-syntax: swap!/ellipsis/my-let
check macrohyg  demos/macro-hygiene.scm '(2 1 99 5 5)'  # hygiene: introduced temps don't capture

echo "quasiquote demos"
check qqunq   demos/qq-unquote.scm '(a 2 b)'    # `,x unquote splices a value
check qqspl   demos/qq-splice.scm  '(0 1 2 3)'  # `,@ys unquote-splicing -> append
check qqplain demos/qq-plain.scm   '(a b c)'    # quasiquote, no unquotes -> constant
check qqnest  demos/qq-nested.scm  a            # nested quasiquote left intact
check hiarity demos/high-arity-nontail.scm 130  # K>=6: caller args survive non-tail calls (fastcc)
check mapmulti demos/map-multi-list.scm '(11 22 33)'  # variadic multi-list map (self-host closure path)
check ninelist  demos/nine-arg-list.scm '(0 1 2 3 4 5 6 7 8)'  # nine args across the (scheme base) boundary: the 9th rides t3 on riscv64 (#246)
check ninevec   demos/nine-arg-vector.scm '#(0 1 2 3 4 5 6 7 8)'  # same, through vector (#246)

echo "inexact numbers demos"
check flonumarith demos/flonum-arith.scm '(3.0 1.0 4.0 3.5 2 2.5 #t #t #t)'  # flonum literals, mixed-arith contagion, real division, tower comparison
check flonumpred  demos/flonum-predicates.scm '(#t #f #f #t #t #f #t #t #t 3.0 3 #t #f)'  # exact?/inexact?/integer?/number?/flonum? + exact<->inexact + eqv? by value
check flonumunbox demos/flonum-unbox.scm '(5.0 15.0 3.0 #t)'  # f64 region fast path: accumulator loop (fixpoint), fused arith, vector escape, comparison region, mixed-operand guard fallback (change: flonum-unboxing)
check modulo      demos/modulo.scm '(2 0 2 -2 -1)'  # flooring modulo (divisor sign) vs truncating remainder
check doloop      demos/do-loop.scm '(10 5 4)'  # R7RS do: parallel bindings, no-step binding, body command
check writechar   demos/write-char.scm "$(printf 'hi \316\273\ndone')"  # write-char UTF-8 bytes (incl. 2-byte λ) + final value
check unspecified demos/unspecified-value.scm '#<unspecified> #<unspecified> (#t #f #f t #t #t #t #t #t #t #t #t #t)'  # ONE distinguished unspecified value: distinct from #f and '(), truthy, agreed on by the syntactic forms / prelude / C primitives alike, printed non-readably by both write and display (change: unspecified-value)
check ports       demos/ports.scm "$(printf 'wrote 2 lines\n("alpha beta" (1 2 3) #t "S:xy" #t)')"  # textual ports: file round trip, read/read-line, string port, file-port == string-port (change: scheme-io-library)
check_file mandelbrot demos/mandelbrot.scm demos/mandelbrot.expected  # ASCII Mandelbrot: float loops, /, write-char, do -- byte-identical on both backends

echo "-------------------------------------------"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
