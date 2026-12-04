#!/usr/bin/env bash
# Verify the optional SRFI source closure and every installed native command.
set -uo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
ROOT="$PWD"
TMP="$(mktemp -d)"
cleanup () {
  if [ "${EMIT_TEST_KEEP:-0}" = 1 ]; then say "retain SRFI install diagnostics -> $TMP"
  else rm -rf "$TMP"; fi
}
trap cleanup EXIT
PREFIX="$TMP/prefix"
EMIT="$PREFIX/bin/emit"
export EMIT_CACHE="$TMP/cache"
unset EMIT_MANIFEST EMIT_LIBRARY_PATH
pass=0; fail=0
ok () { echo "  [OK  ] $1"; pass=$((pass+1)); }
bad () { echo "  [FAIL] $1"; fail=$((fail+1)); }
say "install Emit and SRFI sources -> $PREFIX [isolated prefix]"
if ! make install PREFIX="$PREFIX" >"$TMP/install.out" 2>"$TMP/install.err"; then
  cat "$TMP/install.out" "$TMP/install.err"; exit 1
fi
files=(1.sld 1.scm 2.sld 2.scm 8.sld 8.scm 27.sld 27-LICENSE.txt 28.sld 227.sld 227.scm 64.sld 64.scm 64/simple-runner.scm 64/source-info.scm README.md upstream.sha256
  132.sld 132-LICENSE.txt 132/delndups.scm 132/lmsort.scm 132/select.scm 132/sort.scm
  132/sortp.scm 132/vector-util.scm 132/vhsort.scm 132/visort.scm 132/vmsort.scm
  132/vqsort2.scm 132/vqsort3.scm
  152.sld 152-LICENSE.txt 152/macros.scm 152/portable.scm)
for file in "${files[@]}"; do
  if cmp -s "$ROOT/lib/srfi/$file" "$PREFIX/share/emit/lib/srfi/$file"; then
    ok "installed exact SRFI source/notice $file"
  else bad "installed SRFI payload $file"; fi
done
if [ "$(find "$PREFIX/share/emit/lib/srfi" -type f | wc -l | tr -d ' ')" = "${#files[@]}" ] && \
   [ -z "$(find "$PREFIX/share/emit/lib/srfi" -type l)" ]; then
  ok "SRFI payload contains only the explicit source/include/notice inventory"
else bad "unexpected SRFI files or symlinks"; fi
find "$PREFIX/share/emit/lib/srfi" -type f -exec shasum -a 256 {} + | sort > "$TMP/before"
if make install PREFIX="$PREFIX" >"$TMP/repeat.out" 2>"$TMP/repeat.err"; then
  find "$PREFIX/share/emit/lib/srfi" -type f -exec shasum -a 256 {} + | sort > "$TMP/after"
  if cmp -s "$TMP/before" "$TMP/after"; then ok "repeated SRFI installation is byte-identical"
  else bad "repeat install changed source bytes"; fi
else bad "repeat installation"; fi
if make install PREFIX="$PREFIX" DESTDIR="$TMP/stage" >"$TMP/stage.out" 2>"$TMP/stage.err"; then
  mismatch=0
  for file in "${files[@]}"; do
    cmp -s "$ROOT/lib/srfi/$file" "$TMP/stage$PREFIX/share/emit/lib/srfi/$file" || mismatch=1
  done
  if [ "$mismatch" = 0 ]; then ok "DESTDIR preserves every nested include and notice"
  else bad "staged source closure"; fi
else bad "staged installation"; fi

mkdir -p "$TMP/work" "$TMP/delivered"
cp test/snow/srfi-1-smoke.scm "$TMP/work/one.scm"
cp test/snow/srfi-64-smoke.scm "$TMP/work/runner.scm"
cd "$TMP/work"
WANT='(6 (2 4) (1 10 2 20 3 30) 3 (2 3 4 5) (x 9) (x 10))'
for command in run repl build; do
  status=0
  case "$command" in
    run) "$EMIT" run one.scm >"$TMP/$command.out" 2>"$TMP/$command.err" || status=$? ;;
    repl) "$EMIT" repl < one.scm >"$TMP/$command.out" 2>"$TMP/$command.err" || status=$? ;;
    build)
      "$EMIT" build one.scm -o "$TMP/delivered/one" >"$TMP/build.compile.out" 2>"$TMP/build.err" || status=$?
      if [ "$status" = 0 ]; then
        (cd "$TMP/delivered" && env PATH=/usr/bin:/bin ./one) >"$TMP/build.out" 2>"$TMP/build.runtime.err" || status=$?
      fi ;;
  esac
  if [ "$status" = 0 ] && [ "$(awk 'NF{last=$0} END{print last}' "$TMP/$command.out")" = "$WANT" ]; then
    ok "installed $command uses SRFI 1/227 without checkout configuration"
  else bad "installed $command"; cat "$TMP/$command.err"; fi
