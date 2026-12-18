#!/usr/bin/env bash
# riscv64-check.sh -- build Emit and run the demo suite on riscv64 Linux under QEMU
# (change: fix-riscv64-jit-and-aot, design D4).
#
# riscv64 is verified under emulation, not gated in CI: an `emit run` takes about 30 s
# under QEMU user mode, so the two runners together take on the order of an hour. Run
# this before a release, or after touching the JIT hosts or the emit build link.
#
# What it does:
#   1. checks Docker and linux/riscv64 emulation;
#   2. builds (or reuses) the image emit-riscv64-check: Debian sid with LLVM 22, libgc,
#      and lld as clang's default linker (clang.cfg), as packaging/oci/Containerfile does;
#   3. copies the working tree -- tracked and untracked files, uncommitted edits
#      included, ignored files and build/ excluded -- into a fresh container;
#   4. runs `make` there, then checks that `(features)` and `cond-expand` report riscv64
#      under `emit run` and in an `emit build` executable (issue #248);
#   5. runs demos/run-tests.sh with each runner and a raised timeout.
#
# Narration goes to stderr; one result line per feature path and per runner goes to stdout:
#   features <emit-run|emit-build> ok|fail
#   <runner> <passed> passed <failed> failed
# Exit 0 only if the build, both feature checks, and every runner pass. The container is
# removed on exit.
#
# Usage: tools/riscv64-check.sh [--runners "emit-run emit-build"] [--timeout SECONDS]
#                               [--keep-transcripts DIR]
# An empty runner list (--runners "") builds and checks features without the demo suite.
# Needs Docker with linux/riscv64 emulation (Docker Desktop includes it; on Linux,
# install qemu-user-static / binfmt). Run from anywhere.
set -u
cd "$(dirname "$0")/.."
. tools/log.sh

IMAGE=emit-riscv64-check
PLATFORM=linux/riscv64
RUNNERS="emit-run emit-build"
TIMEOUT=300
KEEP=""
while [ $# -gt 0 ]; do
  case "$1" in
    --runners) RUNNERS="${2?--runners needs a list}"; shift 2 ;;
    --timeout) TIMEOUT="${2:?--timeout needs seconds}"; shift 2 ;;
    --keep-transcripts) KEEP="${2:?--keep-transcripts needs a directory}"; shift 2 ;;
    -h|--help) sed -n '2,29p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "riscv64-check: unknown option '$1'" >&2; exit 2 ;;
  esac
done
for r in $RUNNERS; do
  case "$r" in emit-run|emit-build) ;; *)
    echo "riscv64-check: unknown runner '$r' (expected emit-run or emit-build)" >&2; exit 2 ;;
  esac
done
case "$TIMEOUT" in ''|*[!0-9]*) echo "riscv64-check: --timeout must be whole seconds" >&2; exit 2 ;; esac

# 1. Preconditions, each with the reason it failed.
command -v docker >/dev/null 2>&1 || { echo "riscv64-check: docker is not on PATH" >&2; exit 2; }
docker info >/dev/null 2>&1 || { echo "riscv64-check: the Docker daemon is not reachable (docker info failed)" >&2; exit 2; }
arch="$(docker run --rm --platform "$PLATFORM" debian:sid uname -m 2>/dev/null)"
if [ "$arch" != riscv64 ]; then
  echo "riscv64-check: no $PLATFORM emulation (a debian:sid container reported '${arch:-nothing}');" \
       "install QEMU binfmt support, e.g. docker run --privileged --rm tonistiigi/binfmt --install riscv64" >&2
  exit 2
fi
say "check $PLATFORM emulation -> uname -m = $arch"

