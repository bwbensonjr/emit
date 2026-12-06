#!/usr/bin/env bash
# Every R7RS-small section 7.3 name is bound in its R7RS library or is recorded in
# test/r7rs/surface-deviations.tsv (r7rs-conformance requirement "A conformance ledger
# classifies every R7RS-small name").  Runs the full probe, then two fixtures that prove
# the check fires in both directions: a missing name with no deviation row, and a stale
# row for a name that is bound.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
TMP="$(mktemp -d)"
cleanup() {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain r7rs-surface diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
make emit >/dev/null
FAILS=0
pass() { say "  [PASS] $1"; }
fail() { say "  [FAIL] $1"; FAILS=$((FAILS + 1)); }

if bash tools/r7rs-surface-probe.sh > "$TMP/full.out" 2> "$TMP/full.err"; then
  pass "every R7RS-small name is bound or covered by a deviation row"
else
  cat "$TMP/full.err" >&2
  fail "every R7RS-small name is bound or covered by a deviation row"
fi

# Fixture 1: drop the (scheme complex) row -- its six names, which Emit deliberately does
# not provide, become uncovered.
grep -v '^complex	' test/r7rs/surface-deviations.tsv > "$TMP/missing-row.tsv"
if EMIT_VERBOSITY=quiet bash tools/r7rs-surface-probe.sh --library complex \
     --deviations "$TMP/missing-row.tsv" > /dev/null 2> "$TMP/missing.err"; then
  fail "a missing name with no deviation row fails the probe"
elif grep -q 'no deviation row covers it' "$TMP/missing.err"; then
  pass "a missing name with no deviation row fails the probe"
else
  cat "$TMP/missing.err" >&2; fail "a missing name with no deviation row fails the probe"
fi

# Fixture 2: a row for delete-file, which (scheme file) binds, is stale.
{ cat test/r7rs/surface-deviations.tsv; printf 'file\tdelete-file\tscheduled:fixture\tstale on purpose\n'; } \
  > "$TMP/stale-row.tsv"
if EMIT_VERBOSITY=quiet bash tools/r7rs-surface-probe.sh --library file \
     --deviations "$TMP/stale-row.tsv" > /dev/null 2> "$TMP/stale.err"; then
  fail "a deviation row for a bound name is reported stale"
elif grep -q 'STALE' "$TMP/stale.err"; then
  pass "a deviation row for a bound name is reported stale"
else
  cat "$TMP/stale.err" >&2; fail "a deviation row for a bound name is reported stale"
fi

# Fixture 3: a (scheme ...) library that exports a name section 7.3 does not assign to it
# fails the export check, naming the library and the name (change: r7rs-small-alignment).
mkdir -p "$TMP/lib/scheme"
cp lib/scheme/*.sld "$TMP/lib/scheme/"
sed -i.bak 's/(export char-alphabetic?/(export stray-extension char-alphabetic?/; s/^  (export$/  (export stray-extension/' \
  "$TMP/lib/scheme/char.sld"
if EMIT_VERBOSITY=quiet python3 tools/r7rs-surface-probe.py --exports-only \
     --lib-root "$TMP/lib" > /dev/null 2> "$TMP/stray.err"; then
  fail "a stray (scheme ...) export fails the export check"
elif grep -q '(scheme char) exports stray-extension' "$TMP/stray.err"; then
  pass "a stray (scheme ...) export fails the export check"
else
  cat "$TMP/stray.err" >&2; fail "a stray (scheme ...) export fails the export check"
fi
if python3 tools/r7rs-surface-probe.py --exports-only > /dev/null 2> "$TMP/exports.err"; then
  pass "every shipped (scheme ...) library exports only its R7RS names"
else
  cat "$TMP/exports.err" >&2; fail "every shipped (scheme ...) library exports only its R7RS names"
fi

if [ "$FAILS" -ne 0 ]; then say "r7rs-surface: $FAILS failure(s)"; exit 1; fi
say "r7rs-surface: 5/5 passed"
