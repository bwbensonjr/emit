#!/usr/bin/env bash
# The R7RS suite's exclusion reasons come from the closed set, and the validator catches
# each way a row goes wrong (r7rs-conformance requirements "Excluded forms are declared
# with a reason" and "No exclusion is left unscheduled").  Fixture manifests exercise every
# rule; the committed manifest must pass with the gate in its current state.  Chez-free,
# and needs no emit binary.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
CHECK=(python3 -I tools/r7rs-exclusions-check.py)
FAILS=0
expect() {  # expect <pass|fail> <label> <grep-pattern|-> <args...>
  local want="$1" label="$2" pat="$3"; shift 3
  if "${CHECK[@]}" "$@" > /dev/null 2> "$TMP/err"; then got=pass; else got=fail; fi
  if [ "$got" = "$want" ] && { [ "$pat" = - ] || grep -q -- "$pat" "$TMP/err"; }; then
    say "  [PASS] $label"
  else
    say "  [FAIL] $label (expected $want, got $got)"; cat "$TMP/err" >&2; FAILS=$((FAILS + 1))
  fi
}
printf '41\n' > "$TMP/closed"
printf 'aaaa\tdeliberate:#27\nbbbb\tissue-99\ncccc\tblocked-by:aaaa\ndddd\tunimplemented\n' > "$TMP/good.tsv"
printf 'aaaa\tissue-41\n' > "$TMP/closed-issue.tsv"
printf 'aaaa\twontfix\n' > "$TMP/bad-reason.tsv"
printf 'aaaa\tblocked-by:zzzz\n' > "$TMP/bad-blocker.tsv"

expect pass "the committed manifest has valid reasons" - test/r7rs/exclusions.tsv
expect pass "every closed-set reason is accepted" - "$TMP/good.tsv" --closed-issues "$TMP/closed"
expect fail "an issue-NN row citing a closed issue is stale" "which is closed" "$TMP/closed-issue.tsv" --closed-issues "$TMP/closed"
expect fail "a reason outside the closed set is rejected" "is not deliberate" "$TMP/bad-reason.tsv" --closed-issues "$TMP/closed"
expect fail "blocked-by must name an excluded form" "not an excluded form" "$TMP/bad-blocker.tsv" --closed-issues "$TMP/closed"
expect fail "the gate rejects unimplemented" "no longer allowed" "$TMP/good.tsv" --closed-issues "$TMP/closed" --reject-unimplemented

if [ "$FAILS" -ne 0 ]; then say "r7rs-exclusion-reasons: $FAILS failure(s)"; exit 1; fi
say "r7rs-exclusion-reasons: 6/6 passed"
