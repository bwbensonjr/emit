# Makefile -- Chez-free build for Emit (change: self-hosting-completion).
#
# THE MODEL: a developer needs only LLVM 22 + libgc.  The committed compiler IR
# under bootstrap/ (schemec.ll, embed.ll, embed-repl.ll) is the FAVORED,
# AUTHORITATIVE form -- host-agnostic stage-0 artifacts produced by the compiled
# compiler itself (the self-hosting fixed point).  The default build LINKS those
# committed inputs with the C runtime using LLVM only; it never runs Chez and
# never regenerates IR.
#
#   make            -> build/emit (run/repl/build/lib)  (link committed IR, no Chez)
#   make schemec    -> the batch text->IR compiler      (link committed IR, no Chez)
#   make regen      -> rebuild the committed IR from source with the compiled
#                      compiler (Chez-free; see tools/regen.sh), then relink
#
# COMMITTED IR IS A CHECKED-IN INPUT, NOT A BUILD PRODUCT (design D4).  The
# bootstrap/*.ll targets carry NO source prerequisites in the default graph, so
# `make` cannot decide they are "stale" and shell out to a regenerator.  This
# deliberately REVERSES fix-stale-repl-host-rebuild's auto-rebuild-on-source-change:
# the committed IR is authoritative and is regenerated only by the explicit
# `make regen`.  The anti-stale guarantee moves to the Chez-gated trust-check
# (run-dev-tests.sh: `make regen` from a clean tree must leave `git diff
# bootstrap/` empty), so a compiler edit that forgot `make regen` fails loudly in
# CI rather than silently shipping stale binaries.
#
# Chez is NOT required for anything here.  It is used only by run-dev-tests.sh
# (the trust-check + IL-level unit tests + the independent-host fixed-point
# re-derivation), and the historical genesis tooling lives in historical/genesis/.

# Toolchain discovery is single-sourced in tools/llvm-env.sh (change:
# allow-llvm-install-flexibility): --print-make writes the resolved CC/CXX/LLVM_CONFIG/GC_*/
# CXXFLAGS/LDFLAGS as a Make fragment that we -include, so the build finds any LLVM discoverable
# via llvm-config + libgc (apt, Homebrew, Nix, custom).  Re-run discovery on every Make invocation
# so an upgrade at an unchanged package-manager path cannot leave the native build falsely current.
# The recipe replaces build/llvm.mk only when its content changes: a change restarts Make once with
# the new values, while identical discovery preserves the timestamp and cannot form a restart loop.
#
# Capture only genuine user inputs before the old fragment is included.  In particular, Make's
# built-in CC=cc is not an override, and values from yesterday's included fragment must not mask a
# changed environment during today's refresh.  Command-line variables still override the refreshed
# include in the usual way.
toolchain-input = $(if $(filter environment% command%,$(origin $(1))),$($(1)))
TOOLCHAIN_INPUT_LLVM_CONFIG := $(call toolchain-input,LLVM_CONFIG)
TOOLCHAIN_INPUT_EMIT_LLVM_BIN := $(call toolchain-input,EMIT_LLVM_BIN)
TOOLCHAIN_INPUT_CC := $(call toolchain-input,CC)
TOOLCHAIN_INPUT_CXX := $(call toolchain-input,CXX)
TOOLCHAIN_INPUT_GC_INC := $(call toolchain-input,GC_INC)
TOOLCHAIN_INPUT_GC_LIB := $(call toolchain-input,GC_LIB)
TOOLCHAIN_INPUT_GC_DYLIB := $(call toolchain-input,GC_DYLIB)
TOOLCHAIN_INPUT_EMIT_GC_INC := $(call toolchain-input,EMIT_GC_INC)
TOOLCHAIN_INPUT_EMIT_GC_LIB := $(call toolchain-input,EMIT_GC_LIB)
TOOLCHAIN_INPUT_EMIT_GC_DYLIB := $(call toolchain-input,EMIT_GC_DYLIB)
TOOLCHAIN_INPUT_CXXFLAGS := $(call toolchain-input,CXXFLAGS)
TOOLCHAIN_INPUT_LDFLAGS := $(call toolchain-input,LDFLAGS)

