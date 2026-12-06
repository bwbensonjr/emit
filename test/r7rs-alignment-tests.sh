#!/usr/bin/env bash
# Known answers for change r7rs-small-alignment, on emit run and on an emit build
# executable (dev->ship fidelity).  Each case is test/r7rs-alignment/NAME.scm with:
#   NAME.out    expected stdout, byte for byte (required unless NAME.err exists)
#   NAME.exit   expected exit status (default 0)
#   NAME.err    a fixed string the compile must report: the case must FAIL to compile
#               on both paths with that text on stderr, and produce no executable
#   NAME.stderr optional: a fixed string the run's stderr must contain (runtime errors)
#   NAME.paths  optional: the paths to run, space separated (default "run build")
#   NAME.dump   optional: lines `+TEXT` that must appear in, and `-TEXT` that must not
#               appear in, the `emit run --dump` stage output (IL-shape checks)
# Usage: test/r7rs-alignment-tests.sh [NAME...]
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
DIR="$ROOT/test/r7rs-alignment"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain r7rs-alignment diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")

if [ "$#" -gt 0 ]; then names=("$@")
else names=(); for f in "$DIR"/*.scm; do names+=("$(basename "$f" .scm)"); done; fi

run_case() {  # run_case NAME PATH -> writes $TMP/NAME.PATH.{out,err,rc}
  local name="$1" path="$2" src="$DIR/$1.scm" base="$TMP/$1.$2"
  case "$path" in
    run)   ( cd "$TMP" && "$EMIT" run "${COMMON[@]}" "$src" ) > "$base.out" 2> "$base.err" && rc=0 || rc=$? ;;
    build) if ( cd "$TMP" && "$EMIT" build "${COMMON[@]}" "$src" -o "$base.exe" ) > /dev/null 2> "$base.err"; then
             "$base.exe" > "$base.out" 2>> "$base.err" && rc=0 || rc=$?
           else rc=build-failed; : > "$base.out"; fi ;;
  esac
  echo "$rc" > "$base.rc"
}

pass=0; failn=0
for name in "${names[@]}"; do
  paths="run build"; [ -f "$DIR/$name.paths" ] && paths="$(cat "$DIR/$name.paths")"
  for path in $paths; do
    run_case "$name" "$path"
    base="$TMP/$name.$path"; rc="$(cat "$base.rc")"; ok=1; why=""
    if [ -f "$DIR/$name.err" ]; then
      want="$(cat "$DIR/$name.err")"
      if [ "$rc" = 0 ]; then ok=0; why="compiled and ran, expected a compile error"
      elif ! grep -qF -- "$want" "$base.err"; then ok=0; why="stderr lacks: $want"
      elif [ "$path" = build ] && [ -e "$base.exe" ]; then ok=0; why="an executable was produced"; fi
    else
      want_rc=0; [ -f "$DIR/$name.exit" ] && want_rc="$(cat "$DIR/$name.exit")"
      if [ "$rc" != "$want_rc" ]; then ok=0; why="exit $rc, expected $want_rc"
      elif ! cmp -s "$base.out" "$DIR/$name.out"; then ok=0; why="stdout differs"
      elif [ -f "$DIR/$name.stderr" ] && ! grep -qF -- "$(cat "$DIR/$name.stderr")" "$base.err"; then
        ok=0; why="stderr lacks: $(cat "$DIR/$name.stderr")"; fi
    fi
    if [ "$ok" = 1 ]; then pass=$((pass + 1)); vsay "  [PASS] $name ($path)"
    else
      failn=$((failn + 1)); say "  [FAIL] $name ($path): $why"
      if [ -f "$DIR/$name.out" ] && [ "$why" = "stdout differs" ]; then
        diff "$DIR/$name.out" "$base.out" | head -10 >&2 || true
      fi
      tail -5 "$base.err" >&2 || true
    fi
  done
  if [ -f "$DIR/$name.dump" ]; then
    ( cd "$TMP" && "$EMIT" run --dump "${COMMON[@]}" "$DIR/$name.scm" ) > /dev/null 2> "$TMP/$name.dump" || true
    while IFS= read -r line; do
      [ -n "$line" ] || continue
      text="${line:1}"
      case "$line" in
        +*) if grep -qF -- "$text" "$TMP/$name.dump"; then pass=$((pass + 1))
            else failn=$((failn + 1)); say "  [FAIL] $name (dump): missing $text"; fi ;;
        -*) if grep -qF -- "$text" "$TMP/$name.dump"; then failn=$((failn + 1)); say "  [FAIL] $name (dump): unexpected $text"
            else pass=$((pass + 1)); fi ;;
      esac
    done < "$DIR/$name.dump"
  fi
done

# The compilation paths a per-file case cannot reach (run only when no case is named):
# the REPL must report syntax-error and keep the session, and `emit lib` must fail.
if [ "$#" -eq 0 ]; then
  check_extra() {  # check_extra LABEL COMMAND-OUTPUT-FILE NEEDLE...
    local label="$1" file="$2"; shift 2
    local n
    for n in "$@"; do
      if ! grep -qF -- "$n" "$file"; then
        failn=$((failn + 1)); say "  [FAIL] $label: output lacks $n"; tail -5 "$file" >&2; return
      fi
    done
    pass=$((pass + 1)); vsay "  [PASS] $label"
  }
  printf '%s\n' '(define-syntax m (syntax-rules () ((_) (syntax-error "bad use" 1))))' '(m)' \
    '(define-values (a . b) (values 1 2 3))' '(list a b)' '(+ 1 2)' \
    | ( cd "$TMP" && "$EMIT" repl ) > "$TMP/repl.out" 2>&1 || true
  check_extra "syntax-error and define-values (repl)" "$TMP/repl.out" "bad use 1" "(1 (2 3))" "> 3"
  mkdir -p "$TMP/lib/t"
  printf '(define-library (t se) (export f) (import (scheme base))\n (begin (define (f) (syntax-error "lib says no" f))))\n' \
    > "$TMP/lib/t/se.sld"
  if ( cd "$TMP" && "$EMIT" lib "$TMP/lib/t/se.sld" -o "$TMP/lib-out" ) > "$TMP/lib.out" 2>&1; then
    failn=$((failn + 1)); say "  [FAIL] syntax-error (lib): the library compiled"
  else
    check_extra "syntax-error (lib)" "$TMP/lib.out" "lib says no"
  fi
  # A library body receives no implicit view: importing only (scheme base), an
  # extension is unbound (change: r7rs-small-alignment, design D11).
  printf '(define-library (t ext) (export g) (import (scheme base))\n (begin (define (g s) (read-from-string s))))\n' \
    > "$TMP/lib/t/ext.sld"
  if ( cd "$TMP" && "$EMIT" lib "$TMP/lib/t/ext.sld" -o "$TMP/lib-ext" ) > "$TMP/lib-ext.out" 2>&1; then
    failn=$((failn + 1)); say "  [FAIL] extension in a library body: the library compiled"
  else
    check_extra "extension unbound in a library body (lib)" "$TMP/lib-ext.out" "read-from-string"
  fi
  # Runtime evaluation at the REPL: eval in the interaction environment defines a name
  # the next prompt form sees (design D9).
  printf '%s\n' '(import (scheme eval) (scheme repl))' \
    "(eval '(define w 9) (interaction-environment))" 'w' \
    | ( cd "$TMP" && "$EMIT" repl "${COMMON[@]}" ) > "$TMP/repl-eval.out" 2>&1 || true
  # Match the prompt and the value together: a bare digit can match a path in a message.
  check_extra "eval defines a prompt-visible name (repl)" "$TMP/repl-eval.out" "> 9"
  # A standalone executable never carries the compiler: build the r5rs aggregate case
  # (which builds because it references no eval-family binding) and look for the host's
  # compile hook and for a message only the compiler core contains.
  exe="$TMP/r5rs-aggregate.build.exe"
  if [ -x "$exe" ]; then
    if nm "$exe" 2>/dev/null | grep -q 'source_load_request\|compiler_entry'; then
      failn=$((failn + 1)); say "  [FAIL] standalone executable references the compiler host"
    elif strings "$exe" | grep -qF 'define-values: malformed formals'; then
      failn=$((failn + 1)); say "  [FAIL] standalone executable contains the compiler core"
    else pass=$((pass + 1)); vsay "  [PASS] standalone executable carries no compiler"; fi
  else
    failn=$((failn + 1)); say "  [FAIL] no r5rs-aggregate executable to inspect"
  fi
fi
say "r7rs-alignment: $pass passed, $failn failed  [${#names[@]} cases]"
[ "$failn" -eq 0 ]
