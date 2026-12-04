#!/usr/bin/env bash
# The reader skips form feed and vertical tab as whitespace (core-language requirement
# "The reader treats form feed and vertical tab as whitespace", issue #226).  One generated
# program holds page breaks between top-level forms and inside a list, and checks `read` on
# string ports; it must give the same complete count under emit run, emit repl, an emit build
# executable, and the Chez-hosted driver.  Before the fix the native compiler read each form
# feed as a one-character symbol and reported it as an unbound variable.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain reader-whitespace diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
export EMIT_CACHE="$TMP/cache"
make emit >/dev/null
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")
PROGRAM="$TMP/page-breaks.scm"
FF=$'\f'
VT=$'\v'

# Form feeds and vertical tabs sit between top-level forms, alone on a line and before a
# form, and between the elements of a list.  The literal checks use \xC; escapes, so the
# string and character readers are exercised without control bytes inside the literals.
cat > "$PROGRAM" <<EOF
(import (scheme base) (scheme read) (scheme write))
${FF}
(define checks 0)
(define (check name expected actual)
  (if (equal? expected actual)
      (set! checks (+ checks 1))
      (let ((err (current-error-port)))
        (display "reader-whitespace mismatch: " err)
        (write name err)
        (display " expected " err)
        (write expected err)
        (display " got " err)
        (write actual err)
        (newline err))))
${FF}
${VT}(check 'between-elements 3 (+${FF}1${VT}2))
(check 'form-feed-ends-token 'abc (read (open-input-string "abc\xC;def")))
(check 'vertical-tab-ends-token 'abc (read (open-input-string "abc\xB;def")))
(check 'form-feed-in-list '(a b) (read (open-input-string "(a\xC;b)")))
(check 'form-feed-before-datum 'x (read (open-input-string "\xC;\xB; x")))
(check 'string-literal 3 (string-length "a\xC;b"))
(check 'page-character 12 (char->integer #\page))
${FF}${FF}
(write (list 'reader-whitespace-complete checks))
(newline)
EOF
COUNT="$(grep -c "check '" "$PROGRAM")"
EXPECTED="(reader-whitespace-complete $COUNT)"

check_output() { # name file
  local last
  last="$(awk 'NF {last=$0} END {print last}' "$2")"
  if [ "$last" != "$EXPECTED" ]; then
    echo "reader-whitespace $1 failed: expected $EXPECTED, got $last" >&2
    cat "$2" >&2
    exit 1
  fi
  say "verify reader-whitespace $1 -> $2 [$COUNT checks, complete]"
}

say "run $PROGRAM -> $TMP/run.out"
"$EMIT" run "${COMMON[@]}" "$PROGRAM" > "$TMP/run.out" 2> "$TMP/run.err" || {
  cat "$TMP/run.err" >&2; exit 1; }
check_output run "$TMP/run.out"

say "run $PROGRAM -> $TMP/repl.out [REPL]"
"$EMIT" repl "${COMMON[@]}" < "$PROGRAM" > "$TMP/repl.out" 2> "$TMP/repl.err" || {
  cat "$TMP/repl.err" >&2; exit 1; }
check_output repl "$TMP/repl.out"

say "build $PROGRAM -> $TMP/standalone"
"$EMIT" build "$PROGRAM" "${COMMON[@]}" -o "$TMP/standalone" > "$TMP/build.out" \
  2> "$TMP/build.err" || { cat "$TMP/build.err" >&2; exit 1; }
"$TMP/standalone" > "$TMP/standalone.out"
check_output standalone "$TMP/standalone.out"

hosts="run, repl, standalone"
if command -v chez >/dev/null; then
  say "build $PROGRAM -> $TMP/chez.exe [Chez-hosted driver]"
  chez --libdirs src --script src/compile.ss "$PROGRAM" "${COMMON[@]}" -o "$TMP/chez.exe" \
    > "$TMP/chez.compile.out" 2> "$TMP/chez.compile.err" || {
    cat "$TMP/chez.compile.err" >&2; exit 1; }
  "$TMP/chez.exe" > "$TMP/chez.out"
  check_output chez "$TMP/chez.out"
  hosts="$hosts, chez"
else
  say "skip reader-whitespace chez [chez not on PATH]"
fi
say "verified reader whitespace [$hosts]"
