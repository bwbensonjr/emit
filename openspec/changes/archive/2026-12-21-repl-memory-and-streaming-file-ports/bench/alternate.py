#!/usr/bin/env python3
"""Time shell commands round-robin; reject failures and output mismatches.

Usage: alternate.py [--runs N] [--warmups W] [--stdin FILE] [--same-output] LABEL=CMD ...
Prints a Markdown table of median, minimum, and maximum wall seconds, and every raw
sample in run order, so the record keeps the samples and not only a summary.
"""
import argparse, hashlib, statistics, subprocess, sys, time

ap = argparse.ArgumentParser()
ap.add_argument("--runs", type=int, default=5)
ap.add_argument("--warmups", type=int, default=1)
ap.add_argument("--stdin")
ap.add_argument("--same-output", action="store_true")
ap.add_argument("cmds", nargs="+")
a = ap.parse_args()
cmds = [c.split("=", 1) for c in a.cmds]

def once(cmd):
    stdin = open(a.stdin, "rb") if a.stdin else subprocess.DEVNULL
    t = time.perf_counter()
    p = subprocess.run(cmd, shell=True, stdin=stdin, capture_output=True)
    dt = time.perf_counter() - t
    if p.returncode != 0:
        sys.exit(f"alternate: {cmd!r} failed ({p.returncode}): {p.stderr.decode()[-400:]}")
    return dt, hashlib.sha256(p.stdout).hexdigest()

print(f"time {len(cmds)} command(s): {a.warmups} warm-up and {a.runs} timed run(s) each, alternating",
      file=sys.stderr)
for _ in range(a.warmups):
    for _, c in cmds: once(c)
samples = {l: [] for l, _ in cmds}; digests = {}
for _ in range(a.runs):
    for l, c in cmds:
        dt, h = once(c)
        samples[l].append(dt)
        if digests.setdefault(l, h) != h:
            sys.exit(f"alternate: {l} output changed between runs")
if a.same_output and len(set(digests.values())) > 1:
    sys.exit(f"alternate: outputs differ: {digests}")
print("| command | median (s) | min | max | samples |")
print("|---|---:|---:|---:|---|")
for l, _ in cmds:
    s = samples[l]
    print(f"| {l} | {statistics.median(s):.3f} | {min(s):.3f} | {max(s):.3f} | "
          + " ".join(f"{x:.3f}" for x in s) + " |")
