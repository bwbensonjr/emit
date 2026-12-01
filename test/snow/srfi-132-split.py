#!/usr/bin/env python3
"""Split the pinned SRFI 132 test program into files Emit can compile.

srfi-132-test.sps defines two libraries, (local olin) and (local benchmarking), ahead of
its program, all in one file. Emit takes one define-library per library file and none in
a program, so this writes them into a library root and writes the program body as its
own file. The only text that changes is the include paths in (local olin), which are
pointed at the shipped port's implementation files so that the upstream assertions
exercise exactly what Emit installs.

The program body also holds two exact rational literals, which Emit's reader rejects
because Emit has no exact rationals: the expected median 23/2 and the benchmark constant
1/20. Each is rewritten as the division that denotes it, (/ 23 2) and (/ 1 20). That is
the same number on any Scheme with rationals, and the inexact median the sort-library
spec gives Emit. Exactly those two literals are rewritten. Any other rational literal
fails the split, so a new upstream assertion can't be changed silently. Every other
byte is copied from the pinned reference.

The program imports (scheme time) for its optional benchmarks, which run only when
(local benchmarking) sets display-benchmark-results? to true, and upstream ships it as #f.
Emit does not provide (scheme time) (issue #217), so the library root also gets a test-only stub.
Its three procedures raise an unsupported-operation error, so a benchmark that did run
would fail the suite rather than report a fake time.

Last, Olin's harness inside the program calls (vector-copy v), but the program imports
(scheme base) except vector-copy and renames it to r7rs-vector-copy, so in a strict
R7RS program the name is unbound. Larceny, the reference's host, falls back to its
global environment for unbound program variables. The split adds the one binding the
program assumes, (define vector-copy r7rs-vector-copy), directly after upstream's own
";;; These definitions avoid having to change Olin's code." comment.

usage: srfi-132-split.py PINNED.sps PORT-DIR OUT-DIR
writes OUT-DIR/root/local/olin.sld, OUT-DIR/root/local/benchmarking.sld,
OUT-DIR/root/scheme/time.sld, and OUT-DIR/body.scm
"""
import re
import sys
from pathlib import Path

USAGE = "usage: srfi-132-split.py PINNED.sps PORT-DIR OUT-DIR"
RATIONALS = {"23/2": "(/ 23 2)", "1/20": "(/ 1 20)"}
OLIN_ANCHOR = ";;; These definitions avoid having to change Olin's code.\n"
OLIN_BINDING = (";; Emit split (test/snow/srfi-132-split.py): the binding Larceny supplies\n"
                ";; from its global environment.\n"
                "(define vector-copy r7rs-vector-copy)\n")
TIME_STUB = """;;; Test-only stand-in written by test/snow/srfi-132-split.py: Emit has no (scheme time).
;;; Only the SRFI 132 test's disabled benchmarks call these.
(define-library (scheme time)
  (export current-jiffy current-second jiffies-per-second)
  (import (scheme base))
  (begin
    (define (unsupported who) (error who "unsupported: (scheme time) is a test stub"))
    (define (current-jiffy) (unsupported 'current-jiffy))
    (define (current-second) (unsupported 'current-second))
    (define (jiffies-per-second) (unsupported 'jiffies-per-second))))
"""
# A rational token: digits/digits, delimited so it isn't part of an identifier.
RATIONAL = re.compile(r"(?<![\w/.-])(\d+)/(\d+)(?![\w/.-])")


def main(argv):
    if len(argv) != 4:
        print(USAGE, file=sys.stderr)
        return 2
    sps, port, out = Path(argv[1]), Path(argv[2]).resolve(), Path(argv[3])
    text = sps.read_text()
    olin_at = text.index("(define-library (local olin)")
    bench_at = text.index("(define-library (local benchmarking)")
    body_at = text.index("(import (except (scheme base) vector-copy)")

    def library(start, end):
        # Each library ends at its last closing parenthesis before the next section.
        chunk = text[start:end]
        return chunk[: chunk.rindex(")") + 1] + "\n"

    olin = library(olin_at, bench_at)
    includes = re.findall(r'\(include "([a-z0-9-]+\.scm)"\)', olin)
    for name in includes:
        target = port / name
        if not target.is_file():
            print(f"srfi-132-split: (local olin) includes {name}, missing from {port}",
                  file=sys.stderr)
            return 1
        olin = olin.replace(f'(include "{name}")', f'(include "{target}")')
    root = out / "root" / "local"
    root.mkdir(parents=True, exist_ok=True)
    (root / "olin.sld").write_text(olin)
    (root / "benchmarking.sld").write_text(library(bench_at, body_at))
    (out / "root" / "scheme").mkdir(parents=True, exist_ok=True)
    (out / "root" / "scheme" / "time.sld").write_text(TIME_STUB)
    body = text[body_at:]
    found = sorted(m.group(0) for m in RATIONAL.finditer(body))
    if found != sorted(RATIONALS):
        print(f"srfi-132-split: rational literals {found}, expected {sorted(RATIONALS)}",
              file=sys.stderr)
        return 1
    body = RATIONAL.sub(lambda m: RATIONALS[m.group(0)], body)
    if body.count(OLIN_ANCHOR) != 1:
        print("srfi-132-split: the vector-copy anchor comment is not there exactly once",
              file=sys.stderr)
        return 1
    body = body.replace(OLIN_ANCHOR, OLIN_ANCHOR + OLIN_BINDING)
    (out / "body.scm").write_text(body)
    print(f"split {sps} -> {out} [2 libraries, {len(includes)} port includes, "
          f"{len(found)} rational literals rewritten, {len(body)} body bytes]",
          file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
