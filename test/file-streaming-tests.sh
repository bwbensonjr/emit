#!/usr/bin/env bash
# File input ports read on demand (change: repl-memory-and-streaming-file-ports; spec io-ports,
# "File input ports read on demand", and binary-io, "Binary file input ports read on demand").
#
# First the runtime's file buffer, driven from C (test/file-source-host.c).  Then every io-ports
# and binary-io scenario of the change.  The scenarios that bound peak resident memory read a
# 256 MB fixture and run as an `emit build` executable, as the spec states them; the others run
# once under `emit run` and once as an `emit build` executable.  The named-pipe cases use a
# handshake, never a sleep: the writer sends more only after the program's output shows it
# handled what came before.  A read of the program's output gives up after $STDIN_WAIT
# seconds, which only bounds a failure; a passing run never waits for it.  Then `load` of a
# file larger than one chunk reports a read error at its exact FILE:LINE:COL, because load
# reads its file whole (design D9).
#
# Last, binary output file ports write through a file sink (change:
# retention-output-and-jit-fixes, issue #290): linear flushes, bounded memory, and bytes kept
# at exit.
#
# Usage: bash test/file-streaming-tests.sh   (EMIT=path/to/emit to test another build)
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

say "compile test/file-source-host.c -> $TMP/host [runtime file buffer]"
if ! "$CC" -O1 -I"$GC_INC" test/file-source-host.c -L"$GC_LIB" -lgc -lm -o "$TMP/host" \
     > "$TMP/host.build" 2>&1; then
  bad "runtime file buffer" "test/file-source-host.c does not compile: $(head -1 "$TMP/host.build")"
elif "$TMP/host" "$TMP" > "$TMP/host.out" 2>&1; then
  ok "runtime file buffer"
  vsay "$(cat "$TMP/host.out")"
else
  bad "runtime file buffer" "$(tail -3 "$TMP/host.out")"
fi

# --- fixtures ----------------------------------------------------------------------------
# lines.txt: 2,684,354 lines of 100 bytes (99 x and a line feed), about 256 MB.
# blob.bin: 256 copies of one seeded MiB of arbitrary bytes; its byte sum goes to blob.sum.
# mb1.txt and mb1.bin: 1 MB of 100-byte lines, and 1 MB of arbitrary bytes.
start=$(date +%s)
python3 - "$TMP" <<'PY'
import os, random, sys
tmp = sys.argv[1]
line = b"x" * 99 + b"\n"
block = line * 10000
with open(os.path.join(tmp, "lines.txt"), "wb") as f:
    left = 2684354
    while left:
        n = min(left, 10000)
        f.write(block if n == 10000 else line * n)
        left -= n
with open(os.path.join(tmp, "mb1.txt"), "wb") as f:
    f.write(line * 10000)
mib = random.Random(289).randbytes(1 << 20)
with open(os.path.join(tmp, "blob.bin"), "wb") as f:
    for _ in range(256):
        f.write(mib)
with open(os.path.join(tmp, "blob.sum"), "w") as f:
    f.write("%d\n" % (256 * sum(mib)))
with open(os.path.join(tmp, "mb1.bin"), "wb") as f:
    f.write(mib[:1000000])
with open(os.path.join(tmp, "bytes200k.bin"), "wb") as f:
    f.write(mib[:200000])
PY
say "generate fixtures -> $TMP [lines.txt $(wc -c < "$TMP/lines.txt" | tr -d ' ') bytes, blob.bin $(wc -c < "$TMP/blob.bin" | tr -d ' ') bytes, $(( $(date +%s) - start ))s]"

# --- the programs ------------------------------------------------------------------------
cat > "$TMP/first-line.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-input-file "$TMP/lines.txt"))
(write (read-line p))
(newline)
EOF
cat > "$TMP/count-lines.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-input-file "$TMP/lines.txt"))
(let loop ((n 0))
  (if (eof-object? (read-line p))
      (begin (write n) (newline))
      (loop (+ n 1))))
EOF
cat > "$TMP/first-bytes.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-binary-input-file "$TMP/blob.bin"))
(define bv (read-bytevector 100 p))
(write (list (bytevector-length bv) (bytevector-u8-ref bv 0) (bytevector-u8-ref bv 99)))
(newline)
EOF
cat > "$TMP/sum-bytes.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-binary-input-file "$TMP/blob.bin"))
(let loop ((sum 0))
  (let ((block (read-bytevector 4096 p)))
    (if (eof-object? block)
        (begin (write sum) (newline))
        (let add ((i 0) (sum sum))
          (if (= i (bytevector-length block))
              (loop sum)
              (add (+ i 1) (+ sum (bytevector-u8-ref block i))))))))
