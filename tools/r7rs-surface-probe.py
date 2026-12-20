#!/usr/bin/env python3
"""r7rs-surface-probe -- check every R7RS-small library name against `emit run`.

Reads the export lists of R7RS-small section 7.3 from
docs/r7rs/09-standard-libraries.md and probes each name through `emit run` in a
program that imports `(scheme base)` and the library under test.  A name is:

  bound     the program compiles (a procedure or other value), or the compiler
            reports the name as a syntax keyword used as a value
  missing   the compiler reports it unbound
  no-lib    the library itself does not resolve

By default each library is probed as one batch: a program binding a list of all its
names.  The compiler stops at the first keyword or unbound name and names it; that name
is classified alone and the batch reruns without it.  `--per-name` probes every name in
its own program instead; both methods give the same classification.

Every name that is not bound must appear in the deviation file
(test/r7rs/surface-deviations.tsv) -- as `deliberate:<ref>` (Emit will not
provide it) or `scheduled:<ref>` (a change is carrying it).  The check runs in
both directions: a deviation row naming a name that is now bound is STALE and
fails too, the same rule test/r7rs/exclusions.tsv follows.

Narration goes to stderr (docs/OUTPUT.md); the per-library report goes to stdout.
Exit status: 0 when every name is bound or covered, 1 otherwise.
"""

import argparse
import concurrent.futures
import os
import re
import subprocess
import sys
import tempfile
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOC = os.path.join(REPO, "docs", "r7rs", "09-standard-libraries.md")
DEVIATIONS = os.path.join(REPO, "test", "r7rs", "surface-deviations.tsv")
# Auxiliary syntax R7RS lists but which is not an expression keyword on its own.
AUXILIARY = {"...", "_", "=>", "else"}


def level():
    v = os.environ.get("EMIT_VERBOSITY", "default")
    if v in ("quiet", "q", "0"):
        return 0
    if v in ("verbose", "v", "2"):
        return 2
    return 1


def say(msg):
    if level() >= 1:
        print(msg, file=sys.stderr)


def vsay(msg):
    if level() >= 2:
        print(msg, file=sys.stderr)


def r7rs_libraries(doc_path):
    """Map library name ("base", "cxr", "r5rs", ...) -> list of exported names.

    Each **X Library** heading is followed by prose and one or more ```scheme
    blocks; the export list is the LAST block before the next heading (the CxR
    section shows a definition example first)."""
    text = open(doc_path, encoding="utf-8").read()
    heads = list(re.finditer(r"^\*\*([A-Za-z0-9-]+) Library\*\*$", text, re.M))
    libs = {}
    for i, h in enumerate(heads):
        end = heads[i + 1].start() if i + 1 < len(heads) else len(text)
        blocks = re.findall(r"```scheme\n(.*?)```", text[h.end():end], re.S)
        if not blocks:
            continue
        names = [w for w in blocks[-1].split() if w not in AUXILIARY]
        libs[h.group(1).lower()] = names
    return libs


# Names a (scheme ...) library exports that section 7.3 does not assign to it, allowed
# as ledgered deviations (change: r7rs-small-alignment, design D11).  Every other stray
# export fails the check.
ALLOWED_EXTRA = {"base": {"display", "write"}}


def sld_exports(path):
    """The external names a hand-written or generated .sld exports: every (export ...)
    declaration, with (rename internal external) contributing its external name."""
    text = open(path, encoding="utf-8").read()
    text = re.sub(r";[^\n]*", "", text)
    names = []
    for m in re.finditer(r"\(export\b", text):
        i, depth = m.end(), 1
        while depth:
            c = text[i]
            depth += c == "("
            depth -= c == ")"
            i += 1
        body = text[m.end():i - 1]
        for r in re.finditer(r"\(rename\s+(\S+)\s+([^\s()]+)\s*\)", body):
            names.append(r.group(2))
        body = re.sub(r"\(rename\s+\S+\s+[^\s()]+\s*\)", " ", body)
        names.extend(w for w in body.replace("(", " ").replace(")", " ").split())
    return names


def stray_exports(lib_root, libs):
    """[(library, name)] for every export of lib_root/scheme/<library>.sld that R7RS-small
    does not assign to that library and that ALLOWED_EXTRA does not allow."""
    out = []
    for lib, names in sorted(libs.items()):
        path = os.path.join(lib_root, "scheme", lib + ".sld")
        if not os.path.exists(path):
            continue
        allowed = set(names) | AUXILIARY | ALLOWED_EXTRA.get(lib, set())
        out.extend((lib, n) for n in sld_exports(path) if n not in allowed)
    return out


