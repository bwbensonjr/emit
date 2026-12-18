/* C-level probe for design D1/D2/D4 of immutable-literals-and-hot-path-sweep (task 4.2).
 * Includes the runtime, freezes a string, a vector, and a bytevector with rt_freeze, and
 * checks that each store traps with "<op>: immutable <kind>" plus the written object, and
 * stores nothing; that an out-of-range store still reports the range; that a mutable copy
 * still accepts stores; and that a frozen non-ASCII string indexes correctly.
 *   clang -std=gnu11 -O2 -I"$GC_INC" bench/immutable-probe.c -L"$GC_LIB" -lgc -lm -o probe */
#define RT_NO_MAIN
#include "../../../../src/runtime/runtime.c"

static int failures = 0;
#define EXPECT(cond, what) do { if (!(cond)) { failures++; printf("FAIL %s\n", what); } \
                                else printf("ok   %s\n", what); } while (0)

/* Run one store with rt_trap armed; return 1 if it trapped, leaving the message. */
typedef val (*store3)(val, val, val);
static int traps(store3 f, val a, val b, val c) {
  jmp_buf jb; jmp_buf *saved = rt_trap; rt_trap = &jb; rt_trap_msg[0] = '\0';
  if (_setjmp(jb)) { rt_trap = saved; return 1; }
  f(a, b, c); rt_trap = saved; return 0;
}

int main(void) {
  GC_INIT();
  val s = rt_freeze(rt_make_string("***", 3));
  val v = rt_freeze(rt_make_vector(FIX(3), FIX(1)));
  val b = rt_freeze(rt_make_bytevector(FIX(3), FIX(1)));
  EXPECT(rt_mutable_p(s) == FALSE_V && rt_mutable_p(v) == FALSE_V && rt_mutable_p(b) == FALSE_V,
         "%mutable? is #f for frozen string, vector, bytevector");
  EXPECT(rt_mutable_p(rt_make_string("x", 1)) == TRUE_V && rt_mutable_p(FIX(1)) == TRUE_V,
         "%mutable? is #t for a fresh string and a fixnum");
  EXPECT(rt_string_p(s) == TRUE_V && rt_vector_p(v) == TRUE_V && rt_bytevector_p(b) == TRUE_V,
         "type predicates see through the flag");

  EXPECT(traps(rt_string_set, s, FIX(0), MK_CHAR('?')), "string-set! on a frozen string traps");
  printf("     message: %s\n", rt_trap_msg);
  /* err_write, which also renders an uncaught (error ...), displays a string irritant and
   * writes a vector as #<obj>; the trap text follows the same convention. */
  EXPECT(strcmp(rt_trap_msg, "string-set!: immutable string ***") == 0, "string-set! message");
  EXPECT(rt_string_ref(s, FIX(0)) == MK_CHAR('*'), "frozen string unchanged");

  EXPECT(traps(rt_vector_set, v, FIX(0), FIX(9)), "vector-set! on a frozen vector traps");
  printf("     message: %s\n", rt_trap_msg);
  EXPECT(strcmp(rt_trap_msg, "vector-set!: immutable vector #<obj>") == 0, "vector-set! message");
  EXPECT(rt_vector_ref(v, FIX(0)) == FIX(1), "frozen vector unchanged");

  EXPECT(traps(rt_bytevector_u8_set, b, FIX(0), FIX(9)), "bytevector-u8-set! on a frozen bytevector traps");
  printf("     message: %s\n", rt_trap_msg);
  EXPECT(strncmp(rt_trap_msg, "bytevector-u8-set!: immutable bytevector", 40) == 0,
         "bytevector-u8-set! message");
  EXPECT(rt_bytevector_u8_ref(b, FIX(0)) == FIX(1), "frozen bytevector unchanged");

  EXPECT(traps(rt_vector_set, v, FIX(5), FIX(9)), "out-of-range store into a frozen vector traps");
  printf("     message: %s\n", rt_trap_msg);
  EXPECT(strstr(rt_trap_msg, "index out of range") != NULL, "range is reported before immutability");

  val w = rt_make_vector(FIX(3), FIX(1));
  EXPECT(!traps(rt_vector_set, w, FIX(0), FIX(9)) && rt_vector_ref(w, FIX(0)) == FIX(9),
         "a mutable vector still accepts a store");

  const char *greek = "\xce\xb1\xce\xb2\xce\xb3\xce\xb4";   /* alpha beta gamma delta */
  val g = rt_freeze(rt_make_string(greek, 8));
  int okg = 1;
  for (int round = 0; round < 3; round++) {
    for (int i = 0; i < 4; i++) okg &= rt_string_ref(g, FIX(i)) == MK_CHAR(0x3b1 + i);
    GC_gcollect();
  }
  EXPECT(okg, "a frozen non-ASCII string indexes correctly across collections");
  printf("%d failure(s)\n", failures);
  return failures != 0;
}
