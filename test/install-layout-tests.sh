#!/usr/bin/env bash
# install-layout-tests.sh -- guard that an INSTALLED emit is a complete product:
# it resolves its libraries (change: manifest-search-path, GitHub issue #35) AND its
# support files, so every command works from an install (change:
# installed-emit-completeness, issues #36 and #44), including a project manifest
# selected explicitly from another working directory (issue #114).
#
# Before hybrid resolution, a non-baked library was reachable only through a manifest,
# and that manifest was looked up as the bare relative string "emit-libs.scm" --
# i.e. against the CURRENT DIRECTORY.  An installed `emit` therefore lost every
# non-baked library the moment the user left the source tree: emit run could not
# (import (scheme inexact)), and emit repl lost (scheme base) itself, leaving a
# session with primitives only.
#
# Two commands stayed outside that guarantee, and both are reachable from one ordinary
# PROJECT directory -- a directory with its own emit-libs.scm, which a project must
# have to declare its own program:
#
#   #36  emit build found tools/llvm-env.sh and src/runtime/runtime.c by stripping
#        "/emit" and "/build" off its own path, an assumption that it sits in a
#        checkout, so the one path that produces the project's first-class deliverable
#        was the one path that did not work when installed.
#   #44  the manifest lookup stopped at the first candidate that EXISTS, so a project's
#        own ./emit-libs.scm HID the installed one and the project silently lost every
#        shipped library it did not name itself.
#
# This suite installs into a temp prefix and drives the installed binary from an
# UNRELATED working directory, which is the only way to exercise the lookup's
# executable-relative and install-prefix candidates at all.  It also pins the two
# properties that make the lookup safe rather than merely working: a symlinked
# launcher resolves to the real binary's prefix, and an in-repo invocation still
# prefers the repo's own ./emit-libs.scm and its own support files over anything
# installed.
#
# CHEZ-FREE: builds nothing but the default `make` target.
# Run from the repo root: test/install-layout-tests.sh
set -u
cd "$(dirname "$0")/.."
. tools/log.sh

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
REPO="$PWD"
manifest_libraries="$(awk 'index($0, "((library ") == 1 || index($0, "  (library ") == 1 { n++ } END { print n + 0 }' emit-libs.scm)"
stdlib_groups=$((manifest_libraries - 2))
stdlib_stamps=$((stdlib_groups * 2))
# All installation caches stay private; most layout fixtures defer warming.
export EMIT_CACHE="$TMP/install-cache" WARM_STDLIB=0
PREFIX="$TMP/prefix"
EMIT="$PREFIX/bin/emit"
pass=0; fail=0

ok  () { echo "  [OK  ] $1"; pass=$((pass+1)); }
bad () { echo "  [FAIL] $1"; fail=$((fail+1)); }

# --- install into a staging prefix --------------------------------------------
# Start with the checkout's existing build. PREFIX is part of native-config, so this
# one install must rebuild emit.o and relink before copying the binary whose fallback
# is the new prefix.
if ! make install PREFIX="$PREFIX" WARM_STDLIB=1 >"$TMP/install.log" 2>&1; then
  echo "  [FAIL] make install"; sed 's/^/         /' "$TMP/install.log"; exit 1
fi
if grep -q -- '-c src/emit.cpp -o build/emit.o' "$TMP/install.log" \
   && grep -q -- 'build/emit.o build/runtime-host.o' "$TMP/install.log"; then
  ok "changing PREFIX recompiles emit.o and relinks before installation"
else
  bad "changing PREFIX did not rebuild the prefix-sensitive native binary"
  sed 's/^/         /' "$TMP/install.log"
fi

# The binary narrates paths it derived from its OWN resolved real path, so on a
# platform where the temp dir is a symlink (/var -> /private/var on macOS) those lines
# carry the resolved prefix, not $PREFIX.  Match against this one.
RPREFIX="$(cd "$PREFIX" && pwd -P)"

# Installation prepares the SHARED library cache under the prefix, never a user's cache
# (change: prebuilt-shared-stdlib-cache).  EMIT_CACHE names a private user cache that must
# still be absent after it.
SHARED="$RPREFIX/share/emit/library-cache"
# make names the destination by its PREFIX spelling; the binary resolves the manifest's real path.
if grep -Fq "compile stdlib $RPREFIX/share/emit/emit-libs.scm -> $PREFIX/share/emit/library-cache (shared)" \
     "$TMP/install.log" \
   && grep -Fq "native 0 reused/$stdlib_groups generated" "$TMP/install.log" \
   && grep -Fq "install shared library cache -> $PREFIX/share/emit/library-cache" "$TMP/install.log" \
   && [ ! -e "$EMIT_CACHE" ]; then
  ok "install prepares the shared library cache and writes no user cache"
else bad "install shared preparation"; cat "$TMP/install.log"; fi
"$EMIT" doctor >"$TMP/doctor-shared.out" 2>/dev/null
grep -Fqx "shared cache: $SHARED [installation; $stdlib_stamps entries, matches this executable]" \
    "$TMP/doctor-shared.out" \
  && ok "the installed doctor reports a matching shared cache" \
  || { bad "installed doctor shared cache"; grep cache "$TMP/doctor-shared.out"; }
EMIT_VERBOSITY=verbose "$EMIT" build --stdlib >"$TMP/warmed.out" 2>"$TMP/warmed.err"
grep -Fq "portable $stdlib_groups reused/0 generated ($stdlib_groups shared), native $stdlib_groups reused/0 generated ($stdlib_groups shared)" \
    "$TMP/warmed.err" \
  && [ -z "$(find "$EMIT_CACHE" -name 'baked-*' -o -name 'unit-*' -o -name 'native-*' 2>/dev/null)" ] \
  && ok "installed user preparation reuses every shared entry" || bad "installed preparation reuse"
make install PREFIX="$PREFIX" WARM_STDLIB=1 >"$TMP/install-warm2.log" 2>&1
grep -Fq "portable 0 reused/$stdlib_groups generated" "$TMP/install-warm2.log" \
  && [ "$(ls "$SHARED" | grep -c '\.stamp$')" = "$stdlib_stamps" ] \
  && [ -z "$(ls "$PREFIX/share/emit" | grep '^library-cache\.')" ] \
  && ok "repeated installation rebuilds one executable's shared cache" \
  || bad "repeated install preparation"
if EMIT_DUMP_LEVEL=3 make install PREFIX="$PREFIX" WARM_STDLIB=1 \
     >"$TMP/install-warm-failure.log" 2>&1 \
   && grep -q 'library preparation failed; retry emit build --stdlib --shared' \
     "$TMP/install-warm-failure.log" \
   && [ "$(ls "$SHARED" | grep -c '\.stamp$')" = "$stdlib_stamps" ]; then
  ok "failed automatic preparation keeps the install and the previous shared cache"
else bad "automatic preparation failure handling"; cat "$TMP/install-warm-failure.log"; fi

make install PREFIX="$PREFIX" WARM_STDLIB=0 >"$TMP/install-deferred.log" 2>&1
grep -q 'defer library preparation (WARM_STDLIB=0)' "$TMP/install-deferred.log" \
  && ok "explicit opt-out explains deferred preparation" || bad "preparation opt-out"
EMIT_CACHE="$TMP/stage-cache" make install PREFIX="$PREFIX" DESTDIR="$TMP/stage" \
  WARM_STDLIB=1 >"$TMP/install-staged.log" 2>&1
if grep -q 'defer library preparation (DESTDIR staging)' "$TMP/install-staged.log" \
   && [ ! -e "$TMP/stage-cache" ] && [ ! -e "$TMP/stage$PREFIX/share/emit/library-cache" ]; then
  ok "staging neither executes preparation nor writes any cache"
else bad "staged preparation deferral"; fi
# A privileged install prepares the shared cache like any other: only the identity probe is
# simulated, so no privilege change or root writes occur.
mkdir -p "$TMP/root-probe"
printf '#!/bin/sh\nprintf "0\\n"\n' >"$TMP/root-probe/id"
chmod +x "$TMP/root-probe/id"
PATH="$TMP/root-probe:$PATH" EMIT_CACHE="$TMP/root-cache" \
  make install PREFIX="$PREFIX" WARM_STDLIB=1 >"$TMP/install-root.log" 2>&1
if grep -Fq "install shared library cache -> $PREFIX/share/emit/library-cache" "$TMP/install-root.log" \
   && [ ! -e "$TMP/root-cache" ]; then
  ok "a privileged install prepares the shared cache and no user's cache"
else bad "privileged shared preparation"; cat "$TMP/install-root.log"; fi

echo "installed layout"
# The support files land at their REPO-RELATIVE SUBPATHS under share/emit, the same
# mirroring rule the lib/ sources follow, so one lookup in the binary serves both the
# checkout and the installed layout.  log.sh is here because llvm-env.sh SOURCES it:
# shipping the script alone installs one that fails on its first line.
for f in bin/emit share/emit/emit-libs.scm share/emit/lib/scheme/base.sld \
         share/emit/lib/emit/filesystem.sld \
         share/emit/lib/emit/process.sld share/emit/lib/emit/pkg.sld \
         share/emit/tools/pkg.scm \
         share/emit/lib/scheme/inexact.sld \
         share/emit/lib/scheme/case-lambda.sld share/emit/lib/scheme/char.sld \
         share/emit/lib/scheme/char-data.scm share/emit/lib/scheme/char-category.scm \
         share/emit/lib/scheme/lazy.sld share/emit/lib/scheme/eval.sld \
         share/emit/lib/scheme/repl.sld share/emit/lib/scheme/r5rs.sld \
         share/emit/lib/scheme/process-context.sld share/emit/lib/scheme/write.sld \
         share/emit/tools/llvm-env.sh share/emit/tools/log.sh \
         share/emit/src/runtime/runtime.c; do
  [ -f "$PREFIX/$f" ] && ok "installed $f" || bad "missing $f"
done
[ -x "$PREFIX/share/emit/tools/llvm-env.sh" ] \
  && ok "the installed llvm-env.sh is executable" \
  || bad "$PREFIX/share/emit/tools/llvm-env.sh is not executable"

# Put only the executable in an unrelated tree. Its executable-relative support root is
# intentionally absent, so resolving a shipped library proves this binary baked the new PREFIX.
mkdir -p "$TMP/detached/bin" "$TMP/detached-cwd"
cp "$EMIT" "$TMP/detached/bin/emit"
detached_got="$(cd "$TMP/detached-cwd" \
  && printf '(import (scheme inexact)) (display (+ 19 23))\n' \
     | EMIT_VERBOSITY=verbose "$TMP/detached/bin/emit" run 2>"$TMP/detached.err")"
if [ "$detached_got" = 42 ] \
   && grep -q "resolve manifest -> $PREFIX/share/emit/emit-libs.scm" "$TMP/detached.err"; then
  ok "a detached installed binary resolves the newly compiled-in PREFIX => $detached_got"
else
  bad "the detached binary did not resolve its compiled-in PREFIX => [$detached_got]"
  sed 's/^/         /' "$TMP/detached.err"
fi

# A second install over the same prefix must succeed, leave the same tree, and perform no native
# compile or link command because its sources and effective configuration are unchanged.
before="$(find "$PREFIX" -type f | sort)"
if make install PREFIX="$PREFIX" >"$TMP/install2.log" 2>&1; then
  [ "$before" = "$(find "$PREFIX" -type f | sort)" ] \
    && ok "install is idempotent" || bad "second install changed the tree"
  if ! grep -Eq -- '-c src/|build/emit\.o build/runtime-host\.o' "$TMP/install2.log"; then
    ok "a repeated install does not compile or relink"
  else
    bad "a repeated install rebuilt native outputs"
    sed 's/^/         /' "$TMP/install2.log"
  fi
else bad "second install failed"; fi

# The installed tree must not point back into the source tree it was built from --
# otherwise the install stops working the moment the checkout is removed.
if grep -q "$REPO" "$PREFIX/share/emit/emit-libs.scm"; then
  bad "the installed manifest names a path inside the source tree"
else ok "the installed manifest does not depend on the build tree"; fi

# Changing only DESTDIR stages the same prefix elsewhere without changing native-config or the
# prefix the binary was built to look in (a packager's split).
STAGE="$TMP/stage"
STAGED_PREFIX="$STAGE$PREFIX"
if make install PREFIX="$PREFIX" DESTDIR="$STAGE" >"$TMP/install3.log" 2>&1; then
  [ -f "$STAGED_PREFIX/bin/emit" ] && [ -f "$STAGED_PREFIX/share/emit/emit-libs.scm" ] \
    && [ -f "$STAGED_PREFIX/share/emit/lib/scheme/base.sld" ] \
    && [ -f "$STAGED_PREFIX/share/emit/tools/llvm-env.sh" ] \
    && [ -f "$STAGED_PREFIX/share/emit/src/runtime/runtime.c" ] \
    && ok "DESTDIR stages <destdir><prefix>/{bin,share/emit}" \
    || { bad "DESTDIR layout wrong"; find "$STAGE" -type f | sed 's/^/         /'; }
  if ! grep -Eq -- '-c src/|build/emit\.o build/runtime-host\.o' "$TMP/install3.log"; then
    ok "changing only DESTDIR does not compile or relink"
  else
    bad "changing only DESTDIR rebuilt native outputs"
    sed 's/^/         /' "$TMP/install3.log"
  fi
else bad "make install with DESTDIR failed"; fi

# The target narrates what it installs, and says nothing at all when quiet.
grep -q 'install .*-> .*bin/emit' "$TMP/install.log" \
  && ok "install narrates its actions" \
  || { bad "install narration missing"; sed 's/^/         /' "$TMP/install.log"; }
grep -q 'install .* support file(s) ->' "$TMP/install.log" \
  && ok "install narrates the support files it ships" \
  || { bad "support-file narration missing"; sed 's/^/         /' "$TMP/install.log"; }
qout="$(EMIT_VERBOSITY=quiet make install PREFIX="$PREFIX" 2>&1)"
[ -z "$qout" ] && ok "install is silent at EMIT_VERBOSITY=quiet" \
               || { bad "install printed at quiet"; printf '%s\n' "$qout" | sed 's/^/         /'; }

# --- the defect itself: a non-baked library from an unrelated directory --------
echo
echo "installed emit, run from an unrelated directory"
cd "$TMP"                                  # nothing here: no emit-libs.scm, no lib/

got="$(echo '(import (scheme inexact)) (display (sqrt 2.0))' \
        | EMIT_VERBOSITY=quiet "$EMIT" run 2>"$TMP/e1")"
want="$(cd "$REPO" && echo '(import (scheme inexact)) (display (sqrt 2.0))' \
        | EMIT_VERBOSITY=quiet build/emit run 2>/dev/null)"
[ -n "$want" ] && [ "$got" = "$want" ] \
  && ok "(scheme inexact) resolves; value matches the in-repo run => $got" \
  || { bad "(scheme inexact) from an unrelated cwd => [$got] (in-repo: [$want])"
       sed 's/^/         /' "$TMP/e1"; }

# The conventional installed hierarchy is independently sufficient. Removing the
# compatibility manifest must not remove a conventionally placed shipped library.
INST_MAN="$PREFIX/share/emit/emit-libs.scm"
mv "$INST_MAN" "$TMP/installed-manifest.saved"
root_got="$(echo '(import (scheme inexact)) (display (sqrt 2.0))' \
  | EMIT_VERBOSITY=quiet "$EMIT" run 2>"$TMP/e1root")"
mv "$TMP/installed-manifest.saved" "$INST_MAN"
if [ "$root_got" = "$want" ]; then
  ok "installed conventional root works without the compatibility manifest"
else
  bad "installed root without manifest => [$root_got]"; sed 's/^/         /' "$TMP/e1root"
fi

# the REPL lost (scheme base) entirely before this change (it resolves the
# auto-import through the manifest rather than from the baked prelude).
rval="$(printf '(map (lambda (x) (* x x)) (list 1 2 3))\n' \
         | EMIT_VERBOSITY=quiet "$EMIT" repl 2>/dev/null | awk 'NF{v=$0}END{print v}')"
[ "$rval" = "(1 4 9)" ] \
  && ok "REPL auto-imports (scheme base) when installed => $rval" \
  || bad "REPL (scheme base) when installed => [$rval] (expected (1 4 9))"

# An installed session does not depend on the INSTALLED MANIFEST naming the standard
# library either: point EMIT_MANIFEST at a manifest that names no baked member (what a
# user's own project manifest looks like) and the session must still have (scheme base),
# because every compiler host registers the baked set before it reads the manifest
# (change: baked-set-on-every-door).
echo '((library (irrelevant) (source "nowhere.sld")))' > "$TMP/user-libs.scm"
uval="$(printf '(map (lambda (x) (* x x)) (list 1 2 3))\n' \
         | EMIT_VERBOSITY=quiet EMIT_MANIFEST="$TMP/user-libs.scm" "$EMIT" repl 2>/dev/null \
         | awk 'NF{v=$0}END{print v}')"
[ "$uval" = "(1 4 9)" ] \
  && ok "installed REPL has (scheme base) with a manifest that omits it => $uval" \
  || bad "installed REPL with a baked-free manifest => [$uval] (expected (1 4 9))"

# A baked-only program needs no manifest at all -- unchanged by this work.  (The run
# path prints the program's final value, so this is the value itself, not a display.)
bval="$(echo '(+ 1 2)' | EMIT_VERBOSITY=quiet "$EMIT" run 2>/dev/null)"
[ "$bval" = "3" ] && ok "a baked-only program still needs no manifest => $bval" \
                  || bad "baked-only program => [$bval]"

# The three RELOCATED standard libraries (change: scheme-base-partition, issue #33) are on
# disk, so they are reachable from an installed `emit` only if the install ships them and
# the manifest lookup finds them.  Before that change these names were baked into the
# binary, so this is new install surface, not a restatement of the (scheme inexact) case:
# a bad install would now cost part of R7RS-small rather than one optional library.
for probe in \
  "(scheme cxr)|(import (scheme cxr)) (caddr (quote (1 2 3)))|3" \
  "(scheme read)|(import (scheme read)) (read (open-input-string \"(a b)\"))|(a b)" \
  "(scheme file)|(import (scheme file)) (port? (open-input-file \"$TMP/probe.txt\"))|#t"
do
  # pwant/pgot, not want/got: the (scheme inexact) `want` above is reused by the
  # symlinked-launcher check further down, and shadowing it here made that check compare
  # against this loop's last value instead.
  lib="${probe%%|*}"; rest="${probe#*|}"; prog="${rest%%|*}"; pwant="${rest##*|}"
  printf 'probe\n' > "$TMP/probe.txt"
  pgot="$(printf '%s\n' "$prog" | EMIT_VERBOSITY=quiet "$EMIT" run 2>"$TMP/eprobe")"
  [ "$pgot" = "$pwant" ] \
    && ok "$lib resolves from an unrelated cwd => $pgot" \
    || { bad "$lib from an unrelated cwd => [$pgot] (expected [$pwant])"
         sed 's/^/         /' "$TMP/eprobe"; }
done

# Pitch prerequisite libraries are ordinary installed members too.  The character
# include is especially important: char.sld resolves beside it after installation.
for probe in \
  "(scheme case-lambda)|(import (scheme case-lambda)) ((case-lambda (() 7)))|7" \
  "(scheme char)|(import (scheme char) (emit char)) (list (string-foldcase \"Straße\") (char-general-category #\\x2003))|(\"strasse\" Zs)" \
  "(scheme process-context)|(import (scheme process-context)) (car (command-line))|\"-\"" \
  "(scheme write)|(import (scheme base) (scheme write)) (let ((p (open-output-string))) (write-shared (list 1 2) p) (get-output-string p))|\"(1 2)\"" \
  "(emit filesystem)|(import (emit filesystem)) (list (file-directory? \".\") (file-symbolic-link? \".\"))|(#t #f)" \
  "(emit process)|(import (emit process)) (run-program \"true\" (quote ()))|0"
do
  lib="${probe%%|*}"; rest="${probe#*|}"; prog="${rest%%|*}"; pwant="${rest##*|}"
  pgot="$(printf '%s\n' "$prog" | EMIT_VERBOSITY=quiet "$EMIT" run 2>"$TMP/eprobe")"
  [ "$pgot" = "$pwant" ] \
    && ok "$lib resolves from the installed ordinary-library set => $pgot" \
    || { bad "$lib installed probe => [$pgot] (expected [$pwant])"
         sed 's/^/         /' "$TMP/eprobe"; }
done

# The substrate installs too -- not for a user to import, but because base.sld imports it
# and the REPL resolves (scheme base) through the manifest (see issue #39).  The REPL
# check above already proves it resolves; this asserts the file is actually shipped, since
# a missing one fails only on the REPL and only at startup.
[ -f "$PREFIX/share/emit/lib/emit/internal.sld" ] \
  && ok "the internal substrate is installed beside the standard libraries" \
  || bad "$PREFIX/share/emit/lib/emit/internal.sld is missing from the install"

# --- a PROJECT directory: the shape both #36 and #44 are reachable from ---------
# Everything above runs from a directory with no emit-libs.scm at all.  A real project
# has one -- it must, to declare its own program -- and that is exactly what used to
# hide the installed manifest (#44) and what makes emit build the path a project
# reaches for (#36).  So: one directory, one program, one manifest naming only that
# program, and NOTHING in the environment.
echo
echo "a project directory with its own manifest"
PROJ="$TMP/proj"
mkdir -p "$PROJ"
cd "$PROJ"
cat > emit-libs.scm <<'EOF'
((program hello (source "hello.scm") (output "hello"))
 (program context (source "context.scm") (output "context"))
 (program filesystem (source "filesystem.scm") (output "filesystem"))
 (program outside (source "outside.scm") (output "build/outside"))
 (program hermetic (source "hermetic.scm") (output "build/hermetic")))
EOF
cat > hello.scm <<'EOF'
(import (scheme inexact))
(display (sqrt 2.0))
EOF
cat > context.scm <<'EOF'
(import (scheme base) (scheme process-context))
(write (cdr (command-line)))
EOF
cat > filesystem.scm <<'EOF'
(import (scheme base) (scheme file) (emit filesystem))
(let ((listed (directory-list "fs-dir")))
  (let ((result
          (list (null? listed)
                (file-directory? "fs-dir")
                (file-directory? "fs-link")
                (file-symbolic-link? "fs-link")
                (eq? (replace-file "fs-new.tmp" "fs-target.scm") (if #f #f)))))
    (display result)))
EOF
cat > outside.scm <<'EOF'
(import (scheme base) (scheme file) (scheme process-context))
(write (list (file-exists? "hello.scm") (cdr (command-line))))
EOF
cat > hermetic.scm <<'EOF'
(display 17)
EOF
mkdir -p fs-dir
ln -s fs-dir fs-link
printf 'new\n' > fs-new.tmp
printf 'old\n' > fs-target.scm

# #36: emit build needs tools/llvm-env.sh + src/runtime/runtime.c, neither of which
# is a library.  `env -u` strips the toolchain so discovery has to work on its own --
# through the INSTALLED llvm-env.sh, or failing that this binary's build-time defaults.
if env -u CC -u GC_INC -u GC_LIB -u EMIT_GC_INC -u EMIT_GC_LIB \
     "$EMIT" build hello >"$TMP/build.log" 2>&1; then
  if [ -x "$PROJ/hello" ]; then
    bgot="$("$PROJ/hello" 2>/dev/null)"
    case "$bgot" in
      1.4142135623730951*) ok "emit build from an install delivers a runnable exe => $bgot" ;;
      *)                   bad "the delivered exe printed [$bgot]" ;;
    esac
  else bad "emit build reported success but wrote no executable"; fi
else
  bad "emit build from an install failed"; sed 's/^/         /' "$TMP/build.log"
fi

if EMIT_VERBOSITY=quiet "$EMIT" build context >"$TMP/context-build.log" 2>&1; then
  context_got="$("$PROJ/context" --check '' 2>"$TMP/context.err")"
  [ "$context_got" = '("--check" "")' ] \
    && ok "installed emit AOT-builds (scheme process-context) with actual arguments" \
    || { bad "installed process-context executable => [$context_got]";
         sed 's/^/         /' "$TMP/context.err"; }
else
  bad "installed emit could not AOT-build (scheme process-context)"
  sed 's/^/         /' "$TMP/context-build.log"
fi

if EMIT_VERBOSITY=quiet "$EMIT" build filesystem >"$TMP/filesystem-build.log" 2>&1; then
  filesystem_got="$("$PROJ/filesystem" 2>"$TMP/filesystem.err")"
  if [ "$filesystem_got" = '(#t #t #t #t #t)' ] \
     && [ ! -e "$PROJ/fs-new.tmp" ] \
     && [ "$(sed -n '1p' "$PROJ/fs-target.scm")" = new ]; then
    ok "installed emit AOT-builds filesystem listing, links, and replacement"
  else
    bad "installed filesystem executable => [$filesystem_got]"
    sed 's/^/         /' "$TMP/filesystem.err"
  fi
else
  bad "installed emit could not AOT-build (emit filesystem)"
  sed 's/^/         /' "$TMP/filesystem-build.log"
fi

# #44: the same program's (import (scheme inexact)) must resolve THROUGH THE CHAIN --
# the project manifest names no library at all, so this only works if the searched
# candidates extend rather than replace one another.
cgot="$(EMIT_VERBOSITY=quiet "$EMIT" run hello.scm 2>"$TMP/e4")"
[ "$cgot" = "$want" ] \
  && ok "a project manifest keeps the shipped libraries => $cgot" \
  || { bad "chained (scheme inexact) => [$cgot] (expected [$want])"
       sed 's/^/         /' "$TMP/e4"; }

# The project's manifest names no path into the prefix -- that is the whole point:
# a Cellar directory moves on every upgrade.
grep -q "$PREFIX" emit-libs.scm \
  && bad "the project manifest names the install prefix" \
  || ok "the project manifest needs no path into the install prefix"

# Verbose execution narrates the chain and selected provider.
EMIT_VERBOSITY=verbose "$EMIT" run hello.scm >/dev/null 2>"$TMP/e5"
if grep -q 'resolve manifest -> emit-libs.scm' "$TMP/e5" \
   && grep -q "resolve manifest -> $RPREFIX/share/emit/emit-libs.scm  \[chained\]" "$TMP/e5" \
   && grep -q "resolve library (scheme inexact).*\[manifest $RPREFIX/share/emit/emit-libs.scm\]" "$TMP/e5"; then
  ok "the chain and the supplying manifest are narrated"
else
  bad "chain narration"; sed 's/^/         /' "$TMP/e5"
fi
qout="$(EMIT_VERBOSITY=quiet "$EMIT" run hello.scm 2>&1 >/dev/null)"
[ -z "$qout" ] && ok "chain narration is absent at EMIT_VERBOSITY=quiet" \
               || { bad "chain narration at quiet"; printf '%s\n' "$qout" | sed 's/^/         /'; }

# --- chaining: precedence, non-extension, and what does NOT chain ---------------
echo
echo "manifest chaining"

# A conventional project root also outranks the installed tier.
mkdir -p "$PROJ/lib/scheme"
cat > "$PROJ/lib/scheme/cxr.sld" <<'EOF'
(define-library (scheme cxr)
  (import (scheme base))
  (export caddr)
  (begin (define (caddr x) (quote conventional-override))))
EOF
cat > "$PROJ/cxr.scm" <<'EOF'
(import (scheme cxr))
(display (caddr (list 1 2 3)))
EOF
cgot="$(EMIT_VERBOSITY=quiet "$EMIT" run --manifest "$PROJ/emit-libs.scm" \
          "$PROJ/cxr.scm" 2>"$TMP/e6root")"
if [ "$cgot" = "conventional-override" ]; then
  ok "a conventional project library overrides the installed library"
else
  bad "conventional project override => [$cgot]"; sed 's/^/         /' "$TMP/e6root"
fi
rm -f "$PROJ/lib/scheme/cxr.sld"

# A project entry of the same name as a shipped library WINS -- the one part of the old
# first-match-wins behaviour worth keeping, and the way a project overrides a library.
# Its relative (source ...) resolves against the PROJECT's manifest directory, which is
# what makes "each entry against its own manifest" observable.
mkdir -p "$PROJ/mylib"
cat > "$PROJ/mylib/cxr.sld" <<'EOF'
(define-library (scheme cxr)
  (import (scheme base))
  (export caddr)
  (begin (define (caddr x) (quote overridden))))
EOF
cat > "$PROJ/cxr.scm" <<'EOF'
(import (scheme cxr))
(display (caddr (list 1 2 3)))
EOF
cat > "$PROJ/emit-libs.scm" <<'EOF'
((library (scheme cxr) (source "mylib/cxr.sld"))
 (program hello (source "hello.scm") (output "hello")))
EOF
ogot="$(EMIT_VERBOSITY=quiet "$EMIT" run --manifest "$PROJ/emit-libs.scm" \
          "$PROJ/cxr.scm" 2>"$TMP/e6")"
case "$ogot" in
  overridden*) ok "a project entry overrides a shipped library of the same name => $ogot" ;;
  *) bad "override => [$ogot] (expected overridden...)"; sed 's/^/         /' "$TMP/e6" ;;
esac
cat > "$PROJ/emit-libs.scm" <<'EOF'
((program hello (source "hello.scm") (output "hello"))
 (program context (source "context.scm") (output "context"))
 (program filesystem (source "filesystem.scm") (output "filesystem"))
 (program outside (source "outside.scm") (output "build/outside"))
 (program hermetic (source "hermetic.scm") (output "build/hermetic")))
EOF

# #114: EXPLICIT project selection and manifest chaining are separate choices.  Name
# the project from a THIRD directory that has its own hostile manifest: the explicit
# file must be first, the caller's ./emit-libs.scm must be skipped, and the installed
# manifest must extend the project for ordinary standard libraries.
CALLER="$TMP/caller"
mkdir -p "$CALLER"
cat > "$CALLER/cwd-inexact.sld" <<'EOF'
(define-library (scheme inexact)
  (import (scheme base))
  (export sqrt)
  (begin (define (sqrt x) 'wrong-cwd-manifest)))
EOF
cat > "$CALLER/emit-libs.scm" <<'EOF'
((library (scheme inexact) (source "cwd-inexact.sld")))
EOF

egot="$(cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" run \
          --manifest "$PROJ/emit-libs.scm" "$PROJ/hello.scm" 2>"$TMP/e7")"
[ "$egot" = "$want" ] \
  && ok "an explicit project manifest chains installed libraries from an unrelated cwd => $egot" \
  || { bad "explicit chained run => [$egot] (expected [$want])"; sed 's/^/         /' "$TMP/e7"; }

# Verbose execution exposes the same explicit chain: project first, install
# second, and the supplying installed manifest named.  The hostile CWD manifest must
# not appear anywhere.
(cd "$CALLER" && EMIT_VERBOSITY=verbose "$EMIT" run --manifest "$PROJ/emit-libs.scm" \
   "$PROJ/hello.scm" >/dev/null 2>"$TMP/e7n")
if [ "$(grep -c '^resolve manifest ->' "$TMP/e7n" || true)" = 2 ] \
   && sed -n '1p' "$TMP/e7n" | grep -q "resolve manifest -> $PROJ/emit-libs.scm" \
   && grep -q "resolve manifest -> $RPREFIX/share/emit/emit-libs.scm  \[chained\]" "$TMP/e7n" \
   && grep -q "resolve library (scheme inexact).*\[manifest $RPREFIX/share/emit/emit-libs.scm\]" "$TMP/e7n" \
   && ! grep -q "$CALLER/emit-libs.scm" "$TMP/e7n"; then
  ok "an explicit chain is narrated and excludes the caller's manifest"
else
  bad "explicit chain narration"; sed 's/^/         /' "$TMP/e7n"
fi

# EMIT_MANIFEST selects the same project and has the same installed extension.
envgot="$(cd "$CALLER" && EMIT_VERBOSITY=quiet EMIT_MANIFEST="$PROJ/emit-libs.scm" \
            "$EMIT" run "$PROJ/hello.scm" 2>"$TMP/e7env")"
[ "$envgot" = "$want" ] \
  && ok "EMIT_MANIFEST chains the installed standard libraries => $envgot" \
  || { bad "EMIT_MANIFEST chain => [$envgot]"; sed 's/^/         /' "$TMP/e7env"; }

# The flag remains more local than the environment.  A conflicting environment file
# is ignored, not inserted into the chain.
fgot="$(cd "$CALLER" && EMIT_VERBOSITY=quiet EMIT_MANIFEST="$CALLER/emit-libs.scm" \
          "$EMIT" run --manifest "$PROJ/emit-libs.scm" "$PROJ/hello.scm" 2>"$TMP/e7flag")"
[ "$fgot" = "$want" ] \
  && ok "--manifest outranks a conflicting EMIT_MANIFEST in an explicit chain" \
  || { bad "explicit flag precedence => [$fgot]"; sed 's/^/         /' "$TMP/e7flag"; }

# Build-system invocation is the defect's important shape: program lookup and both
# paths come from the explicit project manifest, while (scheme file) and
# (scheme process-context) come from the installed one.
if (cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" build outside \
      --manifest "$PROJ/emit-libs.scm") >"$TMP/outside-build.log" 2>&1; then
  outside_got="$(cd "$PROJ" && build/outside outside 2>"$TMP/outside.err")"
  [ "$outside_got" = '(#t ("outside"))' ] \
    && ok "an explicit out-of-tree build resolves project paths and installed imports" \
    || { bad "explicit out-of-tree executable => [$outside_got]";
         sed 's/^/         /' "$TMP/outside.err"; }
else
  bad "explicit out-of-tree build"; sed 's/^/         /' "$TMP/outside-build.log"
fi

# Manifest chaining and directory lookup are independent. Suppressing only later
# manifests still permits the installed conventional root.
single_value="$(cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" run --no-manifest-chain \
      --manifest "$PROJ/emit-libs.scm" "$PROJ/hello.scm" 2>"$TMP/e7root")"
if [ "$single_value" = "$want" ]; then
  ok "--no-manifest-chain retains installed conventional roots"
else
  bad "--no-manifest-chain lost installed roots"; sed 's/^/         /' "$TMP/e7root"
fi

# Combining both controls restores exact-one-manifest resolution.
if (cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" run --no-manifest-chain \
      --no-library-paths --manifest "$PROJ/emit-libs.scm" "$PROJ/hello.scm") \
      >/dev/null 2>"$TMP/e7single"; then
  bad "single-manifest mode resolved an installed-only import"
elif grep -q 'not in a manifest or library path\|unresolved or cyclic import' "$TMP/e7single"; then
  ok "both opt-outs preserve single-manifest library isolation"
else
  bad "single-manifest diagnostic"; sed 's/^/         /' "$TMP/e7single"
fi
if (cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" build hermetic \
      --no-manifest-chain --manifest "$PROJ/emit-libs.scm") >"$TMP/hermetic.log" 2>&1 \
   && [ "$("$PROJ/build/hermetic" 2>/dev/null)" = 17 ]; then
  ok "emit build accepts --no-manifest-chain for a baked-only program"
else
  bad "emit build --no-manifest-chain"; sed 's/^/         /' "$TMP/hermetic.log"
fi

# The other two commands accept the shared opt-out too.  REPL needs no input; emit lib
# compiles a baked-only library against exactly the project manifest.
if (cd "$CALLER" && "$EMIT" repl --no-manifest-chain \
      --manifest "$PROJ/emit-libs.scm" </dev/null) >"$TMP/single-repl.out" 2>"$TMP/single-repl.err"; then
  ok "emit repl accepts --no-manifest-chain"
else
  bad "emit repl --no-manifest-chain"; sed 's/^/         /' "$TMP/single-repl.err"
fi
cat > "$CALLER/only-base.sld" <<'EOF'
(define-library (only-base)
  (import (scheme base))
  (export answer)
  (begin (define answer 42)))
EOF
if (cd "$CALLER" && EMIT_VERBOSITY=quiet "$EMIT" lib only-base.sld \
      --no-manifest-chain --manifest "$PROJ/emit-libs.scm" -o artifacts) \
      >"$TMP/single-lib.log" 2>&1 \
   && [ -s "$CALLER/artifacts/only-base.ll" ]; then
  ok "emit lib accepts --no-manifest-chain"
else
  bad "emit lib --no-manifest-chain"; sed 's/^/         /' "$TMP/single-lib.log"
fi

# If the explicit file IS the installed manifest, candidates 4 and 5 identify the
# same physical file and must not preload or narrate it again.
(cd "$CALLER" && EMIT_VERBOSITY=verbose "$EMIT" run --manifest "$RPREFIX/share/emit/emit-libs.scm" \
   "$PROJ/hello.scm" >/dev/null 2>"$TMP/e7dedup")
if [ "$(grep -c '^resolve manifest ->' "$TMP/e7dedup" || true)" = 1 ] \
   && ! grep -q '\[chained\]' "$TMP/e7dedup"; then
  ok "one physical manifest is de-duplicated across explicit and installed candidates"
else
  bad "canonical manifest de-duplication"; sed 's/^/         /' "$TMP/e7dedup"
fi

# Program entries never chain.  Temporarily give the installed manifest a target
# absent from the project, then prove the diagnostic still names the first file.
INST_MAN="$PREFIX/share/emit/emit-libs.scm"
cp "$INST_MAN" "$TMP/installed-manifest.original"
sed '$s/)$//' "$INST_MAN" > "$TMP/installed-manifest.with-program"
printf ' (program installed-only (source "installed-only.scm")))\n' \
  >> "$TMP/installed-manifest.with-program"
cp "$TMP/installed-manifest.with-program" "$INST_MAN"
printf '(display 99)\n' > "$PREFIX/share/emit/installed-only.scm"
(cd "$CALLER" && "$EMIT" build installed-only \
   --manifest "$PROJ/emit-libs.scm") >/dev/null 2>"$TMP/e8"
rc=$?
cp "$TMP/installed-manifest.original" "$INST_MAN"
if [ "$rc" -ne 0 ] \
   && grep -q "no program entry named installed-only in $PROJ/emit-libs.scm" "$TMP/e8"; then
  ok "program lookup stays confined to the first explicit manifest"
else
  bad "first-manifest program lookup (exit $rc)"; sed 's/^/         /' "$TMP/e8"
fi

# A malformed manifest IN A CHAIN has to name WHICH file (issue #66, design D5).  Two
# manifests are narrated here, so a report that says only "unterminated list" leaves the
# user choosing between the file they wrote and one inside the install prefix.  The
# project's own manifest is the truncated one; the installed manifest is well-formed and
# must not be blamed for it.
cat > "$PROJ/emit-libs.scm" <<'EOF'
((program hello (source "hello.scm") (output "hello")
EOF
"$EMIT" run hello.scm >/dev/null 2>"$TMP/e8b"
rc=$?
# The attribution line must be asserted SPECIFICALLY.  `grep emit-libs.scm` would pass on
# the narration alone -- "resolve manifest -> emit-libs.scm" is printed for every candidate
# before any parsing -- so this greps the diagnostic's own line, and checks the CHAINED
# manifest is not the one blamed.
if [ "$rc" -ne 0 ] && [ "$rc" -lt 128 ] && grep -q 'unterminated list' "$TMP/e8b" \
   && grep -q '^emit: in manifest emit-libs.scm$' "$TMP/e8b" \
   && ! grep -q "^emit: in manifest $RPREFIX/share/emit/emit-libs.scm\$" "$TMP/e8b"; then
  ok "a truncated manifest in a chain is reported against its own file (exit $rc)"
else
  bad "chained truncated manifest (exit $rc)"; sed 's/^/         /' "$TMP/e8b"
fi
# ...and the chain still works once it is well-formed again.
cat > "$PROJ/emit-libs.scm" <<'EOF'
((program hello (source "hello.scm") (output "hello")))
EOF

# --- candidate 4: the executable's REAL path, not the symlink's ----------------
# Homebrew reaches the keg through a symlink in <prefix>/bin, so what sits beside the
# REAL binary is what was installed with it.  A link in a bin/ with no ../share/emit
# beside it must still find the installed manifest.
echo
echo "symlinked launcher"
cd "$TMP"                                  # back out of the project directory
mkdir -p "$TMP/otherbin"
ln -sf "$EMIT" "$TMP/otherbin/emit"
sgot="$(echo '(import (scheme inexact)) (display (sqrt 2.0))' \
         | EMIT_VERBOSITY=quiet "$TMP/otherbin/emit" run 2>"$TMP/e2")"
[ "$sgot" = "$want" ] \
  && ok "a symlinked emit resolves through its real path => $sgot" \
  || { bad "symlinked emit => [$sgot]"; sed 's/^/         /' "$TMP/e2"; }

# --- the repo still wins over an installed prefix ------------------------------
# Candidate 3 (./emit-libs.scm) is searched BEFORE the executable-relative and
# prefix candidates, so installation stays additive: a developer in the source tree
# gets the source tree's libraries.
echo
echo "the repo manifest outranks an installed one"
cd "$REPO"
line="$(echo '(display 1)' | EMIT_VERBOSITY=verbose "$EMIT" run 2>&1 >/dev/null | grep 'resolve manifest' | head -1)"
case "$line" in
  *"resolve manifest -> emit-libs.scm") ok "in-repo invocation prefers ./emit-libs.scm" ;;
  *) bad "in-repo invocation resolved [$line] (expected ./emit-libs.scm)" ;;
esac

# Chaining must not weaken that.  The repository's own manifest names EVERY library it
# ships, so nothing may be supplied by the installed one -- a `chain ... ->` line from
# an in-repo command would mean a resolution silently reached outside the checkout.
EMIT_VERBOSITY=verbose "$REPO/build/emit" run demos/fact.scm >/dev/null 2>"$TMP/e9" || true
grep -q '^chain ' "$TMP/e9" \
  && { bad "an in-repo command resolved a library from outside the checkout"
       sed 's/^/         /' "$TMP/e9"; } \
  || ok "an in-repo command supplies every library from the repository's own manifest"

# Support files follow the same rule: the checkout's llvm-env.sh and runtime.c are the
# ones an in-repo emit build uses, even with a different emit installed.  The proof
# is that the delivered exe still builds and runs from the repo (the installed prefix
# here carries its own copies, so a lookup that preferred them would still work -- what
# would break is a from-source developer editing runtime.c and not seeing the edit).
cat > "$TMP/inrepo-libs.scm" <<EOF
((program fact (source "$REPO/demos/fact.scm") (output "$TMP/fact-inrepo")))
EOF
if "$REPO/build/emit" build --manifest "$TMP/inrepo-libs.scm" fact >"$TMP/e10" 2>&1 \
   && [ -x "$TMP/fact-inrepo" ] && [ "$("$TMP/fact-inrepo")" = "120" ]; then
  ok "an in-repo emit build finds the checkout's own support files"
else
  bad "in-repo emit build"; sed 's/^/         /' "$TMP/e10"
fi

# --- narration is suppressible -------------------------------------------------
# Ordinary run is quiet at default and quiet verbosity; verbose execution retains the
# manifest narration. Stdout is identical at all levels.
echo
echo "manifest narration"
out_d="$(echo '(+ 1 2)' | "$EMIT" run 2>"$TMP/n1")"
out_q="$(echo '(+ 1 2)' | EMIT_VERBOSITY=quiet "$EMIT" run 2>"$TMP/n2")"
out_v="$(echo '(+ 1 2)' | EMIT_VERBOSITY=verbose "$EMIT" run 2>"$TMP/nv")"
if [ ! -s "$TMP/n1" ] && [ ! -s "$TMP/n2" ] \
   && grep -q 'resolve manifest ->' "$TMP/nv" \
   && [ "$out_d" = "$out_q" ] && [ "$out_d" = "$out_v" ]; then
  ok "manifest narration is default-quiet and verbose-visible; stdout is unchanged"
else
  bad "manifest narration levels"; sed 's/^/         default: /' "$TMP/n1"
  sed 's/^/         quiet:   /' "$TMP/n2"; sed 's/^/         verbose: /' "$TMP/nv"
fi

# --- --manifest outranks the environment variable ------------------------------
# Both are explicit requests; the flag is the more local one and wins.
echo
echo "--manifest outranks \$EMIT_MANIFEST"
cp "$PREFIX/share/emit/emit-libs.scm" "$TMP/flag-man.scm"
mkdir -p "$TMP/lib/scheme"
cp "$PREFIX/share/emit/lib/scheme/"*.sld "$TMP/lib/scheme/"
cp "$PREFIX/share/emit/lib/scheme/char-data.scm" "$PREFIX/share/emit/lib/scheme/char-category.scm" \
  "$TMP/lib/scheme/"
line="$(EMIT_MANIFEST="$PREFIX/share/emit/emit-libs.scm" \
        EMIT_VERBOSITY=verbose "$EMIT" run --manifest "$TMP/flag-man.scm" <<< '(+ 1 2)' 2>&1 >/dev/null \
        | grep 'resolve manifest' | head -1)"
case "$line" in
  *"$TMP/flag-man.scm") ok "--manifest wins over EMIT_MANIFEST" ;;
  *) bad "precedence: resolved [$line] (expected $TMP/flag-man.scm)" ;;
esac

# --- explicit requests fail loudly rather than falling through ----------------
# --manifest/EMIT_MANIFEST name a SPECIFIC project file.  If that file is missing,
# falling through would silently run against different project inputs than requested;
# this error rule is independent of the installed-library chain for a readable file.
echo
echo "an explicitly named missing manifest is an error"
if echo '(display 1)' | "$EMIT" run --manifest "$TMP/nope.scm" >/dev/null 2>"$TMP/e3"; then
  bad "--manifest with a missing file should fail"
else
  grep -q "manifest not found" "$TMP/e3" \
    && ok "--manifest NOPE errors instead of falling back" \
    || { bad "--manifest NOPE: wrong diagnostic"; sed 's/^/         /' "$TMP/e3"; }
fi

# --- the artifact cache works from an install (change: baked-set-artifact-cache) ------
# The cache must not be a checkout-only feature: an installed emit has no writable install
# tree and no build/lib, so it needs a user-writable location, and the install must still
# keep every compiled artifact of its own in the shared library cache.  EMIT_CACHE points at
# a scratch directory so this neither reads nor writes the developer's real cache, and the
# shared tier is disabled so these runs exercise the user cache itself.
echo
echo "installed emit, artifact cache"
ICACHE="$TMP/icache"
printf '(display (+ 40 2))\n' > "$TMP/one.scm"

ione="$(EMIT_VERBOSITY=quiet EMIT_CACHE="$ICACHE" EMIT_SHARED_CACHE= "$EMIT" run "$TMP/one.scm" 2>"$TMP/ec1")"
[ "$ione" = "42" ] && ok "installed emit runs with a cold cache => $ione" \
  || { bad "installed emit, cold cache => [$ione]"; sed 's/^/         /' "$TMP/ec1"; }
n=$(ls "$ICACHE" 2>/dev/null | grep -c '^baked-' || true)
[ "$n" -ge 3 ] && ok "installed emit populates a user-writable cache ($n files)" \
  || bad "installed emit left $n cache file(s)"
itwo="$(EMIT_VERBOSITY=quiet EMIT_CACHE="$ICACHE" EMIT_SHARED_CACHE= "$EMIT" run "$TMP/one.scm" 2>/dev/null)"
[ "$itwo" = "42" ] && ok "installed emit reuses its cache => $itwo" \
  || bad "installed emit, warm cache => [$itwo]"

# Compiled entries belong to a cache: the user's, or the shared library cache installation
# prepares.  Everywhere else the prefix payload remains source-only.
if find "$PREFIX" -path "$PREFIX/share/emit/library-cache" -prune -o -type f \
     \( -name '*.ll' -o -name '*.bc' -o -name '*.o' -o -name 'baked-*' \) -print \
     | grep -q .; then
  bad "the installed tree ships a compiled artifact"
  find "$PREFIX" -type f \( -name '*.ll' -o -name '*.bc' -o -name '*.o' -o -name 'baked-*' \) \
    | sed 's/^/         /'
else
  ok "the installed tree ships no compiled library unit outside its shared cache"
fi

# And with no writable cache location at all, an installed emit still works.
iro="$(EMIT_VERBOSITY=quiet EMIT_CACHE=/nonexistent/cannot/create "$EMIT" run "$TMP/one.scm" \
        2>/dev/null)"
[ "$iro" = "42" ] && ok "installed emit works with no usable cache location => $iro" \
  || bad "installed emit, unusable cache location => [$iro]"

# --- move the complete prefix and make its old location unavailable ------------
# This is the relocation contract: the executable-relative payload must supply
# libraries and build support after the compiled-prefix fallback has disappeared.
echo
echo "relocated install from an unrelated directory"
MOVED="$TMP/moved-prefix"
mv "$PREFIX" "$MOVED"
if [ ! -e "$PREFIX" ] && [ -f "$MOVED/share/emit/emit-libs.scm" ]; then
  ok "the old prefix is unavailable and the complete payload moved"
else
  bad "could not isolate the moved prefix"
fi
PREFIX="$MOVED"
EMIT="$PREFIX/bin/emit"
RPREFIX="$(cd "$PREFIX" && pwd -P)"
RELOCATED_CWD="$TMP/relocated-cwd"
mkdir -p "$RELOCATED_CWD" "$TMP/external-bin"
ln -s "$EMIT" "$TMP/external-bin/emit"
EXTERNAL_EMIT="$TMP/external-bin/emit"
cd "$RELOCATED_CWD"

cat > relocated-run.scm <<'EOF'
(import (scheme inexact))
(display (sqrt 2.0))
EOF
relocated_run="$(EMIT_VERBOSITY=quiet "$EXTERNAL_EMIT" run relocated-run.scm \
  2>"$TMP/relocated-run.err")"
if [ "$relocated_run" = "$want" ]; then
  ok "moved executable resolves a non-baked library from an unrelated cwd"
else
  bad "moved executable run => [$relocated_run]"
  sed 's/^/         /' "$TMP/relocated-run.err"
fi

relocated_repl="$(printf '%s\n' '(import (scheme inexact))' '(display (sqrt 2.0))' \
  | EMIT_VERBOSITY=quiet "$EXTERNAL_EMIT" repl 2>"$TMP/relocated-repl.err")"
if printf '%s\n' "$relocated_repl" | grep -Fq "$want"; then
  ok "external symlink starts scripted REPL with a non-baked library"
else
  bad "relocated scripted REPL did not produce $want"
  sed 's/^/         /' "$TMP/relocated-repl.err"
fi

cat > relocated-lib.sld <<'EOF'
(define-library (relocated check)
  (import (scheme base) (scheme inexact))
  (export answer)
  (begin (define answer (sqrt 4.0))))
EOF
if EMIT_VERBOSITY=quiet "$EXTERNAL_EMIT" lib relocated-lib.sld \
     -o relocated-artifacts >"$TMP/relocated-lib.out" 2>"$TMP/relocated-lib.err" \
   && [ -s relocated-artifacts/relocated.check.ll ] \
   && [ -s relocated-artifacts/relocated.check.exports ]; then
  ok "external symlink compiles a library with a non-baked import"
else
  bad "relocated emit lib failed"
  sed 's/^/         /' "$TMP/relocated-lib.err"
fi

mkdir -p "$TMP/relocated-project"
cat > "$TMP/relocated-project/app.scm" <<'EOF'
(import (scheme inexact))
(display (sqrt 9.0))
EOF
if (cd "$RELOCATED_CWD" && EMIT_VERBOSITY=quiet "$EXTERNAL_EMIT" build \
      "$TMP/relocated-project/app.scm" -o "$TMP/relocated-project/app") \
      >"$TMP/relocated-build.out" 2>"$TMP/relocated-build.err" \
   && [ "$(cd "$RELOCATED_CWD" && "$TMP/relocated-project/app")" = "3.0" ]; then
  ok "moved install builds and executes AOT code using a non-baked library"
else
  bad "relocated emit build or delivered executable failed"
  sed 's/^/         /' "$TMP/relocated-build.err"
fi

# A project library is still searched before the moved installation's provider.
PRECEDENCE="$TMP/precedence"
mkdir -p "$PRECEDENCE/lib/scheme"
cat > "$PRECEDENCE/lib/scheme/inexact.sld" <<'EOF'
(define-library (scheme inexact)
  (import (scheme base))
  (export sqrt)
  (begin (define (sqrt value) 77)))
EOF
cat > "$PRECEDENCE/probe.scm" <<'EOF'
(import (scheme inexact))
(display (sqrt 2.0))
EOF
precedence_got="$(cd "$PRECEDENCE" && EMIT_VERBOSITY=quiet \
  "$EXTERNAL_EMIT" run probe.scm 2>"$TMP/relocated-precedence.err")"
if [ "$precedence_got" = "77" ]; then
  ok "project library provider takes precedence over the relocated installation"
else
  bad "project provider did not override installed library => [$precedence_got]"
  sed 's/^/         /' "$TMP/relocated-precedence.err"
fi

if EMIT_VERBOSITY=quiet "$EMIT" doctor >"$TMP/relocated-doctor.out" \
     2>"$TMP/relocated-doctor.err"; then
  if grep -Fq "executable: $RPREFIX/bin/emit" "$TMP/relocated-doctor.out" \
     && grep -Fq "support tools/llvm-env.sh: $RPREFIX/share/emit/tools/llvm-env.sh" \
          "$TMP/relocated-doctor.out" \
     && grep -Fq "support src/runtime/runtime.c: $RPREFIX/share/emit/src/runtime/runtime.c" \
          "$TMP/relocated-doctor.out" \
     && grep -Fq "provider " "$TMP/relocated-doctor.out" \
     && grep -Fq "$RPREFIX/share/emit/emit-libs.scm" "$TMP/relocated-doctor.out"; then
    ok "doctor reports the relocated executable, manifest, and support files"
  else
    bad "doctor omitted relocated paths"
    sed 's/^/         /' "$TMP/relocated-doctor.out" "$TMP/relocated-doctor.err"
  fi
else
  bad "doctor failed for a healthy relocated install"
  sed 's/^/         /' "$TMP/relocated-doctor.err"
fi


# --- package toolchain pin (change: low-cost-distribution-channels, design D1) ---------------
echo "toolchain pin"
# The relocation section moved PREFIX and the working directory; the binary was built for
# the original prefix, so staging under it rebuilds nothing.
cd "$REPO"
BUILT_PREFIX="$TMP/prefix"
if [ ! -e "$PREFIX/share/emit/package/toolchain.env" ]; then
  ok "a plain install writes no toolchain pin"
else bad "a plain install wrote share/emit/package/toolchain.env"; fi

# Stage under DESTDIR with the SAME PREFIX so nothing rebuilds.  An explicit CC in the
# environment is a build input and is pinned verbatim; otherwise the LLVM directory's clang.
PIN_STAGE="$TMP/pin-stage"
if make install PREFIX="$BUILT_PREFIX" DESTDIR="$PIN_STAGE" TOOLCHAIN_PIN=1 \
     >"$TMP/pin-install.log" 2>&1; then
  PIN_FILE="$PIN_STAGE$BUILT_PREFIX/share/emit/package/toolchain.env"
  LLVM_BIN_BUILT="$(sed -n 's/^LLVM_BIN := //p' build/llvm.mk)"
  if [ -f "$PIN_FILE" ] && ! grep -Fq "$PIN_STAGE" "$PIN_FILE" \
     && grep -qx 'EMIT_LLVM_MAJOR=[0-9][0-9]*' "$PIN_FILE" \
     && grep -Fqx "CC=${CC:-$LLVM_BIN_BUILT/clang}" "$PIN_FILE"; then
    ok "TOOLCHAIN_PIN=1 records this build's LLVM clang without the DESTDIR"
  else bad "pin missing or wrong"; sed 's/^/         /' "$PIN_FILE" 2>/dev/null; fi
else bad "make install TOOLCHAIN_PIN=1 failed"; sed 's/^/         /' "$TMP/pin-install.log"; fi

# The pinned install links through its pinned clang even with no clang on PATH.
PIN_PREFIX="$TMP/pin-prefix"
mv "$PIN_STAGE$BUILT_PREFIX" "$PIN_PREFIX"
mkdir -p "$TMP/pin-work"
printf '(display (+ 40 2))\n' > "$TMP/pin-work/p.scm"
if (cd "$TMP/pin-work" && env -u CC -u GC_INC -u GC_LIB -u EMIT_LLVM_BIN -u LLVM_CONFIG \
      PATH=/usr/bin:/bin EMIT_VERBOSITY=quiet "$PIN_PREFIX/bin/emit" build p.scm -o p) \
      >"$TMP/pin-build.out" 2>"$TMP/pin-build.err" \
   && [ "$("$TMP/pin-work/p")" = 42 ]; then
  ok "a pinned install builds an AOT program without any toolchain on PATH"
else bad "pinned emit build failed"; sed 's/^/         /' "$TMP/pin-build.err"; fi

# --- shared installed acceptance (tools/channel-accept.sh, design D3) ------------------------
# The pinned install is what a package delivers: accept it read-only from outside the checkout.
# A staged payload carries no shared cache; prepare it at its final path, as a package recipe does.
VERSION_EXPECTED="$(sed -n 1p VERSION)"
EMIT_SHARED_CACHE="$PIN_PREFIX/share/emit/library-cache" "$PIN_PREFIX/bin/emit" \
  build --stdlib --shared -q >"$TMP/pin-shared.log" 2>&1 \
  || { bad "pinned shared cache preparation"; sed 's/^/         /' "$TMP/pin-shared.log"; }
chmod -R a-w "$PIN_PREFIX"
if (cd "$TMP" && "$REPO/tools/channel-accept.sh" --emit "$PIN_PREFIX/bin/emit" \
      --expect-version "$VERSION_EXPECTED" --report "$TMP/accept.json" --label pinned) \
      >"$TMP/accept.out" 2>"$TMP/accept.err" \
   && grep -q '"result": "passed"' "$TMP/accept.json" \
   && [ "$(grep -c '"outcome": "passed"' "$TMP/accept.json")" = 13 ]; then
  ok "installed acceptance passes all 13 checks against a read-only pinned install"
else bad "installed acceptance failed"; sed 's/^/         /' "$TMP/accept.err" "$TMP/accept.json" 2>/dev/null; fi
chmod -R u+w "$PIN_PREFIX"

# One run proves failures are recorded rather than hidden: a wrong expected version, a broken
# fixture, and a launcher that writes into the installed payload must each fail their own
# check while every other check still runs and passes.
ACCEPT_TREE="$TMP/accept-tree"
mkdir -p "$ACCEPT_TREE/tools" "$ACCEPT_TREE/test"
cp "$REPO/tools/channel-accept.sh" "$REPO/tools/log.sh" "$ACCEPT_TREE/tools/"
cp -R "$REPO/test/channel-accept" "$ACCEPT_TREE/test/"
printf '(display 41)\n' > "$ACCEPT_TREE/test/channel-accept/smoke.scm"
mv "$PIN_PREFIX/bin/emit" "$PIN_PREFIX/bin/emit-real"
printf '#!/usr/bin/env bash\n[ "${1:-}" = doctor ] && : > "%s/share/emit/stray"\nexec "%s/bin/emit-real" "$@"\n' \
  "$PIN_PREFIX" "$PIN_PREFIX" > "$PIN_PREFIX/bin/emit"
chmod +x "$PIN_PREFIX/bin/emit"
if (cd "$TMP" && "$ACCEPT_TREE/tools/channel-accept.sh" --emit "$PIN_PREFIX/bin/emit" \
      --expect-version 0.0.0-wrong --report "$TMP/reject.json") >"$TMP/reject.out" 2>"$TMP/reject.err"; then
  bad "installed acceptance passed a broken candidate"
else
  failed_ids="$(sed -n 's/.*"id": "\([^"]*\)", "outcome": "failed".*/\1/p' "$TMP/reject.json" | tr '\n' ' ')"
  if [ "$failed_ids" = "version jit-run aot-build payload-unchanged " ] \
     && [ "$(grep -c '"outcome": "passed"' "$TMP/reject.json")" = 9 ] \
     && grep -q '"result": "failed"' "$TMP/reject.json"; then
    ok "installed acceptance records version, fixture, and payload-write failures and still runs the rest"
  else bad "unexpected acceptance failures: [$failed_ids]"; sed 's/^/         /' "$TMP/reject.json"; fi
fi
rm -f "$PIN_PREFIX/share/emit/stray"
mv "$PIN_PREFIX/bin/emit-real" "$PIN_PREFIX/bin/emit"

if make install PREFIX="$BUILT_PREFIX" DESTDIR="$TMP/pin-bad" TOOLCHAIN_PIN=1 CC=clang \
     >"$TMP/pin-bad.log" 2>&1; then
  bad "TOOLCHAIN_PIN accepted a relative CC"
elif grep -Fq "needs an absolute CC" "$TMP/pin-bad.log"; then
  ok "TOOLCHAIN_PIN rejects a relative CC that would pin nothing"
else bad "relative-CC failure unclear"; sed 's/^/         /' "$TMP/pin-bad.log"; fi

# make uninstall removes exactly what make install wrote, keeps the shared bin/ and share/
# directories, and reports (never deletes) a file it did not install.
UNINSTALL_STAGE="$TMP/uninstall-stage"
make install PREFIX="$BUILT_PREFIX" DESTDIR="$UNINSTALL_STAGE" TOOLCHAIN_PIN=1 >/dev/null 2>&1
printf 'user file\n' > "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/lib/scheme/mine.sld"
# A staged install prepares no shared cache, so plant one (and an interrupted preparation's
# sibling): uninstall removes the derived directories whole.
mkdir -p "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/library-cache" \
  "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/library-cache.tmp-123"
touch "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/library-cache/baked-v5-0.stamp" \
  "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/library-cache.tmp-123/baked-v5-0.ll"
if make uninstall PREFIX="$BUILT_PREFIX" DESTDIR="$UNINSTALL_STAGE" >"$TMP/uninstall.out" 2>"$TMP/uninstall.err" \
   && [ "$(find "$UNINSTALL_STAGE" -type f)" = "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/lib/scheme/mine.sld" ] \
   && [ -d "$UNINSTALL_STAGE$BUILT_PREFIX/bin" ] \
   && grep -Fq "mine.sld" "$TMP/uninstall.err"; then
  rm "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit/lib/scheme/mine.sld"
  make uninstall PREFIX="$BUILT_PREFIX" DESTDIR="$UNINSTALL_STAGE" >/dev/null 2>&1
  if [ ! -e "$UNINSTALL_STAGE$BUILT_PREFIX/share/emit" ]; then
    ok "make uninstall removes the installed payload and keeps only files it did not install"
  else bad "make uninstall left an empty share/emit"; fi
else bad "make uninstall"; sed 's/^/         /' "$TMP/uninstall.err"; find "$UNINSTALL_STAGE" -type f | sed 's/^/         /'; fi

# Explicit build inputs are recorded verbatim -- a recipe's stable path (Homebrew opt/,
# Nix store), not what it resolves to.  This reconfigures the native build, so it runs last.
ln -s "$LLVM_BIN_BUILT" "$TMP/stable-llvm-bin"
GC_INC_BUILT="$(sed -n 's/^GC_INC := //p' build/llvm.mk)"
ln -s "$GC_INC_BUILT" "$TMP/stable-gc-inc"
if make install PREFIX="$BUILT_PREFIX" DESTDIR="$TMP/pin-verbatim" TOOLCHAIN_PIN=1 \
     EMIT_LLVM_BIN="$TMP/stable-llvm-bin" GC_INC="$TMP/stable-gc-inc" \
     >"$TMP/pin-verbatim.log" 2>&1 \
   && grep -Fqx "EMIT_LLVM_BIN=$TMP/stable-llvm-bin" "$TMP/pin-verbatim$BUILT_PREFIX/share/emit/package/toolchain.env" \
   && grep -Fqx "CC=${CC:-$TMP/stable-llvm-bin/clang}" "$TMP/pin-verbatim$BUILT_PREFIX/share/emit/package/toolchain.env" \
   && grep -Fqx "GC_INC=$TMP/stable-gc-inc" "$TMP/pin-verbatim$BUILT_PREFIX/share/emit/package/toolchain.env"; then
  ok "explicit EMIT_LLVM_BIN and GC_INC build inputs are pinned verbatim"
else bad "explicit inputs were resolved or dropped"; sed 's/^/         /' "$TMP/pin-verbatim.log"; fi
echo
echo "  $pass passed, $fail failed"
[ "$fail" -eq 0 ]