build/llvm.mk: FORCE tools/llvm-env.sh tools/log.sh | build
	@tmp="$@.$$$$.tmp"; trap 'rm -f "$$tmp"' EXIT HUP INT TERM; \
	  LLVM_CONFIG="$(TOOLCHAIN_INPUT_LLVM_CONFIG)" \
	  EMIT_LLVM_BIN="$(TOOLCHAIN_INPUT_EMIT_LLVM_BIN)" \
	  CC="$(TOOLCHAIN_INPUT_CC)" CXX="$(TOOLCHAIN_INPUT_CXX)" \
	  GC_INC="$(TOOLCHAIN_INPUT_GC_INC)" GC_LIB="$(TOOLCHAIN_INPUT_GC_LIB)" \
	  GC_DYLIB="$(TOOLCHAIN_INPUT_GC_DYLIB)" \
	  EMIT_GC_INC="$(TOOLCHAIN_INPUT_EMIT_GC_INC)" \
	  EMIT_GC_LIB="$(TOOLCHAIN_INPUT_EMIT_GC_LIB)" \
	  EMIT_GC_DYLIB="$(TOOLCHAIN_INPUT_EMIT_GC_DYLIB)" \
	  CXXFLAGS="$(TOOLCHAIN_INPUT_CXXFLAGS)" LDFLAGS="$(TOOLCHAIN_INPUT_LDFLAGS)" \
	  tools/llvm-env.sh --print-make > "$$tmp"; \
	  if ! cmp -s "$$tmp" "$@"; then mv -f "$$tmp" "$@"; fi
-include build/llvm.mk

# Binaries.  `emit` is the single user-facing entry point (verbs run/repl/build/lib);
# `schemec` is the internal batch text->IR bootstrap seed.
EMIT        := build/emit
SCHEMEC     := build/schemec

# Install location (change: manifest-search-path).  PREFIX is compiled into the
# binary as its last-resort manifest candidate AND is where `make install` writes;
# DESTDIR stages that tree elsewhere without changing what the binary looks for.
PREFIX      ?= /usr/local
DESTDIR     ?=

# Every effective value used by a native compile/link recipe or baked into a host object is a
# build input.  Refresh this signature on every invocation, but replace it atomically only when
# its content changes.  Native outputs depend on it; committed bootstrap IR deliberately does not.
# DESTDIR is absent because it is only an installation staging root.  This is native rebuilding,
# not `make regen`: configuration changes never regenerate bootstrap/*.ll.
#
# macOS Make 3.81 compares prerequisites at one-second timestamp resolution.  Before publishing
# changed content, cross one timestamp tick so even an immediately repeated configuration change
# leaves this prerequisite strictly newer than native outputs from the preceding invocation.
NATIVE_CONFIG := build/native-config
VERSION := $(strip $(shell sed -n '1p' VERSION 2>/dev/null))

