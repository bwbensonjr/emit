#!/usr/bin/env python3
"""gen-fixtures.py KIND BYTES > FILE: deterministic file-port fixtures (task 1.2).

  lines      100-byte lines (99 'x' and a line feed); 256 MiB gives 2,684,354 lines
  multibyte  lines and datums with 1- to 4-byte UTF-8 characters throughout
  bytes      seeded arbitrary bytes, including sequences that are not valid UTF-8
"""
import random
import sys

kind, size = sys.argv[1], int(sys.argv[2])
out = sys.stdout.buffer
if kind == "lines":
    line = b"x" * 99 + b"\n"
    out.write(line * (size // 100))
elif kind == "multibyte":
    rng = random.Random(289)
    chars = ["a", "z", "(", ")", " ", "\u00e9", "\u03bb", "\u20ac", "\u4e2d", "\U0001f600", "\U00010348"]
    written = 0
    while written < size:
        word = "".join(rng.choice(chars[5:]) + rng.choice(chars[:2]) for _ in range(rng.randint(1, 12)))
        line = f'(datum "{word}" {rng.randint(0, 999)} {word}x)\n'.encode()
        out.write(line)
        written += len(line)
elif kind == "bytes":
    rng = random.Random(289)
    out.write(rng.randbytes(size))
else:
    raise SystemExit(f"gen-fixtures: unknown kind {kind}")
