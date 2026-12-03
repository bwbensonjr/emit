# Optional SRFI sources

Import these libraries explicitly; they are not part of the baked prelude and
add no global SRFI feature identifiers. Query `(library (srfi N))` for resolver
availability. Project providers can override the installed sources.

SRFI 1 0.1.3, 2 0.1.1, 8 0.1.2, 28 0.9 and 227 0.1.3 are unmodified snow-fort sources.
`upstream.sha256` pins their bytes (paths are repository-relative). Copyright
and MIT/MIT-0 notices remain in each implementation source.

SRFI 28 0.9 (basic format strings) is the unmodified snow-fort package
`lassi.io/lassi/srfi/28`:
https://snow-fort.org/s/lassi.io/lassi/srfi/28/0.9/srfi-28-0.9.tgz
Archive SHA-256: 9452791e67a806afb10efa202d458a6b2919613008e6b293e97ff8fa412900b0.
It is Scott G. Miller's reference implementation, one file, `28.sld`, pinned in
`upstream.sha256`; its copyright and MIT SPDX notice are in that file. The package
has no test program; Emit's known answers live in `test/format-strings/`.

SRFI 64 is an Emit port of Retropikzel's snow-fort 0.1.7 package:
https://snow-fort.org/s/iki.fi/retropikzel/srfi/64/0.1.7/srfi-64-0.1.7.tgz
Archive SHA-256: 85de19c0d3ef194c577241d72cfb9fa70ab979eb9f50aa6bab3e72cccc174f37.
Its MIT notices remain intact. Portable imports replace implementation/evaluator
branches, real approximate comparison uses absolute-error tolerance, and
`test-read-eval-string` explicitly raises an unsupported string-evaluation error.
Complex arithmetic is unsupported. All other runner/assertion code, including
nested includes, is retained; this is not a full SRFI 64 conformance claim.

The source repository retains the pristine package, reproducible patch,
upstream tests, per-file digests and complete acceptance details in `test/snow/`.
Installed programs do not depend on that test tree or any compiler artifacts.

SRFI 27 is an Emit adaptation of Sebastian Egner's MRG32k3a reference at commit
`a547c5508d648c61e73bebed2bcd2283fba5abaa`. It uses bounded exact arithmetic,
versioned readable state, rejection sampling, and a private host entropy operation
for explicit randomization. `27-LICENSE.txt` retains its notice. Independent
known answers, pristine references, digests, and adaptation details live under
`test/random-sources/`; the public API and replay contract are in
`docs/RANDOM.md`. Source construction is deterministic and does not consume
entropy. These sources are optional and are not cryptographic random generators.

SRFI 132 (sort libraries) is an Emit port of the reference implementation at
`https://github.com/scheme-requests-for-implementation/srfi-132`, commit
`3e94af40ac389bb9dfd020e3f47728a470d61ec3`. That's Olin Shivers' SRFI 32 code as adapted by John
Cowan and William D Clinger. No snow-fort package exists. `132-LICENSE.txt` gives the terms, and
Shivers' notice stays in each implementation file. `(srfi 132)` imports `(srfi 27)` for its
selection pivot. A `list-sort` program builds to 56,712 bytes, against 36,840 for the same
program without the import. The source repository keeps the pristine reference, the patch that
reproduces these files (`test/snow/srfi-132-emit.patch`), and acceptance details in `test/snow/`.
There are four adaptations:

- **One library.** The reference's `132.sld` defines `(srfi 132 sorting)` and `(srfi 132)` in one
  file, and Emit takes one `define-library` per file. `132.sld` is the reference's portable
  branch, including `132/*.scm`. The `(rnrs sorting)` fast path is not shipped.
- **Arity** (issue #215). `%vector-merge!` takes its last two indices as a rest list, because an
  Emit library procedure takes at most eight fixed parameters.
- **Stack depth** (issue #216). `list-merge`, the merge inside `list-stable-sort`, and both
  `*-delete-neighbor-dups` procedures loop instead of recursing once per element. They keep the
  same comparisons, results, and tail sharing.
- **An upstream bug.** The vector merge sort's power-of-two step was off by one. On descending
  input it recursed N deep and ran in quadratic time on any Scheme, so `vector-stable-sort`
  crashed on a million descending elements. The port fixes the test.

Emit has no exact rationals, so `vector-find-median` on an even-length vector of integers
returns the inexact mean, `2.5` where R7RS implementations with rationals give `5/2`.
