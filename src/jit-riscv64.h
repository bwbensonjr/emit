// jit-riscv64.h -- riscv64 JIT call stubs that keep Scheme arguments intact (change:
// fix-riscv64-jit-and-aot, design D1; issue #246).
//
// Every Scheme function uses `fastcc i64 (self, argc, a0 ... a{K-1}, ptr overflow)`. On
// riscv64, LLVM's fastcc passes integer arguments in a0-a7 and then t3-t6, so with K = 8
// the ninth machine argument rides in t3. JITLink's stock riscv64 stub for a call to a
// symbol outside the current graph is `auipc t3; ld t3; jr t3; nop`, which overwrites
// that argument: `(list 0 1 2 3 4 5 6)` across the (scheme base) boundary printed an
// address in its last position.
//
// The plugin below runs ahead of JITLink's GOT/PLT builder in PostPrunePasses. For each
// external call edge that builder would stub, it creates (once per target per graph) a
// pointer block and a stub that uses t1 instead:
//
//   auipc t1, %pcrel_hi(ptr)    17 03 00 00
//   ld    t1, %pcrel_lo(ptr)(t1) 03 33 03 00
//   jr    t1                    67 00 03 00
//   nop                         13 00 00 00
//
// and retargets the call to it. The retargeted call points at a defined symbol, so the
// stock builder skips it. t1 is safe: fastcc never passes an argument in t0-t2, and the
// C convention lets a PLT stub clobber it, so calls into the C runtime stay correct too.
// GOT edges for data are left to the stock builder.
//
// Everything here, includes and all, is inside the riscv64 guard: on aarch64 and x86-64
// this header expands to nothing, so the preprocessed JIT hosts are unchanged (design
// D3). The plugin can go once every supported LLVM ships a riscv64 stub that avoids t3.
#pragma once

#if defined(__riscv) && __riscv_xlen == 64

#include "llvm/ExecutionEngine/JITLink/JITLink.h"
#include "llvm/ExecutionEngine/JITLink/riscv.h"
#include "llvm/ExecutionEngine/Orc/LLJIT.h"
#include "llvm/ExecutionEngine/Orc/ObjectLinkingLayer.h"
#include "llvm/Support/Error.h"

#include <cstdlib>
#include <cstring>
#include <map>
#include <memory>
#include <vector>

namespace emit_riscv64 {

// One-line narration for the installation, shared by both JIT hosts (docs/OUTPUT.md).
inline const char *jit_stub_note() {
  return "install riscv64 call stubs -> JITLink object layer  [scratch t1, not t3; #246]";
}

// The bootstrap runner has no narration layer of its own; this is its verbose test.
inline bool verbose_requested() {
  const char *v = std::getenv("EMIT_VERBOSITY");
  return v && (!std::strcmp(v, "verbose") || !std::strcmp(v, "v") || !std::strcmp(v, "2"));
}

class T1CallStubPlugin : public llvm::orc::ObjectLinkingLayer::Plugin {
public:
  void modifyPassConfig(llvm::orc::MaterializationResponsibility &,
                        llvm::jitlink::LinkGraph &G,
                        llvm::jitlink::PassConfiguration &Config) override {
    if (G.getTargetTriple().getArch() != llvm::Triple::riscv64) return;
    Config.PostPrunePasses.insert(Config.PostPrunePasses.begin(), add_t1_stubs);
  }
  llvm::Error notifyFailed(llvm::orc::MaterializationResponsibility &) override {
    return llvm::Error::success();
  }
  llvm::Error notifyRemovingResources(llvm::orc::JITDylib &, llvm::orc::ResourceKey) override {
    return llvm::Error::success();
  }
  void notifyTransferringResources(llvm::orc::JITDylib &, llvm::orc::ResourceKey,
                                   llvm::orc::ResourceKey) override {}

private:
  // The same edges JITLink's riscv64 builder treats as external branches.
  static bool is_external_call(llvm::jitlink::Edge &E) {
    using namespace llvm::jitlink::riscv;
    auto K = E.getKind();
    return (K == R_RISCV_CALL || K == R_RISCV_CALL_PLT || K == CallRelaxable) &&
           !E.getTarget().isDefined();
  }

  static llvm::Error add_t1_stubs(llvm::jitlink::LinkGraph &G) {
    // llvm brings MemProt's bitmask operators into scope, as JITLink's own sources do.
    using namespace llvm;
    using namespace llvm::jitlink;
    static const char NullPointer[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    static const char StubContent[16] = {
        0x17, 0x03, 0x00, 0x00,  // auipc t1, 0
        0x03, 0x33, 0x03, 0x00,  // ld    t1, 0(t1)
        0x67, 0x00, 0x03, 0x00,  // jr    t1
        0x13, 0x00, 0x00, 0x00}; // nop

    // Collect first: creating blocks below must not disturb the walk.
    std::vector<Edge *> calls;
    for (Block *B : G.blocks())
      for (Edge &E : B->edges())
        if (is_external_call(E)) calls.push_back(&E);
    if (calls.empty()) return llvm::Error::success();

    Section &Pointers = G.createSection("$__EMIT_T1_GOT", llvm::orc::MemProt::Read);
    Section &Stubs = G.createSection("$__EMIT_T1_STUBS",
                                     llvm::orc::MemProt::Read | llvm::orc::MemProt::Exec);
    std::map<Symbol *, Symbol *> stub_for;
    for (Edge *E : calls) {
      Symbol &Target = E->getTarget();
      Symbol *&Stub = stub_for[&Target];
      if (!Stub) {
        Block &P = G.createContentBlock(Pointers, llvm::ArrayRef<char>(NullPointer, 8),
                                        llvm::orc::ExecutorAddr(), 8, 0);
        P.addEdge(riscv::R_RISCV_64, 0, Target, 0);
        Symbol &PSym = G.addAnonymousSymbol(P, 0, 8, false, false);
        Block &S = G.createContentBlock(Stubs, llvm::ArrayRef<char>(StubContent, 16),
                                        llvm::orc::ExecutorAddr(), 4, 0);
        S.addEdge(riscv::R_RISCV_CALL, 0, PSym, 0);
        Stub = &G.addAnonymousSymbol(S, 0, 16, true, false);
      }
      E->setKind(riscv::R_RISCV_CALL);
      E->setTarget(*Stub);
    }
    return llvm::Error::success();
  }
};

// Install the plugin on a freshly built LLJIT. An object layer other than JITLink's
// would run without the fix, so that is an error rather than a silent skip.
inline llvm::Error install_jit_stubs(llvm::orc::LLJIT &J) {
  auto *Layer = llvm::dyn_cast<llvm::orc::ObjectLinkingLayer>(&J.getObjLinkingLayer());
  if (!Layer)
    return llvm::make_error<llvm::StringError>(
        "riscv64 JIT needs JITLink's ObjectLinkingLayer to install its t1 call stubs "
        "(issue #246), but the LLJIT object layer is a different kind",
        llvm::inconvertibleErrorCode());
  Layer->addPlugin(std::make_shared<T1CallStubPlugin>());
  return llvm::Error::success();
}

}  // namespace emit_riscv64

#endif
