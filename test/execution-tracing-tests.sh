#!/usr/bin/env bash
# Execution tracing, (emit trace), across emit run, emit build, and emit repl
# (change: add-execution-tracing).  Trace lines are compared byte for byte against
# test/execution-tracing/*.expected; the batch paths must agree exactly and the REPL
# must write the same trace lines.
set -uo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
DIR="$ROOT/test/execution-tracing"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain execution tracing diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
unset EMIT_SHARED_CACHE
EMIT="$ROOT/build/emit"
LIBS=(--no-manifest-chain --manifest "$ROOT/emit-libs.scm" -L "$ROOT/lib" -L "$DIR/lib")
pass=0
fail=0
ok() { pass=$((pass + 1)); say "ok   $*"; }
bad() { fail=$((fail + 1)); say "FAIL $*"; }
# The REPL writes its banner, library narration, and prompts to stderr; keep only the
# trace lines, which all begin with a bar once the prompts are stripped.
repl_trace_lines() { sed -e 's/^\(> \)*//' "$1" | grep '^|' || true; }

say "execution tracing: $DIR -> $TMP [emit run, emit build, emit repl]"

# --- the core contract on every execution path -------------------------------------
"$EMIT" run "${LIBS[@]}" "$DIR/core.scm" > "$TMP/core-run.out" 2> "$TMP/core-run.err"
status=$?
if [ "$status" = 0 ] && cmp -s "$TMP/core-run.err" "$DIR/core.err.expected" \
    && cmp -s "$TMP/core-run.out" "$DIR/core.out.expected"; then
  ok "emit run writes the expected trace lines and results"
else
  bad "emit run core contract (exit $status)"
  diff "$DIR/core.err.expected" "$TMP/core-run.err" >&2
  diff "$DIR/core.out.expected" "$TMP/core-run.out" >&2
fi

if "$EMIT" build "${LIBS[@]}" -o "$TMP/core-bin" "$DIR/core.scm" > "$TMP/core-build.log" 2>&1; then
  "$TMP/core-bin" > "$TMP/core-bin.out" 2> "$TMP/core-bin.err"
  if cmp -s "$TMP/core-bin.err" "$TMP/core-run.err" && cmp -s "$TMP/core-bin.out" "$TMP/core-run.out"; then
    ok "an emit build executable matches emit run byte for byte [$(bytes "$TMP/core-bin") bytes]"
  else
    bad "emit build executable differs from emit run"
    diff "$TMP/core-run.err" "$TMP/core-bin.err" >&2
    diff "$TMP/core-run.out" "$TMP/core-bin.out" >&2
  fi
else
  bad "emit build of core.scm"; cat "$TMP/core-build.log" >&2
fi

"$EMIT" repl "${LIBS[@]}" < "$DIR/core.scm" > "$TMP/core-repl.out" 2> "$TMP/core-repl.err"
repl_trace_lines "$TMP/core-repl.err" > "$TMP/core-repl.trace"
if cmp -s "$TMP/core-repl.trace" "$DIR/core.err.expected" \
    && grep -qx 'core-complete' "$TMP/core-repl.out"; then
  ok "emit repl writes the same trace lines form by form"
else
  bad "emit repl trace lines differ"; diff "$DIR/core.err.expected" "$TMP/core-repl.trace" >&2
fi

# --- output ports ---------------------------------------------------------------------
"$EMIT" run "${LIBS[@]}" "$DIR/capture.scm" > "$TMP/capture.out" 2> "$TMP/capture.err"
if [ ! -s "$TMP/capture.err" ] \
    && grep -qxF '"|(half 9)\n|4\n"' "$TMP/capture.out" \
    && grep -qxF '"|(half 4)\n|2\n"' "$TMP/capture.out"; then
  ok "trace-output-port and current-error-port capture the trace; stderr stays empty"
else
  bad "trace capture"; cat "$TMP/capture.out" "$TMP/capture.err" >&2
fi

