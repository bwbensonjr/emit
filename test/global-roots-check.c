/* Global roots: one root entry per global, not per store (change:
 * retention-output-and-jit-fixes, design D1, task 4.1; issue #291).
 *
 * Stores into 10,000 distinct slots and overwrites each 100 times, then checks that the
 * root table holds 10,000 entries and that each entry holds its slot's last value.  Then
 * forces collections and checks that a value only a root entry holds survives, and that a
 * replaced value is reclaimed (a finalizer runs for it).
 * Narration on stdout; an assertion failure aborts. */
#define RT_NO_MAIN
#include "../src/runtime/runtime.c"
#include <assert.h>

enum { SLOTS = 10000, STORES = 100 };
static val slots[SLOTS];   /* stand-ins for global slots; their addresses are the keys */
static int finalized = 0;
static void note_finalized(void *obj, void *data) { (void)obj; (void)data; finalized++; }

/* Allocate both pairs in a frame of their own, so no copy of the replaced pair's address
 * outlives it on the caller's stack, which the conservative collector scans. */
static uintptr_t hidden;
__attribute__((noinline)) static void store_two(void) {
  val old = rt_cons(FIX(1), FIX(2));
  GC_register_finalizer_no_order(as_ptr(old), note_finalized, NULL, NULL, NULL);
  rt_root_slot(&hidden, old);
  val keep = rt_cons(FIX(3), FIX(4));
  rt_root_slot(&hidden, keep);
  hidden = ~(uintptr_t)keep;
}
__attribute__((noinline)) static void clear_stack(void) {
  volatile char junk[16384];
  memset((char *)junk, 0, sizeof junk);
}

int main(void) {
  GC_INIT();
  intptr_t before = root_count;
  for (int round = 0; round < STORES; round++)
    for (int i = 0; i < SLOTS; i++) slots[i] = rt_root_slot(&slots[i], FIX(round * SLOTS + i));
  assert(root_count - before == SLOTS);
  for (int i = 0; i < SLOTS; i++) {
    size_t j = root_slot_hash(&slots[i], root_slots_cap);
    while (root_slots[j].slot != &slots[i]) j = (j + 1) & (root_slots_cap - 1);
    assert(root_table[root_slots[j].index] == FIX((STORES - 1) * SLOTS + i));
  }
  printf("check global roots -> %d slots x %d stores = %ld root entries, index capacity %zu\n",
         SLOTS, STORES, (long)(root_count - before), root_slots_cap);

  /* A pair held only by a root entry survives collections; the pair it replaced does not.
   * The slot itself is not scanned here: it is hidden from the collector by storing its
   * value XORed, so only the root entry keeps the pair reachable. */
  store_two();
  clear_stack();
  for (int i = 0; i < 8 && !finalized; i++) { GC_gcollect(); GC_invoke_finalizers(); }
  val back = (val)~hidden;
  assert(UNFIX(as_ptr(back)[0]) == 3 && UNFIX(as_ptr(back)[1]) == 4);
  assert(finalized == 1);
  printf("check global roots -> the current value survives %s, the replaced one is reclaimed\n",
         "collection");
  return 0;
}
