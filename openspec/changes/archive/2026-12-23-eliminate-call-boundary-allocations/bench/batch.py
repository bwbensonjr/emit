#!/usr/bin/env python3
"""Time a batch of identical standalone invocations with an exact stdout oracle."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import time


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("binary", type=Path)
    parser.add_argument("expected", type=Path)
    parser.add_argument("iterations", type=int)
    args = parser.parse_args()
    if args.iterations < 1:
        parser.error("iterations must be positive")
    expected = args.expected.read_bytes()
    verbosity = os.getenv("EMIT_VERBOSITY", "").lower()
    if verbosity not in {"quiet", "q", "0"}:
        print(f"measure {args.binary} -> batch timing [{args.iterations} runs]",
              file=sys.stderr)

    command = [str(args.binary.resolve())]
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.perf_counter()
    for index in range(args.iterations):
        result = subprocess.run(command, capture_output=True, check=True)
        if result.stdout != expected or result.stderr:
            raise SystemExit(f"{args.binary} batch iteration {index + 1}: unexpected output")
    elapsed = time.perf_counter() - start
    after = resource.getrusage(resource.RUSAGE_CHILDREN)

    print(json.dumps({
        "elapsed_seconds": elapsed,
        "guest_cpu_seconds": after.ru_utime + after.ru_stime - before.ru_utime - before.ru_stime,
        "stdout_sha256": hashlib.sha256(expected).hexdigest(),
        "stdout_bytes": len(expected),
    }))


if __name__ == "__main__":
    main()