# 2. The image: rebuilt only when this recipe changes (Docker's layer cache).
t0=$(date +%s)
say "build image $IMAGE  [debian:sid, LLVM 22, libgc, clang.cfg -fuse-ld=lld]"
if ! docker build --platform "$PLATFORM" -t "$IMAGE" - >/dev/null 2>"${TMPDIR:-/tmp}/riscv64-check-image.$$" <<'EOF'
FROM debian:sid
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      clang-22 llvm-22 llvm-22-dev lld-22 libgc-dev libc6-dev make ca-certificates \
      libzstd-dev zlib1g-dev libedit-dev libffi-dev libxml2-dev libcurl4-openssl-dev \
 && rm -rf /var/lib/apt/lists/* \
 && printf -- '-fuse-ld=lld\n' > /usr/lib/llvm-22/bin/clang.cfg
ENV PATH=/usr/lib/llvm-22/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
WORKDIR /work
EOF
then
  cat "${TMPDIR:-/tmp}/riscv64-check-image.$$" >&2; rm -f "${TMPDIR:-/tmp}/riscv64-check-image.$$"
  echo "riscv64-check: image build failed" >&2; exit 1
fi
rm -f "${TMPDIR:-/tmp}/riscv64-check-image.$$"
llvm="$(docker run --rm --platform "$PLATFORM" "$IMAGE" llvm-config --version 2>/dev/null)"
say "built image $IMAGE  [LLVM ${llvm:-unknown}, $(( $(date +%s) - t0 ))s]"

# 3. A fresh container holding the working tree.
container="emit-riscv64-check-$$"
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
trap 'exit 130' INT TERM
docker run -d --platform "$PLATFORM" --name "$container" "$IMAGE" sleep infinity >/dev/null \
  || { echo "riscv64-check: could not start a container from $IMAGE" >&2; exit 1; }
files="$(mktemp)"; trap 'rm -f "$files"; docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
# Tracked and untracked-but-not-ignored files that exist now: uncommitted edits ride along,
# deleted files stay out.
git ls-files -z --cached --others --exclude-standard \
  | while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done > "$files"
count="$(tr -cd '\0' < "$files" | wc -c | tr -d ' ')"
COPYFILE_DISABLE=1 tar -c --no-xattrs --null -T "$files" 2>/dev/null \
  | docker exec -i "$container" sh -c 'mkdir -p /work/emit && tar -x -C /work/emit' \
  || { echo "riscv64-check: copying the working tree into $container failed" >&2; exit 1; }
say "copy working tree -> $container:/work/emit  [$count files, $(git rev-parse --short HEAD)$(git diff --quiet HEAD -- . 2>/dev/null || echo ' + uncommitted edits')]"

# 4. Build.
t0=$(date +%s)
say "make -> $container:/work/emit/build/emit"
if ! docker exec -w /work/emit "$container" sh -c \
     'make -j"$(nproc)" LLVM_CONFIG=/usr/lib/llvm-22/bin/llvm-config EMIT_LLVM_BIN=/usr/lib/llvm-22/bin \
        GC_INC=/usr/include GC_LIB=/usr/lib/riscv64-linux-gnu GC_DYLIB=/usr/lib/riscv64-linux-gnu/libgc.so' \
     >"${TMPDIR:-/tmp}/riscv64-check-make.$$" 2>&1; then
  tail -40 "${TMPDIR:-/tmp}/riscv64-check-make.$$" >&2; rm -f "${TMPDIR:-/tmp}/riscv64-check-make.$$"
  echo "riscv64-check: make failed in the riscv64 container" >&2; exit 1
fi
rm -f "${TMPDIR:-/tmp}/riscv64-check-make.$$"
say "made build/emit  [$(( $(date +%s) - t0 ))s]"

# 5. The platform feature identifiers, on both execution paths.
status=0
probe='(display (if (memq (quote riscv64) (features)) "riscv64" "no-riscv64")) (display " ")
(display (if (memq (quote linux) (features)) "linux" "no-linux")) (display " ")
(display (cond-expand (riscv64 "rv") (else "other"))) (newline)'
printf '%s\n' "$probe" | docker exec -i "$container" sh -c 'cat > /tmp/features.scm'
for path in emit-run emit-build; do
  say "check (features) and cond-expand under $path -> riscv64 linux rv"
  case "$path" in
    emit-run) cmd='build/emit run /tmp/features.scm' ;;
    emit-build) cmd='build/emit build /tmp/features.scm -o /tmp/features && /tmp/features' ;;
  esac
  got="$(docker exec -w /work/emit "$container" sh -c "$cmd" 2>/dev/null | tail -1)"
  if [ "$got" = "riscv64 linux rv" ]; then
    echo "features $path ok"
  else
    echo "riscv64-check: $path reported '${got:-nothing}', expected 'riscv64 linux rv'" >&2
    echo "features $path fail"; status=1
  fi
done

[ -n "$KEEP" ] && mkdir -p "$KEEP"
for r in $RUNNERS; do
  t0=$(date +%s)
  say "run demos/run-tests.sh  [RUNNER=$r, EMIT_DEMO_TIMEOUT=$TIMEOUT]"
  transcript="$(mktemp)"
  docker exec -w /work/emit -e RUNNER="$r" -e EMIT_DEMO_TIMEOUT="$TIMEOUT" "$container" \
    demos/run-tests.sh >"$transcript" 2>&1
  rc=$?
  grep '\[FAIL\]' "$transcript" >&2 || true
  summary="$(grep -E '^[0-9]+ passed, [0-9]+ failed$' "$transcript" | tail -1)"
  passed="${summary%% passed*}"; failed="${summary#*passed, }"; failed="${failed%% failed}"
  [ -n "$KEEP" ] && cp "$transcript" "$KEEP/demos-$r.txt"
  rm -f "$transcript"
  if [ -z "$summary" ]; then
    echo "riscv64-check: $r produced no summary line (exit $rc)" >&2
    echo "$r ? passed ? failed"; status=1; continue
  fi
  say "ran $r  [$passed passed, $failed failed, $(( $(date +%s) - t0 ))s]"
  echo "$r $passed passed $failed failed"
  [ "$rc" -eq 0 ] || status=1
done
exit "$status"