done
if got="$("$EMIT" run runner.scm 2>"$TMP/runner.err")" && [ "$got" = '(8 0)' ]; then
  ok "installed SRFI 64 resolves both nested includes and the full dependency closure"
else bad "installed SRFI 64"; cat "$TMP/runner.err"; fi
# (srfi 132) imports (srfi 27) for its selection pivot; both must come from the install.
# Verbose narration names each resolved provider on both commands.
printf '%s\n' '(import (scheme base) (scheme write) (srfi 132))' \
  '(write (list (list-stable-sort < (list 3 1 2)) (vector-find-median < (vector 4 1 3 2) 0)))' \
  > sorting.scm
WANT132='((1 2 3) 2.5)'
# The resolver names physical paths, and a temporary directory can sit behind a symlink.
PREFIX_REAL="$(cd "$PREFIX" && pwd -P)"
for command in run build; do
  status=0
  case "$command" in
    run) EMIT_VERBOSITY=verbose "$EMIT" run sorting.scm >"$TMP/sort-$command.out" \
           2>"$TMP/sort-$command.err" || status=$? ;;
    build)
      EMIT_VERBOSITY=verbose "$EMIT" build sorting.scm -o "$TMP/delivered/sorting" \
        >"$TMP/sort-build.compile.out" \
        2>"$TMP/sort-$command.err" || status=$?
      if [ "$status" = 0 ]; then
        (cd "$TMP/delivered" && env PATH=/usr/bin:/bin ./sorting) >"$TMP/sort-build.out" \
          2>"$TMP/sort-build.runtime.err" || status=$?
      fi ;;
  esac
  if [ "$status" = 0 ] && [ "$(<"$TMP/sort-$command.out")" = "$WANT132" ] && \
     grep -Fq "resolve library (srfi 132) -> $PREFIX_REAL/share/emit/lib/srfi/132.sld" "$TMP/sort-$command.err" && \
     grep -Fq "resolve library (srfi 27) -> $PREFIX_REAL/share/emit/lib/srfi/27.sld" "$TMP/sort-$command.err"; then
    ok "installed $command resolves SRFI 132 and its SRFI 27 dependency from the install"
  else bad "installed $command of SRFI 132"; cat "$TMP/sort-$command.err"; fi
done
# (srfi 28) is a single unmodified library file; run, repl, and build all reach it from the
# install (format-strings and distribution specs, issue #223).
printf '%s\n' '(import (scheme base) (scheme write) (srfi 28))' \
  '(write (format "~a scored ~s~%" "alice" "17"))' > formatting.scm
WANT28='"alice scored \"17\"\n"'
for command in run repl build; do
  status=0
  case "$command" in
    run) EMIT_VERBOSITY=verbose "$EMIT" run formatting.scm >"$TMP/fmt-run.out" \
           2>"$TMP/fmt-run.err" || status=$? ;;
    repl) "$EMIT" repl < formatting.scm >"$TMP/fmt-repl.out" 2>"$TMP/fmt-repl.err" || status=$? ;;
    build)
      "$EMIT" build formatting.scm -o "$TMP/delivered/formatting" >"$TMP/fmt-build.compile.out" \
        2>"$TMP/fmt-build.err" || status=$?
      if [ "$status" = 0 ]; then
        (cd "$TMP/delivered" && env PATH=/usr/bin:/bin ./formatting) >"$TMP/fmt-build.out" \
          2>"$TMP/fmt-build.runtime.err" || status=$?
      fi ;;
  esac
  if [ "$status" = 0 ] && grep -Fq -- "$WANT28" "$TMP/fmt-$command.out"; then
    ok "installed $command formats with SRFI 28 from the install"
  else bad "installed $command of SRFI 28"; cat "$TMP/fmt-$command.out" "$TMP/fmt-$command.err"; fi
done
if grep -Fq "resolve library (srfi 28) -> $PREFIX_REAL/share/emit/lib/srfi/28.sld" "$TMP/fmt-run.err"; then
  ok "installed run resolves (srfi 28) from the install's lib root"
else bad "installed (srfi 28) provider"; cat "$TMP/fmt-run.err"; fi
# (srfi 152) and its two includes come from the install on run, repl, and build, imported
# with (scheme base) and (scheme char) and no except (string-library and distribution specs).
printf '%s\n' '(import (scheme base) (scheme char) (scheme write) (srfi 152))' \
  '(write (list (string-split "a,b,,c" ",") (string=? "ab" (string-take "abc" 2))))' \
  '(newline)' > strings.scm
