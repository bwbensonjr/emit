#!/usr/bin/env python3
"""Write the native suites' expected durations from one or more runner reports.

Usage: tools/test-durations.py [-o OUTPUT] REPORT...

Each REPORT is an `emit-native-*.json` (or any `tools/test-runner.py` report). A suite's
expected duration is its largest `seconds` across the reports given; a cancelled result
is skipped, since it did not run to the end. The output, `tools/test-durations.json` by
default, maps suite id to seconds. `tools/test-runner.py` reads it to start the longest
suites first; it changes only the order suites start in, never which run or how they end
(change: expand-registration-and-ci-scheduling, design D3).

Narration goes to stderr, as `docs/OUTPUT.md` describes; nothing is written to stdout.
"""

import argparse
import json
import os
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent.parent
QUIET = {"quiet", "q", "0"}
VERBOSE = {"verbose", "v", "2"}


def narrate(message, verbose=False):
    level = os.environ.get("EMIT_VERBOSITY", "default")
    if level in QUIET or (verbose and level not in VERBOSE):
        return
    print("durations: " + message, file=sys.stderr, flush=True)


def report_seconds(path):
    data = json.loads(path.read_text())
    results = data.get("results") if isinstance(data, dict) else None
    if not isinstance(results, list) or not results:
        raise ValueError(str(path) + ": no suite results")
    seconds = {}
    for result in results:
        if result.get("status") == "cancelled":
            continue
        value = result.get("seconds")
        if not isinstance(result.get("id"), str) or isinstance(value, bool) or \
                not isinstance(value, (int, float)) or value < 0:
            raise ValueError(str(path) + ": malformed result " + json.dumps(result)[:120])
        seconds[result["id"]] = max(value, seconds.get(result["id"], 0))
    return data.get("commit"), seconds


def main():
    parser = argparse.ArgumentParser(
        description="Write the native suites' expected durations from runner reports.")
    parser.add_argument("reports", nargs="+", type=Path)
    parser.add_argument("-o", "--output", type=Path, default=ROOT / "tools/test-durations.json")
    parser.add_argument("-q", action="store_true")
    parser.add_argument("-v", action="store_true")
    args = parser.parse_args()
    if args.q:
        os.environ["EMIT_VERBOSITY"] = "quiet"
    if args.v:
        os.environ["EMIT_VERBOSITY"] = "verbose"
    durations = {}
    commits = set()
    try:
        for path in args.reports:
            commit, seconds = report_seconds(path)
            if commit:
                commits.add(commit)
            narrate("read " + str(path) + " [" + str(len(seconds)) + " suites]", verbose=True)
            for suite, value in seconds.items():
                durations[suite] = max(value, durations.get(suite, 0))
    except (OSError, ValueError) as error:
        print("durations: " + str(error), file=sys.stderr)
        return 1
    data = {"schema": 1, "commits": sorted(commits),
            "seconds": {suite: durations[suite] for suite in sorted(durations)}}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(data, indent=2) + "\n")
    longest = max(durations, key=lambda suite: (durations[suite], suite))
    narrate("write " + str(len(args.reports)) + " report(s) -> " + str(args.output) + " [" +
            str(len(durations)) + " suites, longest " + longest + " " +
            str(durations[longest]) + "s]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
