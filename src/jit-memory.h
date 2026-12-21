// jit-memory.h -- a JITLink memory manager that packs small modules into shared pages.
//
// Change repl-memory-and-streaming-file-ports, design D1 and D2 (issue #288).
//
// LLVM's InProcessMemoryManager rounds every segment of every linked module up to whole
// pages.  The REPL links one module per form, so each definition held three pages (code,
// read-only data, and the data page holding its global slot), 48 KB on a 16 KB page
// platform, for a few hundred bytes of code.  This manager keeps one arena per memory
// protection and places each segment at the arena's next suitably aligned address, so
// segments from many modules share pages.
//
// Address range.  All arenas carve their chunks from one reservation of address space,
// mapped without access at creation.  A graph's segments therefore lie within the
// reservation, which keeps the PC-relative references between a graph's code and its
// data (small code model) and the 32-bit offsets of compact unwind in range.
//
// Reprotection.  A segment is written while it is in flight: between allocate, which
// lays out its content, and finalize, which runs after JITLink applies fixups.  The pages
// it touches are made writable for that time, and may hold code or constants of modules
// linked earlier.  ORC can allocate one graph, then link another to resolve the first
// graph's symbols, and finalize the second before the first; so a page goes back to its
// arena's protection only when no in-flight segment touches it, which a per-page count
// tracks.  Reprotecting a page that holds earlier code is safe because one thread runs
// Scheme and the runtime, the JIT has no compile threads (the host checks), and no JIT
// code runs while a module is being linked: finalize restores the protection before the
// host returns into JIT code.
//
// Freed ranges go to a first-fit free list and are reused within the session.  Nothing is
// returned to the operating system before the manager is destroyed.
//
// The arena logic does not depend on LLVM, so a host-side unit check can include this
// header with EMIT_JIT_MEMORY_ARENA_ONLY defined (test/jit-memory-arena-check.cpp).
#ifndef EMIT_JIT_MEMORY_H
#define EMIT_JIT_MEMORY_H

#include <sys/mman.h>
#include <unistd.h>

#include <cstddef>
#include <cstdint>
#include <cstring>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <type_traits>
#include <vector>

namespace emit_jit_memory {

inline size_t page_size() {
  static size_t size = (size_t)sysconf(_SC_PAGESIZE);
  return size;
}

inline uintptr_t align_up(uintptr_t value, size_t align) {
  return (value + align - 1) & ~(uintptr_t)(align - 1);
}

// One contiguous range of address space, mapped without access, divided into equal
// slots that are used in increasing address order.  Chunks are carved from a slot in page
// multiples and given their arena's protection.  The manager gives each protection its
// own slot, in the order LLVM's stock layout places a graph's segments (read-only, then
// read-write, then code), because compact unwind measures a graph's functions forward
// from its header, which sits in the read-only segment.
class Reservation {
public:
  Reservation(size_t slots, size_t slot_bytes) : slot_bytes_(slot_bytes) {
    size_t bytes = slots * slot_bytes;
    void *p = mmap(nullptr, bytes, PROT_NONE, MAP_PRIVATE | MAP_ANON | MAP_NORESERVE, -1, 0);
    if (p != MAP_FAILED) {
      base_ = (uintptr_t)p;
      size_ = bytes;
      for (size_t i = 0; i < slots; ++i) next_.push_back(base_ + i * slot_bytes);
    }
  }
  ~Reservation() {
    if (base_) munmap((void *)base_, size_);
  }
  Reservation(const Reservation &) = delete;
  Reservation &operator=(const Reservation &) = delete;

  bool valid() const { return base_ != 0; }
  size_t size() const { return size_; }
  uintptr_t base() const { return base_; }

