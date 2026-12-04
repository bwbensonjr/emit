#!/usr/bin/env python3
"""Derive the runnable body of the pinned SRFI 152 test program.

chibi-test.scm opens with two forms that pick its environment. The first is an import of
(scheme base) and (scheme char) minus the comparisons, plus (srfi-152). The second is a
cond-expand that chooses (chibi test) or, failing that, SRFI 64 with two shim macros.
Emit's upstream runner supplies the imports itself, in a driver that includes the suite
body after the acceptance runner, so this drops both header forms and writes the SRFI 64
branch's three forms, verbatim, in their place:

    (define-syntax test ...)       test as test-equal
    (define-syntax test-exit ...)  test-exit as test-end
    (test-begin "srfi-152 top")

Every other byte is copied from the pinned file. If the header differs from the pinned
shape, nothing is written and the split fails, so a new upstream header cannot be
absorbed silently.

usage: srfi-152-split.py PINNED-chibi-test.scm OUT.scm
"""
import sys
from pathlib import Path

USAGE = "usage: srfi-152-split.py PINNED-chibi-test.scm OUT.scm"

# The pinned header, exactly: the import, a blank line, and the cond-expand.
HEADER = """(import (except (scheme base)
                string=? string<? string>? string<=? string>=?)
        (except (scheme char)
                string-ci=? string-ci<? string-ci>? string-ci<=? string-ci>=?)
        (srfi-152))

(cond-expand
  ((library (chibi test))
   (import (chibi test)))
  ((library (srfi 64))
   (import (srfi 64))
   (define-syntax test
     (syntax-rules ()
       ((_ arg ...) (test-equal arg ...))))
   (define-syntax test-exit
     (syntax-rules ()
       ((_) (test-end))))
   (test-begin "srfi-152 top"))
  (else
   (error "no suitable test framework available")))
"""

# The SRFI 64 branch's own forms, copied from HEADER above, re-indented to top level.
BRANCH = """(define-syntax test
  (syntax-rules ()
    ((_ arg ...) (test-equal arg ...))))
(define-syntax test-exit
  (syntax-rules ()
    ((_) (test-end))))
(test-begin "srfi-152 top")
"""


def main(argv):
    if len(argv) != 3:
        print(USAGE, file=sys.stderr)
        return 2
    pinned, out = Path(argv[1]), Path(argv[2])
    text = pinned.read_text(encoding="utf-8")
    if not text.startswith(HEADER):
        print(f"srfi-152-split: {pinned} does not begin with the pinned header", file=sys.stderr)
        return 1
    # Every line of BRANCH must appear in the header's SRFI 64 branch, ignoring
    # indentation and the closing parentheses that belong to the enclosing clause, so
    # the replacement is upstream's text and not a rewrite.
    header_lines = {line.strip().rstrip(")") for line in HEADER.splitlines()}
    for line in BRANCH.splitlines():
        if line.strip().rstrip(")") not in header_lines:
            print(f"srfi-152-split: replacement line not in the pinned header: {line}",
                  file=sys.stderr)
            return 1
    body = BRANCH + text[len(HEADER):]
    out.write_text(body, encoding="utf-8")
    print(f"split {pinned} -> {out}  [header {len(HEADER)} bytes replaced, "
          f"{len(text) - len(HEADER)} bytes copied]", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