def load_deviations(path):
    """Rows: library <TAB> name-or-* <TAB> status <TAB> note.  Returns a dict
    (library, name) -> status and the list of rows (for staleness)."""
    rows = []
    for n, line in enumerate(open(path, encoding="utf-8"), 1):
        line = line.rstrip("\n")
        if not line.strip() or line.startswith("#"):
            continue
        cols = line.split("\t")
        if len(cols) < 3:
            sys.exit(f"{path}:{n}: expected library<TAB>name<TAB>status[<TAB>note]")
        lib, name, status = cols[0], cols[1], cols[2]
        if not (status.startswith("deliberate:") or status.startswith("scheduled:")):
            sys.exit(f"{path}:{n}: status must be deliberate:<ref> or scheduled:<ref>, got {status}")
        rows.append((lib, name, status, n))
    return rows


def probe_one(emit, workdir, lib, name, idx):
    """Classify one name: 'bound', 'missing', 'no-lib', or 'error: ...'."""
    path = os.path.join(workdir, f"{lib}-{idx}.scm")
    imports = "(scheme base)" if lib == "base" else f"(scheme base) (scheme {lib})"

    def run(body):
        with open(path, "w", encoding="utf-8") as f:
            f.write(f"(import {imports})\n{body}\n")
        cmd = [emit, "run", "--manifest", os.path.join(REPO, "emit-libs.scm"),
               "--no-manifest-chain", "-L", os.path.join(REPO, "lib"), path]
        env = dict(os.environ, EMIT_CACHE=os.path.join(workdir, "cache"))
        r = subprocess.run(cmd, cwd=REPO, capture_output=True, text=True,
                           timeout=120, env=env)
        return r.returncode, r.stdout + r.stderr

    rc, out = run(f"(define %probe (list {name})) 0")
    if "unresolved import" in out:
        return "no-lib"
    if f"syntax identifier used as a value {name}" in out:
        return "bound"
    if f"unbound variable {name}" in out:
        # A keyword the expander only recognizes in operator position.
        _, out2 = run(f"(define (%probe) ({name})) 0")
        if f"unbound variable {name}" in out2 or "unresolved import" in out2:
            return "missing"
        return "bound"
    if rc == 0:
        return "bound"
    last = out.strip().splitlines()[-1] if out.strip() else f"exit {rc}"
    return "error: " + last


# The compiler stops at the first offending identifier and names it in one of these messages.
OFFENDER = re.compile(r"(?:syntax identifier used as a value|unbound variable) (\S+)")


def probe_library(emit, workdir, lib, names):
    """Classify every name of one library, as probe_one would, with far fewer compiles.

    One program binds a list of every unclassified name.  If it compiles, they are all
    bound.  If the error names one of them, that name alone goes through probe_one and the
    batch runs again without it.  Any other failure falls back to probe_one for every name
    still unclassified, so an unfamiliar message can only cost time, not a classification.
    Returns ({name: status}, compiles)."""
    path = os.path.join(workdir, f"{lib}-batch.scm")
    imports = "(scheme base)" if lib == "base" else f"(scheme base) (scheme {lib})"
    env = dict(os.environ, EMIT_CACHE=os.path.join(workdir, "cache"))
    cmd = [emit, "run", "--manifest", os.path.join(REPO, "emit-libs.scm"),
           "--no-manifest-chain", "-L", os.path.join(REPO, "lib"), path]
    results = {}
    pending = list(names)
    compiles = 0
    while pending:
        with open(path, "w", encoding="utf-8") as f:
            f.write(f"(import {imports})\n(define %probe (list {' '.join(pending)})) 0\n")
        r = subprocess.run(cmd, cwd=REPO, capture_output=True, text=True, timeout=120, env=env)
        compiles += 1
        out = r.stdout + r.stderr
        if r.returncode == 0:
            results.update((n, "bound") for n in pending)
            break
        if "unresolved import" in out:
            results.update((n, "no-lib") for n in pending)
            break
        m = OFFENDER.search(out)
        if m and m.group(1) in pending:
            name = m.group(1)
            results[name] = probe_one(emit, workdir, lib, name, names.index(name))
            compiles += 1
            pending.remove(name)
            continue
        vsay(f"   (scheme {lib}): unrecognized batch failure, probing {len(pending)} names singly")
        for name in pending:
            results[name] = probe_one(emit, workdir, lib, name, names.index(name))
            compiles += 1
        break
    return results, compiles