  // Carve BYTES (a page multiple) from SLOT with protection PROT; 0 when the slot is
  // exhausted or the protection is refused.
  uintptr_t take(size_t slot, size_t bytes, int prot) {
    if (!base_ || slot >= next_.size()) return 0;
    uintptr_t at = next_[slot];
    if (at + bytes > base_ + (slot + 1) * slot_bytes_) return 0;
    if (mprotect((void *)at, bytes, prot) != 0) return 0;
    next_[slot] += bytes;
    return at;
  }

private:
  uintptr_t base_ = 0;
  size_t size_ = 0;
  size_t slot_bytes_;
  std::vector<uintptr_t> next_;
};

// Allocation by moving a pointer forward through chunks of one protection, with a
// first-fit free list of returned ranges.  Not thread-safe; the manager locks.
class Arena {
public:
  Arena(Reservation &reservation, size_t slot, int prot, size_t chunk_bytes)
      : reservation_(reservation), slot_(slot), prot_(prot), chunk_bytes_(chunk_bytes) {}

  int prot() const { return prot_; }
  size_t live_bytes() const { return live_; }
  size_t mapped_bytes() const { return mapped_; }

  // SIZE bytes aligned to ALIGN (a power of two); 0 when the reservation is exhausted.
  uintptr_t allocate(size_t size, size_t align) {
    if (size == 0) size = 1;
    if (align == 0) align = 1;
    for (auto it = free_.begin(); it != free_.end(); ++it) {
      uintptr_t start = it->first, end = it->first + it->second;
      uintptr_t at = align_up(start, align);
      if (at + size > end) continue;
      free_.erase(it);
      if (at > start) keep_fragment(start, at - start);
      if (at + size < end) keep_fragment(at + size, end - (at + size));
      live_ += size;
      return at;
    }
    uintptr_t at = align_up(next_, align);
    if (next_ == 0 || at + size > limit_) {
      size_t want = align_up(size + align, page_size());
      size_t bytes = want > chunk_bytes_ ? want : chunk_bytes_;
      uintptr_t chunk = reservation_.take(slot_, bytes, prot_);
      if (!chunk) return 0;
      mapped_ += bytes;
      // The rest of the old chunk stays usable through the free list.
      if (next_ != 0 && limit_ > next_) keep_fragment(next_, limit_ - next_);
      next_ = chunk;
      limit_ = chunk + bytes;
      at = align_up(next_, align);
    }
    if (at > next_) keep_fragment(next_, at - next_);
    next_ = at + size;
    live_ += size;
    return at;
  }

  void release(uintptr_t at, size_t size) {
    if (size == 0) size = 1;
    live_ -= size;
    release_range(at, size);
  }

  size_t free_ranges() const { return free_.size(); }

private:
  // Alignment padding and the remnant of a split range are smaller than any later
  // request when they are this small.  They are not recorded: the first-fit walk would
  // step over one per form forever, making a long session quadratic.
  static constexpr size_t kMinFragment = 64;
  void keep_fragment(uintptr_t at, size_t size) {
    if (size >= kMinFragment) release_range(at, size);
  }

  // Add [at, at + size) to the free list, merging with its neighbors.
  void release_range(uintptr_t at, size_t size) {
    auto next = free_.lower_bound(at);
    if (next != free_.end() && at + size == next->first) {
      size += next->second;
      next = free_.erase(next);
    }
    if (next != free_.begin()) {
      auto prev = std::prev(next);
      if (prev->first + prev->second == at) {
        prev->second += size;
        return;
      }
    }
    free_[at] = size;
  }