for path in run build; do
  if [ "$path" = run ]; then
    "$EMIT" run "${LIBS[@]}" "$DIR/crash.scm" > "$TMP/crash-$path.out" 2> "$TMP/crash-$path.err"
  else
    "$EMIT" build "${LIBS[@]}" -o "$TMP/crash-bin" "$DIR/crash.scm" > /dev/null 2>&1 \
      && "$TMP/crash-bin" > "$TMP/crash-$path.out" 2> "$TMP/crash-$path.err"
  fi
  status=$?
  if [ "$status" != 0 ] && [ "$(head -n 1 "$TMP/crash-$path.err")" = '|(crash 5)' ]; then
    ok "emit $path: the call line precedes an uncaught error"
  else
    bad "emit $path crash ordering (exit $status)"; cat "$TMP/crash-$path.err" >&2
  fi
done

# --- libraries ------------------------------------------------------------------------
"$EMIT" run "${LIBS[@]}" "$DIR/library.scm" > "$TMP/library-run.out" 2> "$TMP/library-run.err"
"$EMIT" build "${LIBS[@]}" -o "$TMP/library-bin" "$DIR/library.scm" > /dev/null 2>&1 \
  && "$TMP/library-bin" > "$TMP/library-bin.out" 2> "$TMP/library-bin.err"
if cmp -s "$TMP/library-run.err" "$DIR/library.err.expected" \
    && cmp -s "$TMP/library-bin.err" "$DIR/library.err.expected" \
    && grep -qx '(done 9 1)' "$TMP/library-run.out" \
    && cmp -s "$TMP/library-run.out" "$TMP/library-bin.out"; then
  ok "a library's trace and trace-define reach internal and importer calls (run and build)"
else
  bad "library tracing"
  diff "$DIR/library.err.expected" "$TMP/library-run.err" >&2
  diff "$DIR/library.err.expected" "$TMP/library-bin.err" >&2
fi

# --- what trace refuses ---------------------------------------------------------------
"$EMIT" run "${LIBS[@]}" "$DIR/refuse.scm" > "$TMP/refuse.out" 2> "$TMP/refuse.err"
status=$?
if [ "$status" != 0 ] && grep -q 'cannot assign to an imported binding.*list-tail' "$TMP/refuse.err" \
    && ! grep -q ran "$TMP/refuse.out"; then
  ok "trace of an imported procedure is a compile-time error and the program does not run"
else
  bad "trace of an imported procedure (exit $status)"; cat "$TMP/refuse.out" "$TMP/refuse.err" >&2
fi
printf '%s\n' '(trace list-tail)' '(+ 1 2)' > "$TMP/refuse.in"
"$EMIT" repl "${LIBS[@]}" < "$TMP/refuse.in" > "$TMP/refuse-repl.out" 2> "$TMP/refuse-repl.err"
if grep -q 'cannot assign to an imported binding.*list-tail' "$TMP/refuse-repl.err" \
    && grep -qx 3 "$TMP/refuse-repl.out"; then
  ok "the REPL reports the refusal and evaluates the next form"
else
  bad "REPL refusal"; cat "$TMP/refuse-repl.out" "$TMP/refuse-repl.err" >&2
fi

# --- the library is opt-in ------------------------------------------------------------
printf '%s\n' '(import (scheme base))' '((trace-lambda f () 1))' > "$TMP/base-only.scm"
if ! "$EMIT" run "${LIBS[@]}" "$TMP/base-only.scm" > /dev/null 2> "$TMP/base-only.err" \
    && grep -q 'unbound variable trace-lambda' "$TMP/base-only.err"; then
  ok "trace-lambda is not in (scheme base)"
else
  bad "trace-lambda resolved without (emit trace)"; cat "$TMP/base-only.err" >&2
fi
printf '%s\n' '(import (scheme base))' '(define (f) 1)' '(trace f)' > "$TMP/batch-trace.scm"
if ! "$EMIT" run "${LIBS[@]}" "$TMP/batch-trace.scm" > /dev/null 2> "$TMP/batch-trace.err" \
    && grep -q 'unbound variable trace' "$TMP/batch-trace.err"; then
  ok "a batch program still needs (import (emit trace)) for trace"