WANT152='(("a" "b" "" "c") #t)'
for command in run repl build; do
  status=0
  case "$command" in
    run) EMIT_VERBOSITY=verbose "$EMIT" run strings.scm >"$TMP/str-run.out" \
           2>"$TMP/str-run.err" || status=$? ;;
    repl) "$EMIT" repl < strings.scm >"$TMP/str-repl.out" 2>"$TMP/str-repl.err" || status=$? ;;
    build)
      "$EMIT" build strings.scm -o "$TMP/delivered/strings" >"$TMP/str-build.compile.out" \
        2>"$TMP/str-build.err" || status=$?
      if [ "$status" = 0 ]; then
        (cd "$TMP/delivered" && env PATH=/usr/bin:/bin ./strings) >"$TMP/str-build.out" \
          2>"$TMP/str-build.runtime.err" || status=$?
      fi ;;
  esac
  if [ "$status" = 0 ] && grep -Fxq -- "$WANT152" "$TMP/str-$command.out"; then
    ok "installed $command splits strings with SRFI 152 from the install"
  else bad "installed $command of SRFI 152"; cat "$TMP/str-$command.out" "$TMP/str-$command.err"; fi
done
if grep -Fq "resolve library (srfi 152) -> $PREFIX_REAL/share/emit/lib/srfi/152.sld" "$TMP/str-run.err"; then
  ok "installed run resolves (srfi 152) from the install's lib root"
else bad "installed (srfi 152) provider"; cat "$TMP/str-run.err"; fi
# (scheme time) is an ordinary standard library, so the install's lib root provides it
# (time-library spec, issue #217).
printf '%s\n' '(import (scheme base) (scheme write) (scheme time))' \
  '(write (list (exact-integer? (current-jiffy)) (inexact? (current-second)) (jiffies-per-second)))' \
  > timing.scm
if got="$(EMIT_VERBOSITY=verbose "$EMIT" run timing.scm 2>"$TMP/time.err")" && \
   [ "$got" = '(#t #t 1000000000)' ] && \
   grep -Fq "resolve library (scheme time) -> $PREFIX_REAL/share/emit/lib/scheme/time.sld" "$TMP/time.err"; then
  ok "installed run resolves (scheme time) from the install"
else bad "installed (scheme time) => ${got:-}"; cat "$TMP/time.err"; fi
printf '%s\n' '(define-library (installed-check) (import (scheme base) (srfi 2) (srfi 8)) (export answer) (begin (define answer (and-let* ((x 3)) (receive (a b) (values x 4) (+ a b))))))' > installed-check.sld
if "$EMIT" lib installed-check.sld -o artifacts >"$TMP/lib.out" 2>"$TMP/lib.err" && \
   [ -s artifacts/installed-check.ll ] && [ -s artifacts/installed-check.exports ] && \
   [ -s artifacts/installed-check.artifact ]; then
  ok "installed emit lib publishes a complete SRFI-dependent unit"
else bad "installed emit lib"; cat "$TMP/lib.err"; fi
printf '%s\n' '(import (scheme base)) (cond-expand ((library (srfi 64)) (define available #t)) (else (define available #f))) (list available (and (memq (quote srfi-64) (features)) #t) (and (memq (quote srfi-1) (features)) #t))' > features.scm
if got="$("$EMIT" run features.scm 2>"$TMP/features.err")" && [ "$got" = '(#t #f #f)' ]; then
  ok "resolver availability does not add global SRFI feature identifiers"
else bad "availability/features => $got"; cat "$TMP/features.err"; fi
EMIT_VERBOSITY=verbose EMIT_CACHE="$TMP/unused-cache" "$EMIT" run <<< '(list 1 2)' \
  >"$TMP/unused.out" 2>"$TMP/unused.err"
if [ "$?" = 0 ] && [ "$(<"$TMP/unused.out")" = '(1 2)' ] && \
   ! grep -Fq 'resolve library (srfi' "$TMP/unused.err" && \
   [ -z "$(find "$TMP/unused-cache" -name 'unit-srfi*')" ]; then
  ok "unused installed SRFIs are not compiled or registered"
else bad "unused SRFI loading"; cat "$TMP/unused.err"; fi
printf '()\n' > emit-libs.scm
mkdir -p lib/srfi
printf '%s\n' '(define-library (srfi 2) (import (scheme base)) (export and-let*) (begin (define-syntax and-let* (syntax-rules () ((_ any ...) (quote project))))))' > lib/srfi/2.sld
if got="$(printf '(import (srfi 2)) (and-let* ())\n' | "$EMIT" run 2>"$TMP/override.err")" && \
   [ "$got" = project ]; then
  ok "project SRFI source overrides the installed provider"
else bad "project override => $got"; cat "$TMP/override.err"; fi
echo "SRFI install: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