  Reservation &reservation_;
  size_t slot_;
  int prot_;
  size_t chunk_bytes_;
  uintptr_t next_ = 0, limit_ = 0;
  size_t live_ = 0, mapped_ = 0;
  std::map<uintptr_t, size_t> free_;
};

// Counts, per page, the in-flight segments that need it writable.  A page is made
// writable when its count leaves zero and gets PROT back when the count returns to zero.
class WritablePages {
public:
  bool acquire(uintptr_t at, size_t size) {
    for (uintptr_t page : pages(at, size))
      if (count_[page]++ == 0 &&
          mprotect((void *)page, page_size(), PROT_READ | PROT_WRITE) != 0)
        return false;
    return true;
  }
  bool release(uintptr_t at, size_t size, int prot) {
    bool ok = true;
    for (uintptr_t page : pages(at, size)) {
      auto it = count_.find(page);
      if (it == count_.end()) continue;
      if (--it->second == 0) {
        count_.erase(it);
        if (mprotect((void *)page, page_size(), prot) != 0) ok = false;
      }
    }
    return ok;
  }
  size_t held() const { return count_.size(); }

private:
  static std::vector<uintptr_t> pages(uintptr_t at, size_t size) {
    std::vector<uintptr_t> out;
    uintptr_t first = at & ~(uintptr_t)(page_size() - 1);
    for (uintptr_t page = first; page < at + (size ? size : 1); page += page_size())
      out.push_back(page);
    return out;
  }
  std::map<uintptr_t, int> count_;
};

}  // namespace emit_jit_memory

#ifndef EMIT_JIT_MEMORY_ARENA_ONLY

#include "llvm/ExecutionEngine/JITLink/JITLinkMemoryManager.h"
#include "llvm/ExecutionEngine/Orc/Shared/AllocationActions.h"
#include "llvm/Support/Memory.h"

namespace emit_jit_memory {

class PackingMemoryManager : public llvm::jitlink::JITLinkMemoryManager {
public:
  // Four slots of 256 MiB: read-only, read-write, code, and any other protection.  The
  // whole reservation stays within the +/-2 GiB of x86_64's small code model.
  static constexpr size_t kSlots = 4;
  static constexpr size_t kSlotBytes = (size_t)256 << 20;
  static constexpr size_t kReservationBytes = kSlots * kSlotBytes;
  static constexpr size_t kChunkBytes = (size_t)256 << 10;

  static llvm::Expected<std::unique_ptr<PackingMemoryManager>> Create() {
    auto manager = std::unique_ptr<PackingMemoryManager>(new PackingMemoryManager());
    if (!manager->reservation_.valid())
      return llvm::make_error<llvm::StringError>(
          "packed JIT memory: cannot reserve " + std::to_string(kReservationBytes >> 20) +
              " MiB of address space (EMIT_JIT_MEMORY=pages uses LLVM's manager)",
          llvm::inconvertibleErrorCode());
    return std::move(manager);
  }

  using llvm::jitlink::JITLinkMemoryManager::allocate;
  using llvm::jitlink::JITLinkMemoryManager::deallocate;

  void allocate(const llvm::jitlink::JITLinkDylib *, llvm::jitlink::LinkGraph &G,
                OnAllocatedFunction OnAllocated) override;
  void deallocate(std::vector<FinalizedAlloc> Allocs,
                  OnDeallocatedFunction OnDeallocated) override;

  // One line per arena that was used: "PROT LIVE bytes, N pages mapped".
  std::vector<std::string> report() {
    std::lock_guard<std::mutex> lock(mutex_);
    std::vector<std::string> lines;
    for (auto &entry : arenas_) {
      Arena &arena = *entry.second;
      lines.push_back(prot_name(arena.prot()) + " " + std::to_string(arena.live_bytes()) +
                      " bytes, " + std::to_string(arena.mapped_bytes() / page_size()) +
                      " pages mapped");
    }
    return lines;
  }

private:
  class InFlight;

  // A placed segment.  WRITABLE marks one whose pages are held writable while in flight.
  struct Piece {
    Arena *arena;
    uintptr_t at;
    size_t size;
    bool exec;
    bool writable;
    bool finalize_lifetime;
  };

  struct FinalizedInfo {
    std::vector<Piece> pieces;
    std::vector<llvm::orc::shared::WrapperFunctionCall> dealloc_actions;
  };

  PackingMemoryManager() : reservation_(kSlots, kSlotBytes) {}

  static size_t slot_for(int prot) {
    switch (prot) {
      case PROT_READ: return 0;
      case PROT_READ | PROT_WRITE: return 1;
      case PROT_READ | PROT_EXEC: return 2;
      default: return 3;
    }
  }

