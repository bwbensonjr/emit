#!/usr/bin/env bash
# #293: load a file with a read error from a path over 200 characters long, so
# the uncaught report has to carry the path, the line and column, and the
# reader's message.  Usage: long-path-load.sh EMIT WORKDIR [run|repl]
# Prints the report (stderr of the program, or the REPL's !trap: line) on stdout.
# `load` needs a host, so a built executable reports "unsupported host" instead.
set -euo pipefail
emit="$1"; work="$2"; how="${3:-run}"
d="$work/$(printf 'x%.0s' $(seq 1 100))/$(printf 'y%.0s' $(seq 1 100))"
mkdir -p "$d"
printf '(list 1 #<bar> 2)\n' > "$d/bad.scm"
printf '(import (scheme base) (scheme load))\n(load "%s/bad.scm")\n' "$d" > "$d/main.scm"
echo "long-path-load: $how $d/main.scm (path ${#d} characters)" >&2
case "$how" in
  run)   "$emit" run "$d/main.scm" 2>&1 >/dev/null || true ;;
  repl)  printf '(import (scheme load))\n(load "%s/bad.scm")\n' "$d" \
           | "$emit" repl 2>/dev/null | grep '!trap:' || true ;;
esac
