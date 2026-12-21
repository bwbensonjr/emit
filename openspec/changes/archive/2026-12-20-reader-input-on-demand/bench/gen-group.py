#!/usr/bin/env python3
"""Write issue #282's reproduction: a `begin` of N one-line definitions.

Usage: gen-group.py N [--nonascii] > FILE

The file imports (scheme base), then holds one top-level `begin` whose body is N
one-line procedure definitions, so the whole group is one form of N + 2 lines.
--nonascii puts a comment holding a multi-byte character on the form's first line,
which is the case that would make per-view codepoint indexes quadratic (design D3).
"""
import sys


def main():
    args = sys.argv[1:]
    if not args:
        sys.stderr.write("usage: gen-group.py N [--nonascii]\n")
        sys.exit(2)
    n = int(args[0])
    nonascii = "--nonascii" in args[1:]
    print("(import (scheme base))")
    print("(begin ; caf\u00e9" if nonascii else "(begin")
    for i in range(n):
        print(f"  (define (g{i} x) (+ x {i}))")
    print(")")


if __name__ == "__main__":
    main()
