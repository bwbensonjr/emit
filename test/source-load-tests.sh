#!/usr/bin/env bash
# Procedure-based source loading across the REPL and emit run hosts.
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh

emit="$PWD/build/emit"
manifest="$PWD/emit-libs.scm"
if [ ! -x "$emit" ]; then
  echo "source load tests require build/emit; run make emit first" >&2
  exit 1
fi

tmp="$(mktemp -d)"
if [ "${EMIT_KEEP_TEST_TMP:-0}" = 1 ]; then
  echo "test: retain source load fixtures -> $tmp" >&2
else
  trap 'rm -rf "$tmp"' EXIT
fi
pass=0
fail=0

ok() { echo "  [OK  ] $1"; pass=$((pass + 1)); }
bad() { echo "  [FAIL] $1" >&2; fail=$((fail + 1)); }
has_line() { grep -Fqx -- "$2" "$1"; }
has_line_once() {
  local count
  count=$(grep -Fxc -- "$2" "$1" || true)
  [ "$count" -eq 1 ]
}

mkdir -p "$tmp/tree/outer"
cat > "$tmp/define.scm" <<'SCHEME'
(define loaded-value 40)
(+ 10 20)
SCHEME
cat > "$tmp/increment.scm" <<'SCHEME'
(set! load-counter (+ load-counter 1))
SCHEME
cat > "$tmp/two.scm" <<'SCHEME'
(set! loaded-value (+ loaded-value 2))
SCHEME
cat > "$tmp/bad-runtime.scm" <<'SCHEME'
(set! load-counter (+ load-counter 1))
(error "loader-stop")
(set! load-counter (+ load-counter 100))
SCHEME
cat > "$tmp/bad-reader.scm" <<'SCHEME'
(set! load-counter (+ load-counter 1))
(
(set! load-counter (+ load-counter 100))
SCHEME
cat > "$tmp/bad-compile.scm" <<'SCHEME'
(set! load-counter (+ load-counter 1))
(missing-load-compiler-binding)
(set! load-counter (+ load-counter 100))
SCHEME
cat > "$tmp/feature.scm" <<'SCHEME'
(import (scheme char))
(define-syntax double
  (syntax-rules () ((_ value) (+ value value))))
(define loaded-char-result (char-alphabetic? #\a))
SCHEME
cat > "$tmp/ports.scm" <<'SCHEME'
(display "PORT-MARKER")
(newline)
(+ 10 20)
SCHEME
cat > "$tmp/tree/outer/main.scm" <<'SCHEME'
(load "sibling.scm")
SCHEME
cat > "$tmp/tree/outer/sibling.scm" <<'SCHEME'
(set! sibling-count (+ sibling-count 1))
SCHEME
mkdir -p "$tmp/tree/splice/parts"
cat > "$tmp/tree/splice/main.scm" <<'SCHEME'
(include "parts/first.scm")
(set! trace (cons 'outer-end trace))
SCHEME
cat > "$tmp/tree/splice/parts/first.scm" <<'SCHEME'
(set! trace (cons 'include-before trace))
(load "child.scm")
(include "second.scm")
(set! trace (cons 'include-after trace))
SCHEME
cat > "$tmp/tree/splice/child.scm" <<'SCHEME'
(include "child-tail.scm")
SCHEME
cat > "$tmp/tree/splice/child-tail.scm" <<'SCHEME'
(set! trace (cons 'child trace))
SCHEME
cat > "$tmp/tree/splice/parts/second.scm" <<'SCHEME'
(set! trace (cons 'second trace))
SCHEME
cat > "$tmp/redefine-old.scm" <<'SCHEME'
(define evolving-proc (lambda () 10))
SCHEME
cat > "$tmp/redefine-new.scm" <<'SCHEME'
(define saved-proc evolving-proc)
(define evolving-proc (lambda () 20))
SCHEME
# A reload reaches procedures loaded earlier (change: repl-redefinition-in-place): the
# second file redefines `patched`, and `patch-caller` from the first file calls the new one.
cat > "$tmp/reload-first.scm" <<'SCHEME'
(define (patched) 1)
(define (patch-caller) (patched))
SCHEME
cat > "$tmp/reload-second.scm" <<'SCHEME'
(define (patched) 2)
SCHEME
cat > "$tmp/escape.scm" <<'SCHEME'
(dynamic-wind
  (lambda () (set! wind-before (+ wind-before 1)))
  (lambda () (escape-load 'escaped))
  (lambda () (set! wind-after (+ wind-after 1))))
(set! after-escape (+ after-escape 1))
SCHEME
cat > "$tmp/escape-wrapper.scm" <<'SCHEME'
(load "escape.scm")
(set! wrapper-after (+ wrapper-after 1))
SCHEME
cat > "$tmp/after-escape.scm" <<'SCHEME'
(set! post-escape (+ post-escape 1))
SCHEME
cat > "$tmp/gc-load.scm" <<'SCHEME'
(define gc-garbage-slot #f)
(let loop ((n 0))
  (if (< n 150000)
      (begin
        (set! gc-garbage-slot (cons (string-copy "temporary garbage") '()))
        (loop (+ n 1)))
      'done))
SCHEME
: > "$tmp/empty.scm"

echo "REPL load scope, errors, ports, paths, and escapes"
cat > "$tmp/repl.in" <<SCHEME
(import (scheme load))
(define load-counter 0)
(define load-alias load)
(load-alias "$tmp/define.scm")
loaded-value
(load "$tmp/two.scm")
loaded-value
(load "$tmp/feature.scm")
(double 21)
loaded-char-result
(load "$tmp/redefine-old.scm")
(load "$tmp/redefine-new.scm")
(list (saved-proc) (evolving-proc))
(load "$tmp/reload-first.scm")
(load "$tmp/reload-second.scm")
(list 'reloaded (patch-caller))
(load "$tmp/increment.scm")
(load "$tmp/increment.scm")
(list 'repeated load-counter)
(set! load-counter 0)
(guard (e (#t 'caught)) (load "$tmp/bad-runtime.scm"))
(list 'runtime-count load-counter)
(guard (e (#t 'reader-caught)) (load "$tmp/bad-reader.scm"))
(list 'reader-count load-counter)
(guard (e (#t 'compile-caught)) (load "$tmp/bad-compile.scm"))
(list 'compile-count load-counter)
(let ((before-in (current-input-port)) (before-out (current-output-port))
      (out (open-output-string)))
  (parameterize ((current-output-port out))
    (load "$tmp/ports.scm"))
  (list (eq? before-in (current-input-port))
        (eq? before-out (current-output-port))
        (equal? (get-output-string out) "PORT-MARKER\\n")))
(load (string-append "$tmp/" "empty.scm"))
(guard (e ((file-error? e) (quote missing-caught))) (load "$tmp/missing.scm"))
(guard (e (#t 'type-caught)) (load 12))
(guard (e (#t 'arity-caught)) (load "$tmp/empty.scm" 'interaction))
(guard (e (#t (display (error-object-message e)) (newline) 'library-caught))
  (load "$tmp/define-library.scm"))
42
SCHEME
cat > "$tmp/define-library.scm" <<'SCHEME'
(define-library (unsupported-loaded-library)
  (export value)
  (begin (define value 1)))
SCHEME
"$emit" repl < "$tmp/repl.in" > "$tmp/repl.out" 2> "$tmp/repl.err"

for expected in 40 42 '#t' '(repeated 2)' '(runtime-count 1)' \
  '(reader-count 2)' '(compile-count 3)' '(10 20)' '(reloaded 2)' caught reader-caught \
  compile-caught type-caught arity-caught library-caught missing-caught; do
  if has_line "$tmp/repl.out" "$expected"; then :; else
    bad "REPL expected output line $expected"
  fi
done
if ! has_line "$tmp/repl.out" 100 && ! has_line "$tmp/repl.out" 101 \
  && ! has_line "$tmp/repl.out" 102 && ! has_line "$tmp/repl.out" 103 \
  && ! has_line "$tmp/repl.out" 30; then
  ok "REPL loads stop at runtime, reader, and compile failures; completed effects remain"
else
  bad "REPL executed a later form after load failure or echoed a loaded expression"
fi
if has_line "$tmp/repl.out" "(#t #t #t)" && ! grep -Fq 'PORT-MARKER' "$tmp/repl.out"; then
  ok "loaded output uses the parameterized port and current input/output port identities persist"
else
  bad "loaded output or current port identity changed"
fi
if ! grep -q 'loader-stop' "$tmp/repl.err" && ! grep -q 'reader-caught' "$tmp/repl.err"; then
  ok "caught loader failures stay in Scheme handlers"
else
  bad "caught loader failure leaked to host stderr"
fi
if grep -Fq "libraries are not defined at the prompt: (unsupported-loaded-library)" \
  "$tmp/repl.out" "$tmp/repl.err"; then
  ok "loaded define-library retains the named interaction-context diagnostic"
else
  bad "loaded define-library did not use the existing named diagnostic"
fi

# Nested relative loads resolve beside their current source even when the outer file
# is outside cwd. A later outer relative path still resolves against the working dir.
cat > "$tmp/tree/repl-paths.in" <<SCHEME
(import (scheme load))
(define sibling-count 0)
(define load-counter 0)
(load "tree/outer/main.scm")
sibling-count
(load "define.scm")
loaded-value
SCHEME
(cd "$tmp" && "$emit" repl --manifest "$manifest" --no-manifest-chain < tree/repl-paths.in) \
  > "$tmp/paths.out" 2> "$tmp/paths.err"
if has_line_once "$tmp/paths.out" 1 && has_line_once "$tmp/paths.out" 40; then
  ok "nested sibling path and restored outer working-directory resolution"
else
  bad "nested path resolution"
fi

cat > "$tmp/tree/splice.in" <<'SCHEME'
(import (scheme load))
(define trace '())
(load "tree/splice/main.scm")
(reverse trace)
SCHEME
(cd "$tmp" && "$emit" repl --manifest "$manifest" --no-manifest-chain < tree/splice.in) \
  > "$tmp/splice.out" 2> "$tmp/splice.err"
if has_line_once "$tmp/splice.out" '(include-before child second include-after outer-end)'; then
  ok "nested load restores source-relative include origins and pending splice order"
else
  bad "nested include/splice ordering"
fi

# Capture the continuation in the same top-level form that invokes load. Invoking it
# from the loaded file must unwind the loader, run dynamic-wind cleanup, and skip both
# the loaded file's following form and continue at the caller's post-call/cc forms.
cat > "$tmp/escape.in" <<SCHEME
(import (scheme load))
(define wind-before 0)
(define wind-after 0)
(define after-escape 0)
(define post-escape 0)
(define wrapper-after 0)
(define escape-load #f)
(let ((escape-result
        (call/cc (lambda (k)
                   (set! escape-load k)
                   (load "escape-wrapper.scm")))))
  (list escape-result wind-before wind-after after-escape wrapper-after))
(load "after-escape.scm")
post-escape
(+ 20 22)
SCHEME
(cd "$tmp" && "$emit" repl --manifest "$manifest" --no-manifest-chain < escape.in) \
  > "$tmp/escape.out" 2> "$tmp/escape.err"
if has_line_once "$tmp/escape.out" "(escaped 1 1 0 0)" \
  && has_line_once "$tmp/escape.out" 1 && has_line_once "$tmp/escape.out" 42; then
  ok "same-form continuation escape runs dynamic-wind cleanup and the REPL remains usable"
else
  bad "continuation escape/dynamic-wind counts"
fi

cat > "$tmp/gc.in" <<SCHEME
(import (scheme load))
(define gc-held (vector (list 'retained 1) (lambda (n) (+ n 25))))
(display "GC-LIVE-BEGIN" (current-error-port))
(newline (current-error-port))
(load "$tmp/gc-load.scm")
(display "GC-LIVE-END" (current-error-port))
(newline (current-error-port))
(list (car (vector-ref gc-held 0)) ((vector-ref gc-held 1) 17))
SCHEME
GC_PRINT_STATS=1 GC_INITIAL_HEAP_SIZE=65536 GC_FREE_SPACE_DIVISOR=1 \
  EMIT_VERBOSITY=quiet "$emit" repl --manifest "$manifest" --no-manifest-chain \
  < "$tmp/gc.in" > "$tmp/gc.out" 2> "$tmp/gc.err"
if has_line_once "$tmp/gc.out" '(retained 42)' \
  && awk '/GC-LIVE-BEGIN/{inside=1; next} /GC-LIVE-END/{inside=0} \
         inside && /GC #[0-9]+/{found=1} END{exit !found}' "$tmp/gc.err"; then
  ok "caller values survive nested compilation and allocations that trigger collection"
else
  bad "load heap survival / collection stress"
fi

echo "emit run load scope and host boundaries"
cat > "$tmp/run-one.scm" <<'SCHEME'
(define run-loaded 40)
(define (run-add n) (+ n 2))
SCHEME
cat > "$tmp/run-two.scm" <<'SCHEME'
(import (scheme write))
(set! run-loaded (run-add run-loaded))
(write run-loaded)
(newline)
SCHEME
cat > "$tmp/run.scm" <<SCHEME
(import (scheme base) (scheme load))
(import (scheme write))
(define x 900)
(define (checked-load name) (load name))
(checked-load "$tmp/run-one.scm")
(checked-load "$tmp/run-two.scm")
(write x)
(newline)
SCHEME
if "$emit" run "$tmp/run.scm" > "$tmp/run.out" 2> "$tmp/run.err"; then
  run_output=$(cat "$tmp/run.out")
else
  run_output=""
fi
printf '%s\n' 42 900 > "$tmp/run.expected"
printf '%s\n' "$run_output" > "$tmp/run.actual"
if cmp -s "$tmp/run.expected" "$tmp/run.actual"; then
  ok "emit run load scope persists across calls and is separate from batch bindings"
else
  bad "emit run load scope"
fi

cat > "$tmp/no-capture.scm" <<SCHEME
(import (scheme base) (scheme load))
(import (scheme write))
(define x 900)
(guard (e (#t (display "isolated"))) (load "$tmp/read-x.scm"))
(newline)
SCHEME
printf '%s\n' '(import (scheme write))' '(write x)' > "$tmp/read-x.scm"
if "$emit" run "$tmp/no-capture.scm" > "$tmp/no-capture.out" 2> "$tmp/no-capture.err"; then
  no_capture_output=$(cat "$tmp/no-capture.out")
else
  no_capture_output=""
fi
if [ "$no_capture_output" = isolated ]; then
  ok "loaded run file cannot capture batch top-level bindings; its failure is catchable"
else
  bad "emit run load scope captured a batch binding or lost catchability"
fi

# A program admits both units before running initializers. Loading from a's
# initializer must still initialize b, which the program has not reached yet.
mkdir -p "$tmp/init-lib"
cat > "$tmp/init-lib/load-init-a.sld" <<SCHEME
(define-library (load-init-a)
  (export a)
  (import (scheme base) (scheme load))
  (begin (define a (begin (load "$tmp/init-loaded.scm") 1))))
SCHEME
cat > "$tmp/init-lib/load-init-b.sld" <<'SCHEME'
(define-library (load-init-b)
  (export b)
  (import (scheme base))
  (begin (display "b-init") (newline) (define b 7)))
SCHEME
cat > "$tmp/init-loaded.scm" <<'SCHEME'
(import (scheme base) (load-init-b))
(write b)
(newline)
SCHEME
cat > "$tmp/init-main.scm" <<'SCHEME'
(import (scheme base) (load-init-a) (load-init-b))
(write (list a b))
(newline)
SCHEME
printf 'b-init\n7\n(1 7)\n' > "$tmp/init.expected"
if "$emit" run -L "$tmp/init-lib" "$tmp/init-main.scm" \
    > "$tmp/init.out" 2> "$tmp/init.err" \
    && cmp -s "$tmp/init.expected" "$tmp/init.out"; then
  ok "load during library initialization initializes an admitted dependency exactly once"
else
  bad "load during library initialization skipped or repeated a dependency"
fi

# A statically linked program resolves the public binding and catches its unsupported
# host error without a compiler or LLVM payload in the executable.
cat > "$tmp/static.scm" <<SCHEME
(import (scheme base) (scheme load) (scheme write))
(guard (e (#t (display "unsupported") (newline)))
  (load "unused.scm"))
SCHEME
if "$emit" build "$tmp/static.scm" -o "$tmp/static" > /dev/null 2> "$tmp/static-build.err"; then
  static_output=$("$tmp/static")
else
  static_output=""
fi
if [ "$static_output" = unsupported ]; then
  ok "static executable reports catchable unsupported-host error"
else
  bad "static unsupported-host fixture did not build or handle the error"
fi
if command -v otool >/dev/null 2>&1; then
  deps=$(otool -L "$tmp/static")
elif command -v ldd >/dev/null 2>&1; then
  deps=$(ldd "$tmp/static" 2>&1 || true)
else
  deps=""
fi
case "$deps" in
  *LLVM*|*clang*|*schemec*) bad "static executable links a compiler or LLVM dependency" ;;
  *) ok "static load binding adds no compiler or LLVM shared-library dependency" ;;
esac

# The REPL's interactive set (interactive-repl spec, issue #181): a session has `load`
# without an import, and nothing else from (scheme load)'s closure.  Every other context
# still needs the import.
echo "REPL-only interactive set"
libs=(--manifest "$manifest" --no-manifest-chain)
mkdir -p "$tmp/set"
printf '%s\n' '(define greeting (quote hello-from-defs))' > "$tmp/set/defs.scm"
printf '%s\n' '(load "defs.scm")' 'greeting' > "$tmp/set/first.in"
if (cd "$tmp/set" && "$emit" repl "${libs[@]}" < first.in > first.out 2> first.err) \
    && has_line "$tmp/set/first.out" hello-from-defs; then
  ok "load works at the first REPL prompt without an import"
else
  bad "first-prompt load without an import"; cat "$tmp/set/first.err" >&2
fi
printf '%s\n' 'read' 'open-input-file' '(+ 1 2)' > "$tmp/set/only.in"
(cd "$tmp/set" && "$emit" repl "${libs[@]}" < only.in > only.out 2> only.err) || true
if grep -Fq 'unbound variable read' "$tmp/set/only.err" \
    && grep -Fq 'unbound variable open-input-file' "$tmp/set/only.err" \
    && has_line "$tmp/set/only.out" 3; then
  ok "the interactive set adds load and not its library's dependencies"
else
  bad "the interactive set leaked other names"; cat "$tmp/set/only.err" >&2
fi
printf '%s\n' '(import (scheme load))' '(load "defs.scm")' 'greeting' > "$tmp/set/again.in"
if (cd "$tmp/set" && "$emit" repl "${libs[@]}" < again.in > again.out 2> again.err) \
    && has_line "$tmp/set/again.out" hello-from-defs \
    && ! grep -Fq 'error' "$tmp/set/again.err"; then
  ok "an explicit (import (scheme load)) re-imports the same load"
else
  bad "explicit re-import of (scheme load)"; cat "$tmp/set/again.err" >&2
fi
printf '%s\n' "(define (load f) (list 'mine f))" '(load "x")' > "$tmp/set/mine.in"
if (cd "$tmp/set" && "$emit" repl "${libs[@]}" < mine.in > mine.out 2> mine.err) \
    && has_line "$tmp/set/mine.out" '(mine "x")'; then
  ok "a session definition of load replaces the interactive one"
else
  bad "session definition of load"; cat "$tmp/set/mine.out" "$tmp/set/mine.err" >&2
fi
printf '%s\n' 'load' > "$tmp/set/bare.in"
(cd "$tmp/set" && "$emit" repl "${libs[@]}" --no-prelude < bare.in > bare.out 2> bare.err) || true
if grep -Fq 'unbound variable load' "$tmp/set/bare.err"; then
  ok "--no-prelude leaves load unbound"
else
  bad "--no-prelude bound load"; cat "$tmp/set/bare.err" >&2
fi
printf '%s\n' '(import (scheme base))' '(load "defs.scm")' > "$tmp/set/batch.scm"
if (cd "$tmp/set" && "$emit" run "${libs[@]}" batch.scm > batch.out 2> batch.err); then
  bad "a batch program called load without importing it"
elif grep -Fq 'unbound variable load' "$tmp/set/batch.err"; then
  ok "a batch program still needs (import (scheme load))"
else
  bad "batch program failed for another reason"; cat "$tmp/set/batch.err" >&2
fi
printf '%s\n' '(load "defs.scm")' > "$tmp/set/nested.scm"
cat > "$tmp/set/outer.scm" <<'SCHEME'
(import (scheme base) (scheme load) (scheme write))
(guard (e ((error-object? e) (display "caught: ") (display (error-object-message e)) (newline)))
  (load "nested.scm"))
SCHEME
if (cd "$tmp/set" && "$emit" run "${libs[@]}" outer.scm > outer.out 2> outer.err) \
    && grep -Fq 'caught: ' "$tmp/set/outer.out" \
    && grep -Fq 'unbound variable load' "$tmp/set/outer.out"; then
  ok "a file loaded by emit run still needs (import (scheme load))"
else
  bad "emit run loaded file without the import"; cat "$tmp/set/outer.out" "$tmp/set/outer.err" >&2
fi
# A session whose only library provider is an empty manifest cannot resolve (scheme load);
# it must warn and still evaluate.
printf '()\n' > "$tmp/set/empty-libs.scm"
printf '%s\n' '(+ 1 2)' > "$tmp/set/plain.in"
if (cd "$tmp/set" && env -u EMIT_MANIFEST -u EMIT_LIBRARY_PATH "$emit" repl \
      --manifest empty-libs.scm --no-manifest-chain < plain.in > missing.out 2> missing.err) \
    && grep -Fq 'warning: auto-import (scheme load)' "$tmp/set/missing.err" \
    && has_line "$tmp/set/missing.out" 3; then
  ok "an unresolvable (scheme load) warns and the session continues"
else
  bad "missing (scheme load) at startup"; cat "$tmp/set/missing.out" "$tmp/set/missing.err" >&2
fi
(cd "$tmp/set" && EMIT_VERBOSITY=verbose "$emit" repl "${libs[@]}" < plain.in > verbose.out 2> verbose.err) || true
(cd "$tmp/set" && "$emit" repl "${libs[@]}" < plain.in > default.out 2> default.err) || true
if grep -Fq 'import (scheme load) -> session scope [REPL interactive set]' "$tmp/set/verbose.err" \
    && ! grep -Fq 'REPL interactive set' "$tmp/set/default.err" \
    && ! grep -Fq 'REPL interactive set' "$tmp/set/verbose.out" "$tmp/set/default.out"; then
  ok "the interactive import is narrated on stderr at verbose verbosity only"
else
  bad "interactive import narration"; cat "$tmp/set/verbose.err" >&2
fi

# --- runs of definitions load as one unit (issue #243) ---------------------------
# A file whose procedures call each other is a legal `emit run` program; `load`
# compiled it one form at a time and rejected the forward reference.  Each maximal
# run of consecutive definitions is now one unit; any other form ends the run.
echo "consecutive loaded definitions compile as one unit"
mkdir -p "$tmp/runs"
cat > "$tmp/runs/fwd.scm" <<'SCHEME'
(define (f x) (g x))
(define (g x) (* x 2))
(display (f 3))
(newline)
SCHEME
printf '%s\n' '(load "fwd.scm")' > "$tmp/runs/fwd.in"
(cd "$tmp/runs" && "$emit" repl --manifest "$manifest" < fwd.in > fwd-repl.out 2> fwd-repl.err) || true
(cd "$tmp/runs" && "$emit" run --manifest "$manifest" fwd.scm > fwd-run.out 2> fwd-run.err) || true
if has_line "$tmp/runs/fwd-repl.out" 6 && has_line "$tmp/runs/fwd-run.out" 6 \
    && ! grep -q 'unbound variable' "$tmp/runs/fwd-repl.out" "$tmp/runs/fwd-repl.err"; then
  ok "mutually recursive definitions load as they run under emit run"
else
  bad "mutually recursive load"; cat "$tmp/runs/fwd-repl.out" "$tmp/runs/fwd-repl.err" >&2
fi

# An expression between the two definitions ends the run, so the first run -- f
# alone -- still reports g unbound, and nothing after it runs.
cat > "$tmp/runs/split.scm" <<'SCHEME'
(define (split-f x) (split-g x))
(display "between")
(define (split-g x) x)
(display "after")
SCHEME
cat > "$tmp/runs/split.in" <<'SCHEME'
(guard (e ((error-object? e) (error-object-message e))) (load "split.scm"))
SCHEME
(cd "$tmp/runs" && "$emit" repl --manifest "$manifest" < split.in > split.out 2> split.err) || true
if grep -Fq 'unbound variable split-g' "$tmp/runs/split.out" \
    && ! grep -Fq 'between' "$tmp/runs/split.out" && ! grep -Fq 'after' "$tmp/runs/split.out"; then
  ok "a non-definition form ends a run"
else
  bad "run boundary at an expression"; cat "$tmp/runs/split.out" "$tmp/runs/split.err" >&2
fi

# A load inside a file runs before the next form compiles, so a definition after it
# can use what the helper file defined.
printf '%s\n' '(define (helper-double x) (* 2 x))' > "$tmp/runs/helpers.scm"
cat > "$tmp/runs/uses-helper.scm" <<'SCHEME'
(load "helpers.scm")
(define (uses-helper x) (helper-double x))
(define (uses-helper-twice x) (uses-helper (uses-helper x)))
SCHEME
printf '%s\n' '(load "uses-helper.scm")' '(uses-helper-twice 5)' > "$tmp/runs/helper.in"
(cd "$tmp/runs" && "$emit" repl --manifest "$manifest" < helper.in > helper.out 2> helper.err) || true
if has_line "$tmp/runs/helper.out" 20; then
  ok "a nested load takes effect before the next form compiles"
else
  bad "nested load before a dependent definition"; cat "$tmp/runs/helper.out" "$tmp/runs/helper.err" >&2
fi

# A compile error in a run discards the whole run; forms before it keep their effects.
cat > "$tmp/runs/bad-run.scm" <<'SCHEME'
(display "before")
(newline)
(define bad-run-a 1)
(define bad-run-b (undefined-bad-run-name))
SCHEME
cat > "$tmp/runs/bad-run.in" <<'SCHEME'
(guard (e (#t 'run-caught)) (load "bad-run.scm"))
(guard (e (#t 'a-undefined)) bad-run-a)
SCHEME
(cd "$tmp/runs" && "$emit" repl --manifest "$manifest" < bad-run.in > bad-run.out 2> bad-run.err) || true
if has_line "$tmp/runs/bad-run.out" before && has_line "$tmp/runs/bad-run.out" run-caught \
    && ! has_line "$tmp/runs/bad-run.out" 1; then
  ok "a compile error in a run discards that run and keeps earlier effects"
else
  bad "compile error inside a run"; cat "$tmp/runs/bad-run.out" "$tmp/runs/bad-run.err" >&2
fi

# Verbose narration still counts source forms, not compile units: fwd.scm is four
# forms even though its two definitions go to the compiler together.
(cd "$tmp/runs" && EMIT_VERBOSITY=verbose "$emit" repl --manifest "$manifest" < fwd.in \
   > fwd-verbose.out 2> fwd-verbose.err) || true
if grep -Fq 'load fwd.scm -> interaction scope [4 forms,' "$tmp/runs/fwd-verbose.err"; then
  ok "verbose load narration counts source forms"
else
  bad "verbose load form count"; grep -F 'interaction scope' "$tmp/runs/fwd-verbose.err" >&2 || true
fi

# --- one load prefix per file (issue #244) ---------------------------------------
# A compile failure inside a load used to read "load: bad.scm: load: bad.scm: expand:
# ...": %load-check added the context and %load-reraise added it again.  Each load a
# failure crosses now contributes its prefix exactly once, outermost first.
echo "load failure messages name each file once"
mkdir -p "$tmp/msg"
printf '%s\n' '(define (f x) (undefined-load-helper x))' > "$tmp/msg/bad.scm"
printf '%s\n' '(load "inner.scm")' > "$tmp/msg/outer.scm"
printf '%s\n' '(define (g x) (undefined-inner-helper x))' > "$tmp/msg/inner.scm"
cat > "$tmp/msg/msg.in" <<'SCHEME'
(load "bad.scm")
(guard (e ((error-object? e) (string-append "caught=" (error-object-message e))))
  (load "outer.scm"))
SCHEME
(cd "$tmp/msg" && "$emit" repl --manifest "$manifest" < msg.in > msg.out 2> msg.err) || true
prefixes=$(cat "$tmp/msg/msg.out" "$tmp/msg/msg.err" | grep -o 'load: bad\.scm:' | wc -l | tr -d ' ')
if [ "$prefixes" = 1 ] && grep -Fq 'load: bad.scm: expand: unbound variable undefined-load-helper' \
    "$tmp/msg/msg.out" "$tmp/msg/msg.err"; then
  ok "a compile error in a loaded file names the file exactly once"
else
  bad "load prefix count for a compile error is $prefixes, expected 1"
  cat "$tmp/msg/msg.out" "$tmp/msg/msg.err" >&2
fi
if grep -Fq '"caught=load: outer.scm: load: inner.scm: expand: unbound variable undefined-inner-helper' \
    "$tmp/msg/msg.out" \
  && ! grep -Fq 'load: inner.scm: load: inner.scm:' "$tmp/msg/msg.out" \
  && ! grep -Fq 'load: outer.scm: load: outer.scm:' "$tmp/msg/msg.out"; then
  ok "a nested load failure names the outer file, then the failing file, each once"
else
  bad "nested load failure message"; cat "$tmp/msg/msg.out" "$tmp/msg/msg.err" >&2
fi

# A loaded run of definitions hoists its new procedures (change:
# immutable-literals-and-hot-path-sweep, design D8; issue #269): a value definition may call a
# procedure the run defines later, as under `emit run`.
mkdir -p "$tmp/hoist"
printf '%s\n' '(define a (f 1))' '(define (f x) (+ x 1))' '(display a)' > "$tmp/hoist/forward.scm"
printf '(load "forward.scm")\n' > "$tmp/hoist/repl.in"
(cd "$tmp/hoist" && "$emit" repl --manifest "$manifest" < repl.in > repl.out 2> repl.err) || true
run_out="$(cd "$tmp/hoist" && "$emit" run --manifest "$manifest" forward.scm 2>/dev/null)"
if grep -q '2' "$tmp/hoist/repl.out" && ! grep -q 'not a procedure' "$tmp/hoist/repl.err" \
  && [ "$run_out" = 2 ]; then
  ok "a loaded run's value definition calls a later procedure, as emit run does"
else
  bad "loaded forward procedure call (run printed [$run_out])"; cat "$tmp/hoist/repl.out" "$tmp/hoist/repl.err" >&2
fi

echo "-------------------------------------------"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
