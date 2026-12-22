// jit-memory-arena-check.cpp -- host-side unit check of the packed JIT memory arenas.
//
// Change repl-memory-and-streaming-file-ports, task 2.1.  Builds src/jit-memory.h without
// LLVM (EMIT_JIT_MEMORY_ARENA_ONLY) and checks, over a seeded mix of sizes and
// alignments, that live ranges never overlap, that every range honors its alignment and
// is writable, that freed ranges are reused, that alignment padding does not grow the
// free list, that slots keep their address order, and that a page held writable for an
// in-flight segment gets its protection back.  Also that a reservation placed near an
// address reports truthfully whether its code slot is within reach of it.
// Narration on stderr; exit status 0 when every check passes.
#define EMIT_JIT_MEMORY_ARENA_ONLY
#include "../src/jit-memory.h"

#include <algorithm>
#include <cstdio>
#include <random>
#include <set>

using namespace emit_jit_memory;

static int failures = 0;

static void check(bool ok, const char *what) {
  if (!ok) {
    std::fprintf(stderr, "  FAIL %s\n", what);
    ++failures;
  }
}

struct Live {
  uintptr_t at;
  size_t size;
};

static bool overlaps(const std::vector<Live> &live) {
  std::vector<Live> sorted = live;
  std::sort(sorted.begin(), sorted.end(), [](const Live &a, const Live &b) { return a.at < b.at; });
  for (size_t i = 1; i < sorted.size(); ++i)
    if (sorted[i - 1].at + sorted[i - 1].size > sorted[i].at) return true;
  return false;
}

int main() {
  // A reservation placed near an address (change retention-output-and-jit-fixes, design
  // D5), made first, before the larger reservations below take the space near this code.
  // It is always made, and when it says its code slot is within reach, it is.  Whether
  // the address space near this check's code has room is up to the kernel, so being out
  // of reach is reported, not failed.
  {
    const size_t near_slot = (size_t)2 << 20, reach = (size_t)120 << 20;
    uintptr_t near = (uintptr_t)(void *)&overlaps;
    Reservation placed(4, near_slot, near, reach, 2);
    check(placed.valid(), "a reservation near an address is made");
    uintptr_t code = placed.base() + 2 * near_slot;
    auto distance = [](uintptr_t a, uintptr_t b) { return a > b ? a - b : b - a; };
    bool reached = distance(code, near) < reach && distance(code + near_slot, near) < reach;
    check(placed.within_reach() == reached, "within_reach() says where the code slot is");
    std::fprintf(stderr, "check placement -> code slot %+ld MiB from the check's code (%s)\n",
                 ((long)code - (long)near) >> 20, reached ? "within reach" : "out of reach");
  }

  const size_t slot_bytes = (size_t)64 << 20;
  Reservation reservation(4, slot_bytes);
  check(reservation.valid(), "reservation mapped");
  if (!reservation.valid()) return 1;

  Arena data(reservation, 1, PROT_READ | PROT_WRITE, (size_t)256 << 10);
  std::mt19937 rng(288);
  std::vector<Live> live;
  std::set<uintptr_t> freed;
  size_t reused = 0, allocations = 0;
  const size_t aligns[] = {1, 2, 4, 8, 16, 64, 256, 4096};

  for (int round = 0; round < 20000; ++round) {
    if (!live.empty() && rng() % 3 == 0) {
      size_t i = rng() % live.size();
      data.release(live[i].at, live[i].size);
      freed.insert(live[i].at);
      live.erase(live.begin() + i);
      continue;
    }
    size_t size = 1 + rng() % ((rng() % 50 == 0) ? 300000 : 600);
    size_t align = aligns[rng() % 8];
    uintptr_t at = data.allocate(size, align);
    ++allocations;
    if (!at) {
      check(false, "allocation within the slot");
      break;
    }
    if (at % align != 0) check(false, "alignment honored");
    if (freed.count(at)) ++reused;
    std::memset((void *)at, 0xA5, size);
    live.push_back(Live{at, size});
  }
  check(!overlaps(live), "live ranges do not overlap");
  check(reused > 0, "freed ranges are reused");
  size_t live_bytes = 0;
  for (const Live &l : live) live_bytes += l.size;
  check(data.live_bytes() == live_bytes, "live byte count matches");
  std::fprintf(stderr, "check arena -> %zu allocations, %zu live, %zu reused  [%zu bytes live, %zu pages mapped]\n",
               allocations, live.size(), reused, data.live_bytes(), data.mapped_bytes() / page_size());

  // Alignment padding is not kept: without frees, the free list holds at most the
  // remnants of chunks left behind, however many aligned allocations there are.
  {
    Reservation padded_reservation(1, slot_bytes);
    Arena padded(padded_reservation, 0, PROT_READ | PROT_WRITE, (size_t)256 << 10);
    const size_t pad_aligns[] = {8, 16, 64};
    size_t chunks = 0, last_mapped = 0;
    for (int i = 0; i < 10000; ++i) {
      padded.allocate(1 + rng() % 600, pad_aligns[rng() % 3]);
      if (padded.mapped_bytes() != last_mapped) ++chunks, last_mapped = padded.mapped_bytes();
    }
    check(padded.free_ranges() <= chunks, "alignment padding does not grow the free list");
    std::fprintf(stderr, "check padding -> 10000 aligned allocations, %zu chunks, %zu free ranges\n",
                 chunks, padded.free_ranges());
  }

  // Slots are used in address order: read-only below read-write below code.
  Arena rodata(reservation, 0, PROT_READ, (size_t)256 << 10);
  Arena code(reservation, 2, PROT_READ | PROT_EXEC, (size_t)256 << 10);
  uintptr_t r = rodata.allocate(64, 8), c = code.allocate(64, 16);
  check(r && c && r < live.front().at && live.front().at < c, "slot order read-only < read-write < code");

  // A page of a read-only arena is writable while an in-flight segment holds it, and
  // stays writable until the last holder releases it.
  WritablePages pages;
  uintptr_t a = rodata.allocate(100, 8), b = rodata.allocate(100, 8);
  check(pages.acquire(a, 100) && pages.acquire(b, 100), "pages made writable");
  std::memset((void *)a, 1, 100);
  std::memset((void *)b, 2, 100);
  check(pages.release(a, 100, PROT_READ), "first holder released");
  std::memset((void *)b, 3, 100);  // still writable: b holds the shared page
  check(pages.release(b, 100, PROT_READ), "second holder released");
  check(pages.held() == 0, "no page left writable");
  check(*(unsigned char *)a == 1 && *(unsigned char *)b == 3, "contents kept across reprotection");

  // Exhausting a slot answers 0 rather than spilling into the next slot.
  Arena big(reservation, 3, PROT_READ | PROT_WRITE, (size_t)256 << 10);
  check(big.allocate(slot_bytes / 2, 8) != 0, "half a slot fits");
  check(big.allocate(slot_bytes, 8) == 0, "an oversized request is refused");

  std::fprintf(stderr, "check jit memory arenas -> %s\n", failures ? "FAILED" : "passed");
  return failures ? 1 : 0;
}
