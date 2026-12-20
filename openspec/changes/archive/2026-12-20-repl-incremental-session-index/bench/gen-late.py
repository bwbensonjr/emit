# Generate a REPL session for issue #270: a group of N prior definitions, then M
# definitions each followed by `#t`, so each late definition is compiled on its own.
#
# Usage: python3 gen-late.py N M [GROUP_FILE] [--refs] [--macros K] > session.scm
#
# With GROUP_FILE, the group is written there and the session `load`s it. That is how this
# change measures: piping a multi-line group to the prompt costs time quadratic in its line
# count (#282), which would swamp the per-form figures. Without GROUP_FILE, the group is
# piped inline, as the 0.23.0 measurements did.
#
# --refs      each late definition calls g0, g1 and g2, the oldest definitions (needs N >= 3)
# --macros K  define K macros, each calling g0, after the group and before the late forms
import argparse
import os

ap = argparse.ArgumentParser()
ap.add_argument("n", type=int)
ap.add_argument("m", type=int)
ap.add_argument("group_file", nargs="?")
ap.add_argument("--refs", action="store_true")
ap.add_argument("--macros", type=int, default=0)
args = ap.parse_args()

group = []
if args.n:
    group.append("(begin")
    for i in range(args.n):
        group.append(f"  (define (g{i} x) (+ x {i}))")
    group.append(")")

print("(import (scheme base))")
if args.group_file and group:
    with open(args.group_file, "w") as f:
        f.write("\n".join(group) + "\n")
    print(f"(load \"{os.path.abspath(args.group_file)}\")")
else:
    for line in group:
        print(line)
for i in range(args.macros):
    print(f"(define-syntax m{i} (syntax-rules () ((_ x) (g0 x))))")
for i in range(args.m):
    body = f"(+ (g0 x) (g1 x) (g2 x) {i})" if args.refs else f"(+ x {i})"
    print(f"(define (f{i} x) {body})\n#t")