# Read VERSION as data in the stamp recipe; never interpolate its contents into shell source.
$(NATIVE_CONFIG): FORCE Makefile VERSION | build
	@tmp="$@.$$$$.tmp"; trap 'rm -f "$$tmp"' EXIT HUP INT TERM; \
	  version=""; IFS= read -r version < VERSION; \
	  if [ "$$(wc -l < VERSION | tr -d ' ')" -ne 1 ] || \
	     ! printf '%s\n' "$$version" | cmp -s - VERSION || \
	     ! printf '%s\n' "$$version" | LC_ALL=C grep -Eq '^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-(0|[1-9][0-9]*|[0-9A-Za-z-]*[A-Za-z-][0-9A-Za-z-]*)(\.(0|[1-9][0-9]*|[0-9A-Za-z-]*[A-Za-z-][0-9A-Za-z-]*))*)?(\+[0-9A-Za-z-]+(\.[0-9A-Za-z-]+)*)?$$'; then \
	    printf '%s\n' 'configure invalid VERSION (expected one SemVer line) -> VERSION' >&2; exit 2; \
	  fi; \
	  { printf 'VERSION=%s\n' "$$version"; \
	    printf '%s\n' \
	      'SHIPPED_FILES=$(SLDS) $(LIBDATA) $(SUPPORT) emit-libs.scm' \
	      'CC=$(CC)' \
	      'CXX=$(CXX)' \
	      'LLVM_CONFIG=$(LLVM_CONFIG)' \
	      'GC_INC=$(GC_INC)' \
	      'GC_LIB=$(GC_LIB)' \
	      'CXXFLAGS=$(CXXFLAGS)' \
	      'LDFLAGS=$(LDFLAGS)' \
	      'PREFIX=$(PREFIX)'; } > "$$tmp"; \
	  if ! cmp -s "$$tmp" "$@"; then \
	    sleep 1; \
	    touch "$$tmp"; \
	    mv -f "$$tmp" "$@"; \
	    . tools/log.sh; say "configure native build -> $@"; \
	  fi

# Committed, host-agnostic stage-0 compiler IR (checked-in INPUTS; design D3/D4).
SCHEMEC_LL     := bootstrap/schemec.ll
EMBED_LL       := bootstrap/embed.ll
EMBED_REPL_LL  := bootstrap/embed-repl.ll
# The prelude re-homed as a library SET (change: compiler-bootstrap-rehome, partitioned by
# scheme-base-partition): the compiler binaries no longer inline the prelude -- they link
# these committed library modules, which their own re-homed IR references as
# scheme.base:* / emit.internal:* externals, each initialized once via its __init guard.
#
# In DEPENDENCY ORDER, matching *prelude-libraries* in src/prelude-surface.scm: the
# substrate before (scheme base), which imports it.  tools/regen.sh has the same list (it
# splits its --emit stream by it) and fails loudly if the two disagree with the partition.
BAKED_LL := bootstrap/emit.internal.ll bootstrap/scheme.base.ll bootstrap/emit.base.ll

# ===========================================================================
# Default build: link binaries from the committed IR with LLVM only (no Chez).
# ===========================================================================
# The `build/llvm.mk` makefile-remaking rule above is the first normal target in
# the file.  GNU Make 3.81 (macOS system make) would otherwise treat it as the
# default goal, so bare `make` would only regenerate the toolchain fragment and
# stop.  (GNU Make 4.x excludes makefile-remaking targets from default-goal
# selection, which is why this built on Linux/apt but not on macOS.)  Pin the
# default goal explicitly so `make` builds the binaries on every Make version.
.DEFAULT_GOAL := all

.PHONY: all
all: $(EMIT)

.PHONY: emit schemec
emit:       $(EMIT)
schemec:    $(SCHEMEC)

# Unified `emit` front-end (change: emit-cli-unification): ONE binary dispatching the
# run/repl/build/lib verbs -- the sole user-facing entry point.  A-links the
# MODE-DISPATCHED embedded compiler (embed-repl.ll) and exports rt_* / scheme_entry
# (-rdynamic) so JIT'd code resolves them here.  It links $(BAKED_LL) too: the compiler is
# re-homed on the baked library set (change: compiler-bootstrap-rehome), so its IR
# references scheme.base:* / emit.internal:* externals resolved against those committed
# libraries, each initialized once via its __init guard.  The run/REPL commands were formerly
# the separate build/scheme-run and build/repl-host binaries, merged here; build/lib forks
# clang.
$(EMIT): build/emit.o build/runtime-host.o $(EMBED_REPL_LL) $(BAKED_LL) Makefile $(NATIVE_CONFIG)
	$(CXX) build/emit.o build/runtime-host.o $(EMBED_REPL_LL) $(BAKED_LL) \
	  -Wno-override-module -rdynamic $(LDFLAGS) -L$(GC_LIB) -lgc -lm -o $@
	@. tools/log.sh; say "link $(EMBED_REPL_LL) + $(words $(BAKED_LL)) baked librar$(if $(word 2,$(BAKED_LL)),ies,y) -> $@  [$$(bytes $@) bytes]"

