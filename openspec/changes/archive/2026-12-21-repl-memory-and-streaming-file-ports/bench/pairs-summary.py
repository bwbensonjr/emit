#!/usr/bin/env python3
"""Summarize repl-rss.py --pairs output: medians per policy and the median of per-pair ratios.

Usage: pairs-summary.py PAIRS.tsv  (the stdout of repl-rss.py --pairs P --compare K=V N)
"""
import sys, statistics, collections
rows = collections.defaultdict(list)
for line in open(sys.argv[1]):
    f = line.rstrip("\n").split("\t")
    if f[0] == "pair":
        rows[f[1]].append((float(f[4]), float(f[5])))
for kind, ps in rows.items():
    packed = [p * 1e3 for p, _ in ps]; pages = [q * 1e3 for _, q in ps]
    ratios = [p / q for p, q in ps]
    print(f"{kind}\tpacked median {statistics.median(packed):.3f} ms\tpages median {statistics.median(pages):.3f} ms\tratio median {statistics.median(ratios):.3f}\tratios {' '.join(f'{r:.3f}' for r in ratios)}")
