#!/usr/bin/env python3
"""repl-rss.py: peak RSS and per-form memory growth of `emit repl` (#288).

Change repl-memory-and-streaming-file-ports, task 1.1 and design D3.

Usage:
  repl-rss.py [--emit PATH] [--env K=V ...] [--kinds def,expr] [N ...]
      One `emit repl` session per (kind, N), each a separate process, so each
      peak RSS is that session's own (os.wait4, not RUSAGE_CHILDREN).  Default
      N is 1000 2000 4000 8000.  Prints per-form growth between the smallest
      and largest N.
  repl-rss.py --regions N [--emit PATH] [--env K=V ...] [--kinds def,expr]
      Feeds N forms to a live session whose standard input stays open, waits
      for a sentinel value on its standard output, then counts the anonymous
      regions by protection (vmmap -wide on macOS, /proc/PID/smaps on Linux).
  repl-rss.py --pairs P --compare K=V [--emit PATH] [--kinds def] N
      Time per form over P alternating pairs of sessions of N forms: one
      session with the environment unchanged, one with K=V added.

Forms: kind `def` is `(define (fI x) (+ x I))`, kind `expr` is `(+ I 1)`.
Narration goes to standard error; data rows go to standard output, tab
separated, with the row type first:
  rss     KIND N WALL_S PEAK_BYTES ENV
  growth  KIND N_LO N_HI BYTES_PER_FORM ENV
  region  KIND N PROT COUNT RESIDENT_BYTES ENV
  pair    KIND N I BASE_S_PER_FORM CANDIDATE_S_PER_FORM
"""
import argparse
import os
import platform
import re
import subprocess
import sys
import time

SENTINEL = "emit-bench-ready"


def say(msg):
    if os.environ.get("EMIT_VERBOSITY", "") not in ("quiet", "q", "0"):
        print(msg, file=sys.stderr, flush=True)


def forms(kind, n):
    if kind == "def":
        return "".join(f"(define (f{i} x) (+ x {i}))\n" for i in range(n))
    if kind == "expr":
        return "".join(f"(+ {i} 1)\n" for i in range(n))
    raise SystemExit(f"repl-rss: unknown kind {kind}")


def child_env(extra):
    env = dict(os.environ)
    env.update(extra)
    return env


def env_label(extra):
    return ",".join(f"{k}={v}" for k, v in sorted(extra.items())) or "-"


def maxrss_bytes(ru):
    # ru_maxrss is bytes on macOS and kilobytes on Linux.
    return ru.ru_maxrss if platform.system() == "Darwin" else ru.ru_maxrss * 1024


def run_session(emit, kind, n, extra):
    """One session in its own process: returns (wall seconds, peak RSS bytes)."""
    src = forms(kind, n).encode()
    t0 = time.time()
    proc = subprocess.Popen([emit, "repl"], stdin=subprocess.PIPE,
                            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                            env=child_env(extra))
    proc.stdin.write(src)
    proc.stdin.close()
    _, status, ru = os.wait4(proc.pid, 0)
    wall = time.time() - t0
    proc.returncode = os.waitstatus_to_exitcode(status)
    if proc.returncode != 0:
        raise SystemExit(f"repl-rss: emit repl exited {proc.returncode} ({kind} {n})")
    return wall, maxrss_bytes(ru)


def regions_darwin(pid):
    out = subprocess.run(["vmmap", "-wide", str(pid)], capture_output=True,
                         text=True, check=True).stdout
    rows = {}
    pat = re.compile(r"^VM_ALLOCATE\s+\S+\s+\[\s*(\S+)\s+(\S+)\s+\S+\s+\S+\]\s+(\S+)/")
    for line in out.splitlines():
        m = pat.match(line)
        if m:
            prot = m.group(3)
            count, res = rows.get(prot, (0, 0))
            rows[prot] = (count + 1, res + size_bytes(m.group(2)))
    return rows


def size_bytes(s):
    units = {"K": 1024, "M": 1024 ** 2, "G": 1024 ** 3}
    if s[-1] in units:
        return int(float(s[:-1]) * units[s[-1]])
    return int(s)


