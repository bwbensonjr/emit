#!/usr/bin/env bash
# #295: time emit run -O2 under the default (packed) JIT memory policy against
# EMIT_JIT_MEMORY=pages, over alternating pairs.  Usage: jit-runs.sh EMIT CORPUS [RUNS]
# CORPUS is the reader-bench corpus (`chez --script tools/gen-reader-bench.ss FILE`).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../../../../.." && pwd)"
emit="$1"; corpus="$2"; runs="${3:-10}"
alt="python3 $root/openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/bench/alternate.py"
sweep="$root/openspec/changes/archive/2026-12-18-immutable-literals-and-hot-path-sweep/bench"
export EMIT_VERBOSITY=quiet
echo "jit-runs: $emit, $runs alternating pairs each" >&2
$alt --runs "$runs" --warmups 2 --same-output --stdin "$corpus" \
  "corpus packed=$emit run -O2 $sweep/read-corpus.scm" \
  "corpus pages=EMIT_JIT_MEMORY=pages $emit run -O2 $sweep/read-corpus.scm"
$alt --runs "$runs" --warmups 2 --same-output \
  "str packed=$emit run -O2 $root/test/performance/hot-paths/str.scm" \
  "str pages=EMIT_JIT_MEMORY=pages $emit run -O2 $root/test/performance/hot-paths/str.scm"
$alt --runs "$runs" --warmups 2 --same-output \
  "hello packed=$emit run -O2 $sweep/hello.scm" \
  "hello pages=EMIT_JIT_MEMORY=pages $emit run -O2 $sweep/hello.scm"