  static std::string prot_name(int prot) {
    std::string s;
    s += (prot & PROT_READ) ? 'r' : '-';
    s += (prot & PROT_WRITE) ? 'w' : '-';
    s += (prot & PROT_EXEC) ? 'x' : '-';
    return s;
  }

  static int sys_prot(llvm::orc::MemProt prot) {
    using Bits = std::underlying_type_t<llvm::orc::MemProt>;
    Bits bits = static_cast<Bits>(prot);
    int out = 0;
    if (bits & static_cast<Bits>(llvm::orc::MemProt::Read)) out |= PROT_READ;
    if (bits & static_cast<Bits>(llvm::orc::MemProt::Write)) out |= PROT_WRITE;
    if (bits & static_cast<Bits>(llvm::orc::MemProt::Exec)) out |= PROT_EXEC;
    return out;
  }

  // The arena for PROT, created on first use.  Finalize-lifetime segments that do not
  // execute share one read-write scratch arena: they are released right after finalize
  // and nothing reads them under their nominal protection.
  Arena &arena_for(int prot) {
    auto &slot = arenas_[prot];
    if (!slot) slot = std::make_unique<Arena>(reservation_, slot_for(prot), prot, kChunkBytes);
    return *slot;
  }

  // Return a piece's range, restoring its pages' protection if it held them writable.
  bool drop_piece(const Piece &piece) {
    bool ok = true;
    if (piece.writable) ok = writable_.release(piece.at, piece.size, piece.arena->prot());
    piece.arena->release(piece.at, piece.size);
    return ok;
  }

  Reservation reservation_;
  std::map<int, std::unique_ptr<Arena>> arenas_;
  WritablePages writable_;
  std::mutex mutex_;
};

class PackingMemoryManager::InFlight : public llvm::jitlink::JITLinkMemoryManager::InFlightAlloc {
public:
  InFlight(PackingMemoryManager &manager, llvm::jitlink::LinkGraph &G,
           llvm::jitlink::BasicLayout layout, std::vector<Piece> pieces)
      : manager_(manager), graph_(&G), layout_(std::move(layout)), pieces_(std::move(pieces)) {}

  void finalize(OnFinalizedFunction OnFinalized) override {
    std::vector<Piece> standard;
    {
      std::lock_guard<std::mutex> lock(manager_.mutex_);
      // Give every touched page its arena's protection back, unless another in-flight
      // segment still writes it, then make new code visible to instruction fetch.
      bool protected_ok = true;
      for (Piece &piece : pieces_) {
        if (piece.writable &&
            !manager_.writable_.release(piece.at, piece.size, piece.arena->prot()))
          protected_ok = false;
        piece.writable = false;
        if (piece.exec) llvm::sys::Memory::InvalidateInstructionCache((void *)piece.at, piece.size);
        if (!piece.finalize_lifetime) standard.push_back(piece);
      }
      if (!protected_ok) {
        release_all_locked();
        OnFinalized(llvm::make_error<llvm::StringError>(
            "packed JIT memory: cannot restore page protection after linking " +
                graph_->getName() + " (EMIT_JIT_MEMORY=pages uses LLVM's manager)",
            llvm::inconvertibleErrorCode()));
        return;
      }
    }
    auto dealloc_actions = llvm::orc::shared::runFinalizeActions(graph_->allocActions());
    std::lock_guard<std::mutex> lock(manager_.mutex_);
    if (!dealloc_actions) {
      release_all_locked();
      OnFinalized(dealloc_actions.takeError());
      return;
    }
    for (Piece &piece : pieces_)
      if (piece.finalize_lifetime) manager_.drop_piece(piece);
    pieces_.clear();
    graph_ = nullptr;
    auto *info = new FinalizedInfo{std::move(standard), std::move(*dealloc_actions)};
    OnFinalized(FinalizedAlloc(llvm::orc::ExecutorAddr::fromPtr(info)));
  }