def regions_linux(pid):
    rows = {}
    head = re.compile(r"^[0-9a-f]+-[0-9a-f]+\s+(\S{4})\s+\S+\s+\S+\s+(\d+)\s*(.*)$")
    prot, anon = None, False
    with open(f"/proc/{pid}/smaps") as f:
        for line in f:
            m = head.match(line)
            if m:
                prot = m.group(1)[:3]
                anon = m.group(2) == "0" and m.group(3) == ""
                if anon:
                    count, res = rows.get(prot, (0, 0))
                    rows[prot] = (count + 1, res)
            elif anon and line.startswith("Rss:"):
                count, res = rows[prot]
                rows[prot] = (count, res + int(line.split()[1]) * 1024)
    return rows


def live_regions(emit, kind, n, extra):
    proc = subprocess.Popen([emit, "repl"], stdin=subprocess.PIPE,
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
                            env=child_env(extra))
    proc.stdin.write(forms(kind, n).encode())
    proc.stdin.write(f"'{SENTINEL}\n".encode())
    proc.stdin.flush()
    for line in proc.stdout:
        if SENTINEL in line.decode(errors="replace"):
            break
    else:
        raise SystemExit("repl-rss: session ended before the sentinel")
    if platform.system() == "Darwin":
        rows = regions_darwin(proc.pid)
    else:
        rows = regions_linux(proc.pid)
    proc.stdin.close()
    proc.stdout.read()
    proc.wait()
    return rows


def parse_env(items):
    extra = {}
    for item in items or []:
        k, _, v = item.partition("=")
        extra[k] = v
    return extra


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--emit", default="build/emit")
    ap.add_argument("--env", action="append", help="K=V added to every session")
    ap.add_argument("--kinds", default="def,expr")
    ap.add_argument("--regions", type=int, metavar="N")
    ap.add_argument("--pairs", type=int, metavar="P")
    ap.add_argument("--compare", metavar="K=V")
    ap.add_argument("sizes", nargs="*", type=int)
    a = ap.parse_args()
    extra = parse_env(a.env)
    kinds = a.kinds.split(",")
    label = env_label(extra)

    if a.regions:
        for kind in kinds:
            say(f"regions {a.emit} repl <- {a.regions} {kind} forms  [{label}]")
            rows = live_regions(a.emit, kind, a.regions, extra)
            for prot, (count, res) in sorted(rows.items()):
                print(f"region\t{kind}\t{a.regions}\t{prot}\t{count}\t{res}\t{label}")
                say(f"   {prot}: {count} regions, {res / 1048576:.1f} MB resident")
        return

    if a.pairs:
        if not a.compare or len(a.sizes) != 1:
            raise SystemExit("repl-rss: --pairs needs --compare K=V and one N")
        cand = dict(extra)
        cand.update(parse_env([a.compare]))
        n = a.sizes[0]
        for kind in kinds:
            for i in range(a.pairs):
                # Alternate the order so drift does not favor either side.
                order = [("base", extra), ("cand", cand)]
                if i % 2:
                    order.reverse()
                t = {}
                for name, env in order:
                    wall, _ = run_session(a.emit, kind, n, env)
                    t[name] = wall / n
                print(f"pair\t{kind}\t{n}\t{i}\t{t['base']:.6f}\t{t['cand']:.6f}")
                say(f"pair {i}: {kind} base {t['base'] * 1e3:.3f} ms/form, "
                    f"{a.compare} {t['cand'] * 1e3:.3f} ms/form")
        return

    sizes = a.sizes or [1000, 2000, 4000, 8000]
    for kind in kinds:
        peaks = {}
        for n in sizes:
            wall, peak = run_session(a.emit, kind, n, extra)
            peaks[n] = peak
            print(f"rss\t{kind}\t{n}\t{wall:.2f}\t{peak}\t{label}", flush=True)
            say(f"run {a.emit} repl <- {n} {kind} forms  "
                f"[{wall:.2f}s, {wall / n * 1e3:.2f} ms/form, peak {peak / 1048576:.1f} MB]")
        lo, hi = min(sizes), max(sizes)
        if hi > lo:
            per = (peaks[hi] - peaks[lo]) / (hi - lo)
            print(f"growth\t{kind}\t{lo}\t{hi}\t{per:.0f}\t{label}")
            say(f"growth {kind}: {per / 1024:.1f} KB per form ({lo} -> {hi})")


if __name__ == "__main__":
    main()
