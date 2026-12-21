#!/usr/bin/env bash
# The standard input port reads on demand (change: reader-input-on-demand; spec io-ports,
# "The standard input port reads on demand", and binary-io, "Port readiness predicates").
#
# First the runtime's stdin buffer, driven from C (test/stdin-on-demand-host.c).  Then every
# io-ports and binary-io scenario of the change, once under `emit run` and once as an
# `emit build` executable.  The cases that depend on WHEN input arrives use named pipes and a
# handshake, never a sleep: the writer sends the next line only after the program's output
# shows it handled the previous one.  A read of the program's output gives up after
# $STDIN_WAIT seconds, which only bounds a failure; a passing run never waits for it.
#
# Usage: bash test/stdin-on-demand-tests.sh   (EMIT=path/to/emit to test another build)
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/llvm-env.sh
EMIT=${EMIT:-build/emit}
WAIT=${STDIN_WAIT:-20}
TMP="$(mktemp -d)"
pids=()
cleanup() {
  for pid in "${pids[@]:-}"; do [ -n "$pid" ] && kill "$pid" 2>/dev/null || true; done
  rm -rf "$TMP"
}
trap cleanup EXIT
pass=0
fail=0
ok() { pass=$((pass + 1)); vsay "  [OK  ] $1"; }
bad() { fail=$((fail + 1)); printf '  [FAIL] %s\n' "$1" >&2; [ $# -lt 2 ] || printf '         %s\n' "$2" >&2; }
expect() { # NAME GOT WANT
  if [ "$2" = "$3" ]; then ok "$1"; else bad "$1" "got $(printf %q "$2"), want $(printf %q "$3")"; fi
}

say "compile test/stdin-on-demand-host.c -> $TMP/host [controlled line hook]"
if ! "$CC" -O1 -I"$GC_INC" test/stdin-on-demand-host.c -L"$GC_LIB" -lgc -lm -o "$TMP/host" \
     > "$TMP/host.build" 2>&1; then
  bad "runtime stdin buffer" "test/stdin-on-demand-host.c does not compile: $(head -1 "$TMP/host.build")"
elif "$TMP/host" < /dev/null > "$TMP/host.out"; then
  ok "runtime stdin buffer"
  vsay "$(cat "$TMP/host.out")"
else
  bad "runtime stdin buffer"
fi

# --- the programs -------------------------------------------------------------------
cat > "$TMP/echo-lines.scm" <<'EOF'
(import (scheme base) (scheme write))
(let loop ()
  (let ((line (read-line)))
    (if (not (eof-object? line))
        (begin (display line) (newline) (flush-output-port) (loop)))))
EOF
cat > "$TMP/same-as-string.scm" <<'EOF'
(import (scheme base) (scheme read) (scheme write))
(define (ops p)
  (list (read-char p) (read-line p) (read p) (peek-char p) (read-string 4 p) (read-line p)
        (read-line p)))
(define from-stdin (ops (current-input-port)))
(define from-string (ops (open-input-string "xy\n(1\n 2) rest\nlast\n")))
(write from-stdin)
(newline)
(write (equal? from-stdin from-string))
(newline)
EOF
cat > "$TMP/datum-across-lines.scm" <<'EOF'
(import (scheme base) (scheme read) (scheme write))
(write (list (read) (read)))
(newline)
EOF
cat > "$TMP/rest-after-partial.scm" <<'EOF'
(import (scheme base) (scheme write) (emit base))
(read-line)
(display (read-all-stdin))
EOF
cat > "$TMP/end-after-reads.scm" <<'EOF'
(import (scheme base) (scheme write))
(write (list (read-line) (read-line)))
(newline)
EOF
cat > "$TMP/readiness.scm" <<'EOF'
(import (scheme base) (scheme write))
(define (say x) (write x) (newline) (flush-output-port))
(say (char-ready?))  ; an open pipe nothing has been written to
(read-line)          ; the handshake line
(say (char-ready?))  ; the writer sent the next line with the handshake
(say (read-line))
(say (read-line))    ; end of input: the writer closed
(say (char-ready?))
EOF
cat > "$TMP/unterminated.scm" <<'EOF'
(import (scheme base) (scheme read) (scheme write))
(write (guard (e (#t (error-object-message e))) (read)))
(newline)
EOF

# run_program MODE NAME -> the command that runs program NAME under MODE (run | build)
prepare() { # MODE NAME
  if [ "$1" = build ]; then
    [ -x "$TMP/$2" ] || "$EMIT" build "$TMP/$2.scm" -o "$TMP/$2" > "$TMP/$2.build" 2>&1
    printf '%s\n' "$TMP/$2"
  else
    printf '%s run %s\n' "$EMIT" "$TMP/$2.scm"
  fi
}

# A pipe pair: the program reads FIFO-in and writes FIFO-out; fd 3 writes to it and fd 4
# reads from it.  The program is started first, so neither open blocks the other.
start_piped() { # MODE NAME
  local cmd
  cmd=$(prepare "$1" "$2")
  rm -f "$TMP/in" "$TMP/out"
  mkfifo "$TMP/in" "$TMP/out"
  # shellcheck disable=SC2086
  $cmd < "$TMP/in" > "$TMP/out" 2> "$TMP/piped.err" &
  pids+=("$!")
  exec 3> "$TMP/in"
  exec 4< "$TMP/out"
}
next_output() { # -> one line of the program's output, or the marker <timeout>
  local line
  if IFS= read -r -t "$WAIT" line <&4; then printf '%s' "$line"; else printf '<timeout>'; fi
}
finish_piped() {
  exec 3>&-
  exec 4<&-
  wait "${pids[${#pids[@]}-1]}" 2>/dev/null || true
}

for mode in run build; do
  say "test stdin on demand -> $mode"

  # A line is delivered before the next one is written.
  start_piped "$mode" echo-lines
  printf 'a\n' >&3
  expect "$mode: a line arrives before the next is written" "$(next_output)" "a"
  printf 'b\n' >&3
  exec 3>&-
  expect "$mode: the next line after the handshake" "$(next_output)" "b"
  finish_piped

  # Readiness: nothing written yet, a line waiting, and the writer closed.
  start_piped "$mode" readiness
  expect "$mode: char-ready? on an empty open pipe" "$(next_output)" "#f"
  # One write(2), so both lines are waiting when the program answers.  A printf sends each
  # line as a write of its own wherever its output is line-buffered: bash's builtin on
  # Linux, and the Rust coreutils printf.
  python3 -c 'import os; os.write(1, b"go\nabc\n")' >&3
  expect "$mode: char-ready? with input waiting" "$(next_output)" "#t"
  expect "$mode: the waiting line is read" "$(next_output)" '"abc"'
  exec 3>&-
  expect "$mode: end of input after the writer closes" "$(next_output)" "#<eof>"
  expect "$mode: char-ready? at end of input" "$(next_output)" "#t"
  finish_piped

  cmd=$(prepare "$mode" same-as-string)
  # shellcheck disable=SC2086
  got=$(printf 'xy\n(1\n 2) rest\nlast\n' | $cmd 2>&1 | tr '\n' '|')
  expect "$mode: stdin reads the same as a string port" "$got" \
    '(#\x "y" (1 2) #\space " res" "t" "last")|#t|'

  cmd=$(prepare "$mode" datum-across-lines)
  # shellcheck disable=SC2086
  expect "$mode: a datum spanning lines" "$(printf '(a\n b\n c)\n(d)\n' | $cmd 2>&1)" "((a b c) (d))"

  cmd=$(prepare "$mode" rest-after-partial)
  # shellcheck disable=SC2086
  got=$(printf 'first\nsecond\nthird\n' | $cmd 2>&1 | tr '\n' '|')
  expect "$mode: read-all-stdin after a partial read" "$got" "second|third|"

  cmd=$(prepare "$mode" end-after-reads)
  # shellcheck disable=SC2086
  expect "$mode: end of input after on-demand reads" "$(printf 'only\n' | $cmd 2>&1)" '("only" #<eof>)'

  cmd=$(prepare "$mode" unterminated)
  # shellcheck disable=SC2086
  expect "$mode: an unterminated datum is reported at end of input" \
    "$(printf '(a\n b' | $cmd 2>&1)" '"read: unterminated list ( opened at index"'
done

if [ "$fail" -eq 0 ]; then
  say "test stdin on demand -> complete [$pass passed]"
else
  say "test stdin on demand -> FAILED [$pass passed, $fail failed]"
  exit 1
fi
