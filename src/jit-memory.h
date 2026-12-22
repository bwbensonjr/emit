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
// Address range.  Arenas carve their chunks from a reservation of address space, mapped
// without access at creation.  All of a graph's segments come from one reservation, which
// keeps the PC-relative references between a graph's code and its data (small code model)
// and the 32-bit offsets of compact unwind in range.
//
// Placement (change retention-output-and-jit-fixes, design D5, issue #295).  JIT code
// calls the runtime, which is in the host executable.  JITLink makes such a call a direct
// branch when the target is in reach (+/-128 MiB on arm64) and goes through a stub, a load
// and an indirect branch, when it is not.  One 1 GiB reservation always landed far from
// the host, so every runtime call from packed code took the stub, which made emit run 4
// to 7% slower than LLVM's own manager on call-heavy code.  The address space near the
// host is crowded with libraries, malloc zones and the collector's heap, and holds gaps of
// tens of MiB, not a GiB.  So the manager keeps a chain of small reservations (regions),
// each placed within reach of the host when the address space allows it.  A graph goes to
// the newest region with room, and a new region is made when none has room.  A region out
// of reach still works, through stubs.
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
//
// NEAR, when not 0, is an address that slot REACH_SLOT should lie within REACH bytes of:
// the kernel's own placement is kept when it does, and otherwise page-aligned hints walking
// away from NEAR are tried, each kept only when the kernel honors it.  When none is, the
// kernel's placement is used anyway, and within_reach() says so.
class Reservation {
public:
  Reservation(size_t slots, size_t slot_bytes, uintptr_t near = 0, size_t reach = 0,
              size_t reach_slot = 0)
      : slot_bytes_(slot_bytes) {
    size_t bytes = slots * slot_bytes;
    Span span{reach_slot * slot_bytes, slot_bytes};
    void *p = place(bytes, span, near, reach);
    if (p != MAP_FAILED) {
      base_ = (uintptr_t)p;
      size_ = bytes;
      within_reach_ = near && within(base_, span, near, reach);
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
  size_t slot_bytes() const { return slot_bytes_; }
  bool within_reach() const { return within_reach_; }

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
  static void *map(uintptr_t hint, size_t bytes) {
    return mmap((void *)hint, bytes, PROT_NONE, MAP_PRIVATE | MAP_ANON | MAP_NORESERVE, -1, 0);
  }
  // The part of the reservation that must be in reach: OFFSET and BYTES from its base.
  struct Span {
    size_t offset, bytes;
  };
  static uintptr_t distance(uintptr_t a, uintptr_t b) { return a > b ? a - b : b - a; }
  static bool within(uintptr_t base, Span span, uintptr_t near, size_t reach) {
    uintptr_t at = base + span.offset;
    return distance(at, near) < reach && distance(at + span.bytes, near) < reach;
  }
  // The kernel's placement when it is within reach, else the first honored hint, stepping
  // 2 MiB at a time above NEAR and then below it, else the kernel's placement.
  static void *place(size_t bytes, Span span, uintptr_t near, size_t reach) {
    void *p = map(0, bytes);
    if (!near || p == MAP_FAILED || within((uintptr_t)p, span, near, reach)) return p;
    const size_t step = (size_t)2 << 20;
    for (int below = 0; below < 2; ++below)
      for (size_t offset = step; offset + bytes < reach; offset += step) {
        if (below && near < offset + bytes) break;
        uintptr_t hint = below ? near - offset - bytes : align_up(near + offset, page_size());
        hint &= ~(uintptr_t)(page_size() - 1);
        void *q = map(hint, bytes);
        if (q == MAP_FAILED) continue;
        if ((uintptr_t)q == hint && within(hint, span, near, reach)) {
          munmap(p, bytes);
          return q;
        }
        munmap(q, bytes);
      }
    return p;
  }

  uintptr_t base_ = 0;
  size_t size_ = 0;
  size_t slot_bytes_;
  bool within_reach_ = false;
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
  // A region has four slots: read-only, read-write, code, and any other protection.  A
  // region is small enough to fit the gaps near the host (design D5), and stays far within
  // the +/-2 GiB of x86_64's small code model.  A graph larger than a slot gets a region
  // of its own, sized to fit it.
  static constexpr size_t kSlots = 4;
  static constexpr size_t kSlotBytes = (size_t)2 << 20;
  static constexpr size_t kRegionBytes = kSlots * kSlotBytes;
  static constexpr size_t kChunkBytes = (size_t)256 << 10;
  // A direct branch reaches +/-128 MiB on arm64, the shortest of the supported targets;
  // the margin covers the host's code around NEAR.
  static constexpr size_t kReachBytes = (size_t)120 << 20;

  // NEAR is an address in the host's code, such as a runtime function's: regions are
  // placed within kReachBytes of it when the address space allows.  0 places them
  // wherever the kernel chooses.
  static llvm::Expected<std::unique_ptr<PackingMemoryManager>> Create(uintptr_t near = 0) {
    auto manager = std::unique_ptr<PackingMemoryManager>(new PackingMemoryManager(near));
    if (std::unique_ptr<Region> &early = early_region())
      manager->regions_.push_back(std::move(early));
    else if (!manager->add_region(kSlotBytes))
      return llvm::make_error<llvm::StringError>(
          "packed JIT memory: cannot reserve " + std::to_string(kRegionBytes >> 20) +
              " MiB of address space (EMIT_JIT_MEMORY=pages uses LLVM's manager)",
          llvm::inconvertibleErrorCode());
    return std::move(manager);
  }

  // Reserve the first region now, for the next Create to use.  A host that compiles
  // before it creates its JIT calls this first: compiling grows the collector's heap into
  // the gaps near the host, and the first region is the one most code lands in.
  static void reserve_early(uintptr_t near) {
    if (early_region()) return;
    auto region = std::make_unique<Region>(kSlotBytes, near);
    if (region->reservation.valid()) early_region() = std::move(region);
  }

  using llvm::jitlink::JITLinkMemoryManager::allocate;
  using llvm::jitlink::JITLinkMemoryManager::deallocate;

  void allocate(const llvm::jitlink::JITLinkDylib *, llvm::jitlink::LinkGraph &G,
                OnAllocatedFunction OnAllocated) override;
  void deallocate(std::vector<FinalizedAlloc> Allocs,
                  OnDeallocatedFunction OnDeallocated) override;

  // One line per protection that was used, over all regions: "PROT LIVE bytes, N pages
  // mapped"; then "regions N, M within branch reach of the host".
  std::vector<std::string> report() {
    std::lock_guard<std::mutex> lock(mutex_);
    std::map<int, size_t[2]> totals;   // prot -> live bytes, mapped bytes
    size_t near = 0;
    for (auto &region : regions_) {
      if (region->reservation.within_reach()) ++near;
      for (auto &entry : region->arenas) {
        totals[entry.first][0] += entry.second->live_bytes();
        totals[entry.first][1] += entry.second->mapped_bytes();
      }
    }
    std::vector<std::string> lines;
    for (auto &entry : totals)
      lines.push_back(prot_name(entry.first) + " " + std::to_string(entry.second[0]) +
                      " bytes, " + std::to_string(entry.second[1] / page_size()) +
                      " pages mapped");
    lines.push_back("regions " + std::to_string(regions_.size()) + ", " + std::to_string(near) +
                    " within branch reach of the host");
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

  // One reservation and its arenas, one per protection, created on first use.
  struct Region {
    Reservation reservation;
    std::map<int, std::unique_ptr<Arena>> arenas;
    Region(size_t slot_bytes, uintptr_t near)
        : reservation(kSlots, slot_bytes, near, kReachBytes, slot_for(PROT_READ | PROT_EXEC)) {}
    Arena &arena_for(int prot) {
      auto &slot = arenas[prot];
      if (!slot) slot = std::make_unique<Arena>(reservation, slot_for(prot), prot, kChunkBytes);
      return *slot;
    }
  };

  // One segment of a graph to place: its arena's protection, size and alignment.
  struct Want {
    int prot;
    size_t size;
    size_t align;
    bool exec;
    bool finalize_lifetime;
  };

  static std::unique_ptr<Region> &early_region() {
    static std::unique_ptr<Region> region;
    return region;
  }

  explicit PackingMemoryManager(uintptr_t near) : near_(near) {}

  // A new region with slots of SLOT_BYTES, newest last; false when it cannot be reserved.
  bool add_region(size_t slot_bytes) {
    auto region = std::make_unique<Region>(slot_bytes, near_);
    if (!region->reservation.valid()) return false;
    regions_.push_back(std::move(region));
    return true;
  }

  // Place every wanted segment in REGION, appending to PIECES; on failure, return what was
  // placed there and answer false.
  bool place_in(Region &region, const std::vector<Want> &wants, std::vector<Piece> &pieces) {
    size_t first = pieces.size();
    for (const Want &want : wants) {
      Arena &arena = region.arena_for(want.prot);
      uintptr_t at = arena.allocate(want.size, want.align);
      if (!at) {
        while (pieces.size() > first) {
          drop_piece(pieces.back());
          pieces.pop_back();
        }
        return false;
      }
      // Not yet writable: allocate() marks a piece writable as it acquires its pages.
      pieces.push_back(Piece{&arena, at, want.size ? want.size : 1, want.exec, false,
                             want.finalize_lifetime});
    }
    return true;
  }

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

  // Return a piece's range, restoring its pages' protection if it held them writable.
  bool drop_piece(const Piece &piece) {
    bool ok = true;
    if (piece.writable) ok = writable_.release(piece.at, piece.size, piece.arena->prot());
    piece.arena->release(piece.at, piece.size);
    return ok;
  }

  uintptr_t near_;
  std::vector<std::unique_ptr<Region>> regions_;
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
  // What each segment needs.  Finalize-lifetime segments that do not execute share one
  // read-write scratch arena: they are released right after finalize and nothing reads
  // them under their nominal protection.  Per arena, the most a fresh region must hold.
  std::vector<Want> wants;
  size_t need[kSlots] = {};
  for (auto &entry : layout.segments()) {
    const auto &group = entry.first;
    auto &segment = entry.second;
    int prot = sys_prot(group.getMemProt());
    bool exec = (prot & PROT_EXEC) != 0;
    bool finalize_lifetime = group.getMemLifetime() != llvm::orc::MemLifetime::Standard;
    int arena_prot = (finalize_lifetime && !exec) ? (PROT_READ | PROT_WRITE) : prot;
    size_t size = (size_t)(segment.ContentSize + segment.ZeroFillSize);
    size_t align = (size_t)segment.Alignment.value();
    wants.push_back(Want{arena_prot, size, align, exec, finalize_lifetime});
    need[slot_for(arena_prot)] += align_up(size + align, page_size());
  }
  // The newest region with room, else a new one: slots of kSlotBytes, or larger for a
  // graph that would not fit them.
  bool placed = false;
  for (auto it = regions_.rbegin(); it != regions_.rend() && !placed; ++it)
    placed = place_in(**it, wants, pieces);
  if (!placed) {
    size_t slot_bytes = kSlotBytes;
    for (size_t bytes : need)
      if (align_up(bytes, kChunkBytes) > slot_bytes) slot_bytes = align_up(bytes, kChunkBytes);
    if (!add_region(slot_bytes))
      return fail("cannot reserve " + std::to_string((kSlots * slot_bytes) >> 20) +
                  " MiB of address space for another region");
    if (!place_in(*regions_.back(), wants, pieces))
      return fail("a new region cannot hold the graph");
  }
  size_t index = 0;
  for (auto &entry : layout.segments()) {
    auto &segment = entry.second;
    Piece &piece = pieces[index++];
    size_t size = (size_t)(segment.ContentSize + segment.ZeroFillSize);
    // Marked before acquiring, so a partial acquire is undone when fail drops the piece.
    piece.writable = piece.arena->prot() != (PROT_READ | PROT_WRITE);
    if (piece.writable && !writable_.acquire(piece.at, size))
      return fail("cannot make pages writable (EMIT_JIT_MEMORY=pages uses LLVM's manager)");
    // Fresh chunk memory is zero, but a reused range is not; zero-fill blocks need it.
    std::memset((void *)piece.at, 0, size);
    segment.WorkingMem = (char *)piece.at;
    segment.Addr = llvm::orc::ExecutorAddr(piece.at);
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
