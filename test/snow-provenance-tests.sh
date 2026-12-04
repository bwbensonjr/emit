#!/usr/bin/env bash
# Verify immutable package inputs and reconstruct the documented SRFI 64, SRFI 132, and SRFI 152
# ports.
set -eu
cd "$(dirname "$0")/.."
. tools/log.sh
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
say "verify test/snow/sources.sha256 and lib/srfi/upstream.sha256 -> pinned package bytes"
(cd test/snow && shasum -a 256 -c sources.sha256)
shasum -a 256 -c lib/srfi/upstream.sha256
for name in 1 2 8 227; do
  for suffix in sld scm; do
    cmp "test/snow/lib/srfi/$name.$suffix" "lib/srfi/$name.$suffix"
  done
done
# SRFI 28 ships unmodified as the snow-fort package's single library file.
cmp test/snow/packages/srfi-28-0.9/srfi/28.sld lib/srfi/28.sld
say "apply test/snow/srfi-64-emit.patch -> $TMP/srfi [2 adapted files, 2 unchanged includes]"
cp -R test/snow/packages/srfi-64-0.1.7/srfi "$TMP/srfi"
patch --batch -p1 -d "$TMP" < test/snow/srfi-64-emit.patch
for path in 64.sld 64.scm 64/simple-runner.scm 64/source-info.scm; do
  cmp "$TMP/srfi/$path" "lib/srfi/$path"
done
# SRFI 132 has no snow-fort package: the pin is the reference repository's sorting/
# directory.  Its 132.sld becomes srfi/132.sld and the eleven implementation files the
# port includes become srfi/132/*.scm (the reference's (rnrs sorting) files, merge.scm
# and sortfaster.scm, are not shipped); the patch then reproduces every adaptation.
SRFI132_PIN=test/snow/packages/srfi-132-3e94af4/sorting
SRFI132_FILES="delndups lmsort sortp vector-util vhsort visort vmsort vqsort2 vqsort3 sort select"
say "apply test/snow/srfi-132-emit.patch -> $TMP/132/srfi [132.sld + 11 included files]"
mkdir -p "$TMP/132/srfi/132"
cp "$SRFI132_PIN/132.sld" "$TMP/132/srfi/132.sld"
for name in $SRFI132_FILES; do
  cp "$SRFI132_PIN/$name.scm" "$TMP/132/srfi/132/$name.scm"
done
patch --batch -p1 -d "$TMP/132" < test/snow/srfi-132-emit.patch
cmp "$TMP/132/srfi/132.sld" lib/srfi/132.sld
for name in $SRFI132_FILES; do
  cmp "$TMP/132/srfi/132/$name.scm" "lib/srfi/132/$name.scm"
done
shipped=$(cd lib/srfi/132 && ls | sort | tr '\n' ' ')
expected=$(for name in $SRFI132_FILES; do echo "$name.scm"; done | sort | tr '\n' ' ')
if [ "$shipped" != "$expected" ]; then
  echo "snow-provenance: lib/srfi/132/ holds [$shipped], expected [$expected]" >&2
  exit 1
fi
# SRFI 152 has no snow-fort package either: the pin is the reference repository's tree.
# Its srfi-152.sld becomes srfi/152.sld and the two files the port includes become
# srfi/152/*.scm; the patch then rewrites the declaration and renames %substring.
# macros.scm ships unmodified, so the patch must leave it alone and upstream.sha256 pins it.
SRFI152_PIN=test/snow/packages/srfi-152-3462b35
say "apply test/snow/srfi-152-emit.patch -> $TMP/152/srfi [152.sld + 2 included files]"
mkdir -p "$TMP/152/srfi/152"
cp "$SRFI152_PIN/srfi-152.sld" "$TMP/152/srfi/152.sld"
cp "$SRFI152_PIN/portable.scm" "$SRFI152_PIN/macros.scm" "$TMP/152/srfi/152/"
patch --batch -p1 -d "$TMP/152" < test/snow/srfi-152-emit.patch
cmp "$TMP/152/srfi/152.sld" lib/srfi/152.sld
for name in portable macros; do
  cmp "$TMP/152/srfi/152/$name.scm" "lib/srfi/152/$name.scm"
done
cmp "$SRFI152_PIN/macros.scm" lib/srfi/152/macros.scm
shipped=$(cd lib/srfi/152 && ls | sort | tr '\n' ' ')
if [ "$shipped" != "macros.scm portable.scm " ]; then
  echo "snow-provenance: lib/srfi/152/ holds [$shipped], expected [macros.scm portable.scm ]" >&2
  exit 1
fi
say "verified pinned package inputs, unmodified SRFI 28, and reproducible SRFI 64, SRFI 132, and SRFI 152 ports"
