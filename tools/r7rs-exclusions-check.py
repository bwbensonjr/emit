#!/usr/bin/env python3
"""r7rs-exclusions-check -- validate the reasons in test/r7rs/exclusions.tsv.

Each row is `key <TAB> reason [<TAB> note]`, and the reason must come from the
closed set the r7rs-conformance spec defines:

  deliberate:<ref>    Emit will never support it; <ref> names the issue or spec
  issue-NN            a filed defect, which must still be OPEN
  unimplemented       a known gap with no issue yet
  blocked-by:<key>    excluded only because the excluded form <key> is

A row citing an issue listed in test/r7rs/closed-issues.txt (refreshed by hand, so
the default suite needs no network access) is stale.  With --reject-unimplemented,
an `unimplemented` row is an error too: the state change r7rs-small-alignment
reaches, where every remaining exclusion is deliberate, an open issue, or blocked
by one of those.

Narration goes to stderr.  Exit 0 when every row is valid, 1 otherwise.
"""

import argparse
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLOSED = os.path.join(REPO, "test", "r7rs", "closed-issues.txt")


def read_closed(path):
    closed = set()
    if not os.path.exists(path):
        return closed
    for line in open(path, encoding="utf-8"):
        line = line.split("#", 1)[0].strip()
        if line:
            closed.add(int(line))
    return closed


def main():
    ap = argparse.ArgumentParser(description="validate R7RS suite exclusion reasons")
    ap.add_argument("manifest", nargs="?",
                    default=os.path.join(REPO, "test", "r7rs", "exclusions.tsv"))
    ap.add_argument("--closed-issues", default=CLOSED)
    ap.add_argument("--reject-unimplemented", action="store_true")
    args = ap.parse_args()

    closed = read_closed(args.closed_issues)
    rows = []
    for n, line in enumerate(open(args.manifest, encoding="utf-8"), 1):
        line = line.rstrip("\n")
        if not line.strip() or line.startswith("#"):
            continue
        cols = line.split("\t")
        rows.append((n, cols[0], cols[1] if len(cols) > 1 else ""))
    keys = {key for _, key, _ in rows}

    problems = []
    for n, key, reason in rows:
        where = f"{os.path.relpath(args.manifest, REPO)}:{n} {key}"
        m = re.fullmatch(r"issue-(\d+)", reason)
        if m:
            if int(m.group(1)) in closed:
                problems.append(f"{where}: cites #{m.group(1)}, which is closed -- retag the row")
        elif re.fullmatch(r"deliberate:\S+", reason):
            pass
        elif reason.startswith("blocked-by:"):
            target = reason[len("blocked-by:"):]
            if target not in keys:
                problems.append(f"{where}: blocked-by names {target!r}, which is not an excluded form")
        elif reason == "unimplemented":
            if args.reject_unimplemented:
                problems.append(f"{where}: `unimplemented` is no longer allowed -- file an issue (issue-NN) or decide it (deliberate:<ref>)")
        else:
            problems.append(f"{where}: reason {reason!r} is not deliberate:<ref>, issue-NN, unimplemented, or blocked-by:<key>")

    if problems:
        print(f"r7rs-exclusions-check: {len(problems)} invalid row(s) in {len(rows)}", file=sys.stderr)
        for p in problems:
            print(f"  [FAIL] {p}", file=sys.stderr)
        return 1
    if os.environ.get("EMIT_VERBOSITY", "default") not in ("quiet", "q", "0"):
        print(f"r7rs-exclusions-check: {len(rows)} reasons valid"
              f"{' (unimplemented rejected)' if args.reject_unimplemented else ''}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
