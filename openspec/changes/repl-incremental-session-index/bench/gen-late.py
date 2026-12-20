# Generate a REPL session for issue #270: a group of N prior definitions, then M
# definitions each followed by `#t`, so each late definition is compiled on its own.
#
# Usage: python3 gen-late.py N M [GROUP_FILE] > session.scm
#
# With GROUP_FILE, the group is written there and the session `load`s it. That is how this
# change measures: piping a multi-line group to the prompt costs time quadratic in its line
# count (#282), which would swamp the per-form figures. Without GROUP_FILE, the group is
# piped inline, as the 0.23.0 measurements did.
import os
import sys

n, m = int(sys.argv[1]), int(sys.argv[2])
group_file = sys.argv[3] if len(sys.argv) > 3 else None

group = []
if n:
    group.append("(begin")
    for i in range(n):
        group.append(f"  (define (g{i} x) (+ x {i}))")
    group.append(")")

print("(import (scheme base))")
if group_file and group:
    with open(group_file, "w") as f:
        f.write("\n".join(group) + "\n")
    print(f"(load \"{os.path.abspath(group_file)}\")")
else:
    for line in group:
        print(line)
for i in range(m):
    print(f"(define (f{i} x) (+ x {i}))\n#t")