else
  bad "batch trace without the import"; cat "$TMP/batch-trace.err" >&2
fi
if "$EMIT" build "${LIBS[@]}" -o "$TMP/untraced-bin" "$DIR/untraced.scm" > /dev/null 2>&1; then
  traced_syms=$(nm "$TMP/core-bin" 2>/dev/null | grep -c 'emit\.trace:' || true)
  untraced_syms=$(nm "$TMP/untraced-bin" 2>/dev/null | grep -c 'emit\.trace:' || true)
  if [ "$traced_syms" -gt 0 ] && [ "$untraced_syms" = 0 ]; then
    ok "an untraced executable carries no (emit trace) symbols [$(bytes "$TMP/untraced-bin") bytes; traced has $traced_syms]"
  else
    bad "(emit trace) symbols: traced $traced_syms, untraced $untraced_syms"
  fi
else
  bad "emit build of untraced.scm"
fi

# --- the REPL interactive set ---------------------------------------------------------
printf '%s\n' '(define (sq n) (* n n))' '(trace sq)' '(sq 3)' > "$TMP/set.in"
"$EMIT" repl "${LIBS[@]}" < "$TMP/set.in" > "$TMP/set.out" 2> "$TMP/set.err"
if [ "$(repl_trace_lines "$TMP/set.err" | tr '\n' ' ')" = '|(sq 3) |9 ' ] \
    && grep -qx 9 "$TMP/set.out"; then
  ok "trace works at the REPL prompt without an import"
else
  bad "REPL trace without an import"; cat "$TMP/set.out" "$TMP/set.err" >&2
fi
# A later define replaces the traced value everywhere (change: repl-redefinition-in-place):
# use-sq, compiled before the trace, calls the traced sq once, then the new untraced sq.
printf '%s\n' '(define (sq n) (* n n))' '(define (use-sq n) (sq n))' '(trace sq)' '(use-sq 3)' \
  '(define (sq n) (+ n 100))' '(use-sq 3)' > "$TMP/redefine.in"
"$EMIT" repl "${LIBS[@]}" < "$TMP/redefine.in" > "$TMP/redefine.out" 2> "$TMP/redefine.err"
if [ "$(repl_trace_lines "$TMP/redefine.err" | tr '\n' ' ')" = '|(sq 3) |9 ' ] \
    && grep -qx 9 "$TMP/redefine.out" && grep -qx 103 "$TMP/redefine.out"; then
  ok "a redefinition replaces a traced procedure for callers compiled earlier"
else
  bad "REPL redefinition after trace"; cat "$TMP/redefine.out" "$TMP/redefine.err" >&2
fi
printf '%s\n' 'trace-lambda' 'trace-procedure' '(import (emit trace))' '((trace-lambda z () 1))' \
  > "$TMP/only.in"
"$EMIT" repl "${LIBS[@]}" < "$TMP/only.in" > "$TMP/only.out" 2> "$TMP/only.err"
if grep -q 'unbound variable trace-lambda' "$TMP/only.err" \
    && grep -q 'unbound variable trace-procedure' "$TMP/only.err" \
    && [ "$(repl_trace_lines "$TMP/only.err" | tr '\n' ' ')" = '|(z) |1 ' ] \
    && ! grep -q conflict "$TMP/only.err"; then
  ok "the interactive set adds only trace and untrace; an explicit import adds the rest"
else
  bad "interactive set membership"; cat "$TMP/only.out" "$TMP/only.err" >&2
fi
printf '%s\n' 'trace' > "$TMP/bare.in"
"$EMIT" repl "${LIBS[@]}" --no-prelude < "$TMP/bare.in" > /dev/null 2> "$TMP/bare.err"
if grep -q 'unbound variable trace' "$TMP/bare.err"; then
  ok "--no-prelude leaves trace unbound"
else
  bad "--no-prelude bound trace"; cat "$TMP/bare.err" >&2
fi

say "-------------------------------------------"
say "execution tracing: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