# Batch text->IR filter compiler: links the committed schemec IR + the baked library set
# with the runtime's RT_FILTER_MAIN (so the program's output is exactly the emitted IR).
$(SCHEMEC): $(SCHEMEC_LL) $(BAKED_LL) src/runtime/runtime.c Makefile $(NATIVE_CONFIG) | build
	$(CC) -O2 -Wno-override-module -DRT_FILTER_MAIN -I$(GC_INC) -L$(GC_LIB) \
	  src/runtime/runtime.c $(SCHEMEC_LL) $(BAKED_LL) -lgc -lm -o $@
	@. tools/log.sh; say "link $(SCHEMEC_LL) + $(words $(BAKED_LL)) baked librar$(if $(word 2,$(BAKED_LL)),ies,y) -> $@  [$$(bytes $@) bytes]"

# --- objects ---------------------------------------------------------------
# Runtime compiled as C without its standalone main (the host supplies one).
# gnu11, not c11: the string ports use open_memstream, a POSIX-2008/GNU function that
# strict ISO mode hides.  The other runtime.c recipes take clang's gnu default already.
build/runtime-host.o: src/runtime/runtime.c Makefile $(NATIVE_CONFIG) | build
	$(CC) -std=gnu11 -O2 -I$(GC_INC) -DRT_NO_MAIN -c $< -o $@

# Unified emit front-end, compiled as C++ against the LLVM headers. EMIT_PREFIX names
# the installed library root and its compatibility manifest: the prefix this binary
# was built for, consulted after project and explicit roots. A plain in-repo `make`
# bakes /usr/local and ordinarily resolves the checkout's own project root first.
#
# EMIT_DEFAULT_CC/_GC_INC/_GC_LIB record the toolchain THIS build resolved -- the same
# llvm-env.sh values every other recipe here uses -- as the LOWEST-precedence source
# for emit build's link (change: installed-emit-completeness, issue #36).  They are
# reached only when neither an explicit CC/GC_* nor a run-time llvm-env.sh discovery
# produced an answer, which is the keg-only-LLVM case: nothing on PATH to find.  They
# describe the BUILD MACHINE's toolchain, so they follow $(CC)/$(GC_*) and not
# PREFIX/DESTDIR -- staging into a temporary root must not change them.
build/emit.o: src/emit.cpp src/native-cache.h src/explicit-artifact.h src/jit-riscv64.h src/jit-memory.h Makefile $(NATIVE_CONFIG) | build
	$(CXX) $(CXXFLAGS) -DEMIT_VERSION='"$(VERSION)"' \
	  -DEMIT_SHIPPED_FILES='"$(SLDS) $(LIBDATA) $(SUPPORT) emit-libs.scm"' \
	  -DEMIT_PREFIX='"$(PREFIX)"' \
	  -DEMIT_DEFAULT_CC='"$(CC)"' \
	  -DEMIT_DEFAULT_GC_INC='"$(GC_INC)"' \
	  -DEMIT_DEFAULT_GC_LIB='"$(GC_LIB)"' \
	  -c $< -o $@

# Batch bootstrap runner object (change: run-door-user-libraries, decision X):
# tools/regen.sh links this with the batch embed.ll into build/emit-boot to
# drive the self-hosting fixed point.  Not linked into any shipped binary.
build/run-boot.o: src/run-boot.cpp src/jit-riscv64.h Makefile $(NATIVE_CONFIG) | build
	$(CXX) $(CXXFLAGS) -c $< -o $@