def main():
    ap = argparse.ArgumentParser(description="check every R7RS-small library name against emit run")
    ap.add_argument("--emit", default=os.path.join(REPO, "build", "emit"))
    ap.add_argument("--deviations", default=DEVIATIONS)
    ap.add_argument("--library", action="append",
                    help="probe only this library (repeatable), e.g. base or cxr")
    # The validation runner sets EMIT_JOBS to its per-suite child budget; standalone use keeps
    # every core.
    ap.add_argument("-j", "--jobs", type=int,
                    default=int(os.environ.get("EMIT_JOBS") or os.cpu_count() or 4))
    ap.add_argument("--per-name", action="store_true",
                    help="probe every name in its own program (the unbatched method, for "
                    "diagnosis and for checking the batched result)")
    ap.add_argument("--lib-root", default=os.path.join(REPO, "lib"),
                    help="where the (scheme ...) .sld files are read for the export check")
    ap.add_argument("--exports-only", action="store_true",
                    help="run only the stray-export check, without probing names")
    args = ap.parse_args()

    if not os.access(args.emit, os.X_OK):
        sys.exit(f"r7rs-surface-probe: no emit binary at {args.emit} (run make)")
    libs = r7rs_libraries(DOC)
    strays = stray_exports(args.lib_root, libs)
    if args.exports_only:
        for lib, name in strays:
            print(f"[FAIL] (scheme {lib}) exports {name}, which R7RS-small does not assign"
                  " to it", file=sys.stderr)
        if strays:
            say(f"r7rs-surface-probe: {len(strays)} stray export(s)")
            return 1
        say(f"r7rs-surface-probe: every (scheme ...) export is an R7RS name of its library")
        return 0
    if args.library:
        unknown = [l for l in args.library if l not in libs]
        if unknown:
            sys.exit(f"r7rs-surface-probe: unknown library: {' '.join(unknown)}")
        libs = {l: libs[l] for l in args.library}
    rows = load_deviations(args.deviations)
    covered = {}
    for lib, name, status, _ in rows:
        covered[(lib, name)] = status

    total = sum(len(v) for v in libs.values())
    method = "per name" if args.per_name else "batched by library"
    say(f"probe {os.path.relpath(DOC, REPO)} -> {len(libs)} libraries, {total} names"
        f"  [{os.path.relpath(args.emit, REPO)}, {args.jobs} jobs, {method}]")
    t0 = time.time()
    results = {}
    compiles = 0
    with tempfile.TemporaryDirectory(prefix="r7rs-probe-") as work:
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            if args.per_name:
                futs = {}
                for lib, names in libs.items():
                    for i, name in enumerate(names):
                        futs[pool.submit(probe_one, args.emit, work, lib, name, i)] = (lib, name)
                for fut in concurrent.futures.as_completed(futs):
                    results[futs[fut]] = fut.result()
                compiles = total
            else:
                futs = {pool.submit(probe_library, args.emit, work, lib, names): lib
                        for lib, names in libs.items()}
                for fut in concurrent.futures.as_completed(futs):
                    lib = futs[fut]
                    statuses, n = fut.result()
                    compiles += n
                    results.update(((lib, name), s) for name, s in statuses.items())
    vsay(f"   {compiles} emit run compiles for {total} names")

    failures = []
    used_rows = set()
    print(f"{'library':<26} {'bound':>7} {'covered':>8} {'uncovered':>10}")
    for lib, names in libs.items():
        bound = cov = unc = 0
        for name in names:
            status = results[(lib, name)]
            vsay(f"   ({'scheme ' + lib}) {name}: {status}")
            if status == "bound":
                bound += 1
                continue
            row = covered.get((lib, name)) or covered.get((lib, "*"))
            if row and not status.startswith("error"):
                cov += 1
                used_rows.add((lib, name) if (lib, name) in covered else (lib, "*"))
            else:
                unc += 1
                failures.append(f"(scheme {lib}) {name}: {status}, and no deviation row covers it")
        print(f"{'(scheme ' + lib + ')':<26} {bound:>4}/{len(names):<3} {cov:>7} {unc:>10}")

    # Staleness: a row for a probed library that covered nothing.
    for lib, name, status, n in rows:
        if lib not in libs:
            continue
        if name != "*" and name not in libs[lib]:
            failures.append(f"{os.path.relpath(args.deviations, REPO)}:{n}: (scheme {lib}) {name} is not an R7RS name of that library")
        elif (lib, name) not in used_rows:
            failures.append(f"{os.path.relpath(args.deviations, REPO)}:{n}: STALE -- (scheme {lib}) {name} [{status}] is now bound; delete the row")

    failures.extend(f"(scheme {lib}) exports {name}, which R7RS-small does not assign to it"
                    for lib, name in strays)
    secs = time.time() - t0
    if failures:
        say(f"r7rs-surface-probe: {len(failures)} problem(s)  [{secs:.0f}s]")
        for f in failures:
            print(f"[FAIL] {f}", file=sys.stderr)
        return 1
    say(f"r7rs-surface-probe: every name bound or covered  [{total} names, {compiles} compiles,"
        f" {secs:.0f}s]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
