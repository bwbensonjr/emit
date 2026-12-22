#!/usr/bin/env bash
# Assigning a global keeps only its current value alive (change: retention-output-and-jit-fixes;
# spec runtime-allocation, issue #291).
#
# Before this change every global store appended its value to an uncollectable root table, so a
# library setter called in a loop, or `read`'s store into a reader global, kept every value it
# ever stored.  Each store now roots its global's slot once (`rt_root_slot`), so the collector
# sees only the current value.  The suite runs the four runtime-allocation scenarios:
#   - a library setter called 1,000,000 and 2,000,000 times ends with the same live heap
#     (libgc's GC_PRINT_STATS "In-use heap" figure), not one that grows with the count;
#   - `read` from a fresh string port 2,000,000 times peaks within a small constant of the
#     same loop calling `read-char`;
#   - a library global's current value survives many collections, under `emit build` and
#     `emit run`;
#   - a REPL procedure that captured `g10` still calls it after `g10` is redefined and many
#     collections have run.
# The runtime has no procedure that forces a collection, so the last two allocate enough to
# run many, and GC_PRINT_STATS confirms that they ran.  The rooting table itself is checked
# from C by test/global-roots-check.c, and the lowering by test/global-roots-units.ss.
#
# Usage: bash test/global-roots-tests.sh   (EMIT=path/to/emit to test another build)
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/llvm-env.sh
EMIT=${EMIT:-build/emit}
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
pass=0
fail=0
ok() { pass=$((pass + 1)); vsay "  [OK  ] $1"; }
bad() { fail=$((fail + 1)); printf '  [FAIL] %s\n' "$1" >&2; [ $# -lt 2 ] || printf '         %s\n' "$2" >&2; }

if [ "$EMIT" = build/emit ]; then
  make emit > "$TMP/make.log" 2>&1 || { echo "failed to build build/emit" >&2; tail -5 "$TMP/make.log" >&2; exit 1; }
fi

# --- C-level check of the rooting table ----------------------------------------------------
say "compile test/global-roots-check.c -> $TMP/roots [10,000 slots x 100 stores]"
if ! "$CC" -O1 -I"$GC_INC" test/global-roots-check.c -L"$GC_LIB" -lgc -lm -o "$TMP/roots" \
     > "$TMP/roots.build" 2>&1; then
  bad "root table" "test/global-roots-check.c does not compile: $(head -1 "$TMP/roots.build")"
elif "$TMP/roots" > "$TMP/roots.out" 2>&1; then
  ok "root table: one entry per slot ($(head -1 "$TMP/roots.out"))"
else
  bad "root table" "$(tail -3 "$TMP/roots.out")"
fi

# --- fixtures ------------------------------------------------------------------------------
mkdir -p "$TMP/lib/t"
cat > "$TMP/lib/t/g.sld" <<'EOF'
(define-library (t g)
  (import (scheme base))
  (export g set-g!)
  (begin
    (define g #f)
    (define (set-g! v) (set! g v))))
EOF
cat > "$TMP/setter.scm" <<'EOF'
(import (scheme base) (scheme write) (scheme process-context) (t g))
(define n (string->number (cadr (command-line))))
(let loop ((i 0))
  (if (< i n)
      (begin (set-g! (cons i i)) (loop (+ i 1)))
      (begin (write (car g)) (newline))))
EOF
cat > "$TMP/reader.scm" <<'EOF'
(import (scheme base) (scheme write) (scheme read) (scheme process-context))
(define n (string->number (cadr (command-line))))
(define mode (string->symbol (car (cddr (command-line)))))
(let loop ((i 0))
  (if (< i n)
      (begin
        (if (eq? mode 'read)
            (read (open-input-string "12345"))
            (read-char (open-input-string "12345")))
        (loop (+ i 1)))
      (begin (write i) (newline))))
EOF
# The global holds a 1,000-element list; then about 400 MB of short-lived vectors force many
# collections; then the list is summed from the global.
cat > "$TMP/survive.scm" <<'EOF'
(import (scheme base) (scheme write) (t g))
(define (iota-list n)
  (let loop ((i (- n 1)) (acc '())) (if (< i 0) acc (loop (- i 1) (cons i acc)))))
(set-g! (iota-list 1000))
(let loop ((i 0) (keep #f))
  (if (< i 200000) (loop (+ i 1) (make-vector 256 i))))
(write (apply + g)) (newline)
EOF

# live EXE ARG...: run with GC statistics, print the last live-heap figure in KiB.
live() {
  GC_PRINT_STATS=1 "$@" > "$TMP/live.out" 2> "$TMP/live.err"
  sed -n 's/^In-use heap: [0-9]*% (\([0-9]*\) KiB pointers + \([0-9]*\) KiB other).*/\1 \2/p' \
    "$TMP/live.err" | tail -1 | awk '{print $1 + $2}'
}
# peak EXE ARG...: print peak resident memory in KiB.
peak() {
  if [ "$(uname)" = Darwin ]; then
    /usr/bin/time -l "$@" > /dev/null 2> "$TMP/peak.err"
    awk '/maximum resident set size/ {print int($1 / 1024)}' "$TMP/peak.err"
  else
    /usr/bin/time -v "$@" > /dev/null 2> "$TMP/peak.err"
    awk -F: '/Maximum resident set size/ {gsub(/ /, "", $2); print $2}' "$TMP/peak.err"
  fi
}
# collections: how many collections the last `live` run reported.
collections() { grep -c 'Marking for collection\|collection #' "$TMP/live.err" || true; }

build() { # NAME
  "$EMIT" build -L "$TMP/lib" "$TMP/$1.scm" -o "$TMP/$1" > "$TMP/$1.build" 2>&1 \
    || { bad "build $1" "$(tail -3 "$TMP/$1.build")"; return 1; }
}

# --- a library setter called in a loop does not grow the heap -----------------------------
say "build setter loop -> live heap at 1,000,000 and 2,000,000 stores"
if build setter; then
  a=$(live "$TMP/setter" 1000000); out_a=$(cat "$TMP/live.out")
  b=$(live "$TMP/setter" 2000000); out_b=$(cat "$TMP/live.out")
  vsay "  live heap: ${a:-?} KiB at 1,000,000, ${b:-?} KiB at 2,000,000"
  if [ "$out_a $out_b" != "999999 1999999" ]; then
    bad "setter loop output" "got $out_a and $out_b"
  # Before the fix: about 16,000 and 32,000 KiB.  The collector's own variation is well under
  # 1 MiB here, and a heap this small never needs 4 MiB live.
  elif [ -n "$a" ] && [ -n "$b" ] && [ $((b - a)) -lt 1024 ] && [ "$b" -lt 4096 ]; then
    ok "setter loop: live heap ${a} KiB at 1M stores, ${b} KiB at 2M"
  else
    bad "setter loop grows the heap" "live ${a:-?} KiB at 1M stores, ${b:-?} KiB at 2M"
  fi
fi

# --- reading many datums does not grow the heap -------------------------------------------
say "build reader loop -> peak memory of read against read-char at 2,000,000 calls"
if build reader; then
  r=$(peak "$TMP/reader" 2000000 read)
  c=$(peak "$TMP/reader" 2000000 readchar)
  vsay "  peak: read ${r:-?} KiB, read-char ${c:-?} KiB"
  # Before the fix `read` kept about 32 MiB more.
  if [ -n "$r" ] && [ -n "$c" ] && [ $((r - c)) -lt 4096 ]; then
    ok "read loop: peak ${r} KiB against read-char's ${c} KiB"
  else
    bad "read loop grows the heap" "peak read ${r:-?} KiB, read-char ${c:-?} KiB"
  fi
fi

# --- a global's current value survives collection -----------------------------------------
say "build survival program -> a library global across many collections"
if build survive; then
  live "$TMP/survive" > /dev/null
  n=$(collections)
  got=$(cat "$TMP/live.out")
  if [ "$got" = 499500 ] && [ "$n" -ge 5 ]; then
    ok "emit build: global list intact after $n collections"
  else
    bad "emit build: global after collections" "got $(printf %q "$got") after $n collections"
  fi
fi
GC_PRINT_STATS=1 "$EMIT" run -L "$TMP/lib" "$TMP/survive.scm" > "$TMP/live.out" 2> "$TMP/live.err" || true
n=$(collections)
got=$(cat "$TMP/live.out")
if [ "$got" = 499500 ] && [ "$n" -ge 5 ]; then
  ok "emit run: global list intact after $n collections"
else
  bad "emit run: global after collections" "got $(printf %q "$got") after $n collections"
fi

# --- a REPL redefinition keeps captured values --------------------------------------------
say "emit repl -> a captured g10 after redefinition and many collections"
cat > "$TMP/capture.scm" <<'EOF'
(define (g10 x) (+ x 10))
(define call-old (let ((f g10)) (lambda () (f 1))))
(define (g10 x) (* x 100))
(define (churn i) (if (< i 200000) (begin (make-vector 256 i) (churn (+ i 1))) 'done))
(churn 0)
(g10 1)
(call-old)
EOF
GC_PRINT_STATS=1 EMIT_VERBOSITY=quiet "$EMIT" repl < "$TMP/capture.scm" > "$TMP/live.out" 2> "$TMP/live.err" || true
n=$(collections)
got=$(tr '\n' ' ' < "$TMP/live.out")
if [ "$got" = "done 100 11 " ] && [ "$n" -ge 5 ]; then
  ok "emit repl: captured g10 still the old one after $n collections"
else
  bad "emit repl: captured g10" "got $(printf %q "$got") after $n collections"
fi

say "global roots: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