  void abandon(OnAbandonedFunction OnAbandoned) override {
    std::lock_guard<std::mutex> lock(manager_.mutex_);
    bool ok = release_all_locked();
    graph_ = nullptr;
    if (ok) OnAbandoned(llvm::Error::success());
    else
      OnAbandoned(llvm::make_error<llvm::StringError>(
          "packed JIT memory: cannot restore page protection after an abandoned link",
          llvm::inconvertibleErrorCode()));
  }

private:
  bool release_all_locked() {
    bool ok = true;
    for (Piece &piece : pieces_)
      if (!manager_.drop_piece(piece)) ok = false;
    pieces_.clear();
    return ok;
  }

  PackingMemoryManager &manager_;
  llvm::jitlink::LinkGraph *graph_;
  llvm::jitlink::BasicLayout layout_;
  std::vector<Piece> pieces_;
};

inline void PackingMemoryManager::allocate(const llvm::jitlink::JITLinkDylib *,
                                           llvm::jitlink::LinkGraph &G,
                                           OnAllocatedFunction OnAllocated) {
  llvm::jitlink::BasicLayout layout(G);
  std::vector<Piece> pieces;
  std::unique_lock<std::mutex> lock(mutex_);
  auto fail = [&](const std::string &message) {
    for (Piece &piece : pieces) drop_piece(piece);
    lock.unlock();
    OnAllocated(llvm::make_error<llvm::StringError>("packed JIT memory: " + message +
                                                        " for " + G.getName(),
                                                    llvm::inconvertibleErrorCode()));
  };
  for (auto &entry : layout.segments()) {
    const auto &group = entry.first;
    auto &segment = entry.second;
    int prot = sys_prot(group.getMemProt());
    bool exec = (prot & PROT_EXEC) != 0;
    bool finalize_lifetime = group.getMemLifetime() != llvm::orc::MemLifetime::Standard;
    Arena &arena = (finalize_lifetime && !exec) ? arena_for(PROT_READ | PROT_WRITE)
                                                : arena_for(prot);
    size_t size = (size_t)(segment.ContentSize + segment.ZeroFillSize);
    uintptr_t at = arena.allocate(size, (size_t)segment.Alignment.value());
    if (!at) return fail("the " + std::to_string(kSlotBytes >> 20) + " MiB " +
                         prot_name(arena.prot()) + " slot of the reservation is exhausted");
    bool writable = arena.prot() != (PROT_READ | PROT_WRITE);
    pieces.push_back(Piece{&arena, at, size ? size : 1, exec, writable, finalize_lifetime});
    if (writable && !writable_.acquire(at, size))
      return fail("cannot make pages writable (EMIT_JIT_MEMORY=pages uses LLVM's manager)");
    // Fresh chunk memory is zero, but a reused range is not; zero-fill blocks need it.
    std::memset((void *)at, 0, size);
    segment.WorkingMem = (char *)at;
    segment.Addr = llvm::orc::ExecutorAddr(at);
  }
  lock.unlock();
  if (auto err = layout.apply()) {
    std::lock_guard<std::mutex> relock(mutex_);
    for (Piece &piece : pieces) drop_piece(piece);
    OnAllocated(std::move(err));
    return;
  }
  OnAllocated(std::make_unique<InFlight>(*this, G, std::move(layout), std::move(pieces)));
}

inline void PackingMemoryManager::deallocate(std::vector<FinalizedAlloc> Allocs,
                                             OnDeallocatedFunction OnDeallocated) {
  llvm::Error err = llvm::Error::success();
  for (auto &alloc : Allocs) {
    auto *info = alloc.release().toPtr<FinalizedInfo *>();
    if (auto action_err = llvm::orc::shared::runDeallocActions(info->dealloc_actions))
      err = llvm::joinErrors(std::move(err), std::move(action_err));
    {
      std::lock_guard<std::mutex> lock(mutex_);
      for (Piece &piece : info->pieces) drop_piece(piece);
    }
    delete info;
  }
  OnDeallocated(std::move(err));
}

}  // namespace emit_jit_memory

#endif  // EMIT_JIT_MEMORY_ARENA_ONLY
#endif  // EMIT_JIT_MEMORY_H
