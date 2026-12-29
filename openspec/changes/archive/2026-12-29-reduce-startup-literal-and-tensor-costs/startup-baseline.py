"""Measure installed release builds from a manifest-free directory."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time


def measure(binary, program, mode, cache):
    args = [str(binary), "run"]
    env = dict(os.environ, EMIT_CACHE=str(cache), EMIT_SHARED_CACHE="", EMIT_VERBOSITY="quiet")
    env.pop("EMIT_JIT_MEMORY", None)
    if mode == "pages":
        env["EMIT_JIT_MEMORY"] = "pages"
    args.extend(["--emit"] if mode == "emit" else ["-O2"])
    args.append(str(program))
    with tempfile.TemporaryFile() as stdout, tempfile.TemporaryFile() as stderr:
        start = time.perf_counter()
        child = subprocess.Popen(args, env=env, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr)
        _, status, usage = os.wait4(child.pid, 0)
        wall = time.perf_counter() - start
        child.returncode = os.waitstatus_to_exitcode(status)
        stdout.seek(0)
        stderr.seek(0)
        output = stdout.read()
        expected = b"@scheme_entry(" in output if mode == "emit" else output == b"hello\n"
        if child.returncode or not expected:
            raise RuntimeError(f"{args}: status {child.returncode}; {stderr.read()[:400]!r}")
    return {
        "wall": wall,
        "user": usage.ru_utime,
        "system": usage.ru_stime,
        "rss": usage.ru_maxrss,
        "output_sha256": hashlib.sha256(output).hexdigest(),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, help="Directory enclosing each revision's install prefix")
    parser.add_argument("--warm", type=int, default=50)
    parser.add_argument("--cold", type=int, default=4)
    parser.add_argument("revisions", nargs="*", default=["v0.24.0", "v0.25.0", "v0.26.0", "HEAD"])
    args = parser.parse_args()
    root = args.root.resolve()
    run_dir = Path(tempfile.mkdtemp(prefix="startup-", dir=root))
    os.chdir(run_dir)
    program = run_dir / "hello.scm"
    program.write_bytes(b'(display "hello") (newline)\n')
    print(f"Measure startup of {', '.join(args.revisions)} -> stdout ({run_dir})", file=sys.stderr)
    for session in (1, 2):
        for mode in ("default", "pages", "emit"):
            for revision in args.revisions:
                binary = root / revision / "install/bin/emit"
                measure(binary, program, mode, run_dir / f"warm-{revision}-{mode}")
            for cache_state, count in (("warm", args.warm), ("cold", args.cold)):
                for pair in range(count):
                    order = args.revisions if (pair + session) % 2 else reversed(args.revisions)
                    for revision in order:
                        if mode == "pages" and revision == "v0.24.0":
                            continue
                        cache_name = f"{cache_state}-{revision}-{mode}"
                        if cache_state == "cold":
                            cache_name += f"-{session}-{pair}"
                        result = measure(root / revision / "install/bin/emit", program, mode, run_dir / cache_name)
                        print(json.dumps(dict(result, revision=revision, mode=mode,
                                              state=cache_state, session=session, pair=pair)), flush=True)


if __name__ == "__main__":
    main()
