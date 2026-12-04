#!/usr/bin/env bash
# Execute pinned upstream suites unchanged, checking runner results and status.
# EMIT_SNOW_HOST=chez tests compiler-source edits before the regen barrier.
set -uo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
HOST="${EMIT_SNOW_HOST:-both}"
EMIT="$ROOT/build/emit"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
export EMIT_CACHE="$TMP/cache"
pass=0; fail=0
ok () { echo "  [OK  ] $1"; pass=$((pass+1)); }
bad () { echo "  [FAIL] $1"; fail=$((fail+1)); }
case "$HOST" in
  chez) hosts=(chez) ;;
  native) hosts=(run build repl) ;;
  both)
    hosts=(run build repl)
    if command -v chez >/dev/null; then hosts+=(chez); fi ;;
  *) echo "EMIT_SNOW_HOST must be chez, native, or both" >&2; exit 2 ;;
esac
if [ "$HOST" != chez ]; then make emit >/dev/null || exit 1; fi
COMMON=(--manifest "$ROOT/emit-libs.scm" --no-manifest-chain -L "$ROOT/lib")
# Extra library roots for one suite (SRFI 132's split test root); empty otherwise.
EXTRA=()

write_driver () { # destination suite source
  # Upstream imports remain byte-identical; overlapping re-exports denote the
  # same original bindings and need no precedence rule.
  printf '%s\n' \
    '(import (srfi 1) (scheme base) (scheme file) (scheme write) (scheme process-context) (srfi 64))' \
    "(define acceptance-suite \"$2\")" \
    "(include \"$ROOT/test/snow/acceptance-runner.scm\")" \
    "(include \"$3\")" > "$1"
}

run_driver () { # host driver stem
  local host="$1" driver="$2" stem="$3" status
  export EMIT_SNOW_RESULTS="$stem.results"
  case "$host" in
    chez)
      chez --libdirs src --script src/compile.ss "$driver" \
        --manifest "$ROOT/emit-libs.scm" -L "$ROOT/lib" ${EXTRA[@]+"${EXTRA[@]}"} \
        -o "$stem.exe" \
        >"$stem.compile.out" 2>"$stem.compile.err"
      status=$?
      printf '%s\n' "$status" > "$stem.compile.status"
      [ "$status" -eq 0 ] || return "$status"
      "$stem.exe" >"$stem.out" 2>"$stem.err" ;;
    run)
      "$EMIT" run "${COMMON[@]}" ${EXTRA[@]+"${EXTRA[@]}"} "$driver" \
        >"$stem.out" 2>"$stem.err" ;;
    repl)
      "$EMIT" repl "${COMMON[@]}" ${EXTRA[@]+"${EXTRA[@]}"} < "$driver" \
        >"$stem.out" 2>"$stem.err" ;;
    build)
      "$EMIT" build "$driver" "${COMMON[@]}" ${EXTRA[@]+"${EXTRA[@]}"} -o "$stem.exe" \
        >"$stem.compile.out" 2>"$stem.compile.err"
      status=$?
      printf '%s\n' "$status" > "$stem.compile.status"
      [ "$status" -eq 0 ] || return "$status"
      mkdir -p "$TMP/delivered"
      mv "$stem.exe" "$TMP/delivered/$(basename "$stem").exe" || return 1
      (cd "$TMP/delivered" && env -u EMIT_LIBRARY_PATH -u EMIT_MANIFEST \
        PATH=/usr/bin:/bin "./$(basename "$stem").exe") >"$stem.out" 2>"$stem.err" ;;
  esac
  status=$?
  printf '%s\n' "$status" > "$stem.status"
  return "$status"
}

valid_results () { # stem expected complete datum
  [ -f "$1.results" ] && [ "$(<"$1.results")" = "$2" ]
}

