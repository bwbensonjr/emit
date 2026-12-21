#!/bin/bash
# linux-build.sh NAME -- build one tree inside a Linux container (tasks 1.3, 2.7, 2.8).
#
# Unpacks /host/NAME.tar.gz into /work/NAME and runs make with the distribution's LLVM 22
# and libgc, as packaging/oci/Containerfile does.  /host is the bind-mounted directory
# holding the archives; the build log goes to /host/build-NAME-ARCH.log.  Python's
# tarfile unpacks the archive because GNU tar 1.35 on Ubuntu 26.04 opens files with
# openat2, which the emulators on Apple silicon refuse (ENOSYS).
#
#   git archive --format=tar.gz -o DIR/base.tar.gz 11765bc
#   git ls-files -co --exclude-standard -z \
#     | COPYFILE_DISABLE=1 tar --null --no-xattrs --no-mac-metadata --format ustar -czf DIR/cand.tar.gz -T -
#   docker run -d --name C --platform linux/amd64 -v DIR:/host ubuntu:26.04 sleep infinity
#   docker exec C apt-get install -y --no-install-recommends \
#     clang-22 llvm-22-dev lld-22 libgc-dev libc6-dev make python3 procps time
#   docker exec C bash /host/linux-build.sh cand
set -euo pipefail
name=$1
rm -rf /work/$name; mkdir -p /work/$name
cd /work/$name
python3 -c "import sys, tarfile; tarfile.open(sys.argv[1]).extractall(\".\", filter=\"fully_trusted\")" /host/$name.tar.gz
arch=$(uname -m)
start=$(date +%s)
make -j"$(nproc)" LLVM_CONFIG=/usr/lib/llvm-22/bin/llvm-config EMIT_LLVM_BIN=/usr/lib/llvm-22/bin \
  GC_INC=/usr/include GC_LIB="/usr/lib/$arch-linux-gnu" GC_DYLIB="/usr/lib/$arch-linux-gnu/libgc.so" \
  > /host/build-$name-$arch.log 2>&1
echo "built $name on $arch in $(( $(date +%s) - start )) s" | tee -a /host/build-$name-$arch.log
sha256sum build/emit | tee -a /host/build-$name-$arch.log