EOF
# The same text through a file port and a string port, with every textual input operation.
# The text is written by the program itself, so the string port gets exactly the file's
# text.  A read error is recorded as the symbol read-error on both sides: its message gives
# an index into the port's buffer, which a file port has dropped from (design D7).
cat > "$TMP/same-as-string.scm" <<EOF
(import (scheme base) (scheme read) (scheme write) (scheme file))
(define path "$TMP/multibyte.txt")
(define words (vector "\x3bb;" "\x20ac;" "\x4e2d;" "\x1f600;" "\xe9;" "\x10348;" "a" "z"))
(define (text-line i)
  (let ((w (vector-ref words (modulo i 8))) (v (vector-ref words (modulo (* i 7) 8))))
    (string-append "(datum \"" w v "\" " (number->string i) " " v w "x) ; " w "\n")))
(define text
  (let loop ((i 0) (acc '()) (size 0))
    (if (> size 1200000)
        (apply string-append (reverse acc))
        (let ((l (text-line i)))
          (loop (+ i 1) (cons l acc) (+ size (bytevector-length (string->utf8 l))))))))
(call-with-output-file path (lambda (out) (write-string text out)))
;; Every 997th operation reads more than a 64 KiB chunk at once.
(define (op k p)
  (if (= 0 (modulo k 997))
      (read-string 70000 p)
      (case (modulo k 6)
        ((0) (read-char p))
        ((1) (peek-char p))
        ((2) (read-line p))
        ((3) (read-string 7 p))
        ((4) (guard (e (#t 'read-error)) (read p)))
        (else (read-string 700 p)))))
(define (results p)
  (let loop ((k 0) (acc '()))
    (let ((r (op (* k 5) p)))
      (if (eof-object? r) (reverse acc) (loop (+ k 1) (cons r acc))))))
(define from-file (results (open-input-file path)))
(define from-string (results (open-input-string text)))
(write (list (length from-file) (equal? from-file from-string)))
(newline)
EOF
# The same bytes through a file port and a bytevector port.  Each bytevector a read returns
# is recorded as a copy and then overwritten, so a view escaping the port would change the
# file port's later results (design Risks).
cat > "$TMP/same-as-bytevector.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define path "$TMP/arbitrary.bin")
(define bytes
  (let ((bv (make-bytevector 1100000 0)))
    (let loop ((i 0) (x 289))
      (if (= i (bytevector-length bv))
          bv
          (begin (bytevector-u8-set! bv i (modulo (quotient x 65536) 256))
                 (loop (+ i 1) (modulo (+ (* x 214013) 2531011) 16777216)))))))
(call-with-port (open-binary-output-file path) (lambda (out) (write-bytevector bytes out)))
(define (taken bv)
  (let ((c (bytevector-copy bv)))
    (let zero ((i 0))
      (if (< i (bytevector-length bv)) (begin (bytevector-u8-set! bv i 0) (zero (+ i 1)))))
    c))
;; Every 997th operation reads more than a 64 KiB chunk at once.
(define (block n p) (let ((r (read-bytevector n p))) (if (eof-object? r) r (taken r))))
(define (op k p)
  (if (= 0 (modulo k 997))
      (block 70001 p)
      (case (modulo k 5)
        ((0) (read-u8 p))
        ((1) (peek-u8 p))
        ((2) (block 9 p))
        ((3) (let* ((bv (make-bytevector 20 7)) (n (read-bytevector! bv p 3 17)))
               (if (eof-object? n) n (list n (taken bv)))))
        (else (block 701 p)))))
(define (results p)
  (let loop ((k 0) (acc '()))
    (let ((r (op (* k 3) p)))
      (if (eof-object? r) (reverse acc) (loop (+ k 1) (cons r acc))))))
(define from-file (results (open-binary-input-file path)))
(define from-bytevector (results (open-input-bytevector bytes)))
(write (list (length from-file) (equal? from-file from-bytevector)))
(newline)
EOF
cat > "$TMP/short-at-end.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-binary-input-file "$TMP/bytes200k.bin"))
(write (bytevector-length (read-bytevector 100000 p)))
(write (bytevector-length (read-bytevector 100000 p)))
(write (read-bytevector 100000 p))
(newline)
EOF
cat > "$TMP/ready.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-input-file "$TMP/mb1.txt"))
(define b (open-binary-input-file "$TMP/mb1.bin"))
(write (list (char-ready? p) (begin (read-line p) (char-ready? p))
             (u8-ready? b) (begin (read-u8 b) (u8-ready? b))))
(newline)
EOF
# The three descriptor scenarios and the binary one: 10,000 opens of a 1 MB file each.
cat > "$TMP/close-each.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(let loop ((i 0))
  (if (< i 10000)
      (let ((p (open-input-file "$TMP/mb1.txt"))) (read-line p) (close-port p) (loop (+ i 1)))))
(write 'done)
(newline)
EOF
cat > "$TMP/read-to-end.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define (drain p) (if (not (eof-object? (read-string 65536 p))) (drain p)))
(let loop ((i 0))
  (if (< i 10000) (begin (drain (open-input-file "$TMP/mb1.txt")) (loop (+ i 1)))))
(write 'done)
(newline)
EOF
cat > "$TMP/abandon.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(let loop ((i 0))
  (if (< i 10000) (begin (read-line (open-input-file "$TMP/mb1.txt")) (loop (+ i 1)))))
(write 'done)
(newline)
EOF
cat > "$TMP/close-binary.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(let loop ((i 0))
  (if (< i 10000)
      (let ((p (open-binary-input-file "$TMP/mb1.bin"))) (read-u8 p) (close-port p) (loop (+ i 1)))))
(write 'done)
(newline)
EOF
cat > "$TMP/fifo-lines.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-input-file "$TMP/fifo"))
(let loop ()
  (let ((line (read-line p)))
    (if (not (eof-object? line))
        (begin (display line) (newline) (flush-output-port) (loop)))))
EOF
cat > "$TMP/fifo-bytes.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define p (open-binary-input-file "$TMP/fifo"))
(let loop ()
  (let ((bv (read-bytevector 2 p)))
    (if (not (eof-object? bv))
        (begin (write (bytevector-length bv)) (newline) (flush-output-port) (loop)))))
EOF
# A file larger than one chunk whose last form has a read error, loaded.
python3 - "$TMP/big-load.scm" <<'PY'
import sys
with open(sys.argv[1], "w") as f:
    for i in range(3000):
        f.write('(define v%d "%s")\n' % (i, "x" * 20))
    f.write("(define ok 1)\n  (list 1 #<bar> 2)\n")
PY
# The program prints the error itself, so the expectation does not depend on how the
# runtime formats an uncaught error's report.
cat > "$TMP/load-large.scm" <<EOF
(import (scheme base) (scheme load) (scheme write))
(guard (e ((error-object? e)
           (display (error-object-message e))
           (for-each (lambda (x) (display " ") (display x)) (error-object-irritants e))
           (newline)))
  (load "$TMP/big-load.scm"))
EOF

prepare() { # MODE NAME -> the command that runs program NAME under MODE (run | build)
  if [ "$1" = build ]; then
    [ -x "$TMP/$2" ] || "$EMIT" build "$TMP/$2.scm" -o "$TMP/$2" > "$TMP/$2.build" 2>&1 \
      || { cat "$TMP/$2.build" >&2; return 1; }
    printf '%s\n' "$TMP/$2"
  else
    printf '%s run %s\n' "$EMIT" "$TMP/$2.scm"
  fi
}

# peak OUT CMD... -> CMD's peak resident memory in bytes; CMD's standard output goes to OUT.
peak() {
  python3 - "$@" <<'PY'
import os, platform, subprocess, sys
with open(sys.argv[1], "wb") as out:
    p = subprocess.Popen(sys.argv[2:], stdout=out)
    _, status, ru = os.wait4(p.pid, 0)
print(ru.ru_maxrss if platform.system() == "Darwin" else ru.ru_maxrss * 1024)
sys.exit(os.waitstatus_to_exitcode(status))
PY
}
MB=1000000
bounded() { # NAME PROGRAM WANT LIMIT-MB
  local cmd rss got
  cmd=$(prepare build "$2")
  if ! rss=$(peak "$TMP/$2.out" "$cmd"); then bad "$1" "exited nonzero"; return; fi
  got=$(cat "$TMP/$2.out")
  expect "$1" "$got" "$3"
  if [ "$rss" -lt $(( $4 * MB )) ]; then
    ok "$1: peak $(( rss / 1000 )) KB below $4 MB"
  else
    bad "$1: peak resident memory" "$(( rss / 1000 )) KB, limit $4 MB"
  fi
}

say "test file streaming -> build [256 MB fixtures, peak resident memory]"
bounded "build: the first line of a 256 MB file" first-line "\"$(printf 'x%.0s' $(seq 99))\"" 16
bounded "build: the lines of a 256 MB file" count-lines 2684354 32
bounded "build: the first bytes of a 256 MB file" first-bytes \
  "$(python3 -c 'import sys; b = open(sys.argv[1], "rb").read(100); print("(100 %d %d)" % (b[0], b[99]))' "$TMP/blob.bin")" 16
bounded "build: the byte sum of a 256 MB file in blocks" sum-bytes "$(cat "$TMP/blob.sum")" 32

# Named pipes: the program writes FIFO out and opens FIFO fifo itself; fd 4 reads the one and
# fd 3 writes the other.  Each open waits for its other end, so they pair up in order: the
# program's shell opens out before running it, and the program opens fifo once running.
start_fifo() { # MODE NAME
  local cmd
  cmd=$(prepare "$1" "$2")
  rm -f "$TMP/fifo" "$TMP/out"
  mkfifo "$TMP/fifo" "$TMP/out"
  # shellcheck disable=SC2086
  $cmd > "$TMP/out" 2> "$TMP/fifo.err" &
  pids+=("$!")
  exec 4< "$TMP/out"
  exec 3> "$TMP/fifo"
}
next_output() { # -> one line of the program's output, or the marker <timeout>
  local line
  if IFS= read -r -t "$WAIT" line <&4; then printf '%s' "$line"; else printf '<timeout>'; fi
}
finish_fifo() {
  exec 3>&-
  exec 4<&-
  wait "${pids[${#pids[@]}-1]}" 2>/dev/null || true
}
run_limited() { # MODE NAME -> the program's output under a descriptor limit of 256
  local cmd
  cmd=$(prepare "$1" "$2")
  # shellcheck disable=SC2086
  (ulimit -n 256 && $cmd 2> "$TMP/limited.err") || tail -1 "$TMP/limited.err"
}

for mode in run build; do
  say "test file streaming -> $mode"

  start_fifo "$mode" fifo-lines
  printf 'a\n' >&3
  expect "$mode: a named pipe's line arrives before the next is written" "$(next_output)" "a"
  printf 'b\n' >&3
  exec 3>&-
  expect "$mode: the named pipe's next line after the handshake" "$(next_output)" "b"
  finish_fifo

  start_fifo "$mode" fifo-bytes
  printf 'ab' >&3
  expect "$mode: a named pipe's bytes arrive before the next are written" "$(next_output)" "2"
  printf 'cd' >&3
  exec 3>&-
  expect "$mode: the named pipe's next bytes after the handshake" "$(next_output)" "2"
  finish_fifo

  cmd=$(prepare "$mode" same-as-string)
  # shellcheck disable=SC2086
  got=$($cmd 2> "$TMP/err" || cat "$TMP/err")
  case "$got" in
    *" #t)") ok "$mode: a multi-byte file reads the same as a string port [$got]" ;;
    *) bad "$mode: a multi-byte file reads the same as a string port" "$got" ;;
  esac

  cmd=$(prepare "$mode" same-as-bytevector)
  # shellcheck disable=SC2086
  got=$($cmd 2> "$TMP/err" || cat "$TMP/err")
  case "$got" in
    *" #t)") ok "$mode: a binary file reads the same as a bytevector port [$got]" ;;
    *) bad "$mode: a binary file reads the same as a bytevector port" "$got" ;;
  esac

  cmd=$(prepare "$mode" short-at-end)
  # shellcheck disable=SC2086
  expect "$mode: a block read is short only at end of input" "$($cmd 2> /dev/null)" "100000100000#<eof>"

  cmd=$(prepare "$mode" ready)
  # shellcheck disable=SC2086
  expect "$mode: char-ready? and u8-ready? on regular files" "$($cmd 2> /dev/null)" "(#t #t #t #t)"

  expect "$mode: close-port releases the file, ulimit -n 256" "$(run_limited "$mode" close-each)" done
  expect "$mode: reading to the end releases the file, ulimit -n 256" \
    "$(run_limited "$mode" read-to-end)" done
  expect "$mode: an abandoned port does not exhaust descriptors, ulimit -n 256" \
    "$(run_limited "$mode" abandon)" done
  expect "$mode: close-port releases a binary file, ulimit -n 256" \
    "$(run_limited "$mode" close-binary)" done
done

# load reads whole, so the location of a read error past the first chunk is exact.
say "test file streaming -> load [$(wc -c < "$TMP/big-load.scm" | tr -d ' ') bytes]"
expect "run: load reports a read error past the first chunk at FILE:LINE:COL" \
  "$("$EMIT" run "$TMP/load-large.scm" 2>&1 | grep '^load:' || true)" \
  "load: $TMP/big-load.scm:3002:11: read: unrecognized syntax #<bar>"

# --- binary output file ports write through a file sink -----------------------------------
# Change retention-output-and-jit-fixes (issue #290), spec binary-io: "Binary file output
# ports write incrementally" and "Unflushed binary output reaches the file at normal exit".
# Before it, the port kept every byte in a growing bytevector and rewrote the whole file on
# each flush, so flushing after every block was quadratic and unflushed bytes were lost.
cat > "$TMP/flush-blocks.scm" <<'EOF'
(import (scheme base) (scheme file) (scheme process-context))
(define k (string->number (cadr (command-line))))
(define p (open-binary-output-file (car (cddr (command-line)))))
(define blocks (make-vector 256))
(do ((j 0 (+ j 1))) ((= j 256)) (vector-set! blocks j (make-bytevector 4096 j)))
(let loop ((i 0))
  (when (< i k)
    (write-bytevector (vector-ref blocks (modulo i 256)) p)
    (flush-output-port p)
    (loop (+ i 1))))
(close-port p)
EOF
cat > "$TMP/write-large.scm" <<'EOF'
(import (scheme base) (scheme write) (scheme file) (scheme process-context))
(define p (open-binary-output-file (cadr (command-line))))
;; The byte at file offset o is o mod 251: block i is the slice of RAMP that starts at
;; (i * 65536) mod 251, written through write-bytevector's start and end.
(define ramp (make-bytevector (+ 65536 251) 0))
(do ((j 0 (+ j 1))) ((= j (bytevector-length ramp))) (bytevector-u8-set! ramp j (modulo j 251)))
(let loop ((i 0))
  (when (< i 4096)
    (let ((s (modulo (* i 65536) 251))) (write-bytevector ramp p s (+ s 65536)))
    (loop (+ i 1))))
(close-port p)
(write 'written) (newline)
EOF
cat > "$TMP/flush-visible.scm" <<EOF
(import (scheme base) (scheme write) (scheme file))
(define o (open-binary-output-file "$TMP/visible.bin"))
(write-bytevector (bytevector 1 2 3) o)
(flush-output-port o)
(define i (open-binary-input-file "$TMP/visible.bin"))
(let* ((a (read-u8 i)) (b (read-u8 i)) (c (read-u8 i)) (d (read-u8 i)))
  (write (list a b c (eof-object? d))))
(newline)
(close-port o)
EOF
cat > "$TMP/unwritable.scm" <<'EOF'
(import (scheme base) (scheme write) (scheme file))
(write (guard (e ((file-error? e) 'f)) (open-binary-output-file "/nonexistent/dir/x")))
(newline)
EOF
# no-close PATH MODE: write and end without flushing or closing.  MODE `return` ends after
# the last form, `exit` calls exit, and `error` raises an uncaught error after #u8(7 8).
cat > "$TMP/no-close.scm" <<'EOF'
(import (scheme base) (scheme file) (scheme process-context))
(define p (open-binary-output-file (cadr (command-line))))
(define mode (string->symbol (car (cddr (command-line)))))
(case mode
  ((return) (write-bytevector (bytevector 1 2 3) p))
  ((exit) (write-bytevector (bytevector 1 2 3) p) (exit 0))
  ((error) (write-bytevector (bytevector 7 8) p) (error "no-close: deliberate")))
EOF

# blocks_ok FILE K: FILE holds K blocks of 4,096 bytes, block i filled with i mod 256.
blocks_ok() {
  python3 - "$1" "$2" <<'PY'
import sys
data = open(sys.argv[1], "rb").read(); k = int(sys.argv[2])
want = b"".join(bytes([i % 256]) * 4096 for i in range(k))
sys.exit(0 if data == want else 1)
PY
}
# best_seconds N CMD...: the fastest of N runs of CMD, in seconds.
best_seconds() {
  python3 - "$@" <<'PY'
import subprocess, sys, time
n = int(sys.argv[1]); best = None
for _ in range(n):
    t = time.perf_counter(); subprocess.run(sys.argv[2:], check=True, stdout=subprocess.DEVNULL)
    dt = time.perf_counter() - t; best = dt if best is None else min(best, dt)
print(f"{best:.4f}")
PY
}

say "test binary output -> build [flushes after every block, 256 MB write, exit paths]"
if cmd=$(prepare build flush-blocks); then
  t2=$(best_seconds 3 "$cmd" 2000 "$TMP/blocks-2000.bin")
  t8=$(best_seconds 3 "$cmd" 8000 "$TMP/blocks-8000.bin")
  if blocks_ok "$TMP/blocks-2000.bin" 2000 && blocks_ok "$TMP/blocks-8000.bin" 8000; then
    ok "build: flushed blocks hold exactly the bytes written, 2,000 and 8,000 blocks"
  else
    bad "build: flushed blocks hold exactly the bytes written"
  fi
  if python3 -c "import sys; sys.exit(0 if $t8 < 8 * $t2 else 1)"; then
    ok "build: 8,000 flushed blocks take less than 8x 2,000 (${t8}s against ${t2}s)"
  else
    bad "build: flushing after every block is not linear" "${t8}s for 8,000 against ${t2}s for 2,000"
  fi
  rm -f "$TMP"/blocks-*.bin
else
  bad "build: flush-blocks does not build"
fi

if cmd=$(prepare build write-large); then
  if rss=$(peak "$TMP/write-large.out" "$cmd" "$TMP/large.bin"); then
    expect "build: 256 MB write completes" "$(cat "$TMP/write-large.out")" written
    got=$(python3 - "$TMP/large.bin" <<'PY'
import sys
ramp = bytes(range(251)) * ((1 << 20) // 251 + 2)
f = open(sys.argv[1], "rb"); ok = True; off = 0
while True:
    chunk = f.read(1 << 20)
    if not chunk: break
    s = off % 251
    if chunk != ramp[s:s + len(chunk)]: ok = False; break
    off += len(chunk)
print("same" if ok and off == 4096 * 65536 else f"differs at or before {off}")
PY
)
    expect "build: a 256 MB binary file holds exactly the bytes written" "$got" same
    if [ "$rss" -lt $((32 * MB)) ]; then
      ok "build: writing 256 MB peaks at $((rss / MB)) MB, under 32 MB"
    else
      bad "build: writing 256 MB holds memory" "peak $((rss / MB)) MB"
    fi
  else
    bad "build: write-large exited nonzero"
  fi
  rm -f "$TMP/large.bin"
else
  bad "build: write-large does not build"
fi

for mode in run build; do
  if cmd=$(prepare "$mode" flush-visible); then
    # shellcheck disable=SC2086
    expect "$mode: flushed bytes are visible to a reader before close" "$($cmd)" "(1 2 3 #t)"
  else
    bad "$mode: flush-visible does not build"
  fi
  if cmd=$(prepare "$mode" unwritable); then
    # shellcheck disable=SC2086
    expect "$mode: an unwritable path fails at open as a file error" "$($cmd)" f
  else
    bad "$mode: unwritable does not build"
  fi
  if cmd=$(prepare "$mode" no-close); then
    for end in return exit; do
      rm -f "$TMP/nc.bin"
      # shellcheck disable=SC2086
      $cmd "$TMP/nc.bin" "$end" > /dev/null 2>&1 || true
      expect "$mode: unflushed bytes reach the file ($end)" \
        "$(od -An -tu1 "$TMP/nc.bin" 2> /dev/null | tr -s ' ' | sed 's/^ //;s/ $//')" "1 2 3"
    done
    rm -f "$TMP/nc.bin"
    status=0
    # shellcheck disable=SC2086
    $cmd "$TMP/nc.bin" error > /dev/null 2>&1 || status=$?
    expect "$mode: an uncaught error keeps earlier bytes, nonzero status" \
      "$([ "$status" -ne 0 ] && echo nonzero) $(od -An -tu1 "$TMP/nc.bin" 2> /dev/null | tr -s ' ' | sed 's/^ //;s/ $//')" \
      "nonzero 7 8"
  else
    bad "$mode: no-close does not build"
  fi
done

if [ "$fail" -eq 0 ]; then
  say "test file streaming -> complete [$pass passed]"
else
  say "test file streaming -> FAILED [$pass passed, $fail failed]"
  exit 1
fi