echo "complete upstream SRFI suites [hosts=$HOST]"
bash test/snow-provenance-tests.sh || exit 1
for number in 1 2 8 227 64; do
  case "$number" in
    1) version=0.1.3; counts='147 0 0 0 0 0' ;;
    2) version=0.1.1; counts='29 0 0 0 0 0' ;;
    8) version=0.1.2; counts='2 0 0 0 0 0' ;;
    227) version=0.1.3; counts='13 0 0 0 0 0' ;;
    # Two expected-failure declarations are part of the pristine self-test.
    64) version=0.1.7; counts='47 0 0 2 0 0' ;;
  esac
  suite="srfi-$number"
  source="$ROOT/test/snow/packages/$suite-$version/test.scm"
  write_driver "$TMP/$suite.scm" "$suite" "$source"
  for host in "${hosts[@]}"; do
    stem="$TMP/$suite-$host"
    start=$SECONDS
    say "run $source -> $stem.results [host=$host]"
    if run_driver "$host" "$TMP/$suite.scm" "$stem" && \
       valid_results "$stem" "(complete \"$suite\" $counts)"; then
      ok "$suite [$host] $counts [$((SECONDS-start))s]"
    else
      bad "$suite [$host] incomplete or unexpected results"
      for suffix in compile.err compile.status out err status results; do
        if [ -f "$stem.$suffix" ]; then
          printf '         %s:\n' "$suffix"
          sed 's/^/         /' "$stem.$suffix"
        fi
      done
    fi
  done
done

# SRFI 132's pinned test program has its own harness, not SRFI 64: a failed check prints
# "Error: test failed: NAME" and carries on, and the program ends by printing "Done.".  It
# passes when the process exits 0, prints "Done.", and prints no "Error:" line.  It cannot
# run unmodified (two libraries and a program in one file, two rational literals, one
# binding Larceny supplies), so
# test/snow/srfi-132-split.py derives the runnable files from the pinned bytes each time,
# with its assertions untouched; see test/snow/README.md.
srfi132_ok () { # stem
  [ -f "$1.status" ] && [ "$(<"$1.status")" = 0 ] && grep -qx 'Done\.' "$1.out" && \
    ! grep -q '^Error:' "$1.out"
}
SRFI132_SPS="$ROOT/test/snow/packages/srfi-132-3e94af4/sorting/srfi-132-test.sps"
say "split $SRFI132_SPS -> $TMP/srfi-132"
if python3 -I test/snow/srfi-132-split.py "$SRFI132_SPS" "$ROOT/lib/srfi/132" \
     "$TMP/srfi-132"; then
  EXTRA=(-L "$TMP/srfi-132/root")
  for host in "${hosts[@]}"; do
    stem="$TMP/srfi-132-$host"
    start=$SECONDS
    say "run $TMP/srfi-132/body.scm -> $stem.out [host=$host]"
    run_driver "$host" "$TMP/srfi-132/body.scm" "$stem"
    if srfi132_ok "$stem"; then
      ok "srfi-132 [$host] Done., no failed checks [$((SECONDS-start))s]"
    else
      bad "srfi-132 [$host] failed or incomplete"
      for suffix in compile.err compile.status err status; do
        if [ -f "$stem.$suffix" ]; then
          printf '         %s:\n' "$suffix"
          sed 's/^/         /' "$stem.$suffix"
        fi
      done
      grep '^Error:' "$stem.out" 2>/dev/null | sed 's/^/         /'
    fi
  done
  # Control: the same body with one failing check, which must be rejected though it
  # exits 0 and still prints "Done.".
  awk '$0 == "(display \"Done.\\n\")" { print "(fail (quote emit-control))" } { print }' \
    "$TMP/srfi-132/body.scm" > "$TMP/srfi-132/control.scm"
  stem="$TMP/srfi-132-control"
  if ! grep -q 'emit-control' "$TMP/srfi-132/control.scm"; then
    bad "srfi-132 control could not inject a failing check"
  elif run_driver run "$TMP/srfi-132/control.scm" "$stem" && srfi132_ok "$stem"; then
    bad "srfi-132 control accepted a failed check"
  elif grep -q '^Error: test failed: emit-control' "$stem.out"; then
    ok "srfi-132 control rejected despite exit 0 and Done."
  else
    bad "srfi-132 control lost its failure evidence"
    cat "$stem.err" 2>/dev/null
  fi
  EXTRA=()