# ===========================================================================
# Regeneration: rebuild the committed IR from source, Chez-free (explicit only).
# ===========================================================================
# tools/regen.sh assembles the flat source by ordered `cat` (no prelude prepend) and
# compiles it with the module-aware embedded compiler (via build/emit-boot, the minimal
# batch runner), which auto-imports (scheme base) and iterates {scheme.base.ll, embed.ll}
# to the byte-identical fixed point; then it emits schemec.ll / embed-repl.ll.  It seeds
# the batch runner from the committed IR (building its own host objects), so no prebuilt
# binary prerequisite is needed here; after it, relink every binary from the regenerated IR.
.PHONY: regen
regen:
	@. tools/log.sh; say "regen bootstrap/*.ll + binaries (Chez-free)"
	@start=$$(date +%s); \
	  CC="$(CC)" CXX="$(CXX)" LLVM_CONFIG="$(LLVM_CONFIG)" GC_INC="$(GC_INC)" GC_LIB="$(GC_LIB)" tools/regen.sh && \
	  $(MAKE) all schemec && \
	  { . tools/log.sh; say "regen complete -- committed IR + binaries rebuilt, no Chez  [$$(($$(date +%s) - start))s]"; }

# ===========================================================================
# Complexity catalogue: regenerate docs/COMPLEXITY.md from the tracked tree.
# ===========================================================================
# tools/complexity.sh classifies every git-tracked file by role/component/language
# and splices the generated tables into docs/COMPLEXITY.md between its BEGIN/END
# markers (idempotent; hand-authored prose outside the markers is preserved).  No
# Chez, no compiler build -- just git + wc.
.PHONY: catalogue
catalogue:
	tools/complexity.sh --write

# ===========================================================================
# format: the covered set of hand-authored Scheme sources (change:
# pitch-source-formatting)
# ===========================================================================
# two paths over one policy.  tools/format.sh holds the covered-set resolution,
# the dialect groups, and the pinned formatter identity, so the paths and the
# commit gate cannot disagree about what is covered.
#
# The formatter is an OPTIONAL DEVELOPER TOOL.  Emit compiles pitch, so nothing
# in the build or test path may require it: neither run-all-tests.sh nor
# run-dev-tests.sh calls these targets, and a clean environment builds Emit
# without pitch installed.
#
# Exit status is the script's: 1 means a covered file would change, 2 means the
# invocation or the environment is wrong.  The presence check below is the
# path's own, and exists only to add the install hint; tools/format.sh holds the
# authoritative check, so calling it directly is equally protected.
.PHONY: format format-check
format:
	@. tools/log.sh; command -v pitch >/dev/null 2>&1 || { \
	  say "format pitch is not on PATH -- the formatter is an optional developer tool"; \
	  say "format install bwbensonjr/scheme-pitch and re-run; the build and test path do not need it"; \
	  exit 2; }
	@tools/format.sh

format-check:
	@. tools/log.sh; command -v pitch >/dev/null 2>&1 || { \
	  say "format-check pitch is not on PATH -- the formatter is an optional developer tool"; \
	  say "format-check install bwbensonjr/scheme-pitch and re-run; the build and test path do not need it"; \
	  exit 2; }
	@tools/format.sh --check

# The gate is OPT-IN: installed by this explicit action, never by cloning.  It
# refuses to replace a pre-commit hook it did not write -- the marker line in
# tools/hooks/pre-commit is how it recognizes its own -- so an existing hook is
# a thing to merge by hand, not something a make target silently discards.
.PHONY: install-hooks
install-hooks:
	@. tools/log.sh; \
	  dst="$$(git rev-parse --git-dir)/hooks/pre-commit"; \
	  if [ -e "$$dst" ] && ! grep -q 'emit-format-gate' "$$dst"; then \
	    say "install-hooks refusing to clobber an existing hook -> $$dst"; \
	    say "install-hooks merge tools/hooks/pre-commit into it by hand, or move it aside and re-run"; \
	    exit 2; \
	  fi; \
	  install -m 755 tools/hooks/pre-commit "$$dst"; \
	  say "install-hooks tools/hooks/pre-commit -> $$dst  [staged covered files, skips without pitch]"

