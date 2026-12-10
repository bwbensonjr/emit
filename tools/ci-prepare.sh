#!/usr/bin/env bash
# The prepare job builds a missing tuple once; consumers restore its bundle. A consumer builds
# only when the bundle is sound but was prepared for another runner, for example while GitHub
# rolls out a runner image with a new SDK, and then only from the same trusted resolution or
# pinned recipe the prepare job uses (issue #237).
set -euo pipefail
cd "$(dirname "$0")/.."
. tools/log.sh
usage() {
  printf 'Usage: tools/ci-prepare.sh LLVM_MAJOR PREFIX OUTPUT_DIRECTORY\n'
  printf '       tools/ci-prepare.sh --consume LLVM_MAJOR PREFIX BUNDLE_DIRECTORY\n'
}
if [ "${1:-}" = --help ]; then usage; exit 0; fi
consume=0
if [ "${1:-}" = --consume ]; then consume=1; shift; fi
if [ "$#" != 3 ]; then usage >&2; exit 2; fi
major=$1
prefix=$2
output=$3
if [ "$consume" = 1 ]; then
  status=0
  python3 tools/ci-bundle.py restore "$major" "$prefix" "$output" || status=$?
  if [ "$status" = 0 ]; then exit 0; fi
  # Any rejection other than another runner's identity (checksum, layout, producer) stays fatal.
  if [ "$status" != 3 ]; then exit "$status"; fi
  say "prepare LLVM $major -> this runner  [prepared bundle is for another runner image]"
fi
if [ ! -f "$prefix/complete" ]; then
  # Resolution cannot update the trusted channel. PRs only create same-run candidates.
  if ! python3 tools/ci-resolve.py "$major" "$prefix"; then
    say "prepare LLVM $major -> exact pinned source recipe  [trusted bundle unavailable]"
  fi
fi
if [ "$consume" = 1 ]; then
  # The caller probes again for its environment; a consumer packs nothing.
  tools/ci-provision.sh "$major" "$prefix" >&2
  exit 0
fi
tools/ci-provision.sh "$major" "$prefix"
python3 tools/ci-bundle.py pack "$major" "$prefix" "$output"