else
  bad "srfi-132 split of the pinned test program failed"
fi

# SRFI 152's pinned chibi-test.scm picks its own imports and test framework in two header
# forms. test/snow/srfi-152-split.py replaces them with the SRFI 64 branch's own three
# forms and copies every other byte; see test/snow/README.md. The driver imports
# (scheme base), (scheme char), and (srfi 152) with no except, which the upstream header
# avoided but the string-library spec guarantees. The upstream top group is "srfi-152 top".
SRFI152_TEST="$ROOT/test/snow/packages/srfi-152-3462b35/chibi-test.scm"
SRFI152_COUNTS='755 0 0 0 0 0'
say "split $SRFI152_TEST -> $TMP/srfi-152-body.scm"
if python3 -I test/snow/srfi-152-split.py "$SRFI152_TEST" "$TMP/srfi-152-body.scm"; then
  printf '%s\n' \
    '(import (scheme base) (scheme char) (scheme file) (scheme write) (scheme process-context) (srfi 152) (srfi 64))' \
    '(define acceptance-suite "srfi-152 top")' \
    "(include \"$ROOT/test/snow/acceptance-runner.scm\")" \
    "(include \"$TMP/srfi-152-body.scm\")" > "$TMP/srfi-152.scm"
  for host in "${hosts[@]}"; do
    stem="$TMP/srfi-152-$host"
    start=$SECONDS
    say "run $SRFI152_TEST -> $stem.results [host=$host]"
    if run_driver "$host" "$TMP/srfi-152.scm" "$stem" && \
       valid_results "$stem" "(complete \"srfi-152 top\" $SRFI152_COUNTS)"; then
      ok "srfi-152 [$host] $SRFI152_COUNTS [$((SECONDS-start))s]"
    else
      bad "srfi-152 [$host] incomplete or unexpected results"
      for suffix in compile.err compile.status out err status results; do
        if [ -f "$stem.$suffix" ]; then
          printf '         %s:\n' "$suffix"
          sed 's/^/         /' "$stem.$suffix"
        fi
      done
    fi
  done
else
  bad "srfi-152 split of the pinned test program failed"
fi

# Both children exit 0. The result check must still reject failure or absence.
for control in intentional-failure missing-completion; do
  write_driver "$TMP/$control.scm" intentional "$ROOT/test/snow/$control.scm"
  for host in "${hosts[@]}"; do
    stem="$TMP/$control-$host"
    if ! run_driver "$host" "$TMP/$control.scm" "$stem"; then
      bad "$control [$host] could not exercise successful-exit control"
      cat "$stem.err" "$stem.compile.err" 2>/dev/null
    elif valid_results "$stem" '(complete "intentional" 1 0 0 0 0 0)'; then
      bad "$control [$host] accepted invalid completion"
    elif [ "$control" = intentional-failure ] && \
         ! valid_results "$stem" '(complete "intentional" 0 1 0 0 0 0)'; then
      bad "$control [$host] lost failed assertion evidence"
    elif [ "$control" = missing-completion ] && [ -s "$stem.results" ]; then
      bad "$control [$host] fabricated completion"
    else
      ok "$control [$host] rejected despite exit 0"
    fi
  done
done

# A correct completion datum cannot override a nonzero process status.
write_driver "$TMP/nonzero-status.scm" intentional "$ROOT/test/snow/nonzero-status.scm"
for host in "${hosts[@]}"; do
  stem="$TMP/nonzero-status-$host"
  if run_driver "$host" "$TMP/nonzero-status.scm" "$stem"; then
    bad "nonzero-status [$host] accepted failing child"
  elif [ -f "$stem.status" ] && [ "$(<"$stem.status")" = 7 ] && \
       valid_results "$stem" '(complete "intentional" 1 0 0 0 0 0)'; then
    ok "nonzero-status [$host] rejected despite passing counts"
  else
    bad "nonzero-status [$host] lost status or completion evidence"
    cat "$stem.err" "$stem.compile.err" "$stem.status" "$stem.results" 2>/dev/null
  fi
done
echo "upstream SRFIs: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