# ===========================================================================
# install: the binary PLUS everything the paths need beside it -- the libraries
# (change: manifest-search-path, issue #35) and the support files (change:
# installed-emit-completeness, issue #36).
# ===========================================================================
# Non-baked libraries install at their conventional component paths beneath
# <prefix>/share/emit/lib. The compatibility manifest remains beside that root for
# exact mappings and older projects; executable-relative lookup resolves symlinks.
#
# LIBRARY SOURCE is what ships -- an installed command compiles a needed library on
# demand exactly as an in-repo command does.  Compiled artifacts (.ll/.exports) are
# deliberately NOT part of the install contract; that would put artifact staleness on
# the install surface.
#
# Depends only on $(EMIT): no regen, no Chez, so a release tarball installs with just
# LLVM + libgc + make.  Idempotent -- install over the same prefix twice and the tree
# is the same.
# The manifest's (source ...) paths are manifest-relative, so the installed tree has to
# mirror the repo's lib/ layout rather than flatten it -- and that layout now has two
# directories: lib/scheme for the standard libraries and lib/emit for the internal
# substrate (change: scheme-base-partition).  A glob per directory, and the directories are
# created from the same lists, so adding a library to either needs no edit here.
#
# THE SUPPORT FILES ship too (change: installed-emit-completeness, issue #36).  The
# emit build command needs two files that are neither the binary nor a library --
# tools/llvm-env.sh, which discovers the C toolchain, and src/runtime/runtime.c, which
# is compiled into every delivered executable -- and without them emit build was the
# one path that did not work from an install.  tools/log.sh is here because
# llvm-env.sh SOURCES it for its narration: shipping the script alone would install
# one that fails on its first line.
#
# Each lands at its REPO-RELATIVE SUBPATH under $(SHAREDIR), the same mirroring rule
# the lib/ sources follow, so the binary's support-file lookup is one function with no
# per-file path rewriting and a support file added later needs no edit to it.
# Executable bit for the script, 644 for the sources it does not run.
BINDIR   := $(DESTDIR)$(PREFIX)/bin
SHAREDIR := $(DESTDIR)$(PREFIX)/share/emit
LIBDIRS  := lib/scheme lib/emit lib/srfi
SLDS     := $(foreach d,$(LIBDIRS),$(wildcard $(d)/*.sld))
LIBDATA  := lib/scheme/char-data.scm lib/scheme/char-category.scm lib/srfi/1.scm lib/srfi/2.scm \
            lib/srfi/8.scm lib/srfi/227.scm lib/srfi/64.scm \
            lib/srfi/64/simple-runner.scm lib/srfi/64/source-info.scm \
            lib/srfi/README.md lib/srfi/upstream.sha256 lib/srfi/27-LICENSE.txt \
            lib/srfi/132-LICENSE.txt $(sort $(wildcard lib/srfi/132/*.scm)) \
            lib/srfi/152-LICENSE.txt $(sort $(wildcard lib/srfi/152/*.scm))
LIBDATADIRS := $(sort $(foreach f,$(LIBDATA),$(dir $(f))))
SUPPORT_EXEC := tools/llvm-env.sh tools/log.sh
SUPPORT_DATA := src/runtime/runtime.c tools/pkg.scm
SUPPORT      := $(SUPPORT_EXEC) $(SUPPORT_DATA)
SUPPORTDIRS  := $(sort $(foreach f,$(SUPPORT),$(dir $(f))))

# THE PACKAGE TOOLCHAIN PIN (change: low-cost-distribution-channels, design D1).  Installed
# Emit rediscovers its AOT toolchain at run time, which follows a source-build user's LLVM
# upgrades but lets a package that declared one LLVM major link with whatever clang is on
# PATH.  `make install TOOLCHAIN_PIN=1` records the toolchain this build used in
# share/emit/package/toolchain.env, which tools/llvm-env.sh prefers over discovery (explicit
# environment overrides still win).  The values are recorded as given, never resolved, so a
# recipe passes stable paths (Homebrew opt/, Nix store) as build inputs.  CC defaults to the
# LLVM directory's clang rather than a bare `clang` from PATH, which would pin nothing.
TOOLCHAIN_PIN ?=
PIN_CC := $(if $(TOOLCHAIN_INPUT_CC),$(CC),$(LLVM_BIN)/clang)

# THE SHARED LIBRARY CACHE (change: prebuilt-shared-stdlib-cache, design D4).  Once the
# payload is in place, the installed binary prepares share/emit/library-cache: the shipped
# libraries compiled by THIS executable, readable by every user and consulted before their
# own cache.  It needs the final location -- entries record their source paths and the
# binary's digest -- so a DESTDIR stage defers it, as does WARM_STDLIB=0.  Failure is
# reported and never fails the install; the payload is complete without the cache.
WARM_STDLIB ?= 1

.PHONY: install
install: $(EMIT)
	@. tools/log.sh; say "install emit -> $(DESTDIR)$(PREFIX)  [prefix $(PREFIX)]"
	@install -d "$(BINDIR)" $(foreach d,$(LIBDIRS),"$(SHAREDIR)/$(d)") \
	  $(foreach d,$(LIBDATADIRS),"$(SHAREDIR)/$(d)") \
	  $(foreach d,$(SUPPORTDIRS),"$(SHAREDIR)/$(d)")
	@install -m 755 $(EMIT) "$(BINDIR)/emit"
	@install -m 644 emit-libs.scm "$(SHAREDIR)/emit-libs.scm"
	@$(foreach d,$(LIBDIRS),install -m 644 $(wildcard $(d)/*.sld) "$(SHAREDIR)/$(d)/";)
	@$(foreach f,$(LIBDATA),install -m 644 $(f) "$(SHAREDIR)/$(f)";)
	@$(foreach f,$(SUPPORT_EXEC),install -m 755 $(f) "$(SHAREDIR)/$(f)";)
	@$(foreach f,$(SUPPORT_DATA),install -m 644 $(f) "$(SHAREDIR)/$(f)";)
	@. tools/log.sh; \
	  say "install $(EMIT) -> $(BINDIR)/emit  [$$(bytes $(BINDIR)/emit) bytes]"; \
	  say "install emit-libs.scm + $(words $(SLDS)) library source(s) + $(words $(LIBDATA)) include(s) -> $(SHAREDIR)"; \
	  say "install $(words $(SUPPORT)) support file(s) -> $(SHAREDIR)  [$(SUPPORT)]"
ifneq ($(TOOLCHAIN_PIN),)
	@. tools/log.sh; \
	  pin_cc='$(PIN_CC)'; \
	  case "$$pin_cc" in /*) ;; *) say "install: TOOLCHAIN_PIN needs an absolute CC, got '$$pin_cc'" >&2; exit 2 ;; esac; \
	  major=$$('$(LLVM_CONFIG)' --version 2>/dev/null); major=$${major%%.*}; \
	  [ -n "$$major" ] || { say "install: TOOLCHAIN_PIN cannot read the LLVM version from '$(LLVM_CONFIG)'" >&2; exit 2; }; \
	  install -d "$(SHAREDIR)/package"; \
	  { printf '%s\n' '# Package toolchain pin written by make install TOOLCHAIN_PIN=1.' \
	      '# Read (never sourced) by tools/llvm-env.sh; explicit environment overrides still win.'; \
	    printf 'EMIT_LLVM_MAJOR=%s\n' "$$major"; \
	    printf '%s\n' 'EMIT_LLVM_BIN=$(LLVM_BIN)' "CC=$$pin_cc" \
	      'GC_INC=$(GC_INC)' 'GC_LIB=$(GC_LIB)' 'GC_DYLIB=$(GC_DYLIB)'; \
	  } > "$(SHAREDIR)/package/toolchain.env"; \
	  chmod 644 "$(SHAREDIR)/package/toolchain.env"; \
	  say "install toolchain pin -> $(SHAREDIR)/package/toolchain.env  [LLVM $$major, CC $$pin_cc]"
endif
	@. tools/log.sh; \
	  if [ -n "$(DESTDIR)" ]; then reason='DESTDIR staging'; \
	  elif [ "$(WARM_STDLIB)" = 0 ]; then reason='WARM_STDLIB=0'; \
	  else reason=; fi; \
	  if [ -n "$$reason" ]; then \
	    say "install: defer library preparation ($$reason); run emit build --stdlib as the end user"; \
	  elif ! EMIT_SHARED_CACHE="$(SHAREDIR)/library-cache" "$(BINDIR)/emit" build --stdlib --shared; then \
	    printf '%s\n' 'install: library preparation failed; retry emit build --stdlib --shared, or emit build --stdlib as the end user' >&2; \
	  else \
	    say "install shared library cache -> $(SHAREDIR)/library-cache  [$$(du -sk "$(SHAREDIR)/library-cache" | cut -f1) KB]"; \
	  fi

# UNINSTALL removes exactly what `make install` writes under the same PREFIX/DESTDIR: bin/emit,
# the manifest, library sources, includes, support files, and an optional toolchain pin.  It then
# prunes directories under share/emit only when they are empty, so a file it did not install --
# one from a different release's file list, or one a user added -- is reported and left in place.
# The shared library cache is the exception: it is wholly derived, so its directory goes whole,
# along with any temporary sibling an interrupted preparation left.  It builds nothing.
INSTALLED_SHARE := emit-libs.scm $(SLDS) $(LIBDATA) $(SUPPORT) package/toolchain.env

.PHONY: uninstall
uninstall:
	@. tools/log.sh; \
	  removed=0; \
	  for f in "$(BINDIR)/emit" $(foreach f,$(INSTALLED_SHARE),"$(SHAREDIR)/$(f)"); do \
	    if [ -e "$$f" ] || [ -L "$$f" ]; then rm -f "$$f" && removed=$$((removed + 1)); fi; \
	  done; \
	  for d in "$(SHAREDIR)"/library-cache "$(SHAREDIR)"/library-cache.tmp-* \
	           "$(SHAREDIR)"/library-cache.old-*; do \
	    if [ -d "$$d" ]; then rm -rf "$$d" && removed=$$((removed + 1)); fi; \
	  done; \
	  if [ -d "$(SHAREDIR)" ]; then find "$(SHAREDIR)" -depth -type d -empty -exec rmdir {} \; ; fi; \
	  say "uninstall emit <- $(DESTDIR)$(PREFIX)  [$$removed file(s) removed]"; \
	  if [ -d "$(SHAREDIR)" ]; then \
	    say "uninstall: left $(SHAREDIR) in place; it holds files this checkout did not install:" >&2; \
	    find "$(SHAREDIR)" -type f | sed 's/^/  /' >&2; \
	  fi

# build/ is a real directory (order-only prerequisite), not a phony target.
build:
	mkdir -p build

# A real file named FORCE is never created.  It lets the two content-sensitive generated files
# check their external inputs on each invocation without making downstream targets perpetually old.
FORCE:

# clean removes the binaries and every build/ intermediate, but LEAVES the
# committed bootstrap/*.ll (checked-in inputs; rebuild them with 'make regen').
.PHONY: clean
clean:
	rm -f $(EMIT) $(SCHEMEC) \
	      build/emit.o build/run-boot.o build/runtime-host.o \
	      build/emit-boot build/emit-boot-next \
	      build/schemec build/schemec-next \
	      build/schemec.scm build/embed.scm build/embed-repl.scm \
	      build/baked-library-source.scm build/T-*.scm \
	      build/schemec.ll build/schemec.ll.check build/llvm.mk $(NATIVE_CONFIG)
	@echo "note: committed bootstrap/*.ll are checked-in inputs, left in place"
	@echo "      (rebuild from source with 'make regen')"
