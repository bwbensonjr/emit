#!/usr/bin/env python3
"""Heuristic audit for literal mutation: names bound to string/vector/bytevector
literals that later appear as the first operand of a mutator, and mutators whose
first operand is itself a literal."""
import re, sys, pathlib
MUT = r"(string-set!|string-fill!|string-copy!|vector-set!|vector-fill!|vector-copy!|bytevector-u8-set!|bytevector-copy!|read-bytevector!|vector-sort!|bytevector-fill!|vector-swap!|string-map!|vector-map!)"
LIT = r"(\"|'#\(|#\(|'#u8\(|#u8\(|\(quote #)"
bind = re.compile(r"[\[(]\s*(?:define\s+)?([^\s()\[\]\"';]+)\s+" + LIT)
mut_lit = re.compile(r"\(" + MUT + r"\s+" + LIT)
mut_name = re.compile(r"\(" + MUT + r"\s+([^\s()\[\]\"';]+)")
for root in sys.argv[1:]:
    paths = [pathlib.Path(root)] if pathlib.Path(root).is_file() else \
        [p for p in pathlib.Path(root).rglob("*") if p.suffix in (".scm", ".ss", ".sld", ".sls", ".sps", ".sh", ".py", ".expected", ".txt")]
    for p in paths:
        try: text = p.read_text()
        except Exception: continue
        lines = text.splitlines()
        names = {}
        for i, ln in enumerate(lines):
            code = ln.split(";")[0]
            for m in bind.finditer(code):
                names.setdefault(m.group(1), i + 1)
        for i, ln in enumerate(lines):
            code = ln.split(";")[0]
            for m in mut_lit.finditer(code):
                print(f"{p}:{i+1}: LITERAL operand: {ln.strip()[:120]}")
            for m in mut_name.finditer(code):
                n = m.group(2)
                if n in names:
                    print(f"{p}:{i+1}: name {n} (literal-bound at line {names[n]}): {ln.strip()[:120]}")
