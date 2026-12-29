/* runtime.c -- C runtime for the core-lambda-slice compiler.
 *
 * Value representation (tagged pointers, one 64-bit word), shared verbatim with
 * the LLVM IR emitter. Low 3 bits are the tag; the type of a heap object is
 * encoded in its pointer tag, so heap objects carry no header word.
 *
 *   tag 000  fixnum    immediate, payload = word >> 3 (signed)
 *   tag 001  misc-imm  immediate family; bits 3-7 = subtype, bits 8+ = payload:
 *                        subtype 0 boolean  (#f = 1, #t = 257)
 *                        subtype 1 char     (payload = Unicode codepoint)
 *                        subtype 2 unspec   (the unspecified value; only 17)
 *                        subtype 3 eof      (the end-of-file object; only 25)
 *                        subtypes 4,5,... reserved
 *   tag 010  nil       immediate, the empty list (only value 0b010 = 2)
 *   tag 011  pair      pointer, heap {car, cdr}
 *   tag 100  closure   pointer, heap {code_ptr, free0, ...}
 *   tag 101  box       pointer, heap {value}   (assignment-converted vars)
 *   tag 110  symbol    pointer, heap {name}    (interned; eq? by identity)
 *
 * Scheme truthiness: only #f is false; everything else (incl. 0 and ()) is true.
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>
#include <stdint.h>
#include <string.h>
#include <errno.h>
#include <dirent.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <fcntl.h>
#include <spawn.h>
#include <unistd.h>
#include <math.h>
#include <setjmp.h>
#include <time.h>
#include <signal.h>
#include <pthread.h>
#include <sys/mman.h>
#include <gc/gc.h>
#include <gc/gc_inline.h>   /* GC_generic_malloc_many, GC_I_NORMAL/PTRFREE, granules */
#include <gc/gc_mark.h>     /* GC_set_start_callback */
/* libgc's thread-registration API, for the Scheme stack thread (rt_run_on_big_stack).
 * gc.h declares these only under GC_THREADS, which would also redirect pthread_create;
 * declaring them here instead keeps this file independent of how, or whether, an
 * includer (test/performance/writer-bench.c includes gc.h first) configured gc.h.
 * The installed libgc is always built threaded. */
GC_API void GC_CALL GC_allow_register_threads(void);
GC_API int GC_CALL GC_register_my_thread(const struct GC_stack_base *);
GC_API int GC_CALL GC_unregister_my_thread(void);

typedef intptr_t val;

/* Trap escape hook.  A runtime trap (e.g. an arity error) aborts the process
 * in the AOT/batch model.  A persistent host (the ORC/LLJIT REPL) instead sets
 * rt_trap to a jmp_buf and _setjmp()s before calling into JIT'd code, so a trap
 * longjmps back to the host loop and the session survives.  NULL => exit(1),
 * preserving the standalone-executable behavior.  rt_trap_msg holds the last
 * trap's message so a host can report it on its result channel (the host
 * silences the runtime's stderr to keep it out of the framed pipe).
 *
 * Every jump buffer the runtime sets or reaches -- this hook, the escape frames of
 * rt_run_guarded, and rt_main -- uses _setjmp/_longjmp, and so must every host
 * landing pad a runtime jump can reach (src/emit.cpp, src/run-boot.cpp): a buffer
 * set with one pair and reached with the other is not portable.  The mask-free pair
 * is correct because no jump leaves a signal handler: rt_stack_fault reports and
 * calls _exit, and there is no SIGINT handler.  On Darwin and the BSDs plain
 * setjmp/longjmp save and restore the signal mask, two system calls per escape
 * (docs/PERFORMANCE.md P31; change remove-hot-path-overheads, design D2).  A future
 * handler that unwinds into an escape frame must use sigsetjmp/siglongjmp instead. */
jmp_buf *rt_trap = NULL;

/* The trap report buffer (change: retention-output-and-jit-fixes, design D4, issue #293).
 * An error's message is copied whole, up to RT_TRAP_MESSAGE_MAX bytes, so a long `load`
 * path cannot push out what went wrong.  Only the written irritants, and a raised object
 * that is not an error object, are cut, at RT_TRAP_IRRITANT_BUDGET bytes past the message.
 * That budget is the old 128-byte bound, kept for what it was for: compact irritants, and
 * a stop on cyclic or deep structure (err_full). */
#define RT_TRAP_MESSAGE_MAX 4096
#define RT_TRAP_IRRITANT_BUDGET 128
char rt_trap_msg[RT_TRAP_MESSAGE_MAX + 256] = "";

/* Static error context (change: add-static-error-context).  Everything here is written
 * by compiled code from compile-time constants; nothing is computed at trap time except
 * the report itself.
 *
 * rt_current_form_*: the top-level form now running, set by the `%form-location` marker
 * the compiler puts before each top-level form read from a file (design D3).  A file of
 * NULL means "no file", which is what a form typed at the REPL prompt leaves behind,
 * because the host clears it before running each prompt form.  An EMPTY file name means
 * the same: it is what `load` writes before each read (change: locate-read-errors, design
 * D4), because reading is not evaluating and a read error must not name the form that ran
 * last.  The marker's operands are literals, and a string literal is what the emitter
 * already lowers, so "" clears the cell with no new emitter case; no real file is named
 * "", since the compiler reports an empty source home as <stdin>.
 *
 * rt_trap_callee: the procedure an arity error was raised for, as the static descriptor
 * the emitter wrote beside its code (design D2), or NULL when the callee is anonymous or
 * the error is not an arity error. */
typedef struct rt_proc_desc {
  const char *name;
  const char *file;   /* NULL: no source file (prelude, baked libraries, the prompt) */
  intptr_t line;
} rt_proc_desc;
const char *rt_current_form_file = NULL;
intptr_t rt_current_form_line = 0;
const rt_proc_desc *rt_trap_callee = NULL;

void rt_set_form(const char *file, intptr_t line) {
  rt_current_form_file = file;
  rt_current_form_line = line;
}

/* The context lines of an uncaught error's report (design D6), after its message:
 *
 *     f: arity error: expected 3 argument(s), got 2
 *       f is defined at day-06.scm:3
 *       while evaluating the top-level form at day-06.scm:8
 *
 * The callee line is written only while the message still names that callee's arity
 * error.  rt_trap_callee is set when an arity error is raised and is not cleared when a
 * handler takes the condition, so without this test an unrelated error raised later
 * could inherit a stale "defined at".  The test also holds through `load`, which
 * re-raises with its own "load: PATH: " prefix in front of the same message. */
void rt_report_context(FILE *out, const char *msg) {
  const rt_proc_desc *c = rt_trap_callee;
  if (c && c->name && c->file) {
    char needle[96];
    snprintf(needle, sizeof needle, "%s: arity error:", c->name);
    if (strstr(msg, needle))
      fprintf(out, "  %s is defined at %s:%ld\n", c->name, c->file, (long)c->line);
  }
  if (rt_current_form_file && rt_current_form_file[0])
    fprintf(out, "  while evaluating the top-level form at %s:%ld\n",
            rt_current_form_file, (long)rt_current_form_line);
}

/* The whole report: the message, then its context.  The one formatter every execution
 * path uses -- a built executable here, `emit run` and the REPL in the host -- which is
 * what keeps their reports in agreement by construction. */
void rt_report_uncaught(FILE *out) {
  fprintf(out, "%s\n", rt_trap_msg);
  rt_report_context(out, rt_trap_msg);
  fflush(out);
}

/* Is a trap currently being DELIVERED to a Scheme handler (change:
 * catchable-errors-with-kinds, design D4)?  While set, a further trap skips the
 * raiser in rt_trap_deliver and takes the print-and-abort path instead, so a handler
 * that itself traps reports rather than recursing -- and a second trap cannot
 * overwrite rt_trap_msg out from under the first, which is the same worry from the
 * other side.
 *
 * IT IS CLEARED WHERE THE LONGJMP LANDS, not after the raiser call: a handler that
 * escapes never returns to the trapping frame, so no cleanup there would run.  The
 * two landing sites are rt_run_guarded's caught branch and rt_guard_reset (which
 * every host calls after catching an outermost trap).  Getting this wrong makes the
 * SECOND trap of a session fatal, which is a specific, testable failure. */
static int rt_trap_in_flight = 0;
static intptr_t rt_print_depth = 0;
static void rt_print_restore(intptr_t depth);

#define TAG_MASK    7
#define TAG_FIXNUM  0
#define TAG_BOOL    1
#define TAG_NIL     2
#define TAG_PAIR    3
#define TAG_CLOSURE 4
#define TAG_BOX     5
#define TAG_SYMBOL  6
#define TAG_EXT     7   /* extended heap object; first word = a header code */

/* Tag 001 (TAG_BOOL) is a misc-immediate FAMILY: bits 3-7 hold a 5-bit subtype,
 * bits 8+ the payload.  Booleans, characters, and the unspecified value are all
 * immediates in this family; further singletons (eof-object) can take new
 * subtypes without needing a new primary tag. */
#define SUB_BOOL    0
#define SUB_CHAR    1
#define SUB_UNSPEC  2   /* the unspecified value (change: unspecified-value) */
#define SUB_EOF     3   /* the end-of-file object (change: scheme-io-library, design D3) */

/* header codes for TAG_EXT objects (tags 0-6 are exhausted, so new heap types
 * live under tag 7 and are discriminated by this header word) */
#define HDR_STRING     0
#define HDR_BYTEVECTOR 1   /* { HDR_BYTEVECTOR, byte-length, unsigned char *bytes } (reclaims
                            * the retired HDR_CHAR slot -- characters are now immediate) */
#define HDR_VECTOR     2   /* { HDR_VECTOR, length, elem0, ... } */
#define HDR_ERROR      3   /* { HDR_ERROR, message-string, irritants-list, kind-symbol } (R7RS
                            * error obj).  The KIND is APPENDED (change:
                            * catchable-errors-with-kinds, design D1) precisely so that the
                            * readers which index words 1 and 2 directly -- err_write and the
                            * value printer -- stay correct without being touched. */
#define HDR_HASHTABLE  4   /* { HDR_HASHTABLE, spine-vector } -- opaque wrapper around a
                            * mutable spine #(count buckets _); ops live in the prelude */
#define HDR_RECORD     5   /* { HDR_RECORD, type-descriptor, field-count, field0, ... } -- user
                            * record; the descriptor (itself an ext obj) is the per-type identity
                            * token.  The field count exists solely so the record accessors can be
                            * bounds-checked like every other indexed accessor (change:
                            * checked-indexed-access, design D6): nothing else needs it -- the
                            * printer prints only the type name and equal? on records is identity. */
#define HDR_RECORD_TYPE 6  /* { HDR_RECORD_TYPE, name-string } -- a record type descriptor;
                            * object identity (eq?) distinguishes types, name is for printing */
#define HDR_MV          7  /* { HDR_MV, values-list } -- a multiple-values bundle (change:
                            * multiple-values).  Disjoint wrapper so `values` of 0 or >=2 args
                            * is never confused with a real single value; consumed only by
                            * call-with-values.  A unary `(values x)` returns x, not a bundle. */
#define HDR_FLONUM      8  /* { HDR_FLONUM, double } -- an inexact real (change: inexact-numbers).
                            * A double needs all 64 bits, so a flonum cannot be an immediate;
                            * the box is atomic (no pointers inside).  All numeric semantics
                            * live in the rt_* arithmetic, so the emitter's inline fixnum fast
                            * path routes any non-fixnum operand here automatically. */

#define HDR_WRITER_CONTEXT 10 /* callback-scoped native printing context */

#define HDR_LOAD_ENTRY 9  /* opaque ccc entry address; executable only through rt_load_invoke */

/* The immutable flag (change: immutable-literals-and-hot-path-sweep, design D1).  ORed into
 * the header of a string, vector, or bytevector that is the value of a literal: emitted as
 * static data, or built at run time and then passed to rt_freeze.  hdr_word masks it out, so
 * every type test, switch arm, printer, equal?, and hash that reads the header through
 * is_ext or ext_hdr sees the plain code.  Only the three store functions (rt_string_set,
 * rt_vector_set, rt_bytevector_u8_set) and rt_mutable_p look at the bit.
 *
 * Invariant: a flonum never carries the flag.  is_flonum, and the emitter's inline flonum
 * test in unboxed regions, compare the raw header word with HDR_FLONUM and rely on it. */
#define HDR_IMMUTABLE ((intptr_t)1 << 16)

/* Tag through the unsigned representation: C leaves a left shift of a negative signed value
 * undefined, and every negative fixnum needs one (issue #188).  The unsigned shift gives the same
 * two's-complement word, and converting it back to intptr_t is the modular conversion every
 * supported compiler defines.  UNFIX's right shift of a negative value is implementation-defined,
 * not undefined, and arithmetic on every supported compiler, so it restores the sign. */
#define FIX(n)     ((val)(((uintptr_t)(intptr_t)(n)) << 3))
#define UNFIX(v)   (((intptr_t)(v)) >> 3)
#define FALSE_V    ((val)TAG_BOOL)                     /* 1   (subtype BOOL, payload 0) */
#define TRUE_V     ((val)((1 << 8) | TAG_BOOL))        /* 257 (subtype BOOL, payload 1) */
#define NIL_V      ((val)TAG_NIL)                       /* 2 */
/* THE unspecified value: one distinguished immediate, returned wherever R7RS leaves
 * a result unspecified.  Distinct from #f and () by construction (different subtype /
 * primary tag), and truthy since it is not FALSE_V.  No reader syntax -- it is not a
 * datum -- and no predicate is exposed to Scheme (see openspec change
 * unspecified-value, decision 4).  The emitter writes this same literal; the two must
 * agree (src/emit.ss). */
#define UNSPEC_V   ((val)((SUB_UNSPEC << 3) | TAG_BOOL))  /* 17 (subtype UNSPEC, payload 0) */
/* THE end-of-file object (change: scheme-io-library, design D3).  R7RS requires it to be
 * distinguishable from every other object, so it cannot reuse #f, (), or UNSPEC_V -- a
 * program that reads a #f datum must still be able to tell that from end of input.  It
 * costs no header code and no allocation: subtype 3 is the slot the misc-immediate family
 * comment reserved for exactly this.  Unlike UNSPEC_V it IS Scheme-visible, via the
 * eof-object / eof-object? primitives. */
#define EOF_V      ((val)((SUB_EOF << 3) | TAG_BOOL))     /* 25 (subtype EOF, payload 0) */
#define tag_of(v)  (((intptr_t)(v)) & TAG_MASK)
#define as_ptr(v)  ((val *)(((intptr_t)(v)) & ~(intptr_t)TAG_MASK))
#define tag_ptr(p, t) ((val)(((intptr_t)(p)) | (t)))

/* misc-immediate subtype accessor, plus the char immediate: payload = codepoint
 * in bits 8+, subtype SUB_CHAR in bits 3-7, primary tag TAG_BOOL in bits 0-2. */
#define imm_subtype(v) ((((intptr_t)(v)) >> 3) & 0x1F)
#define MK_CHAR(cp)    ((val)((((intptr_t)(cp)) << 8) | (SUB_CHAR << 3) | TAG_BOOL))
#define CHAR_CP(v)     (((intptr_t)(v)) >> 8)
#define is_bool(v)     (tag_of(v) == TAG_BOOL && imm_subtype(v) == SUB_BOOL)
#define is_char(v)     (tag_of(v) == TAG_BOOL && imm_subtype(v) == SUB_CHAR)
/* C-side only: used by the printer and by the REPL's echo suppression.  Deliberately
 * NOT surfaced as a Scheme predicate. */
#define is_unspec(v)   (tag_of(v) == TAG_BOOL && imm_subtype(v) == SUB_UNSPEC)
#define is_eof(v)      (tag_of(v) == TAG_BOOL && imm_subtype(v) == SUB_EOF)

static inline val truthy(int b) { return b ? TRUE_V : FALSE_V; }

/* --- argument types (change: checked-primitive-arguments, design D3) -------
 * Every primitive that DEREFERENCES an argument verifies the argument's tag
 * first.  `as_ptr` masks the tag bits off and casts, so without this a wrong-typed
 * argument is an unchecked memory access: `(car '())` dereferenced address 0 and
 * `(car 7)` reinterpreted the payload as an address (GitHub issue #84).
 *
 * ORDERING IS THE POINT for the indexed accessors.  `CHECK_INDEX` above reads its
 * bound out of the object's own header -- itself an unchecked load -- so a bounds
 * check on an unverified object takes its bound from garbage.  The type check runs
 * BEFORE the length load, or the bounds guarantee `checked-indexed-access` states
 * holds only for arguments that were already the right type.
 *
 * These `is_*` predicates are THE definition of each type test: the Scheme-level
 * predicates below (rt_pair_p, rt_vector_p, ...) delegate to them, so a guard here
 * and the predicate a program can call cannot disagree about what a vector is. */
static void rt_fatalf(const char *fmt, ...);       /* defined with the trap machinery below */

static int is_pair(val v)     { return tag_of(v) == TAG_PAIR; }
static int is_box(val v)      { return tag_of(v) == TAG_BOX; }
static int is_symbol(val v)   { return tag_of(v) == TAG_SYMBOL; }
static int is_closure(val v)  { return tag_of(v) == TAG_CLOSURE; }
static int is_fixnum(val v)   { return tag_of(v) == TAG_FIXNUM; }
/* tags 0-6 are exhausted, so every other heap type lives under tag 7 and is
 * discriminated by its header word.  A bare tag test would accept any of them --
 * which is exactly how `(vector-ref "abc" 0)` would read a string's byte pointer
 * as an element -- so the header is part of the test, never optional. */
static intptr_t hdr_word(val v) { return (intptr_t)as_ptr(v)[0] & ~HDR_IMMUTABLE; }
static int is_ext(val v, intptr_t hdr) {
  return tag_of(v) == TAG_EXT && hdr_word(v) == hdr;
}
static int is_string(val v)     { return is_ext(v, HDR_STRING); }
static int is_vector(val v)     { return is_ext(v, HDR_VECTOR); }
static int is_bytevector(val v) { return is_ext(v, HDR_BYTEVECTOR); }
static int is_record(val v)     { return is_ext(v, HDR_RECORD); }
static int is_hashtable(val v)  { return is_ext(v, HDR_HASHTABLE); }
static int is_mv(val v)         { return is_ext(v, HDR_MV); }
static int is_load_entry(val v) { return is_ext(v, HDR_LOAD_ENTRY); }
static int is_error_obj(val v)  { return is_ext(v, HDR_ERROR); }

/* The type a value HAS, for the diagnostic.  A fixed string per tag/header rather
 * than a rendering of the value itself (design D4): the value that reached a type
 * check is the one most likely to be malformed, the printer walks it structurally,
 * and an arbitrarily deep or circular structure would fill rt_trap_msg with noise
 * where the useful information is the type.  `+: not a number` set that precedent. */
static const char *rt_type_name(val v) {
  switch (tag_of(v)) {
    case TAG_FIXNUM:  return "a fixnum";
    case TAG_NIL:     return "the empty list";
    case TAG_PAIR:    return "a pair";
    case TAG_CLOSURE: return "a procedure";
    case TAG_BOX:     return "a box";
    case TAG_SYMBOL:  return "a symbol";
    case TAG_BOOL:
      switch (imm_subtype(v)) {
        case SUB_BOOL:   return "a boolean";
        case SUB_CHAR:   return "a character";
        case SUB_UNSPEC: return "the unspecified value";
        case SUB_EOF:    return "the end-of-file object";
      }
      return "an immediate";
    default:                                    /* TAG_EXT: dispatch on the header */
      switch (hdr_word(v)) {
        case HDR_STRING:      return "a string";
        case HDR_BYTEVECTOR:  return "a bytevector";
        case HDR_VECTOR:      return "a vector";
        case HDR_ERROR:       return "an error object";
        case HDR_HASHTABLE:   return "a hash table";
        case HDR_RECORD:      return "a record";
        case HDR_RECORD_TYPE: return "a record type";
        case HDR_MV:          return "a values bundle";
        case HDR_FLONUM:      return "a flonum";
        case HDR_LOAD_ENTRY:  return "a load entry";
      }
      return "a heap object";
  }
}
static void rt_type_error(const char *who, const char *want, val got) {
  rt_fatalf("%s: not %s: got %s", who, want, rt_type_name(got));
}
/* The index of an indexed accessor (design D10).  Not a safety fix -- UNFIX of a
 * tagged pointer yields a huge index that CHECK_INDEX already rejects -- but the
 * message it produced named the wrong defect: `index out of range: 544356370`. */
static void rt_index_type_error(const char *who, val got) {
  rt_fatalf("%s: index is not an exact integer: got %s", who, rt_type_name(got));
}
#define CHECK_TAG(who, v, pred, want)                            \
  do {                                                           \
    val chk_t_ = (v);                                            \
    if (!pred(chk_t_)) rt_type_error((who), (want), chk_t_);      \
  } while (0)
#define CHECK_FIXNUM(who, i)                                     \
  do {                                                           \
    val chk_f_ = (i);                                            \
    if (!is_fixnum(chk_f_)) rt_index_type_error((who), chk_f_);  \
  } while (0)

/* --- allocation -------------------------------------------------------- */
/* The small-object fast path (docs/PERFORMANCE.md P35; change remove-hot-path-overheads,
 * design D3).  GC_MALLOC goes through a dynamic-library stub and a pthread_getspecific
 * lookup of libgc's thread-local free list on every call, none of which can inline into
 * Scheme code.  Instead the runtime keeps its own free lists, one per size in granules
 * (GC_GRANULE_BYTES, 16 on 64-bit hosts) and kind, refilled a block at a time by
 * GC_generic_malloc_many, and pops them inline.  This is libgc's documented gc_inline.h
 * protocol.  It is written out rather than taken from GC_FAST_MALLOC_GRANS because that
 * macro calls GC_end_stubborn_change out of line on every pointer-holding allocation, a
 * no-op unless manual dirty bits are in use, which they never are here.
 *
 * Correctness rests on five facts.  Each matters; break one and objects are lost or
 * handed out twice.
 *
 * 1. Visibility.  The free-list heads are static data, which libgc scans as roots.  A
 *    NORMAL list is linked through the first word of objects libgc scans, so the whole
 *    reserve is reachable and is neither reclaimed nor reused.
 * 2. Pointer-free reserves do not survive a collection.  A PTRFREE list is linked through
 *    objects libgc does NOT scan, so only its head is reachable: a collection would reclaim
 *    the rest and hand them out again while this list still holds them (measured: a C
 *    reproduction with a small heap corrupted kept flonums without this rule and none
 *    with it, over hundreds of collections).  rt_alloc_drop_reserves, run by libgc at the start of every
 *    collection, empties the PTRFREE lists, and the next allocation refills them.
 * 3. Single mutator.  The lists are unsynchronized.  rt_run_on_big_stack creates the
 *    Scheme thread and joins it before returning, so the host never calls the runtime
 *    while Scheme code runs, and libgc's marker threads never allocate.  A second thread
 *    running Scheme code or calling the runtime would need per-thread lists.
 * 4. The extra byte.  With interior pointers recognized (libgc's default, which Emit
 *    relies on for tagged pointers) the collector assumes every object ends with one
 *    byte that GC_MALLOC adds for one-past-the-end pointers, and does not trace the
 *    last word of an object.  gc_inline.h leaves adding that byte to the client, so
 *    every size here includes it: a pair is 32 bytes, as GC_MALLOC(16) makes it, and
 *    its cdr is traced.  Without it, a C reproduction lost list tails within a few
 *    collections.
 * 5. Kinds and zeroing.  Flonums take the PTRFREE kind, so their bits are never scanned
 *    as references.  libgc clears NORMAL objects when it builds a list, and the pop
 *    clears the link word, so every NORMAL object is all zero, as GC_MALLOC's are; the
 *    closure-block code depends on that, because its slots are scanned before they are
 *    patched. */
#define RT_ALLOC_EXTRA_BYTES 1   /* fact 4 */
static void *rt_fl_normal[GC_TINY_FREELISTS];
static void *rt_fl_ptrfree[GC_TINY_FREELISTS];
static GC_start_callback_proc rt_alloc_prior_start_callback;
static int rt_alloc_callback_set;

/* Fact 2.  libgc calls this with its lock held at the start of every full collection;
 * it must not allocate. */
static void GC_CALLBACK rt_alloc_drop_reserves(void) {
  memset(rt_fl_ptrfree, 0, sizeof rt_fl_ptrfree);
  if (rt_alloc_prior_start_callback) rt_alloc_prior_start_callback();
}

/* The refill path, kept out of line so the inline pop stays small. */
static __attribute__((noinline)) void *rt_alloc_refill(size_t granules, int kind) {
  void **fl = (kind == GC_I_PTRFREE ? rt_fl_ptrfree : rt_fl_normal) + granules;
  if (!rt_alloc_callback_set) {
    rt_alloc_prior_start_callback = GC_get_start_callback();
    GC_set_start_callback(rt_alloc_drop_reserves);
    rt_alloc_callback_set = 1;
  }
  GC_generic_malloc_many(granules == 0 ? GC_GRANULE_BYTES : granules * GC_GRANULE_BYTES,
                         kind, fl);
  void *p = *fl;
  if (!p) return (*GC_get_oom_fn())(granules * GC_GRANULE_BYTES);
  *fl = *(void **)p;
  *(void **)p = 0;
  return p;
}

/* Allocate BYTES of KIND.  For the constant sizes of rt_cons, rt_box and rt_make_flonum
 * the granule index folds away, leaving a load, a test, two stores and a return. */
static inline __attribute__((always_inline)) void *rt_alloc_small(size_t bytes, int kind) {
  size_t granules = (bytes + RT_ALLOC_EXTRA_BYTES + GC_GRANULE_BYTES - 1) / GC_GRANULE_BYTES;
  if (__builtin_expect(granules >= GC_TINY_FREELISTS, 0))
    return kind == GC_I_PTRFREE ? GC_MALLOC_ATOMIC(bytes) : GC_MALLOC(bytes);
  void **fl = (kind == GC_I_PTRFREE ? rt_fl_ptrfree : rt_fl_normal) + granules;
  void *p = *fl;
  if (__builtin_expect(p != 0, 1)) {
    *fl = *(void **)p;
    *(void **)p = 0;
    return p;
  }
  return rt_alloc_refill(granules, kind);
}

/* raw n-word allocation; the emitter tags the result and fills the slots
 * (used for closures, whose size/content is per-lambda).
 *
 * Returns a POINTER, not a `val`, so the emitter can declare it
 * `align 8` (docs/PERFORMANCE.md P6-B).  Tagging needs the low three bits of the
 * address to be zero, and without that fact stated LLVM cannot prove that masking
 * a tagged closure word recovers the pointer it was built from -- so it could not
 * forward the code-pointer store to the load, and every call through a closure it
 * had just allocated stayed indirect and uninlinable.  GC_MALLOC is at least
 * word-aligned, so the attribute is simply telling the optimizer what was already
 * true.  rt_alloc_small hands out the same granule-aligned objects. */
void *rt_alloc_words(intptr_t n) { return rt_alloc_small((size_t)n * sizeof(val), GC_I_NORMAL); }

/* --- pairs ------------------------------------------------------------- */
val rt_cons(val a, val b) {
  val *p = (val *)rt_alloc_small(2 * sizeof(val), GC_I_NORMAL);
  p[0] = a; p[1] = b;
  return tag_ptr(p, TAG_PAIR);
}
val rt_car(val v) { CHECK_TAG("car", v, is_pair, "a pair"); return as_ptr(v)[0]; }
val rt_cdr(val v) { CHECK_TAG("cdr", v, is_pair, "a pair"); return as_ptr(v)[1]; }
/* R7RS 6.4.  Pairs were the one aggregate Emit left immutable (GitHub issue #82) --
 * vectors, strings, bytevectors and records all had mutators -- so this was an
 * accident of what self-hosting happened to need, not a design.
 *
 * No write barrier: the collector here is Boehm, non-generational, so a plain store
 * into a heap object is safe.  Stated because it is precisely the assumption a
 * later collector change would break silently (design D7).
 *
 * Mutating a pair that came from a QUOTED constant is undefined per R7RS 4.1.2 and
 * is deliberately not checked -- the same answer Emit already gives for string and
 * vector literals.  It is memory-safe either way: a quoted pair is an ordinary heap
 * pair, so the store is well-defined at the representation level. */
val rt_set_car(val p, val v) {
  CHECK_TAG("set-car!", p, is_pair, "a pair");
  as_ptr(p)[0] = v;
  return UNSPEC_V;
}
val rt_set_cdr(val p, val v) {
  CHECK_TAG("set-cdr!", p, is_pair, "a pair");
  as_ptr(p)[1] = v;
  return UNSPEC_V;
}
/* The operator of a call, checked where the code pointer would be loaded out of it
 * (design D6).  This is the one guard in this change that cannot live in a runtime
 * primitive -- there is no primitive to guard, the emitter loads word 0 of the
 * closure and jumps to it -- so the emitter calls this immediately before the mask.
 * Only the INDIRECT call paths reach it: a call to a statically-known closure
 * (self-app / known-app) cannot fail this test and does not pay for it. */
void rt_check_callable(val f) {
  if (!is_closure(f)) rt_type_error("call", "a procedure", f);
}

/* --- boxes (assignment-converted variables) ---------------------------- */
val rt_box(val v) {
  val *p = (val *)rt_alloc_small(sizeof(val), GC_I_NORMAL);
  p[0] = v;
  return tag_ptr(p, TAG_BOX);
}
/* Boxes are compiler-generated (assignment conversion), so a user value cannot
 * reach these with the wrong type -- checked anyway, for the reason
 * checked-indexed-access checked the record accessors: the only defect it can
 * report is a bug in the compiler, which is exactly the bug worth reporting. */
val rt_unbox(val b)        { CHECK_TAG("unbox", b, is_box, "a box"); return as_ptr(b)[0]; }
val rt_set_box(val b, val v) {
  CHECK_TAG("set-box!", b, is_box, "a box");
  as_ptr(b)[0] = v; return UNSPEC_V;
}

/* --- flonums (tag-7 HDR_FLONUM: { HDR_FLONUM, double }) ------------------
 * memcpy is used for the double<->word type-punning (well-defined, no strict-
 * aliasing UB).  is_flonum reads the header directly (as_ptr(v)[0]) so it needs
 * no forward reference to ext_hdr, which is defined later. */
static int    is_flonum(val v) { return tag_of(v) == TAG_EXT && as_ptr(v)[0] == HDR_FLONUM; }
static double flo_val(val v)   { double d; memcpy(&d, &as_ptr(v)[1], sizeof d); return d; }
val rt_make_flonum(double d) {
  val *p = (val *)rt_alloc_small(2 * sizeof(val), GC_I_PTRFREE);   /* no pointers inside */
  p[0] = (val)HDR_FLONUM;
  memcpy(&p[1], &d, sizeof d);
  return tag_ptr(p, TAG_EXT);
}
static int    is_number(val v) { return tag_of(v) == TAG_FIXNUM || is_flonum(v); }
static double to_double(val v) { return tag_of(v) == TAG_FIXNUM ? (double)UNFIX(v) : flo_val(v); }
/* Is v INTEGER-VALUED?  True for every fixnum and for a finite flonum with no
 * fractional part (3.0 but not 2.5, and never an infinity or a NaN).  This is the
 * one definition of what `integer?` means, shared by that predicate, the
 * exactness conversions, and the integer-division family's argument guard
 * (change: numeric-conformance, design D3) -- the test was open-coded in three
 * places before, which is how quotient/remainder came to have none at all. */
static int is_integer_valued(val v) {
  if (tag_of(v) == TAG_FIXNUM) return 1;
  if (!is_flonum(v)) return 0;
  double d = flo_val(v);
  return isfinite(d) && d == floor(d);
}

/* Format a flonum as the shortest decimal that reads back exactly (the classic
 * increase-precision-until-round-trips loop), ALWAYS carrying a '.' or exponent
 * so the reader never mistakes it for an integer.  Non-finite values render as
 * +inf.0 / -inf.0 / +nan.0.  buf must be >= 40 bytes; returns the byte length. */
/* POSITIONAL NOTATION IS PREFERRED within the exponent range below, so 100.0 prints
 * as 100.0 rather than 1e+02 (change: r7rs-lexical-conformance, design D6).  Shortest
 * round-trip says nothing about which NOTATION to use, and %g picks exponent form on
 * its own schedule -- one significant digit at 1e2 is enough for it to prefer 1e+02.
 *
 * The range is CHEZ'S, measured rather than chosen: probing chez across the 1eN and
 * 1.5eN series puts its switchover at the same two points in both, independent of how
 * many significant digits the value needs.  Matching it exactly is what keeps
 * test/dump-parity-tests.sh comparing like with like -- Chez is the bootstrap host, and
 * a printer that agrees on the digits but not the notation is a two-host divergence.
 *
 * The range is a BUFFER constraint too: this writes through snprintf(..., 32, ...), and
 * positional 1e300 would need 300 characters.  With the 17 significant digits the loop
 * can ask for, the worst cases are -1234567890.1234567 (19 bytes) at the top of the
 * range and "-0." + 19 fraction digits (22 bytes) at the bottom -- both clear of 32.
 * Widening either end costs bytes fast and must not be done without the bound.
 *
 * The positional form is a CANDIDATE, never a computation trusted on sight: it is
 * accepted only if it survives the same strtod round-trip that gates the precision
 * search above it, so the round-trip guarantee cannot be lost to exponent arithmetic at
 * the extremes -- where it is hardest to get right and where no test will look. */
#define FLO_POS_EXP_MIN (-3)   /* lowest decimal exponent still printed positionally */
#define FLO_POS_EXP_MAX 10     /* first decimal exponent NOT printed positionally */
static int flonum_format(double d, char *buf) {
  if (isnan(d)) { memcpy(buf, "+nan.0", 7); return 6; }
  if (isinf(d)) { memcpy(buf, d < 0 ? "-inf.0" : "+inf.0", 7); return 6; }
  int len = 0, prec = 1;
  for (prec = 1; prec <= 17; prec++) {
    len = snprintf(buf, 32, "%.*g", prec, d);
    if (strtod(buf, NULL) == d) break;
  }
  const char *ex = strpbrk(buf, "eE");
  if (ex) {                                   /* %g chose exponent form -- reconsider */
    int exp10 = atoi(ex + 1);
    if (exp10 >= FLO_POS_EXP_MIN && exp10 < FLO_POS_EXP_MAX) {
      /* `prec` significant digits with the point after the first leaves prec-1-exp10
       * of them to the RIGHT of it.  At least one, so the '.' is never left bare and
       * the result stays distinguishable from an integer without the fixup below. */
      int frac = prec - 1 - exp10;
      if (frac < 1) frac = 1;
      char alt[40];
      int alen = snprintf(alt, sizeof alt, "%.*f", frac, d);
      if (alen > 0 && alen < 32 && strtod(alt, NULL) == d) {
        memcpy(buf, alt, (size_t)alen + 1);
        return alen;
      }
    }
  }
  ex = strpbrk(buf, "eE");
  if (ex) {
    /* Exponent form keeps the CANONICAL spelling (change: r7rs-small-alignment, design
     * D4a): a fraction digit always, no `+`, no leading exponent zeros -- 1.0e-323,
     * 1.5e-7, 1.0e300 where %g wrote 1e-323, 1.5e-07, 1e+300.  It is the spelling the
     * compiler's IR formatter (canonical-decimal, src/emit.ss) already produces, so a
     * flonum now prints one way whichever side printed it.  Rebuilt from %g's mantissa
     * digits and exponent value, then held to the same strtod round-trip as the
     * positional candidate; on the (unreachable in practice) failure %g's text stands. */
    char alt[40];
    int mlen = (int)(ex - buf), exp10 = atoi(ex + 1);
    int has_point = memchr(buf, '.', (size_t)mlen) != NULL;
    int alen = snprintf(alt, sizeof alt, "%.*s%se%d", mlen, buf, has_point ? "" : ".0", exp10);
    if (alen > 0 && alen < 32 && strtod(alt, NULL) == d) {
      memcpy(buf, alt, (size_t)alen + 1);
      return alen;
    }
  }
  if (!strpbrk(buf, ".eEnN")) { buf[len++] = '.'; buf[len++] = '0'; buf[len] = '\0'; }
  return len;
}
/* Build a flonum from a C string literal (used by the compiler for inexact
 * literals -- one alloc, no intermediate scheme string).  strtod is correctly
 * rounded, so it recovers exactly the double the printer produced. */
/* No longer emitted: a flonum literal is a constant object in the IR now (change
 * remove-hot-path-overheads, design D5).  Kept because the regeneration seed links the
 * committed bootstrap IR, which still calls it, against this runtime; remove it once a
 * bootstrap that does not call it is committed and has seeded a regeneration. */
val rt_flonum_lit(const char *s) { return rt_make_flonum(strtod(s, NULL)); }

/* --- arithmetic and predicates ----------------------------------------- */
/* Deliver whatever is in rt_trap_msg: hand it to the installed Scheme raiser if
 * there is one, else print it and longjmp back to the REPL host (or exit non-zero
 * for the standalone executable).  Defined with the error objects below, since
 * building one is what the raiser path needs.  Never returns.
 * (change: catchable-errors-with-kinds, design D3) */
static void rt_trap_deliver(void);

/* Report a runtime error the same way rt_arity_error does, except that the report
 * is now a CONDITION when a raiser is installed: record the message, then deliver.
 * Uncaught, the bytes on stderr are the same ones this used to print itself
 * (design D7). */
static void rt_fatal(const char *msg) {
  snprintf(rt_trap_msg, sizeof rt_trap_msg, "%s", msg);
  rt_trap_deliver();
}

/* Same, with a printf-style message.  Formats straight into the static trap
 * buffer.  Used by the overflow diagnostics, where naming the operands is most of
 * the diagnostic's value: a wrapped source literal reports the multiply that
 * overflowed while reading it.  (The formatting itself still allocates nothing;
 * building the error object does, which design D5 accepts for exactly the traps
 * that reach a handler.) */
static void rt_fatalf(const char *fmt, ...) {
  va_list ap;
  va_start(ap, fmt);
  vsnprintf(rt_trap_msg, sizeof rt_trap_msg, fmt, ap);
  va_end(ap);
  rt_trap_deliver();
}

/* --- indexed-access bounds (change: checked-indexed-access, design D2) ----
 * Every indexed accessor compares its index against the length in the object's own
 * header -- the same word it already loads to find the data -- so an out-of-range
 * index is a diagnostic rather than a read or a store at the computed address
 * (GitHub issue #70).  The check lives here, in the runtime primitive, and not at
 * the emitter's call sites: primitives are first-class (`primitive-layer`), so
 * `(apply vector-ref ...)` reaches this function and an emitter-side check would
 * leave that path open.
 *
 * These constrain BOUNDS, not TYPES.  The index is assumed to be a fixnum and the
 * object to be of the accessor's type; supplying either of the wrong type stays
 * unchecked under the standing type-confusion decision recorded in `core-language`
 * (design D1).  The message shape follows the overflow diagnostics
 * (`+: fixnum overflow: %ld + %ld`): the Scheme procedure's name, then the values
 * that made it fail. */
static void rt_range_error(const char *who, intptr_t i, intptr_t n) {
  rt_fatalf("%s: index out of range: %ld (length %ld)", who, (long)i, (long)n);
}
/* A store into a literal (change: immutable-literals-and-hot-path-sweep, design D2).  The
 * message names the operation and the kind; the object itself is the error's irritant, so
 * `error-object-irritants` returns it and an uncaught report writes it after the message,
 * the same bytes either way.  Raised after the tag, fixnum, and index checks, so an
 * out-of-range store into a literal still reports the range. */
static val rt_trap_irritant;
static int rt_trap_has_irritant = 0;
static void rt_immutable_error(const char *who, const char *kind, val obj) {
  snprintf(rt_trap_msg, sizeof rt_trap_msg, "%s: immutable %s", who, kind);
  rt_trap_irritant = obj;
  rt_trap_has_irritant = 1;
  rt_trap_deliver();
}
#define CHECK_MUTABLE(who, kind, v)                                       \
  do {                                                                    \
    if ((intptr_t)as_ptr(v)[0] & HDR_IMMUTABLE) rt_immutable_error((who), (kind), (v)); \
  } while (0)
/* An ELEMENT index: valid over [0, n).  Range bounds (substring) are inclusive of
 * n and are checked in place, since they also carry an ordering condition. */
#define CHECK_INDEX(who, i, n)                                   \
  do {                                                           \
    intptr_t chk_i_ = (i), chk_n_ = (intptr_t)(n);               \
    if (chk_i_ < 0 || chk_i_ >= chk_n_)                          \
      rt_range_error((who), chk_i_, chk_n_);                     \
  } while (0)
/* A negative allocation size is the same defect one step earlier: it used to
 * produce an object whose recorded length was negative, or to reach a size_t
 * parameter as a huge value and die on a signal (design D5). */
static void rt_size_error(const char *who, intptr_t n) {
  rt_fatalf("%s: negative size: %ld", who, (long)n);
}


/* --- the exact-integer range ---------------------------------------------
 * Fixnums carry a 61-bit signed payload (the tag takes the low 3 bits), so the
 * exact integers Emit represents are [-2^60, 2^60).  R7RS 6.2.3 permits this
 * restriction but allows only two outcomes when a result leaves the range:
 * report the violation, or coerce to inexact.  Emit reports (change:
 * fixnum-overflow-trap, design D1) -- chosen because it is the outcome a later
 * arbitrary-precision change makes UNREACHABLE, rather than one it would have to
 * contradict.  fits_fixnum is the single definition of the range; FIX is only
 * ever applied to a value that has passed it. */
#define FIXNUM_MAX ((intptr_t)1 << 60)          /* one past the largest fixnum */
#define FIXNUM_MIN (-((intptr_t)1 << 60))
static int fits_fixnum(intptr_t v) { return v >= FIXNUM_MIN && v < FIXNUM_MAX; }

/* Two-type numeric tower (change: inexact-numbers).  Both-fixnum keeps the exact
 * fixnum path unchanged; any flonum operand promotes to double arithmetic
 * (contagion) and returns a flonum; a non-number operand traps.
 *
 * Exact overflow traps (change: fixnum-overflow-trap).  __builtin_*_overflow does
 * the arithmetic and reports whether it wrapped, which also retires the signed-
 * overflow UB the old `FIX(UNFIX(a) * UNFIX(b))` carried at -O2.  Two checks are
 * needed, not one: the product of two 61-bit values can overflow intptr_t itself,
 * and a result that fits intptr_t can still leave the narrower fixnum range (where
 * the shift in FIX would drop its top bits).
 *
 * These are ALSO the target of the emitter's inline fast path when its own
 * overflow test fires (design D3), so the decision about what overflow means lives
 * here and only here: a later arbitrary-precision change replaces the rt_fatalf
 * call with a bignum allocation and touches nothing outside this file. */
val rt_add(val a, val b) {
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t r;
    if (__builtin_add_overflow(UNFIX(a), UNFIX(b), &r) || !fits_fixnum(r))
      rt_fatalf("+: fixnum overflow: %ld + %ld", (long)UNFIX(a), (long)UNFIX(b));
    return FIX(r);
  }
  if (is_number(a) && is_number(b)) return rt_make_flonum(to_double(a) + to_double(b));
  rt_fatal("+: not a number"); return NIL_V;
}
val rt_sub(val a, val b) {
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t r;
    if (__builtin_sub_overflow(UNFIX(a), UNFIX(b), &r) || !fits_fixnum(r))
      rt_fatalf("-: fixnum overflow: %ld - %ld", (long)UNFIX(a), (long)UNFIX(b));
    return FIX(r);
  }
  if (is_number(a) && is_number(b)) return rt_make_flonum(to_double(a) - to_double(b));
  rt_fatal("-: not a number"); return NIL_V;
}
val rt_mul(val a, val b) {
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t r;
    if (__builtin_mul_overflow(UNFIX(a), UNFIX(b), &r) || !fits_fixnum(r))
      rt_fatalf("*: fixnum overflow: %ld * %ld", (long)UNFIX(a), (long)UNFIX(b));
    return FIX(r);
  }
  if (is_number(a) && is_number(b)) return rt_make_flonum(to_double(a) * to_double(b));
  rt_fatal("*: not a number"); return NIL_V;
}
/* real division.  Any inexact operand -> flonum.  exact/exact -> exact fixnum
 * when it divides evenly, else a flonum.  Division by an EXACT zero traps
 * (even when the numerator is inexact); an inexact zero divisor follows IEEE
 * (inf/nan), which the printer renders safely. */
val rt_div(val a, val b) {
  if (!is_number(a) || !is_number(b)) { rt_fatal("/: not a number"); return NIL_V; }
  int bfix = tag_of(b) == TAG_FIXNUM;
  if (bfix && UNFIX(b) == 0) { rt_fatal("division by zero: /"); return NIL_V; }
  if (tag_of(a) == TAG_FIXNUM && bfix) {
    intptr_t da = UNFIX(a), db = UNFIX(b);
    if (da % db == 0) {
      /* The one exact quotient that leaves the range: FIXNUM_MIN / -1 = 2^60
       * (change: fixnum-overflow-trap, design D6). */
      if (!fits_fixnum(da / db))
        rt_fatalf("/: fixnum overflow: %ld / %ld", (long)da, (long)db);
      return FIX(da / db);
    }
    return rt_make_flonum((double)da / (double)db);
  }
  return rt_make_flonum(to_double(a) / to_double(b));
}
/* The integer-division family's shared argument guard (change:
 * numeric-conformance, design D3 / GitHub issue #23).
 *
 * R7RS defines quotient/remainder/modulo on INTEGERS, and Emit's tower admits
 * integral flonums -- `integer?` is true of 7.0 and false of 7.5 -- so the rule is
 * uniform across all three: an integer-valued argument is accepted, with an
 * inexact one making the result inexact by contagion; a non-integral flonum or a
 * non-number traps.  Contagion rather than "trap on any flonum" follows rt_modulo,
 * which already made that choice and was the only one of the three with settled
 * behaviour.
 *
 * Before this, rt_quotient and rt_remainder applied UNFIX unconditionally, so a
 * flonum or a symbol was reinterpreted as a fixnum payload and the result was
 * whatever fell out of shifting a heap address -- `(quotient 7.0 2)` returned a
 * different number on each run.  rt_modulo guarded its TYPES but not integrality,
 * so `(modulo 7.5 2)` returned the fractional 1.5; it now traps, which no spec
 * scenario covered and no correct program can depend on. */
static void check_int_operand(val v, const char *who) {
  if (!is_number(v)) rt_fatalf("%s: not a number", who);
  /* Reached only for a number, so to_double is safe -- and %g is how the other
   * numeric diagnostics render an offending inexact value. */
  if (!is_integer_valued(v)) rt_fatalf("%s: not an integer: %g", who, to_double(v));
}

/* quotient/remainder: C integer division truncates toward zero, which is
 * exactly R7RS quotient/remainder.  Division by zero traps.  So does the single
 * out-of-range quotient, FIXNUM_MIN / -1 (change: fixnum-overflow-trap, D6);
 * `remainder` and `modulo` are in range for every input and need no check. */
val rt_quotient(val a, val b) {
  check_int_operand(a, "quotient"); check_int_operand(b, "quotient");
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t d = UNFIX(b);
    if (d == 0) rt_fatal("division by zero: quotient");
    if (!fits_fixnum(UNFIX(a) / d))
      rt_fatalf("quotient: fixnum overflow: %ld / %ld", (long)UNFIX(a), (long)d);
    return FIX(UNFIX(a) / d);
  }
  double da = to_double(a), db = to_double(b);
  if (db == 0) { rt_fatal("division by zero: quotient"); return NIL_V; }
  return rt_make_flonum(trunc(da / db));
}
val rt_remainder(val a, val b) {
  check_int_operand(a, "remainder"); check_int_operand(b, "remainder");
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t d = UNFIX(b);
    if (d == 0) rt_fatal("division by zero: remainder");
    return FIX(UNFIX(a) % d);
  }
  double da = to_double(a), db = to_double(b);
  if (db == 0) { rt_fatal("division by zero: remainder"); return NIL_V; }
  return rt_make_flonum(fmod(da, db));      /* truncating: sign of the dividend */
}
/* modulo: flooring remainder -- the result takes the sign of the divisor
 * (unlike remainder, which takes the dividend's).  Distinct name/semantics. */
val rt_modulo(val a, val b) {
  check_int_operand(a, "modulo"); check_int_operand(b, "modulo");
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) {
    intptr_t da = UNFIX(a), db = UNFIX(b);
    if (db == 0) { rt_fatal("division by zero: modulo"); return NIL_V; }
    intptr_t r = da % db;
    if (r != 0 && ((r < 0) != (db < 0))) r += db;
    return FIX(r);
  }
  double da = to_double(a), db = to_double(b);
  if (db == 0) { rt_fatal("division by zero: modulo"); return NIL_V; }
  double r = fmod(da, db);
  if (r != 0 && ((r < 0) != (db < 0))) r += db;
  return rt_make_flonum(r);
}
/* --- comparison across the exactness boundary (change: host-runtime-corrections, #77) ---
 * A COMPARISON IS DECIDED ON THE OPERANDS' MATHEMATICAL VALUES, not by widening the exact
 * one to `double`.  Both predicates used to fall through to `to_double(a) OP to_double(b)`,
 * and a fixnum with more than 53 significant bits is not representable as a double -- so
 * `(= 9007199254740992.0 9007199254740993)` answered #t and `<` answered #f, both wrong,
 * with the integer still inside the fixnum range (this is not #27's missing bignums).
 *
 * Contagion is a rule about arithmetic RESULTS: an inexact operand makes the result inexact.
 * A comparison produces a boolean, so there is nothing to make inexact and no reason to
 * lose precision computing it -- R7RS 6.2.6, and 6.2's rule that a mixed comparison behaves
 * as if the exact value were used exactly.  `max`/`min` are different and are left alone:
 * they return a value, so contagion does apply, and they already do it.
 *
 * Everything stays in the two-type tower.  Sign of (x - d) for a fixnum x and a double d:
 * compare x against floor(d), then let the fractional part break the tie.  The
 * out-of-fixnum-range guards also give the infinities for free -- floor(+inf) is +inf, which
 * is above any fixnum -- so only NaN needs handling by the callers, where it makes every
 * comparison false. */
static int cmp_fix_double(intptr_t x, double d) {
  double fl = floor(d);
  if (fl >  9.3e18) return -1;          /* d (or +inf) exceeds every fixnum: x < d */
  if (fl < -9.3e18) return  1;          /* ...and below every fixnum: x > d */
  intptr_t fi = (intptr_t)fl;           /* exact: fl is integral and now in range */
  if (x < fi) return -1;
  if (x > fi) return  1;
  return (d == fl) ? 0 : -1;            /* x == floor(d): d is x plus a fraction in (0,1) */
}

val rt_num_eq(val a, val b) {
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) return truthy(UNFIX(a) == UNFIX(b));
  if (is_number(a) && is_number(b)) {
    if (tag_of(a) == TAG_FIXNUM) {                      /* exact vs inexact */
      double d = flo_val(b);
      return truthy(!isnan(d) && cmp_fix_double(UNFIX(a), d) == 0);
    }
    if (tag_of(b) == TAG_FIXNUM) {
      double d = flo_val(a);
      return truthy(!isnan(d) && cmp_fix_double(UNFIX(b), d) == 0);
    }
    return truthy(to_double(a) == to_double(b));        /* both inexact */
  }
  rt_fatal("=: not a number"); return NIL_V;
}
val rt_lt(val a, val b) {
  if (tag_of(a) == TAG_FIXNUM && tag_of(b) == TAG_FIXNUM) return truthy(UNFIX(a) < UNFIX(b));
  if (is_number(a) && is_number(b)) {
    if (tag_of(a) == TAG_FIXNUM) {                      /* exact < inexact */
      double d = flo_val(b);
      return truthy(!isnan(d) && cmp_fix_double(UNFIX(a), d) < 0);
    }
    if (tag_of(b) == TAG_FIXNUM) {                      /* inexact < exact */
      double d = flo_val(a);
      return truthy(!isnan(d) && cmp_fix_double(UNFIX(b), d) > 0);
    }
    return truthy(to_double(a) < to_double(b));         /* both inexact */
  }
  rt_fatal("<: not a number"); return NIL_V;
}
val rt_null_p(val v)       { return truthy(v == NIL_V); }
val rt_pair_p(val v)       { return truthy(is_pair(v)); }
/* procedure?: a closure is TAG_CLOSURE, and EVERY callable value in Emit is one --
 * including a primitive used in value position, which inline-primitives eta-expands
 * into an ordinary closure (src/parse.ss).  So this one tag test answers the whole
 * predicate; there is no separate primitive-object case to consider. */
val rt_procedure_p(val v)  { return truthy(is_closure(v)); }
val rt_eq_p(val a, val b)  { return truthy(a == b); }
/* eqv?: same-object identity, plus flonum value comparison (change:
 * inexact-numbers).  == covers every immediate (fixnums, booleans, characters)
 * and interned symbols; two DISTINCT flonum boxes with the same value are eqv?
 * by value.  Stays #f across the exact/inexact boundary (a fixnum and a flonum
 * are never eqv?, though `=` compares them numerically). */
val rt_eqv_p(val a, val b) {
  if (a == b) return TRUE_V;
  if (is_flonum(a) && is_flonum(b)) return truthy(flo_val(a) == flo_val(b));
  return FALSE_V;
}
val rt_not(val x)          { return truthy(x == FALSE_V); }  /* only #f is false */

/* --- variadic / apply support ------------------------------------------ */
intptr_t rt_list_length(val lst) {
  intptr_t n = 0;
  while (tag_of(lst) == TAG_PAIR) { n++; lst = as_ptr(lst)[1]; }
  return n;
}

/* Build a variadic callee's rest list: the arguments at indices [fixed, argc)
 * in order.  Argument i lives in slots[i] when i < K, else in overflow[i-K].
 * `slots` points at the callee's K positional args spilled to a small array;
 * `overflow` is the calling-convention overflow vector (only read when
 * argc > K, so it may be NULL for calls with no excess). */
val rt_build_rest(intptr_t argc, intptr_t fixed, intptr_t K, val *slots, val *overflow) {
  val result = NIL_V;
  for (intptr_t i = argc - 1; i >= fixed; i--) {
    val a = (i < K) ? slots[i] : overflow[i - K];
    result = rt_cons(a, result);
  }
  return result;
}

/* apply: flatten n leading args (in `pre`) followed by the elements of `lst`
 * into a freshly allocated argument vector of length max(n+len(lst), K).  The
 * block is zero-initialized (GC_MALLOC) so the callee's K positional slots are
 * always readable even when the call supplies fewer than K arguments. */
val *rt_apply_argv(intptr_t n, val *pre, val lst, intptr_t K) {
  intptr_t m = rt_list_length(lst);
  intptr_t argc = n + m;
  intptr_t cap = argc > K ? argc : K;
  val *v = (val *)GC_MALLOC((size_t)(cap ? cap : 1) * sizeof(val));
  for (intptr_t i = 0; i < n; i++) v[i] = pre[i];
  for (intptr_t i = 0; i < m; i++) { v[n + i] = as_ptr(lst)[0]; lst = as_ptr(lst)[1]; }
  /* R7RS 6.10: apply's final argument is a LIST.  rt_list_length returns 0 for a
   * non-pair, so without this the argument vector was built from the leading
   * arguments alone and the rest was dropped silently -- `(apply + 3)` returned 0
   * and `(apply + '(2 3 . 4))` returned 5 (GitHub issue #78).  The cursor has
   * already been walked to the end by the copy loop above, so the check is one
   * comparison on a value in a register: for a proper list it is NIL_V, and for
   * `(apply + 3)` the loop never ran and it is still the original argument
   * (design D9).  No second traversal, and none of the loop's dereferences is
   * unguarded -- rt_list_length bounded them. */
  if (lst != NIL_V)
    rt_fatalf("apply: last argument is not a proper list: got %s", rt_type_name(lst));
  return v;
}

/* arity error: report to stderr and abort with a non-zero exit code. */
/* AN ARITY MISMATCH IS A CONDITION ABOUT DATA (change: host-runtime-corrections, issue
 * #96), so it is delivered to a handler like every other one.
 *
 * This body used to DUPLICATE the format-print-abort sequence rather than call rt_fatal,
 * which is the whole reason it did not become catchable for free when
 * `catchable-errors-with-kinds` routed the other ~44 trap sites through rt_trap_deliver:
 * they funnelled through rt_fatal/rt_fatalf and this one never called either.  The wording
 * cannot move, because it is the same snprintf into the same buffer.
 *
 * On the criterion `core-language` states for the fatal side -- "the machinery itself is
 * unsound" -- this belongs here rather than there: a mismatch reports that a CALLER passed
 * the wrong number of arguments, the heap and the frame stacks are intact, and a handler
 * runs on structures whose invariants all hold.  It sat on the fatal side by the boundary of
 * the change that introduced the mechanism, not by that test.
 *
 * A `guard` around a known-arity DIRECT call still sees nothing: the compiler rejects those
 * statically, so no call is emitted.  This governs indirect and `apply` calls. */
/* CALLEE is the static descriptor the emitter wrote beside the failing procedure's code,
 * or NULL for an anonymous one (change: add-static-error-context, design D2).  A named
 * callee leads the message, `f: arity error: ...`, and is kept in rt_trap_callee for the
 * uncaught-error report's "defined at" line.  The counts are formatted FIRST and the
 * name is cut to whatever room is left, so a long name can never push the `got N` tail
 * out of the fixed-size message buffer. */
void rt_arity_error(intptr_t expected, intptr_t got, const rt_proc_desc *callee) {
  char counts[96];
  snprintf(counts, sizeof counts, "arity error: expected %ld argument(s), got %ld",
           (long)expected, (long)got);
  if (callee && callee->name) {
    int room = (int)(sizeof rt_trap_msg) - (int)strlen(counts) - 3;   /* ": " and NUL */
    if (room < 1) room = 1;
    snprintf(rt_trap_msg, sizeof rt_trap_msg, "%.*s: %s", room, callee->name, counts);
  } else {
    snprintf(rt_trap_msg, sizeof rt_trap_msg, "%s", counts);
  }
  rt_trap_callee = callee;
  rt_trap_deliver();
}

/* --- symbols (interned) ------------------------------------------------ */
/* A symbol is a heap object { char *name }.  rt_intern canonicalizes by name so
 * two symbols with the same name are the same word, making eq? correct for
 * symbols with no special case.  The intern table array is allocated
 * GC_MALLOC_UNCOLLECTABLE: it is never collected and IS scanned for pointers, so
 * the symbols it holds are kept alive as roots.  (A plain static pointer into
 * the GC heap is not enough — under lli's JIT the module's data segment is not a
 * registered Boehm root, so the array would be collected mid-run.)
 *
 * The table is an open-addressed hash set rather than a flat array, because
 * rt_intern is not only called when a program says `string->symbol`: the code
 * generator emits a call for every evaluation of a quoted symbol literal, so
 * `(eq? k 'concat)` in an inner loop interns on every iteration.  While the
 * lookup was a strcmp against every symbol interned so far, that made a program's
 * cost the product of how much work it does and how many distinct symbols it has
 * seen — quadratic for anything, like a formatter or a compiler, whose input
 * supplies both.  Linear probing over a power-of-two table keeps a hit to one
 * hash and normally one strcmp.
 *
 * Empty slots are 0, which no symbol can be: a symbol is a tagged non-null
 * pointer.  GC_MALLOC_UNCOLLECTABLE zeroes, so a fresh table is all-empty. */
static val *intern_table = NULL;   /* uncollectable, scanned; open-addressed */
static intptr_t intern_count = 0;
static intptr_t intern_cap = 0;    /* power of two, or 0 before first use */

static const char *sym_name(val s) { return (const char *)as_ptr(s)[0]; }

/* FNV-1a.  Cheap, no seeding, and adequate for identifier-shaped keys. */
static uintptr_t sym_hash(const char *name) {
  uintptr_t h = (uintptr_t)1469598103934665603ULL;
  for (const unsigned char *p = (const unsigned char *)name; *p; p++) {
    h ^= (uintptr_t)*p;
    h *= (uintptr_t)1099511628211ULL;
  }
  return h;
}

/* The slot `name` belongs in: either the symbol itself, or the first empty slot
 * on its probe sequence.  The table is never full — it is grown at half load —
 * so the walk always terminates. */
static intptr_t intern_slot(val *table, intptr_t cap, const char *name) {
  intptr_t mask = cap - 1;
  intptr_t i = (intptr_t)(sym_hash(name) & (uintptr_t)mask);
  while (table[i] != 0 && strcmp(sym_name(table[i]), name) != 0)
    i = (i + 1) & mask;
  return i;
}

static void intern_grow(void) {
  intptr_t ncap = intern_cap ? intern_cap * 2 : 64;
  val *nt = (val *)GC_MALLOC_UNCOLLECTABLE((size_t)ncap * sizeof(val));
  memset(nt, 0, (size_t)ncap * sizeof(val));
  for (intptr_t i = 0; i < intern_cap; i++)
    if (intern_table[i] != 0)
      nt[intern_slot(nt, ncap, sym_name(intern_table[i]))] = intern_table[i];
  if (intern_table) GC_free(intern_table);
  intern_table = nt;
  intern_cap = ncap;
}

val rt_intern(const char *name) {
  if (intern_cap == 0) intern_grow();
  intptr_t i = intern_slot(intern_table, intern_cap, name);
  if (intern_table[i] != 0) return intern_table[i];

  size_t len = strlen(name);
  char *copy = (char *)GC_MALLOC_ATOMIC(len + 1);   /* name has no pointers */
  memcpy(copy, name, len + 1);
  val *p = (val *)GC_MALLOC(sizeof(val));
  p[0] = (val)copy;
  val s = tag_ptr(p, TAG_SYMBOL);

  /* Grow at half load, then re-find the slot: the probe sequence has moved. */
  if ((intern_count + 1) * 2 > intern_cap) {
    intern_grow();
    i = intern_slot(intern_table, intern_cap, name);
  }
  intern_table[i] = s;
  intern_count++;
  return s;
}

/* --- extended heap objects: strings and characters (tag 7) ------------- */
/* An extended object is a heap block whose first word is a small header code
 * discriminating its type.  Further heap types (vectors, ...) add header codes
 * without needing a new primary tag. */
static intptr_t ext_hdr(val v) { return hdr_word(v); }

/* %mutable? (design D1): #f for a string, vector, or bytevector carrying the immutable flag,
 * #t for anything else, so a bulk mutator can refuse a literal before it writes and leave a
 * wrong-typed destination to its own type check. */
val rt_mutable_p(val v) {
  return truthy(!(tag_of(v) == TAG_EXT && ((intptr_t)as_ptr(v)[0] & HDR_IMMUTABLE)));
}

/* Mark a run-time-built literal immutable (design D3): a vector literal holding a symbol or a
 * pair cannot be static data, so it is allocated, filled, and then frozen.  Any other value is
 * returned unchanged. */
val rt_freeze(val v) {
  if (is_string(v) || is_vector(v) || is_bytevector(v)) as_ptr(v)[0] |= HDR_IMMUTABLE;
  return v;
}

/* string: { HDR_STRING, byte-length, cp-length, char *bytes, cpidx *index }
 * -- UTF-8, explicit byte length so embedded NULs are fine (the trailing NUL is
 * for C-side convenience only).  Two extra words support codepoint indexing
 * (change: codepoint-string-indexing / backlog P4):
 *   cp-length  -- codepoint count, computed once here so string-length is O(1)
 *                 and the ASCII fast path (byte-length == cp-length => index ==
 *                 byte offset) is a single compare.
 *   index      -- nullable pointer to a lazily-built codepoint->byte breadcrumb
 *                 table (NULL here; built on first random access to a multi-byte
 *                 string), turning an indexed traversal from O(n^2) to O(n). */
static int      utf8_seq_len(unsigned char b);            /* fwd (defined below) */
static intptr_t utf8_count(const unsigned char *b, intptr_t blen);
val rt_make_string(const char *bytes, intptr_t len) {
  char *copy = (char *)GC_MALLOC_ATOMIC((size_t)len + 1);
  memcpy(copy, bytes, (size_t)len);
  copy[len] = '\0';
  val *p = (val *)GC_MALLOC(5 * sizeof(val));
  p[0] = HDR_STRING;
  p[1] = len;
  p[2] = (val)utf8_count((const unsigned char *)copy, len);
  p[3] = (val)copy;
  p[4] = (val)NULL;
  return tag_ptr(p, TAG_EXT);
}
static intptr_t    str_len(val v)    { return as_ptr(v)[1]; }
static intptr_t    str_cplen(val v)  { return as_ptr(v)[2]; }
static const char *str_bytes(val v)  { return (const char *)as_ptr(v)[3]; }

/* Exported string accessors so an embedding C/C++ host can read the bytes of a
 * scheme string value returned across the FFI boundary (e.g. the IR text the
 * embedded compiler's scheme_entry returns).  Thin non-static wrappers over the
 * internal helpers above (change: path-a-embedding). */
intptr_t    rt_string_len(val v)   { return str_len(v); }
const char *rt_string_bytes(val v) { return str_bytes(v); }

/* --- process context -----------------------------------------------------
 * The host installs an owned byte snapshot.  Every Scheme query allocates fresh
 * strings and pairs, so mutating a returned string or list cannot alter a later
 * command-line result or the host's argv storage. */
static int rt_process_argc = 0;
static char **rt_process_argv = NULL;

void rt_set_command_line(int argc, const char *const *argv) {
  char **copy = (char **)GC_MALLOC((size_t)(argc > 0 ? argc : 1) * sizeof(char *));
  for (int i = 0; i < argc; i++) {
    size_t n = strlen(argv[i]);
    copy[i] = (char *)GC_MALLOC_ATOMIC(n + 1);
    memcpy(copy[i], argv[i], n + 1);
  }
  rt_process_argc = argc;
  rt_process_argv = copy;
}

val rt_command_line(void) {
  val out = NIL_V;
  for (int i = rt_process_argc - 1; i >= 0; i--)
    out = rt_cons(rt_make_string(rt_process_argv[i], (intptr_t)strlen(rt_process_argv[i])), out);
  return out;
}

/* The R7RS Appendix B platform identifiers of the machine this runtime was compiled
 * for (change: r7rs-small-alignment, design D12): `posix`, the operating system, and
 * the architecture.  A standalone executable reports its own target; Emit has no
 * cross-compilation, so the compiler's cond-expand, which asks its own runtime, agrees. */
val rt_platform_features(void) {
  val out = NIL_V;
#if defined(__x86_64__)
  out = rt_cons(rt_intern("x86-64"), out);
#elif defined(__aarch64__) || defined(__arm64__)
  out = rt_cons(rt_intern("aarch64"), out);
#elif defined(__riscv) && __riscv_xlen == 64
  /* Not an R7RS Appendix B name; it follows `uname -m` and the Debian architecture name,
   * as x86-64 and aarch64 do (issue #248). */
  out = rt_cons(rt_intern("riscv64"), out);
#endif
#if defined(__APPLE__)
  out = rt_cons(rt_intern("darwin"), out);
#elif defined(__linux__)
  out = rt_cons(rt_intern("linux"), out);
#endif
#if defined(__unix__) || defined(__APPLE__)
  out = rt_cons(rt_intern("posix"), out);
#endif
  return out;
}

val rt_get_environment_variable(val name) {
  CHECK_TAG("get-environment-variable", name, is_string, "a string");
  const char *value = getenv(str_bytes(name));
  return value ? rt_make_string(value, (intptr_t)strlen(value)) : FALSE_V;
}

/* (scheme time) (change: fix-arity-stack-and-scheme-time, design D5).  A jiffy is a
 * nanosecond of CLOCK_MONOTONIC, so it never runs backward when the wall clock is
 * set.  As a fixnum it covers 2^60 ns, about 36 years of uptime; past that the
 * value would leave the fixnum range, which is reported rather than wrapped.
 * current-second is CLOCK_REALTIME, POSIX seconds since the epoch -- R7RS asks for
 * TAI, and POSIX time is the common approximation. */
val rt_current_jiffy(void) {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  intptr_t ns = (intptr_t)ts.tv_sec * 1000000000 + (intptr_t)ts.tv_nsec;
  if (!fits_fixnum(ns)) rt_fatalf("current-jiffy: monotonic clock exceeds the fixnum range");
  return FIX(ns);
}

val rt_current_second(void) {
  struct timespec ts;
  clock_gettime(CLOCK_REALTIME, &ts);
  return rt_make_flonum((double)ts.tv_sec + (double)ts.tv_nsec / 1e9);
}

extern char **environ;
val rt_get_environment_variables(void) {
  val out = NIL_V;
  if (!environ) return out;
  for (char **p = environ; *p; p++) {
    const char *eq = strchr(*p, '=');
    if (!eq) continue;
    val name = rt_make_string(*p, (intptr_t)(eq - *p));
    val value = rt_make_string(eq + 1, (intptr_t)strlen(eq + 1));
    out = rt_cons(rt_cons(name, value), out);
  }
  return out;
}

static int rt_status_code(val status) {
  if (status == TRUE_V || is_unspec(status)) return EXIT_SUCCESS;
  if (status == FALSE_V) return EXIT_FAILURE;
  if (tag_of(status) == TAG_FIXNUM) return (int)UNFIX(status);
  return EXIT_FAILURE;
}

val rt_process_exit(val status) {
  fflush(NULL);
  exit(rt_status_code(status));
  return UNSPEC_V;                    /* unreachable; keeps the primitive signature */
}

val rt_process_emergency_exit(val status) {
  _Exit(rt_status_code(status));
  return UNSPEC_V;
}

/* flonum <-> string (change: inexact-numbers).  number->string routes flonums
 * here; the reader routes a flonum token here.  strtod is correctly rounded and
 * flonum_format is shortest-round-trippable, so string->flonum->string and
 * flonum->string->flonum both round-trip. */
val rt_flonum_to_string(val fv) {
  CHECK_TAG("number->string", fv, is_flonum, "a flonum");
  char buf[40];
  int n = flonum_format(flo_val(fv), buf);
  return rt_make_string(buf, n);
}
val rt_string_to_flonum(val s) {
  CHECK_TAG("string->number", s, is_string, "a string");
  return rt_make_flonum(strtod(str_bytes(s), NULL));
}

/* char: an immediate in the misc-immediate family (subtype SUB_CHAR), the full
 * Unicode scalar value carried in bits 8+.  No heap allocation and no interning
 * -- equal codepoints ARE the same word, so eq?/eqv? hold intrinsically.  The
 * name/signature is kept so rt_string_ref and rt_integer_to_char still call it. */
val rt_make_char(intptr_t codepoint) { return MK_CHAR(codepoint); }

/* encode a Unicode codepoint as UTF-8 into buf (>= 4 bytes); return byte count */
static int utf8_encode(intptr_t cp, unsigned char *buf) {
  if (cp < 0x80) { buf[0] = (unsigned char)cp; return 1; }
  if (cp < 0x800) {
    buf[0] = (unsigned char)(0xC0 | (cp >> 6));
    buf[1] = (unsigned char)(0x80 | (cp & 0x3F));
    return 2;
  }
  if (cp < 0x10000) {
    buf[0] = (unsigned char)(0xE0 | (cp >> 12));
    buf[1] = (unsigned char)(0x80 | ((cp >> 6) & 0x3F));
    buf[2] = (unsigned char)(0x80 | (cp & 0x3F));
    return 3;
  }
  buf[0] = (unsigned char)(0xF0 | (cp >> 18));
  buf[1] = (unsigned char)(0x80 | ((cp >> 12) & 0x3F));
  buf[2] = (unsigned char)(0x80 | ((cp >> 6) & 0x3F));
  buf[3] = (unsigned char)(0x80 | (cp & 0x3F));
  return 4;
}

/* number of bytes in the UTF-8 sequence with lead byte b (assumes well-formed) */
static int utf8_seq_len(unsigned char b) {
  if (b < 0x80) return 1;
  if ((b >> 5) == 0x6) return 2;   /* 110xxxxx */
  if ((b >> 4) == 0xE) return 3;   /* 1110xxxx */
  return 4;                        /* 11110xxx */
}

/* decode the codepoint at byte offset i of s */
static intptr_t utf8_decode_at(const unsigned char *s, intptr_t i) {
  unsigned char b = s[i];
  switch (utf8_seq_len(b)) {
    case 1:  return b;
    case 2:  return ((b & 0x1F) << 6) | (s[i+1] & 0x3F);
    case 3:  return ((b & 0x0F) << 12) | ((s[i+1] & 0x3F) << 6) | (s[i+2] & 0x3F);
    default: return ((b & 0x07) << 18) | ((s[i+1] & 0x3F) << 12)
                    | ((s[i+2] & 0x3F) << 6) | (s[i+3] & 0x3F);
  }
}

/* number of codepoints in the blen-byte UTF-8 buffer b */
static intptr_t utf8_count(const unsigned char *b, intptr_t blen) {
  intptr_t i = 0, k = 0;
  while (i < blen) { i += utf8_seq_len(b[i]); k++; }
  return k;
}

/* byte offset of codepoint `cp`, resuming a forward walk from a known
 * (start_byte, start_cp) breadcrumb; clamps at blen.  The plain from-zero walk
 * is the (0, 0) case. */
static intptr_t utf8_offset_from(const unsigned char *s, intptr_t blen,
                                 intptr_t start_byte, intptr_t start_cp,
                                 intptr_t cp) {
  intptr_t i = start_byte, k = start_cp;
  while (i < blen && k < cp) { i += utf8_seq_len(s[i]); k++; }
  return i;
}
static intptr_t utf8_offset(const unsigned char *s, intptr_t blen, intptr_t cp) {
  return utf8_offset_from(s, blen, 0, 0, cp);
}

/* --- codepoint->byte breadcrumb index (multi-byte strings only) ----------
 * A fixed-stride sample of byte offsets: index[j] is the byte offset of
 * codepoint j*CP_STRIDE.  Built lazily on first random access to a string that
 * is not all-ASCII, stored in header word [4], and dropped on mutation.  With a
 * constant stride each access scans at most CP_STRIDE codepoints from the
 * nearest breadcrumb, so a full indexed traversal is O(n) build + O(n) access
 * instead of O(n^2). */
#define CP_STRIDE 32
/* An immutable string's index is uncollectable (change: immutable-literals-and-hot-path-sweep,
 * design D4).  A string literal is static data, and under `emit run` and the REPL it lives in
 * memory LLJIT allocated, which the collector does not scan: an ordinary heap index stored in
 * its word 4 would be reclaimed while the literal still points at it.  The leak is bounded by
 * one index per non-ASCII literal per process, built only once that literal is indexed;
 * ASCII strings never build one.  libgc builds GC_malloc_atomic_uncollectable unless it was
 * configured without it (--disable-atomic-uncollectable, or CMake
 * -Denable_atomic_uncollectable=OFF); define EMIT_GC_NO_ATOMIC_UNCOLLECTABLE when compiling
 * the runtime against such a build, and the index is allocated scanned instead. */
#ifdef EMIT_GC_NO_ATOMIC_UNCOLLECTABLE
#define CPIDX_MALLOC_ROOTLESS(n) GC_MALLOC_UNCOLLECTABLE(n)
#else
#define CPIDX_MALLOC_ROOTLESS(n) GC_MALLOC_ATOMIC_UNCOLLECTABLE(n)
#endif
static intptr_t *cpidx_build(val s) {
  const unsigned char *b = (const unsigned char *)str_bytes(s);
  intptr_t blen = str_len(s), cplen = str_cplen(s);
  intptr_t nb = cplen / CP_STRIDE + 1;
  size_t bytes = (size_t)nb * sizeof(intptr_t);
  intptr_t *idx = ((intptr_t)as_ptr(s)[0] & HDR_IMMUTABLE)
                    ? (intptr_t *)CPIDX_MALLOC_ROOTLESS(bytes)
                    : (intptr_t *)GC_MALLOC_ATOMIC(bytes);
  intptr_t i = 0, k = 0;
  while (i < blen) {
    if (k % CP_STRIDE == 0) idx[k / CP_STRIDE] = i;   /* k/CP_STRIDE < nb */
    i += utf8_seq_len(b[i]);
    k++;
  }
  if (k % CP_STRIDE == 0 && k / CP_STRIDE < nb) idx[k / CP_STRIDE] = i;  /* k == cplen */
  as_ptr(s)[4] = (val)idx;
  return idx;
}
/* byte offset of codepoint `cp` in a multi-byte string, via the breadcrumb
 * index (building it on first use). */
static intptr_t cpidx_offset(val s, intptr_t cp) {
  intptr_t *idx = (intptr_t *)as_ptr(s)[4];
  if (!idx) idx = cpidx_build(s);
  intptr_t j = cp / CP_STRIDE;
  return utf8_offset_from((const unsigned char *)str_bytes(s), str_len(s),
                          idx[j], j * CP_STRIDE, cp);
}

/* --- character operations ---------------------------------------------- */
val rt_char_to_integer(val c) { return FIX(CHAR_CP(c)); }
/* integer->char requires an exact integer that is a Unicode SCALAR VALUE: in
 * [0, #x10FFFF] and outside the surrogate range #xD800-#xDFFF (change:
 * numeric-conformance, design D3 / GitHub issue #23).  It used to apply UNFIX
 * unconditionally and hand the result to rt_make_char, so an out-of-range or
 * non-numeric argument produced a junk character instead of a diagnostic --
 * `(integer->char 1152921504606846975)` among them. */
val rt_integer_to_char(val n) {
  if (tag_of(n) != TAG_FIXNUM) { rt_fatal("integer->char: not an exact integer"); return NIL_V; }
  intptr_t cp = UNFIX(n);
  if (cp < 0 || cp > 0x10FFFF || (cp >= 0xD800 && cp <= 0xDFFF)) {
    rt_fatalf("integer->char: not a Unicode scalar value: %ld", (long)cp);
    return NIL_V;
  }
  return rt_make_char(cp);
}

/* --- string operations (codepoint-indexed over UTF-8 storage, design D1) --- */
val rt_string_length(val s) {                               /* O(1): stored count */
  CHECK_TAG("string-length", s, is_string, "a string");
  return FIX(str_cplen(s));
}
/* A string index is a CODEPOINT index, so the bound is str_cplen and never
 * str_len (design D4).  A str_len guard would look correct on the ASCII strings
 * the suites mostly use -- where the two are equal -- while accepting an index
 * past the end of any multi-byte string. */
val rt_string_ref(val s, val idx) {
  CHECK_TAG("string-ref", s, is_string, "a string");   /* before str_bytes/str_cplen */
  CHECK_FIXNUM("string-ref", idx);
  const unsigned char *b = (const unsigned char *)str_bytes(s);
  intptr_t i = UNFIX(idx);
  CHECK_INDEX("string-ref", i, str_cplen(s));
  /* ASCII fast path: byte length == codepoint count => index is the byte offset. */
  intptr_t off = (str_len(s) == str_cplen(s)) ? i : cpidx_offset(s, i);
  return rt_make_char(utf8_decode_at(b, off));
}
val rt_substring(val s, val start, val end) {
  CHECK_TAG("substring", s, is_string, "a string");
  CHECK_FIXNUM("substring", start);
  CHECK_FIXNUM("substring", end);
  const unsigned char *b = (const unsigned char *)str_bytes(s);
  intptr_t si = UNFIX(start), ei = UNFIX(end), n = str_cplen(s), so, eo;
  /* Both bounds are INCLUSIVE of the length -- unlike an element index, a
   * substring may begin or end at the end of the string: `(substring "abc" 3 3)`
   * is "".  Hence the explicit tests rather than CHECK_INDEX. */
  if (si < 0 || si > n)
    rt_fatalf("substring: start out of range: %ld (length %ld)", (long)si, (long)n);
  if (ei < 0 || ei > n)
    rt_fatalf("substring: end out of range: %ld (length %ld)", (long)ei, (long)n);
  /* A DISTINCT condition (design D5): both bounds can be individually in range and
   * still be reversed, and `eo - so` is then negative -- which reaches
   * rt_make_string's size_t parameter as ~2^64, the 18-exabyte allocation that
   * terminated the process on a signal from pure Scheme. */
  if (si > ei)
    rt_fatalf("substring: start greater than end: %ld > %ld", (long)si, (long)ei);
  if (str_len(s) == str_cplen(s)) { so = si; eo = ei; }   /* ASCII fast path */
  else { so = cpidx_offset(s, si); eo = cpidx_offset(s, ei); }
  return rt_make_string((const char *)(b + so), eo - so);
}
/* intern the string's bytes (NUL-terminated; safe for source identifiers) */
val rt_string_to_symbol(val s) {
  CHECK_TAG("string->symbol", s, is_string, "a string");
  return rt_intern(str_bytes(s));
}

/* --- string construction/comparison (string-char-library) --------------- */
/* content equality: equal byte length + equal bytes (UTF-8 => byte equality
 * is codepoint equality). */
val rt_string_eq(val a, val b) {
  CHECK_TAG("string=?", a, is_string, "a string");
  CHECK_TAG("string=?", b, is_string, "a string");
  intptr_t la = str_len(a);
  if (la != str_len(b)) return FALSE_V;
  return truthy(memcmp(str_bytes(a), str_bytes(b), (size_t)la) == 0);
}
/* new string = a's bytes followed by b's bytes. */
val rt_string_append(val a, val b) {
  CHECK_TAG("string-append", a, is_string, "a string");
  CHECK_TAG("string-append", b, is_string, "a string");
  intptr_t la = str_len(a), lb = str_len(b);
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)(la + lb + 1));
  memcpy(buf, str_bytes(a), (size_t)la);
  memcpy(buf + la, str_bytes(b), (size_t)lb);
  return rt_make_string(buf, la + lb);
}
/* A string object around BUF, which the caller allocated with GC_MALLOC_ATOMIC as BLEN bytes
 * plus a NUL and no longer touches (change: immutable-literals-and-hot-path-sweep, design D6).
 * Unlike rt_make_string it neither copies the bytes nor rescans them: the caller already knows
 * the codepoint count CPLEN. */
static val str_adopt(char *buf, intptr_t blen, intptr_t cplen) {
  buf[blen] = '\0';
  val *p = (val *)GC_MALLOC(5 * sizeof(val));
  p[0] = HDR_STRING;
  p[1] = blen;
  p[2] = (val)cplen;
  p[3] = (val)buf;
  p[4] = (val)NULL;
  return tag_ptr(p, TAG_EXT);
}
/* Variadic string-append over its argument list (design D6): `string-append` used as a value
 * or through `apply`.  One walk checks every piece and sums the byte and codepoint lengths,
 * then one allocation receives each piece exactly once, so the join is linear in its total
 * input; the left fold over binary string-append it replaces copied each prefix again for
 * every later piece.  The result is always fresh, even for zero or one piece. */
val rt_string_append_list(val lst) {
  intptr_t blen = 0, cplen = 0;
  for (val cur = lst; tag_of(cur) == TAG_PAIR; cur = as_ptr(cur)[1]) {
    val piece = as_ptr(cur)[0];
    CHECK_TAG("string-append", piece, is_string, "a string");
    blen += str_len(piece);
    cplen += str_cplen(piece);
  }
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)blen + 1);
  intptr_t off = 0;
  for (val cur = lst; tag_of(cur) == TAG_PAIR; cur = as_ptr(cur)[1]) {
    val piece = as_ptr(cur)[0];
    memcpy(buf + off, str_bytes(piece), (size_t)str_len(piece));
    off += str_len(piece);
  }
  return str_adopt(buf, blen, cplen);
}
/* a symbol's name as a fresh string. */
val rt_symbol_to_string(val s) {
  /* sym_name reads word 0 as a `char *` and hands it to strlen, so a wrong-typed
   * argument here dereferences twice: the worst shape in the set. */
  CHECK_TAG("symbol->string", s, is_symbol, "a symbol");
  const char *name = sym_name(s);
  return rt_make_string(name, (intptr_t)strlen(name));
}
/* build a string from a list of characters, UTF-8-encoding each codepoint. */
val rt_list_to_string(val lst) {
  intptr_t n = rt_list_length(lst);
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)(4 * n + 1));  /* <=4 bytes/codepoint */
  intptr_t off = 0;
  for (val cur = lst; tag_of(cur) == TAG_PAIR; cur = as_ptr(cur)[1])
    off += utf8_encode(CHAR_CP(as_ptr(cur)[0]), (unsigned char *)(buf + off));
  return rt_make_string(buf, off);
}
/* a string of k copies of character ch. */
val rt_make_string_fill(val k, val ch);
val rt_make_string_1(val k) { return rt_make_string_fill(k, MK_CHAR(' ')); }
val rt_make_string_fill(val k, val ch) {
  intptr_t n = UNFIX(k);
  if (n < 0) rt_size_error("make-string", n);
  unsigned char one[4];
  int len1 = utf8_encode(CHAR_CP(ch), one);
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)(len1 * n + 1));
  for (intptr_t i = 0; i < n; i++) memcpy(buf + i * len1, one, (size_t)len1);
  return rt_make_string(buf, len1 * n);
}

/* --- string mutation (string-mutation change) --------------------------- */
/* string-set!: replace codepoint `idx` with `ch` in place.  UTF-8 is variable
 * width, so splice: rebuild the byte buffer with ch's bytes in place of the old
 * codepoint's, then overwrite the object's byte-length (word 1) and bytes
 * pointer (word 3) so the identity (and every alias) sees the update.  O(n).
 * The old buffer and `s` stay reachable across the allocation (s is live and
 * word 3 still points at the old bytes until the final store).  The codepoint
 * count (word 2) is invariant -- one codepoint replaces one -- so it is left
 * as-is; the lazily-built breadcrumb index (word 4) is byte-offset-based and now
 * stale, so it is dropped back to NULL to be rebuilt on demand. */
val rt_string_set(val s, val idx, val ch) {
  /* Two length reads happen before CHECK_INDEX here (str_len, then str_cplen
   * inside it), so the tag check has to come ahead of both -- design open
   * question 3, answered: placement at the top covers them. */
  CHECK_TAG("string-set!", s, is_string, "a string");
  CHECK_FIXNUM("string-set!", idx);
  const unsigned char *b = (const unsigned char *)str_bytes(s);
  intptr_t blen = str_len(s);
  /* Codepoint bound, as for string-ref (design D4).  Unguarded, utf8_offset
   * clamped at blen and the seq_len of the trailing NUL then made `blen - eo`
   * negative -- a memcpy size of ~2^64, which died on SIGBUS. */
  CHECK_INDEX("string-set!", UNFIX(idx), str_cplen(s));
  CHECK_MUTABLE("string-set!", "string", s);
  /* Locate the codepoint the same way string-ref does -- byte index when the
   * string is all-ASCII, otherwise through the breadcrumb index -- rather than
   * rescanning from byte 0.  Scanning from zero made a left-to-right fill
   * quadratic on its own, before the copy below added a second n. */
  intptr_t so = (blen == str_cplen(s)) ? UNFIX(idx)
                                       : cpidx_offset(s, UNFIX(idx));
  intptr_t eo = so + utf8_seq_len(b[so]);          /* byte range of the old codepoint */
  unsigned char enc[4];
  int le = utf8_encode(CHAR_CP(ch), enc);

  /* Same encoded width -- every ASCII-for-ASCII replacement, and so every
   * character-at-a-time buffer fill -- writes in place.  The byte length, the
   * codepoint count and every byte offset are unchanged, so the breadcrumb index
   * stays valid and is kept.  Every string's bytes are uniquely owned: the only
   * two places a buffer pointer is installed are rt_make_string, which copies,
   * and this function, so no other string can be aliasing them and a literal is
   * a fresh copy like any other.  Reallocating here instead made string-set! O(n)
   * in time AND in allocation, which made filling an n-character buffer O(n^2)
   * and was a large part of one downstream program's total run time. */
  if (le == eo - so) {
    memcpy((char *)as_ptr(s)[3] + so, enc, (size_t)le);
    return UNSPEC_V;
  }

  /* Widths differ, so the bytes have to move. */
  intptr_t newlen = blen - (eo - so) + le;
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)newlen + 1);
  memcpy(buf, b, (size_t)so);                       /* prefix */
  memcpy(buf + so, enc, (size_t)le);                /* replacement */
  memcpy(buf + so + le, b + eo, (size_t)(blen - eo)); /* suffix */
  buf[newlen] = '\0';
  as_ptr(s)[1] = (val)newlen;
  as_ptr(s)[3] = (val)buf;
  as_ptr(s)[4] = (val)NULL;                         /* drop stale breadcrumb index */
  return UNSPEC_V;
}
/* string-copy: a fresh string object over a fresh copy of the bytes. */
val rt_string_copy(val s) {
  CHECK_TAG("string-copy", s, is_string, "a string");
  return rt_make_string(str_bytes(s), str_len(s));
}
/* The optional-argument forms R7RS gives these three (change: r7rs-conformance-suite).
 * Each is its own entry point with its own fixed C signature, selected by argument
 * count through *integrable* -- the pattern the port-directed output procedures set.
 * Widening them in the PRELUDE instead would shadow the primitive for every arity and
 * cost the existing call sites their bare-primcall codegen. */
val rt_string_copy_from(val s, val start) {
  /* str_len(s) is evaluated BEFORE rt_substring's own check, so this needs its
   * own -- the same before-the-length-load rule one call frame up. */
  CHECK_TAG("string-copy", s, is_string, "a string");
  return rt_substring(s, start, FIX(str_len(s)));
}

/* --- process I/O for a standalone text filter (self-host-io-strategy G3) ---
 * The two edge primitives a native `schemec` needs: pull all of stdin into a
 * string, and write a string's bytes to stdout raw.  Distinct from rt_write
 * (the final-value printer, which quotes strings and adds a newline). */

/* --- standard input, delivered on demand (change: reader-input-on-demand, design D3) ---
 * The standard input port does not read all of stdin on its first use.  It asks for one
 * line at a time, and the runtime keeps every line it has delivered in ONE buffer that
 * grows in place.  Each refill answers a VIEW: a fresh 5-word string header over the
 * buffer's bytes, with the lengths as they stand after the refill.  The port keeps the
 * latest view and reads it like any other string.
 *
 * A view's characters never change.  Appending writes only past the old fill, and a
 * buffer that outgrows its capacity moves to a new byte array while older views keep the
 * old one.  The one byte an append does overwrite is an older view's trailing NUL, so a
 * view must never reach C as a C string; views are immutable and only the port holds
 * them, and every port operation returns a fresh substring.
 *
 * The codepoint index is shared the same way.  Breadcrumb j is the byte offset of
 * codepoint j * CP_STRIDE, which depends only on the bytes before it, so the index of a
 * prefix is a prefix of the index.  The buffer extends one index as it appends, and each
 * view points at the array current when it was made, so a long non-ASCII form does not
 * rebuild an index per line (measurements.md, 1.3).  The codepoints are stepped through
 * continuously across appends, exactly as utf8_count and cpidx_build step through one
 * string, so a view's lengths and lookups agree with rt_make_string over the same bytes.
 *
 * Lines come from a hook, which `emit repl` replaces to print its prompt.  The default is
 * getline on C stdin, so the REPL host's reads and these share one stdio buffer. */
#include <poll.h>
typedef const char *(*rt_stdin_line_fn)(intptr_t *len);
static intptr_t rec_len(val r);                 /* fwd (defined with the records) */
/* The buffer is an `inbuf` (change: repl-memory-and-streaming-file-ports, design D4).
 * Standard input is one static instance; each streaming file port has its own, made by
 * %file-source-open.  A buffer in BINARY mode holds raw bytes: it keeps no codepoint index
 * and its views are bytevector headers.  FD is the descriptor a file source reads; the
 * standard input instance reads through the line hook instead and never closes anything.
 * CARRY holds up to three trailing bytes of a UTF-8 sequence a text-mode refill split,
 * until the next refill completes it (design D6). */
typedef struct inbuf {
  char *bytes;           /* GC_MALLOC_ATOMIC, cap + 1 bytes: room for the trailing NUL */
  intptr_t cap, fill;    /* in bytes */
  intptr_t next;         /* byte offset where the next codepoint starts (>= fill) */
  intptr_t cplen;        /* codepoints started in bytes[0, fill) */
  intptr_t *idx;         /* breadcrumbs, GC_MALLOC_ATOMIC */
  intptr_t idxcap;       /* entries */
  int eof;               /* sticky: the stream has ended */
  int fd;                /* a file source's descriptor, or -1 */
  int binary;            /* 1: bytes, no decoding */
  int regular;           /* 1: a regular file, so readiness is never in doubt */
  int carry_len;
  unsigned char carry[4];
} inbuf;
static inbuf stdin_buf = { .fd = -1 };
/* A file source reads this many bytes per refill (design D6), and %file-source-open reads a
 * regular file of at most this size whole (D5). */
#define INBUF_CHUNK ((intptr_t)65536)
/* The port record whose cursor indexes the buffer, recorded by the first refill so that
 * rt_read_all_stdin can begin at its cursor.  A static, so the collector sees it. */
static val stdin_port = 0;

static const char *stdin_getline(intptr_t *len) {
  static char *line = NULL;
  static size_t linecap = 0;
  ssize_t n = getline(&line, &linecap, stdin);
  if (n <= 0) return NULL;
  *len = (intptr_t)n;
  return line;
}
static rt_stdin_line_fn stdin_line_hook = stdin_getline;
/* Install HOOK as the source of stdin lines, or restore the default with NULL.  A hook
 * returns one line, its line feed included, or the final text without one; it answers
 * NULL at end of input and never an empty line.  The bytes need stay valid only until the
 * next call. */
void rt_set_stdin_line_hook(rt_stdin_line_fn hook) {
  stdin_line_hook = hook ? hook : stdin_getline;
}
const char *rt_stdin_default_line(intptr_t *len) { return stdin_getline(len); }

static void inbuf_idx_put(inbuf *b, intptr_t j, intptr_t off) {
  if (j >= b->idxcap) {
    intptr_t cap = b->idxcap ? 2 * b->idxcap : 64;
    while (cap <= j) cap *= 2;
    intptr_t *nidx = (intptr_t *)GC_MALLOC_ATOMIC((size_t)cap * sizeof(intptr_t));
    if (b->idx) memcpy(nidx, b->idx, (size_t)b->idxcap * sizeof(intptr_t));
    b->idx = nidx;
    b->idxcap = cap;
  }
  b->idx[j] = off;
}

/* Make room for EXTRA more bytes past the fill.  A buffer that outgrows its capacity
 * moves to a new byte array, and older views keep the old one. */
static void inbuf_reserve(inbuf *b, intptr_t extra) {
  if (!b->bytes || b->fill + extra > b->cap) {   /* a drop of everything leaves none */
    intptr_t cap = b->cap ? 2 * b->cap : 4096;
    while (cap < b->fill + extra) cap *= 2;
    char *nb = (char *)GC_MALLOC_ATOMIC((size_t)cap + 1);
    if (b->fill) memcpy(nb, b->bytes, (size_t)b->fill);
    b->bytes = nb;
    b->cap = cap;
  }
}

/* The length of the ASCII prefix of U[0, N), eight bytes at a time. */
static intptr_t ascii_prefix(const unsigned char *u, intptr_t n) {
  intptr_t i = 0;
  while (i + 8 <= n) {
    uint64_t w;
    memcpy(&w, u + i, 8);
    if (w & 0x8080808080808080ULL) break;
    i += 8;
  }
  while (i < n && u[i] < 0x80) i++;
  return i;
}

/* Take LEN bytes already written past the fill into the text, stepping the codepoints
 * and extending the index in text mode.  A buffer that has held only ASCII keeps no
 * index, as an ASCII string keeps none: its views are indexed by byte, since their byte
 * and codepoint lengths agree.  The first multi-byte character builds the index of the
 * ASCII before it, whose breadcrumbs are its own offsets, and from then on an ASCII run
 * is taken whole, its breadcrumbs computed rather than stepped to (change:
 * repl-memory-and-streaming-file-ports, task 5.5). */
static void inbuf_commit(inbuf *b, intptr_t len) {
  b->fill += len;
  b->bytes[b->fill] = '\0';
  if (b->binary) {
    b->next = b->cplen = b->fill;
    return;
  }
  const unsigned char *u = (const unsigned char *)b->bytes;
  intptr_t i = b->next, k = b->cplen;
  if (!b->idx && i == k) {
    if (ascii_prefix(u + i, b->fill - i) == b->fill - i) {
      b->next = b->cplen = b->fill;
      return;
    }
    for (intptr_t j = 0; j * CP_STRIDE <= k; j++) inbuf_idx_put(b, j, j * CP_STRIDE);
  }
  while (i < b->fill) {
    intptr_t run = ascii_prefix(u + i, b->fill - i);
    if (run > 0) {
      for (intptr_t m = (k + CP_STRIDE - 1) / CP_STRIDE * CP_STRIDE; m < k + run; m += CP_STRIDE)
        inbuf_idx_put(b, m / CP_STRIDE, i + (m - k));
      i += run;
      k += run;
      continue;
    }
    if (k % CP_STRIDE == 0) inbuf_idx_put(b, k / CP_STRIDE, i);
    i += utf8_seq_len(u[i]);
    k++;
  }
  if (k % CP_STRIDE == 0) inbuf_idx_put(b, k / CP_STRIDE, i);   /* as cpidx_build's tail */
  b->next = i;
  b->cplen = k;
}

static void inbuf_append(inbuf *b, const char *src, intptr_t len) {
  inbuf_reserve(b, len);
  memcpy(b->bytes + b->fill, src, (size_t)len);
  inbuf_commit(b, len);
}

static val inbuf_view(inbuf *b) {
  if (!b->bytes) inbuf_append(b, "", 0);
  if (b->binary) {
    val *p = (val *)GC_MALLOC(3 * sizeof(val));
    p[0] = (val)HDR_BYTEVECTOR; p[1] = (val)b->fill; p[2] = (val)b->bytes;
    return tag_ptr(p, TAG_EXT);
  }
  val *p = (val *)GC_MALLOC(5 * sizeof(val));
  p[0] = HDR_STRING | HDR_IMMUTABLE;
  p[1] = b->fill;
  p[2] = b->cplen;
  p[3] = (val)b->bytes;
  p[4] = (val)b->idx;
  return tag_ptr(p, TAG_EXT);
}

/* %stdin-refill: append one line and answer the new view, or #f at end of input.  PORT is
 * the standard input port, recorded for rt_read_all_stdin. */
val rt_stdin_refill(val port) {
  stdin_port = port;
  if (stdin_buf.eof) return FALSE_V;
  intptr_t len = 0;
  const char *line = stdin_line_hook(&len);
  while (line && len == 0) line = stdin_line_hook(&len);
  if (!line) { stdin_buf.eof = 1; return FALSE_V; }
  inbuf_append(&stdin_buf, line, len);
  return inbuf_view(&stdin_buf);
}

/* Byte offset of codepoint CP of the buffer (of byte CP in binary mode). */
static intptr_t inbuf_offset(inbuf *b, intptr_t cp) {
  if (cp >= b->cplen) return b->fill;
  if (b->fill == b->cplen) return cp;
  intptr_t j = cp / CP_STRIDE;
  return utf8_offset_from((const unsigned char *)b->bytes, b->fill, b->idx[j],
                          j * CP_STRIDE, cp);
}

/* Forget the first K codepoints (bytes in binary mode), which the port has consumed, and
 * answer a view of the rest.  The rest moves to new arrays, so every older view is
 * untouched.  The port calls this only between operations, so no read in progress sees
 * positions move.  The source's state -- descriptor, mode, end of input, carried bytes --
 * stays with the buffer. */
static val inbuf_drop(inbuf *b, intptr_t k) {
  intptr_t off = inbuf_offset(b, k);
  intptr_t rest = b->fill - off;
  const char *old = b->bytes ? b->bytes + off : "";
  b->bytes = NULL;
  b->cap = b->fill = b->next = b->cplen = 0;
  b->idx = NULL;
  b->idxcap = 0;
  /* A file source that will refill gets exactly the room for its next chunk now, so the
   * rest is not copied a second time when the refill outgrows a smaller array. */
  if (b->fd >= 0) {
    b->cap = rest + b->carry_len + INBUF_CHUNK;
    b->bytes = (char *)GC_MALLOC_ATOMIC((size_t)b->cap + 1);
  }
  inbuf_append(b, old, rest);
  return inbuf_view(b);
}

/* %stdin-drop: inbuf_drop on the standard input buffer. */
val rt_stdin_drop(val k) { return inbuf_drop(&stdin_buf, UNFIX(k)); }

/* Whether C stdin's own buffer holds bytes getline would return without reading.  The
 * stdio buffer is private to the C library, so this looks inside it where the layout is
 * known and otherwise answers 0, leaving poll to decide. */
static int stdin_stdio_buffered(void) {
#if defined(__GLIBC__)
  return stdin->_IO_read_ptr < stdin->_IO_read_end;
#elif defined(__APPLE__) || defined(__FreeBSD__) || defined(__NetBSD__) || defined(__OpenBSD__)
  return stdin->_r > 0;
#else
  return 0;
#endif
}

/* %stdin-ready?: would the next refill return without waiting?  True at end of input, when
 * stdio holds buffered bytes, or when the descriptor is readable or closed.  The port
 * answers for the characters it already holds. */
val rt_stdin_ready(void) {
  if (stdin_buf.eof || feof(stdin) || stdin_stdio_buffered()) return TRUE_V;
  struct pollfd pfd;
  pfd.fd = fileno(stdin);
  pfd.events = POLLIN;
  pfd.revents = 0;
  int r;
  do { r = poll(&pfd, 1, 0); } while (r < 0 && errno == EINTR);
  return truthy(r != 0);   /* readable, hung up, or an error a read would report at once */
}

/* --- file sources: streaming file input ports (change: repl-memory-and-streaming-file-ports,
 * design D4 to D8, D12) ---
 * A file input port reads its file on demand through the same buffer standard input uses.
 * %file-source-open answers a BUFFER REFERENCE for a streaming file: the inbuf's address,
 * a GC_MALLOC result whose low three bits are zero, so as a `val` it carries the fixnum tag
 * (the device rt_port_output_storage uses).  Scheme never interprets it, and the port
 * record that holds it keeps the inbuf alive for the conservative collector.  The other
 * primitives take that reference, or #f for the standard input buffer, so a port's
 * compaction, readiness and close go through one path for every source.
 *
 * A regular file of at most one chunk is read whole at open and its descriptor closed
 * before the call returns (D5): the answer is then a string (a bytevector in binary mode)
 * of exactly its size, and the port holds no descriptor, as before 0.25.0.
 *
 * A streaming buffer closes its descriptor at end of input, at %input-close, or, when the
 * port is dropped first, in a collector finalizer (D8). */
static void inbuf_close_fd(inbuf *b) {
  if (b->fd >= 0) {
    close(b->fd);
    b->fd = -1;
  }
}
static void inbuf_finalize(void *obj, void *data) {
  (void)data;
  inbuf_close_fd((inbuf *)obj);
}

static inbuf *inbuf_ref(val ref) {
  return ref == FALSE_V ? &stdin_buf : (inbuf *)(uintptr_t)ref;
}

/* open(2), and when the process is out of descriptors, collect -- running the finalizers
 * of abandoned streaming ports -- and try once more (D8). */
static int file_source_open_fd(const char *path) {
  int fd;
  do { fd = open(path, O_RDONLY | O_CLOEXEC); } while (fd < 0 && errno == EINTR);
  if (fd < 0 && (errno == EMFILE || errno == ENFILE)) {
    GC_gcollect();
    GC_invoke_finalizers();
    do { fd = open(path, O_RDONLY | O_CLOEXEC); } while (fd < 0 && errno == EINTR);
  }
  return fd;
}

/* read(2) up to N bytes, retrying on EINTR: the count, 0 at end of input, -1 on error. */
static ssize_t read_retry(int fd, char *at, intptr_t n) {
  ssize_t r;
  do { r = read(fd, at, (size_t)n); } while (r < 0 && errno == EINTR);
  return r;
}

/* A whole small regular file, read into a buffer of exactly its size (D5).  A file that
 * grew since fstat is read to its end anyway, so nothing it holds at the read is lost. */
static val file_read_whole(int fd, intptr_t size, int binary) {
  intptr_t cap = size, len = 0;
  char *buf = (char *)GC_MALLOC_ATOMIC((size_t)cap + 1);
  for (;;) {
    if (len == cap) {
      char probe[4096];
      ssize_t more = read_retry(fd, probe, (intptr_t)sizeof probe);
      if (more <= 0) break;
      intptr_t ncap = 2 * cap + (intptr_t)more;
      char *nb = (char *)GC_MALLOC_ATOMIC((size_t)ncap + 1);
      memcpy(nb, buf, (size_t)len);
      memcpy(nb + len, probe, (size_t)more);
      buf = nb;
      cap = ncap;
      len += (intptr_t)more;
      continue;
    }
    ssize_t r = read_retry(fd, buf + len, cap - len);
    if (r <= 0) break;
    len += (intptr_t)r;
  }
  close(fd);
  if (binary) {
    val *p = (val *)GC_MALLOC(3 * sizeof(val));
    p[0] = (val)HDR_BYTEVECTOR; p[1] = (val)len; p[2] = (val)buf;
    return tag_ptr(p, TAG_EXT);
  }
  buf[len] = '\0';
  val *p = (val *)GC_MALLOC(5 * sizeof(val));
  p[0] = HDR_STRING;
  p[1] = len;
  p[2] = (val)utf8_count((const unsigned char *)buf, len);
  p[3] = (val)buf;
  p[4] = (val)NULL;
  return tag_ptr(p, TAG_EXT);
}

/* %file-source-open PATH BINARY?: a buffer reference for a streaming file, the whole
 * contents of a small regular file, or #f when the file cannot be opened. */
val rt_file_source_open(val path, val binary) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  int fd = file_source_open_fd(str_bytes(path));
  if (fd < 0) return FALSE_V;
  struct stat st;
  if (fstat(fd, &st) != 0) {
    close(fd);
    return FALSE_V;
  }
  int bin = binary != FALSE_V;
  int regular = S_ISREG(st.st_mode);
  if (regular && st.st_size <= INBUF_CHUNK) return file_read_whole(fd, (intptr_t)st.st_size, bin);
  inbuf *b = (inbuf *)GC_MALLOC(sizeof(inbuf));
  memset(b, 0, sizeof *b);
  b->fd = fd;
  b->binary = bin;
  b->regular = regular;
  GC_register_finalizer_no_order(b, inbuf_finalize, NULL, NULL, NULL);
  return (val)(uintptr_t)b;
}

/* How many of the N bytes at U, read after the codepoint that starts at U[0] (NEXT bytes
 * before them were stepped already), end on a whole character: the stepping matches
 * utf8_count's, so the text is what open-input-string would hold for the same bytes. */
static intptr_t utf8_whole_prefix(const unsigned char *u, intptr_t start, intptr_t n) {
  intptr_t i = start, last = start;
  while (i < n) {
    last = i;
    i += utf8_seq_len(u[i]);
  }
  return i > n ? last : n;
}

/* %input-refill REF: read one chunk and answer the new view, or #f at end of input.  In
 * text mode a character the chunk splits waits for the next refill; at end of input the
 * waiting bytes are appended as they are.  End of input is sticky and closes the
 * descriptor at once (D6). */
val rt_input_refill(val ref) {
  inbuf *b = inbuf_ref(ref);
  if (b == &stdin_buf) return rt_stdin_refill(stdin_port);
  if (b->eof) return FALSE_V;
  inbuf_reserve(b, b->carry_len + INBUF_CHUNK);
  char *at = b->bytes + b->fill;
  memcpy(at, b->carry, (size_t)b->carry_len);
  ssize_t r = b->fd >= 0 ? read_retry(b->fd, at + b->carry_len, INBUF_CHUNK) : 0;
  if (r <= 0) {
    b->eof = 1;
    inbuf_close_fd(b);
    if (b->carry_len == 0) return FALSE_V;
    intptr_t n = b->carry_len;
    b->carry_len = 0;
    inbuf_commit(b, n);
    return inbuf_view(b);
  }
  intptr_t n = b->carry_len + (intptr_t)r, keep = n;
  if (!b->binary)
    keep = utf8_whole_prefix((const unsigned char *)at, b->next - b->fill, n);
  b->carry_len = (int)(n - keep);
  memcpy(b->carry, at + keep, (size_t)b->carry_len);
  inbuf_commit(b, keep);
  return inbuf_view(b);
}

/* %input-drop REF K: inbuf_drop on the referenced buffer. */
val rt_input_drop(val ref, val k) { return inbuf_drop(inbuf_ref(ref), UNFIX(k)); }

/* %input-ready? REF: would a refill return without waiting?  Always for a regular file
 * or at end of input; otherwise a zero-timeout poll of the descriptor, as standard input
 * does without the stdio buffer test, since file sources do not use stdio (D7). */
val rt_input_ready(val ref) {
  inbuf *b = inbuf_ref(ref);
  if (b == &stdin_buf) return rt_stdin_ready();
  if (b->eof || b->regular || b->fd < 0) return TRUE_V;
  struct pollfd pfd;
  pfd.fd = b->fd;
  pfd.events = POLLIN;
  pfd.revents = 0;
  int r;
  do { r = poll(&pfd, 1, 0); } while (r < 0 && errno == EINTR);
  return truthy(r != 0);
}

/* %input-close REF: close the descriptor and mark end of input.  The standard input
 * buffer is left alone: closing the standard input port never closes descriptor 0. */
val rt_input_close(val ref) {
  inbuf *b = inbuf_ref(ref);
  if (b != &stdin_buf) {
    inbuf_close_fd(b);
    b->eof = 1;
    b->carry_len = 0;
  }
  return UNSPEC_V;
}

/* read all of stdin to EOF into a fresh scheme string.  When the standard input port has
 * been reading on demand, the text it holds and has not consumed comes first, so a partial
 * read followed by this loses nothing; the port is then at end of input. */
val rt_read_all_stdin(void) {
  size_t cap = 4096, len = 0;
  intptr_t off = stdin_buf.fill;
  if (stdin_port && is_record(stdin_port) && rec_len(stdin_port) > 3) {
    val cursor = as_ptr(stdin_port)[3 + 3];
    val view = as_ptr(stdin_port)[3 + 2];
    if (tag_of(cursor) == TAG_FIXNUM) off = inbuf_offset(&stdin_buf, UNFIX(cursor));
    if (is_string(view)) as_ptr(stdin_port)[3 + 3] = FIX(str_cplen(view));
  }
  intptr_t held = stdin_buf.fill - off;
  while (cap < (size_t)held + 1) cap *= 2;
  char *buf = (char *)GC_MALLOC_ATOMIC(cap);
  if (held > 0) memcpy(buf, stdin_buf.bytes + off, (size_t)held);
  len = (size_t)held;
  size_t n;
  while ((n = fread(buf + len, 1, cap - len, stdin)) > 0) {
    len += n;
    if (len == cap) {
      cap *= 2;
      char *nb = (char *)GC_MALLOC_ATOMIC(cap);
      memcpy(nb, buf, len);
      buf = nb;
    }
  }
  stdin_buf.eof = 1;
  return rt_make_string(buf, (intptr_t)len);
}

/* Read a whole named file into a fresh scheme string -- rt_read_all_stdin's slurp
 * with an fopen in front of it (change: scheme-io-library, design D2).  Input ports
 * slurp at open, which is what lets a file input port and a string input port be the
 * SAME object with the same pure-Scheme operations over it.
 *
 * A file that cannot be opened returns #f, NOT an empty string: the two are
 * indistinguishable to a caller otherwise, and "missing file" would silently become
 * "empty file".  The prelude turns the #f into a catchable error naming the path. */
val rt_read_file(val path) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  FILE *f = fopen(str_bytes(path), "r");
  if (!f) return FALSE_V;
  size_t cap = 4096, len = 0;
  char *buf = (char *)GC_MALLOC_ATOMIC(cap);
  size_t n;
  while ((n = fread(buf + len, 1, cap - len, f)) > 0) {
    len += n;
    if (len == cap) {
      cap *= 2;
      char *nb = (char *)GC_MALLOC_ATOMIC(cap);
      memcpy(nb, buf, len);
      buf = nb;
    }
  }
  fclose(f);
  return rt_make_string(buf, (intptr_t)len);
}

/* --- the two file operations that are not port constructors (change:
 * catchable-errors-with-kinds, design D8).  Shaped like rt_read_file above --
 * a path string in, a VALUE out, no port record in front -- because the prelude is
 * where a failure becomes an error object, and only the prelude knows the kind.
 * `remove` is C89 and covers both files and empty directories, which is what R7RS
 * `delete-file` leaves implementation-defined anyway. */
val rt_file_exists_p(val path) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  FILE *f = fopen(str_bytes(path), "r");
  if (!f) return FALSE_V;
  fclose(f);
  return TRUE_V;
}

/* #t when the file is gone, #f when it could not be removed (missing, a non-empty
 * directory, no permission) -- the prelude turns the #f into a FILE error. */
val rt_delete_file(val path) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  return truthy(remove(str_bytes(path)) == 0);
}

/* --- non-standard filesystem extension (change: add-filesystem-access) ---
 * These are the deliberately narrow host operations behind (emit filesystem).
 * The public library turns the failure/status values into kinded Scheme file
 * errors; keeping that policy out here mirrors rt_delete_file above.
 *
 * A listing is all-or-nothing.  errno is reset immediately before EACH readdir:
 * allocating the preceding entry's Scheme string/list may itself disturb errno,
 * and a later end-of-directory must not mistake that unrelated value for an I/O
 * failure. */
val rt_filesystem_directory_list(val path) {
  CHECK_TAG("directory-list", path, is_string, "a string");
  DIR *dir = opendir(str_bytes(path));
  if (!dir) return FALSE_V;

  val entries = NIL_V;
  int read_error = 0;
  for (;;) {
    errno = 0;
    struct dirent *entry = readdir(dir);
    if (!entry) {
      read_error = errno;
      break;
    }
    if (strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0)
      continue;
    val name = rt_make_string(entry->d_name, (intptr_t)strlen(entry->d_name));
    entries = rt_cons(name, entries);
  }

  int close_error = closedir(dir) != 0;
  return (read_error || close_error) ? FALSE_V : entries;
}

/* Classification has three states so a real host failure cannot masquerade as
 * an ordinary negative predicate answer: 1 yes, 0 absent/not-that-kind, -1 error.
 * stat follows the final symbolic link; lstat inspects that link itself. */
static val rt_filesystem_classify(val path, int follow, const char *who) {
  CHECK_TAG(who, path, is_string, "a string");
  struct stat info;
  int rc = follow ? stat(str_bytes(path), &info) : lstat(str_bytes(path), &info);
  if (rc == 0)
    return FIX(follow ? S_ISDIR(info.st_mode) : S_ISLNK(info.st_mode));
  return FIX((errno == ENOENT || errno == ENOTDIR) ? 0 : -1);
}

val rt_filesystem_directory_status(val path) {
  return rt_filesystem_classify(path, 1, "file-directory?");
}

val rt_filesystem_symlink_status(val path) {
  return rt_filesystem_classify(path, 0, "file-symbolic-link?");
}

/* One rename and no preparatory destination mutation.  On a supported
 * same-filesystem pair this is the atomic name transition promised by the
 * public library; every failure is returned for Scheme to raise. */
val rt_filesystem_replace_file(val source, val destination) {
  CHECK_TAG("replace-file", source, is_string, "a string");
  CHECK_TAG("replace-file", destination, is_string, "a string");
  return truthy(rename(str_bytes(source), str_bytes(destination)) == 0);
}

/* One mkdir and nothing else (change: emit-pkg, design D3).  Failing when the
 * path already exists is the contract, not an inconvenience: a successful call
 * proves THIS caller created the directory, which is what the package manager's
 * lock relies on.  No parents are created. */
val rt_filesystem_create_directory(val path) {
  CHECK_TAG("create-directory", path, is_string, "a string");
  return truthy(mkdir(str_bytes(path), 0777) == 0);
}

/* Remove PATH and, when it is a real directory, everything beneath it.  lstat
 * decides each entry, so a symbolic link is unlinked and never traversed.  The
 * entry names are collected before any is removed, so the walk never depends on
 * readdir's behavior over a directory that is changing underneath it. */
static int rt_remove_tree(const char *path) {
  struct stat info;
  if (lstat(path, &info) != 0) return -1;
  if (!S_ISDIR(info.st_mode)) return unlink(path);
  DIR *dir = opendir(path);
  if (!dir) return -1;
  size_t count = 0, cap = 16;
  char **names = (char **)malloc(cap * sizeof(char *));
  int rc = names ? 0 : -1;
  for (;;) {
    if (rc != 0) break;
    errno = 0;
    struct dirent *entry = readdir(dir);
    if (!entry) {
      if (errno) rc = -1;
      break;
    }
    if (strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0) continue;
    if (count == cap) {
      char **grown = (char **)realloc(names, 2 * cap * sizeof(char *));
      if (!grown) { rc = -1; break; }
      names = grown;
      cap *= 2;
    }
    size_t need = strlen(path) + strlen(entry->d_name) + 2;
    names[count] = (char *)malloc(need);
    if (!names[count]) { rc = -1; break; }
    snprintf(names[count], need, "%s/%s", path, entry->d_name);
    count++;
  }
  if (closedir(dir) != 0) rc = -1;
  for (size_t i = 0; i < count; i++) {
    if (rc == 0 && rt_remove_tree(names[i]) != 0) rc = -1;
    free(names[i]);
  }
  free(names);
  return rc == 0 ? rmdir(path) : -1;
}

/* A path that is not a directory under lstat -- a file, a missing path, or a
 * symbolic link even to a directory -- is a failure, so the public procedure
 * never deletes through a link.  Without RECURSIVE this is a single rmdir. */
val rt_filesystem_delete_directory(val path, val recursive) {
  CHECK_TAG("delete-directory", path, is_string, "a string");
  struct stat info;
  if (lstat(str_bytes(path), &info) != 0 || !S_ISDIR(info.st_mode)) return FALSE_V;
  if (recursive == FALSE_V) return truthy(rmdir(str_bytes(path)) == 0);
  return truthy(rt_remove_tree(str_bytes(path)) == 0);
}

/* --- host processes (change: emit-pkg, design D2) ---------------------------
 * Three edges behind (emit process): spawn, read a captured stdout to EOF, and
 * wait.  They are split rather than fused into one blocking "run" so a later,
 * fuller process library can hold a child between them.
 *
 * spawn uses posix_spawnp: no shell, a PATH search for a slash-free name, the
 * inherited environment, working directory, and stdio -- except that CAPTURE
 * replaces fd 1 with a pipe whose read end comes back to Scheme.  Every stdio
 * stream is flushed first, so text the program wrote before the spawn precedes
 * the child's on a shared stream.  The result is (pid . fd-or-#f), or a fixnum
 * errno when the child could not be started; the library raises on that. */
val rt_process_spawn(val program, val args, val capture) {
  CHECK_TAG("run-program", program, is_string, "a string");
  size_t argc = 1;
  for (val p = args; p != NIL_V; p = as_ptr(p)[1]) {
    CHECK_TAG("run-program", p, is_pair, "a list of strings");
    CHECK_TAG("run-program", as_ptr(p)[0], is_string, "a string argument");
    argc++;
  }
  char **argv = (char **)malloc((argc + 1) * sizeof(char *));
  if (!argv) return FIX(ENOMEM);
  argv[0] = (char *)str_bytes(program);
  size_t i = 1;
  for (val p = args; p != NIL_V; p = as_ptr(p)[1]) argv[i++] = (char *)str_bytes(as_ptr(p)[0]);
  argv[argc] = NULL;

  int fds[2] = {-1, -1};
  posix_spawn_file_actions_t actions;
  posix_spawn_file_actions_init(&actions);
  if (capture != FALSE_V) {
    if (pipe(fds) != 0) {
      int err = errno;
      posix_spawn_file_actions_destroy(&actions);
      free(argv);
      return FIX(err);
    }
    fcntl(fds[0], F_SETFD, FD_CLOEXEC);
    fcntl(fds[1], F_SETFD, FD_CLOEXEC);
    posix_spawn_file_actions_adddup2(&actions, fds[1], 1);
  }
  fflush(NULL);
  pid_t pid;
  int rc = posix_spawnp(&pid, argv[0], &actions, NULL, argv, environ);
  posix_spawn_file_actions_destroy(&actions);
  free(argv);
  if (fds[1] >= 0) close(fds[1]);
  if (rc != 0) {
    if (fds[0] >= 0) close(fds[0]);
    return FIX(rc);
  }
  return rt_cons(FIX(pid), fds[0] >= 0 ? FIX(fds[0]) : FALSE_V);
}

/* Read FD to end of file, close it, and return the bytes as a string built the
 * way rt_read_file builds a file's contents.  #f on a read error. */
val rt_process_read_all(val fd_v) {
  CHECK_TAG("program-output", fd_v, is_fixnum, "a descriptor");
  int fd = (int)UNFIX(fd_v);
  size_t cap = 4096, len = 0;
  char *buf = (char *)GC_MALLOC_ATOMIC(cap);
  for (;;) {
    if (len == cap) {
      char *grown = (char *)GC_MALLOC_ATOMIC(cap * 2);
      memcpy(grown, buf, len);
      buf = grown;
      cap *= 2;
    }
    ssize_t n = read(fd, buf + len, cap - len);
    if (n > 0) { len += (size_t)n; continue; }
    if (n == 0) break;
    if (errno == EINTR) continue;
    close(fd);
    return FALSE_V;
  }
  close(fd);
  return rt_make_string(buf, (intptr_t)len);
}

/* Wait for PID: its exit code, or the negated signal number when a signal ended
 * it.  #f when waitpid itself fails. */
val rt_process_wait(val pid_v) {
  CHECK_TAG("run-program", pid_v, is_fixnum, "a process id");
  int status;
  pid_t rc;
  do {
    rc = waitpid((pid_t)UNFIX(pid_v), &status, 0);
  } while (rc < 0 && errno == EINTR);
  if (rc < 0) return FALSE_V;
  if (WIFEXITED(status)) return FIX(WEXITSTATUS(status));
  if (WIFSIGNALED(status)) return FIX(-WTERMSIG(status));
  return FALSE_V;
}

/* --no-prelude channel for the embedded batch entry (change:
 * embedded-runner-rehome).  The Chez-free runner (emit run / emit build)
 * forwards --no-prelude by setting EMIT_NO_PRELUDE in the environment; the
 * embedded entry reads it back through this nullary primitive to decide whether
 * to auto-import (scheme base).  A nullary env probe (mirroring rt_read_all_stdin's
 * C-side channel) keeps the flag off the stdin source channel.  Returns a scheme
 * boolean: #t when the variable is set and non-empty, #f otherwise. */
val rt_no_prelude_p(void) {
  const char *v = getenv("EMIT_NO_PRELUDE");
  return (v && *v) ? TRUE_V : FALSE_V;
}

/* --dump channel for the embedded compiler (change: emit-dump-stages, design
 * D1).  The same shape as rt_no_prelude_p above -- a nullary env probe, so the
 * flag stays off the stdin source channel -- but it carries a LEVEL rather than
 * a boolean, because the paths have two observability modes over this one
 * channel: 0 = off, 1 = stage names only (the concise trace the Chez driver
 * emits at EMIT_VERBOSITY=verbose), 2 = the full per-pass IL dump, 3 = the full
 * dump including library units (--dump-all).  The host computes the level and
 * sets EMIT_DUMP_LEVEL before the first scheme_entry() call; parsing stays here
 * in C, single-sourced, as it is for the verbosity levels in emit.cpp.  Anything
 * unset, empty, or unparseable is 0 (off), so a stray value can never turn
 * narration on. */
val rt_dump_level(void) {
  const char *v = getenv("EMIT_DUMP_LEVEL");
  if (!v || !*v) return FIX(0);
  if (v[1] != '\0') return FIX(0);            /* single digit only */
  switch (v[0]) {
    case '1': return FIX(1);
    case '2': return FIX(2);
    case '3': return FIX(3);
    default:  return FIX(0);
  }
}

/* --- REPL request channel (change: repl-embedded-incremental) -------------
 * The interactive host drives the embedded compiler by calling its single ccc
 * `scheme_entry` repeatedly, one call per operation.  Because a ccc entry takes
 * no scheme arguments, the host hands the operation selector and the per-form
 * source text in through this C-side channel (mirroring how rt_read_all_stdin
 * feeds the batch embed): the host calls rt_repl_set(mode, bytes, len) and then
 * scheme_entry, whose dispatcher reads them back via the (repl-mode)/(repl-input)
 * primitives.  Modes: 0 init-no-prelude, 1 init-with-prelude, 3 compile-one-form,
 * 31 read the prompt's next form from standard input, and the rest listed at
 * repl-dispatch in src/repl-core.ss.
 *
 * The embedded compiler's whole program is folded into one @scheme_entry, so its
 * top-level bindings are LOCALS re-created on every call -- they cannot hold
 * state across the host's per-form calls.  The dispatcher therefore keeps the
 * session state (env/macro-env/known/n, bundled in a scheme vector) HERE, loading
 * it into working globals at entry and saving it back before returning, via
 * (repl-state-ref)/(repl-state-set!).
 *
 * Both the per-call input string and the cross-call state are held in single-slot
 * GC_MALLOC_UNCOLLECTABLE cells so they are scanned roots: scheme_entry's prologue
 * allocates (rt_box ...) before the dispatcher reads the input, and forms allocate
 * freely between calls, so a plain static `val` could be collected (same reasoning
 * as rt_intern's table).  #f (rt_repl_state_ref before any set) means "no state
 * yet". */
static intptr_t rt_repl_mode_v = 0;
static val *rt_repl_input_cell = NULL;     /* [1]: current form/prelude source */
static val *rt_repl_state_cell = NULL;     /* [1]: session-state vector, or FALSE_V */
static val *rt_repl_cell(val **slot, val init) {
  if (!*slot) { *slot = (val *)GC_MALLOC_UNCOLLECTABLE(sizeof(val)); (*slot)[0] = init; }
  return *slot;
}
void rt_repl_set(intptr_t mode, const char *bytes, intptr_t len) {
  rt_repl_mode_v = mode;
  rt_repl_cell(&rt_repl_input_cell, NIL_V)[0] = rt_make_string(bytes, len);
}
/* The same, with a Scheme value as the input rather than text: how `emit repl` hands mode
 * 31 the session's standard input port (change: reader-input-on-demand, design D6). */
void rt_repl_set_value(intptr_t mode, val v) {
  rt_repl_mode_v = mode;
  rt_repl_cell(&rt_repl_input_cell, NIL_V)[0] = v;
}
val rt_repl_mode(void)  { return FIX(rt_repl_mode_v); }
val rt_repl_input(void) { return rt_repl_cell(&rt_repl_input_cell, NIL_V)[0]; }
/* decode a scheme fixnum to a C integer, so the host can read a fixnum the compiler
 * answers -- the request mode, a library name's numeric part -- without knowing the tag. */
intptr_t rt_fixnum_value(val v) { return UNFIX(v); }

/* Host-only value predicates for structured compiler protocol results.  Keep the
 * representation tests here: the C++ host may walk a returned library name, but it
 * must not duplicate the runtime's tag layout. */
intptr_t rt_is_pair_value(val v)   { return is_pair(v) ? 1 : 0; }
intptr_t rt_is_symbol_value(val v) { return is_symbol(v) ? 1 : 0; }
intptr_t rt_is_fixnum_value(val v) { return is_fixnum(v) ? 1 : 0; }
intptr_t rt_is_null_value(val v)   { return v == NIL_V ? 1 : 0; }
val rt_null_value(void) { return NIL_V; }

/* Is v THE unspecified value?  A host accessor, so UNSPEC_V's bit pattern stays defined
 * in exactly one place (this file) instead of being duplicated in the C++ host -- silent
 * representation drift is the main risk in change: unspecified-value.  The REPL uses this
 * to suppress the echo of an uninteresting result (src/emit.cpp).  Deliberately NOT a
 * Scheme-visible predicate: it has no prim-table entry, so no Scheme binding exists. */
intptr_t rt_is_unspec(val v) { return is_unspec(v) ? 1 : 0; }

/* Source loading keeps compilation and execution on opposite sides of the C++
 * boundary.  A request may compile and admit code but MUST return before that
 * code runs.  Scheme owns the loading loop and its dynamic-wind cleanup; invoking
 * an escape continuation therefore crosses only C runtime/JIT frames, never live
 * C++ objects.  The null callback is the standalone executable's explicit host
 * restriction and introduces no compiler or LLVM link dependency. */
typedef val (*rt_load_request_t)(intptr_t, val, val);
static rt_load_request_t rt_load_request_fn = NULL;
void rt_set_load_request(rt_load_request_t fn) { rt_load_request_fn = fn; }

val rt_load_request(val opcode, val text, val path) {
  CHECK_TAG("load", opcode, is_fixnum, "an integer operation");
  CHECK_TAG("load", text, is_string, "a string");
  CHECK_TAG("load", path, is_string, "a string");
  if (!rt_load_request_fn) rt_fatal("load: unsupported host (requires emit run or emit repl)");
  return rt_load_request_fn(UNFIX(opcode), text, path);
}

/* Host-produced handles cannot be forged by supplying an integer address.  Entry
 * thunks use the existing ccc zero-argument ABI, not the fastcc closure ABI. */
val rt_make_load_entry(void *fn) {
  val *p = (val *)GC_MALLOC_ATOMIC(2 * sizeof(val));
  p[0] = HDR_LOAD_ENTRY;
  p[1] = (val)fn;
  return tag_ptr(p, TAG_EXT);
}
val rt_load_invoke(val entry) {
  CHECK_TAG("load", entry, is_load_entry, "a load entry");
  val (*fn)(void) = (val (*)(void))as_ptr(entry)[1];
  return fn();
}

/* Persistent-global root set (change: repl-embedded-incremental).  In the REPL a
 * top-level define stores its value into a JIT'd module's global slot, and those
 * slots live in JIT-managed memory that libgc does NOT scan.  A value reachable
 * only through a global slot would therefore be collected once the in-process
 * embedded compiler's allocations trigger a GC (which they readily do -- the
 * compiler shares this heap, unlike the old JIT-only host).  Every global-set!
 * routes its value through the runtime, which keeps it in a scanned, uncollectable
 * table so it survives.  Only the persistent-globals model emits global-set!;
 * batch AOT uses letrec locals for a program's own globals, but a library's globals
 * are persistent on every execution path, because one artifact serves them all. */
static val *root_table = NULL;
static intptr_t root_count = 0, root_cap = 0;
static intptr_t root_append(val v) {
  if (root_count == root_cap) {
    intptr_t ncap = root_cap ? root_cap * 2 : 256;
    val *nt = (val *)GC_MALLOC_UNCOLLECTABLE((size_t)ncap * sizeof(val));
    for (intptr_t i = 0; i < root_count; i++) nt[i] = root_table[i];
    if (root_table) GC_free(root_table);
    root_table = nt;
    root_cap = ncap;
  }
  root_table[root_count] = v;
  return root_count++;
}

/* ONE ROOT PER GLOBAL, NOT PER STORE (change: retention-output-and-jit-fixes, design
 * D1, issue #291).  Code compiled by this version stores a global through
 * rt_root_slot(slot, v): the slot's address finds the global's own root entry, and the
 * store overwrites it, so a replaced value becomes garbage and the table grows with the
 * number of globals, not the number of assignments.  `read` assigns the reader's
 * `rd-more` twice per call, and any library setter assigns on every call, so rooting
 * each store kept every value ever stored alive.
 *
 * The index is open-addressed from slot address to root-table index, and doubles at
 * half full.  Its keys are addresses of global slots (JIT memory or an executable's
 * data), never heap pointers, so the collector never moves or frees one; it is plain
 * malloc memory, not scanned, because only root_table holds values.  A REPL module
 * freed after a failed form can leave its slot address to a later global; the entry
 * then serves the new slot, which is still one value per address. */
typedef struct { void *slot; intptr_t index; } root_slot_entry;
static root_slot_entry *root_slots = NULL;
static size_t root_slots_used = 0, root_slots_cap = 0;   /* cap: 0 or a power of two */
static size_t root_slot_hash(void *slot, size_t cap) {
  uint64_t h = (uint64_t)(uintptr_t)slot * 0x9E3779B97F4A7C15ull;
  return (size_t)(h >> 32) & (cap - 1);
}
static void root_slots_grow(void) {
  size_t ncap = root_slots_cap ? root_slots_cap * 2 : 1024;
  root_slot_entry *nt = (root_slot_entry *)calloc(ncap, sizeof *nt);
  if (!nt) rt_fatal("out of memory: global root index");
  for (size_t i = 0; i < root_slots_cap; i++) {
    if (!root_slots[i].slot) continue;
    size_t j = root_slot_hash(root_slots[i].slot, ncap);
    while (nt[j].slot) j = (j + 1) & (ncap - 1);
    nt[j] = root_slots[i];
  }
  free(root_slots);
  root_slots = nt;
  root_slots_cap = ncap;
}
val rt_root_slot(void *slot, val v) {
  if (root_slots_cap) {
    size_t j = root_slot_hash(slot, root_slots_cap);
    for (; root_slots[j].slot; j = (j + 1) & (root_slots_cap - 1))
      if (root_slots[j].slot == slot) { root_table[root_slots[j].index] = v; return v; }
  }
  if (2 * (root_slots_used + 1) > root_slots_cap) root_slots_grow();
  size_t j = root_slot_hash(slot, root_slots_cap);
  while (root_slots[j].slot) j = (j + 1) & (root_slots_cap - 1);
  root_slots[j].slot = slot;
  root_slots[j].index = root_append(v);
  root_slots_used++;
  return v;
}
/* Code compiled by 0.25.0 and earlier stores a global through rt_root(v), which roots
 * every value stored, forever.  Kept so those artifacts and cached native objects still
 * link and run; nothing this version compiles calls it. */
val rt_root(val v) {
  root_append(v);
  return v;
}
/* The literal site owns this scanned cell. A standalone site keeps it for the
 * executable's lifetime; JIT allocation teardown frees cells before unmapping
 * the slots. The graph itself remains an ordinary collectable Scheme value. */
val *rt_literal_cache_new(val graph) {
  val *cell = (val *)GC_MALLOC_UNCOLLECTABLE(sizeof *cell);
  if (!cell) rt_fatal("out of memory: literal cache cell");
  *cell = graph;
  return cell;
}
val rt_repl_state_ref(void)  { return rt_repl_cell(&rt_repl_state_cell, FALSE_V)[0]; }
val rt_repl_state_set(val v) { rt_repl_cell(&rt_repl_state_cell, FALSE_V)[0] = v; return UNSPEC_V; }

/* --- output sinks (change: buffer-backed-string-ports, design D1) ---------
 * Everything the runtime PRINTS goes to a `sink`: either a stdio stream or a
 * growable runtime-owned byte buffer.  A file port and the two standard ports are
 * the stream arm; a string output port is the buffer arm, and that is what closes
 * docs/PERFORMANCE.md P21.  A string port used to be a real `FILE` over
 * open_memstream, and libc allocates a `FILE` by WALKING its list of streams
 * looking for a free one -- so a program that opened string ports and dropped
 * them paid, per new port, a walk past every port it had ever opened.  A buffer
 * never touches that list.
 *
 * A TAGGED UNION BRANCHING ON `f`, NOT A VTABLE.  print_val is the most-used code
 * path in the runtime -- every display, write, and error diagnostic goes through
 * it -- and a vtable would turn a predictable test on a hot-in-cache field into an
 * indirect call, buying an extensibility this runtime has no use for.
 *
 * THE STREAM ARM IS A PASS-THROUGH, deliberately: each operation below calls
 * exactly the stdio function the pre-sink code called at that site, so the file
 * and stdout paths pay one branch and nothing else.  Keeping them cost-neutral is
 * a requirement of the change, not an aspiration; a measured regression there is a
 * reason to reconsider this shape rather than to accept it. */
typedef struct {
  FILE  *f;      /* non-NULL: write through to this stream (the stream arm) */
  char  *buf;    /* non-NULL: accumulate here (the buffer arm), GC_MALLOC_ATOMIC */
  size_t len;    /* bytes accumulated */
  size_t cap;    /* bytes allocated at buf */
  int closed;    /* reject writes when a callback closes the explicit destination */
} sink;

/* The buffer arm starts at this capacity and doubles.  Anything from 64 to 256 is
 * defensible and the doubling makes the choice second-order (design, Open
 * Questions); 128 holds a typical one-line render without a single growth. */
#define SINK_INIT_CAP 128

/* Grow a buffer sink so NEED more bytes fit, doubling (design D2).  The bytes hold
 * no Scheme values -- exactly like the byte storage rt_make_string allocates -- so
 * GC_MALLOC_ATOMIC is the right allocator.  Every arithmetic step is checked: a
 * size_t wrap here would be a silent short buffer, and write-string is the one
 * caller that supplies a length from Scheme. */
static void sink_grow(sink *s, size_t need) {
  size_t want = s->len + need;
  if (want < s->len) rt_fatal("output port: size overflow");
  if (want <= s->cap) return;
  size_t ncap = s->cap ? s->cap : SINK_INIT_CAP;
  while (ncap < want) {
    size_t doubled = ncap * 2;
    if (doubled < ncap) rt_fatal("output port: size overflow");
    ncap = doubled;
  }
  char *nbuf = (char *)GC_MALLOC_ATOMIC(ncap);
  if (!nbuf) rt_fatal("output port: out of memory");
  if (s->len) memcpy(nbuf, s->buf, s->len);
  s->buf = nbuf;
  s->cap = ncap;
}

/* A known-length byte run: what write-char, write-string, and the printer's raw
 * arms emit.  Return values are ignored on both arms, as the pre-sink code ignored
 * fwrite's, and an embedded NUL is just another byte -- Scheme strings may hold
 * one and this is the path they take. */
static void sink_write(sink *s, const void *bytes, size_t n) {
  if (s->closed) rt_fatal("write: output port is closed");
  if (s->f) { fwrite(bytes, 1, n, s->f); return; }
  if (n == 0) return;
  sink_grow(s, n);
  memcpy(s->buf + s->len, bytes, n);
  s->len += n;
}

static void sink_putc(sink *s, int c) {
  if (s->closed) rt_fatal("write: output port is closed");
  if (s->f) { fputc(c, s->f); return; }
  sink_grow(s, 1);
  s->buf[s->len++] = (char)c;
}

/* A NUL-terminated C string: the printer's fixed spellings and #f/#t. */
static void sink_puts(sink *s, const char *str) {
  if (s->closed) rt_fatal("write: output port is closed");
  if (s->f) { fputs(str, s->f); return; }
  sink_write(s, str, strlen(str));
}

/* Formatted output (design D4).  The stream arm is vfprintf, which is what fprintf
 * is.  The buffer arm formats with vsnprintf STRAIGHT INTO the free tail, so the
 * common case is one format and no scratch buffer to overflow; when vsnprintf
 * reports it did not fit, grow to the length it reported and format once more.
 * The printer's formats are small and bounded (numbers, labels, `#<...>` forms),
 * so the second pass essentially never runs. */
static void sink_printf(sink *s, const char *fmt, ...) {
  if (s->closed) rt_fatal("write: output port is closed");
  va_list ap;
  if (s->f) {
    va_start(ap, fmt);
    vfprintf(s->f, fmt, ap);
    va_end(ap);
    return;
  }
  for (int attempt = 0; attempt < 2; attempt++) {
    /* vsnprintf writes at most `room` bytes INCLUDING its NUL, and reports the
     * length it wanted.  n < room means the whole string landed; the NUL it wrote
     * past it sits in free capacity and the next append overwrites it. */
    size_t room = s->cap - s->len;
    int n;
    va_start(ap, fmt);
    n = vsnprintf(s->buf + s->len, room, fmt, ap);
    va_end(ap);
    if (n < 0) return;                       /* encoding error: emit nothing */
    if ((size_t)n < room) { s->len += (size_t)n; return; }
    sink_grow(s, (size_t)n + 1);             /* +1 for the NUL vsnprintf insists on */
  }
}

/* The two reserved handles (0 stdout, 1 stderr) resolve to these, so the standard
 * ports still need no table slot and no initialization order (design D5).  The
 * pointer is filled on FIRST USE rather than in the initializer because `stdout`
 * and `stderr` are libc variables, not constant expressions -- which preserves the
 * property the plain `FILE *` version had rather than trading it away. */
static sink sink_stdout_obj, sink_stderr_obj;
static sink *sink_stdout(void) {
  if (!sink_stdout_obj.f) sink_stdout_obj.f = stdout;
  return &sink_stdout_obj;
}
static sink *sink_stderr(void) {
  if (!sink_stderr_obj.f) sink_stderr_obj.f = stderr;
  return &sink_stderr_obj;
}

/* display ANY datum in R7RS *display* style (strings unquoted, chars raw),
 * sharing the tag-walking printer with rt_write (change: fix-display-non-string).
 * Dispatching on the tag makes this memory-safe for every value type -- a
 * non-string no longer dereferences as a string header and crashes.  Returns an
 * unspecified value (NIL) so it composes inside a `begin`. */
enum print_policy { PRINT_ORDINARY, PRINT_SIMPLE, PRINT_SHARED };
static void print_val(sink *out, val v, int display, enum print_policy policy, val port);

/* WHERE THE PORT-LESS OUTPUT PROCEDURES WRITE (change: scheme-io-library).
 *
 * R7RS says `(display x)` writes to `(current-output-port)`, and
 * `with-output-to-file` / `parameterize` rebind that parameter for a dynamic
 * extent -- so a port-less `display` inside the extent must follow the rebinding.
 * But `(display x)` compiles to a bare `rt_display` primcall, and keeping that
 * primcall byte-identical is a requirement of this change (a port-free program's
 * emitted code must not move).  Both hold at once by making the DESTINATION
 * indirect instead of the call: the port-less entry points write to the
 * destination this cell names rather than to the literal `stdout`, and the
 * prelude's current-output-port parameter stores its port's HANDLE here on every
 * rebinding.  The cost is one global load and a handle decode per call; the
 * emitted IR is unchanged.
 *
 * A HANDLE AND NOT A DESTINATION POINTER (change: buffer-backed-string-ports).
 * This held a `FILE *` while a FILE was the destination, and a FILE * is stable
 * for as long as the stream lives.  A sink is not: a string port's sink lives IN
 * the port table, which doubles, so a cached `sink *` would dangle the moment a
 * later port grew the table -- issue #113's stale-pointer bug in a new place.  A
 * handle cannot go stale, and re-resolving it also means a port closed while it
 * was current falls back to stdout instead of writing to a closed stream.
 *
 * -1 means "not yet set" and reads as stdout, so this is correct before any
 * Scheme runs -- the standard ports need no initialization order.  The REAL stdout
 * stays reachable as handle 0 throughout, so the stdout PORT OBJECT keeps meaning
 * stdout even while the current-output-port parameter points somewhere else. */
static val rt_current_out_handle = (val)-8;
static sink *output_handle_sink(val handle);
static sink *port_sink(intptr_t h);       /* fwd: the handle table, defined below */
static sink *cur_out(void) {
  sink *s = output_handle_sink(rt_current_out_handle);
  return s ? s : sink_stdout();
}

/* Point the port-less output procedures at the stream of HANDLE (called by the
 * prelude's current-output-port parameter on every rebinding, including the
 * restore leg of parameterize / with-output-to-file).  An unusable handle resets
 * to stdout rather than leaving output going nowhere. */
val rt_set_current_output(val handle) {
  rt_current_out_handle =
      output_handle_sink(handle) ? handle : (val)-8;
  return UNSPEC_V;
}

val rt_display(val v) {
  print_val(cur_out(), v, /*display=*/1, PRINT_ORDINARY, FALSE_V);
  return UNSPEC_V;
}

/* write ANY datum in R7RS *write* style (strings quoted, chars `#\`-prefixed),
 * the write-style companion to rt_display.  Shares the same tag-walking printer,
 * so its bytes are identical to the runner's final-value print (void rt_write,
 * defined below) for the same datum.  This value-returning wrapper is distinct
 * from that void entry: a primitive must return a val (the unspecified value)
 * so it composes inside a `begin`, whereas the runner entry returns nothing. */
val rt_write_val(val v) {
  print_val(cur_out(), v, /*display=*/0, PRINT_ORDINARY, FALSE_V);
  return UNSPEC_V;
}

val rt_write_simple_val(val v) {
  print_val(cur_out(), v, /*display=*/0, PRINT_SIMPLE, FALSE_V);
  return UNSPEC_V;
}

val rt_write_shared_val(val v) {
  print_val(cur_out(), v, /*display=*/0, PRINT_SHARED, FALSE_V);
  return UNSPEC_V;
}

/* write ANY datum to STANDARD ERROR, in write style (display? = #f) or display
 * style (any other value) -- the embedded compiler's narration channel (change:
 * emit-dump-stages, design D2).  stdout is reserved for a command's data payload
 * (the IR that `emit run --emit` and `schemec` write), so narration must not go
 * there; this is the SAME tag-walking printer as rt_display/rt_write_val, merely
 * pointed at another stream, so there is no second printer to keep in sync.
 * Carrying the style as an argument (rather than adding two primitives) keeps the
 * new %-op surface at two: the dumper needs write style for IL forms -- so
 * (code "code_6" ...) shows its string quoted, as Chez's pretty-print does -- and
 * display style for its own headers, indentation, and newlines.  Returns `v`, so
 * a dumper can thread a value through a write without an extra binding. */
val rt_stderr_write(val v, val display_p) {
  print_val(sink_stderr(), v, /*display=*/display_p != FALSE_V, PRINT_ORDINARY, FALSE_V);
  return v;
}

/* newline: write a single line feed (U+000A) to standard output.  Nullary;
 * returns the unspecified value (NIL) so it composes inside a `begin`. */
val rt_newline(void) {
  sink_putc(cur_out(), '\n');
  return UNSPEC_V;
}

/* write-char: emit one character's UTF-8 bytes to stdout (change:
 * inexact-numbers -- mandelbrot's per-cell output).  Returns unspecified. */
val rt_write_char(val c) {
  unsigned char buf[4];
  int n = utf8_encode(CHAR_CP(c), buf);
  sink_write(cur_out(), buf, (size_t)n);
  return UNSPEC_V;
}

/* --- the eof object (change: scheme-io-library, design D3) ----------------
 * A singleton misc-immediate, so eof-object? is a tag+subtype test with no
 * allocation and no dereference -- safe to apply to ANY value. */
val rt_eof_object(void)        { return EOF_V; }
val rt_eof_object_p(val v)     { return truthy(is_eof(v)); }

/* --- output-port handle table (change: scheme-io-library, design D1) -------
 * A Scheme record field holds a `val`, and neither a C `FILE *` nor a byte buffer
 * is one.  Rather than smuggle the pointer through a fixnum (where a stale one
 * after close-port is a wild pointer the collector and printer can both see), the
 * runtime owns the destination and hands Scheme a small integer INDEX into this
 * table.  Every use is then a range + liveness check away from a proper diagnostic
 * instead of a fault, which is the entire reason D1 chose a table over a raw
 * pointer.
 *
 * Two handles are reserved and always live, so the standard ports need no table
 * slot and no initialization order:
 *   handle 0 = stdout      handle 1 = stderr
 * Table slots are handles 2 and up.
 *
 * A STRING output port is a table slot too, and what it holds is a runtime-owned
 * BUFFER, not a stream (change: buffer-backed-string-ports).  The half of the
 * original design that survives is the half that mattered: there is still exactly
 * one printer, because print_val takes a `sink` and display/write to a string port
 * is the SAME printer with a different sink -- not a second Scheme-side
 * accumulation path.  The half that is gone is open_memstream.  It made a string
 * port a genuine `FILE`, and libc allocates a `FILE` by walking its list of streams
 * looking for a free one, so a string port left open taxed every port opened after
 * it (docs/PERFORMANCE.md P21); it also retained the ADDRESSES of its buffer and
 * size cells, which is why those needed a separate process-lifetime allocation
 * outside this doubling table (issue #113).  A runtime-owned buffer removes both:
 * nothing outside the table retains a pointer into it, so the table may double
 * freely, and get-output-string reads the buffer with no stream to flush.
 *
 * WHO KEEPS A STRING PORT'S STORAGE ALIVE (change: load-fidelity-and-port-
 * reclamation, design D6; docs/PERFORMANCE.md P22, issue #262).  The table itself is
 * GC_MALLOC_UNCOLLECTABLE -- scanned for pointers, never collected -- so an entry
 * that holds a plain pointer ROOTS its slot, and with it the slot's buffer, until
 * exit.  That is right for a file port, whose FILE must be closed explicitly, and it
 * is how every entry starts.  For a string port it pinned every byte ever written to
 * every string port, because a port record named its storage only through a handle
 * and the port's reachability was not observable here.  So the prelude asks for the
 * slot's address (rt_port_output_storage) and keeps it in the port record, which the
 * collector scans; at that moment the entry is WEAKENED -- stored hidden, with a
 * disappearing link that the collector clears when the slot dies.  The slot, and so
 * the buffer, then lives exactly as long as the record does: get-output-string after
 * close-port still works for as long as the port is reachable, and an unreachable
 * port's buffer is reclaimed.  A cleared entry's handle is reused (port_alloc_slot).
 *
 * Reuse is safe because a handle reaches the runtime only from a live port record,
 * or from rt_current_out_handle, whose port the current-output-port parameter holds;
 * and every entry point resolves its handle to the slot before allocating, after
 * which the slot pointer on the C stack keeps it alive.  Scheme runs on one mutator
 * thread at a time, so no collection can clear an entry between reading it and that
 * stack reference existing. */
typedef struct {
  sink out;   /* file port: `f` set.  string port: `buf` set.  See port_sink. */
  int  open;  /* 0 once close-port has run; a closed string port keeps its buffer */
} port_slot;

/* port_slots[i] is a plain port_slot * while port_weak[i] is 0, and a hidden one
 * (GC_HIDE_POINTER) under a disappearing link while it is 1 -- 0 once the collector
 * has reclaimed that slot.  port_free holds cleared indices awaiting reuse. */
static port_slot    **port_slots = NULL;
static unsigned char *port_weak  = NULL;
static intptr_t      *port_free  = NULL;
static intptr_t       port_count = 0, port_cap = 0, port_free_n = 0;

#define PORT_STDOUT 0
#define PORT_STDERR 1
#define PORT_FIRST  2      /* first table-backed handle */

/* The slot behind table index I, or NULL for a weak entry the collector cleared. */
static port_slot *port_slot_at(intptr_t i) {
  if (!port_weak[i]) return port_slots[i];
  GC_hidden_pointer w = (GC_hidden_pointer)port_slots[i];
  return w ? (port_slot *)GC_REVEAL_POINTER(w) : NULL;
}

/* Grow the three parallel arrays to NCAP, moving each weak entry's disappearing link
 * to its new address (the link is the table cell itself, which is moving). */
static void port_table_grow(intptr_t ncap) {
  port_slot **ns = (port_slot **)GC_MALLOC_UNCOLLECTABLE((size_t)ncap * sizeof(port_slot *));
  unsigned char *nw = (unsigned char *)GC_MALLOC_ATOMIC_UNCOLLECTABLE((size_t)ncap);
  intptr_t *nf = (intptr_t *)GC_MALLOC_ATOMIC_UNCOLLECTABLE((size_t)ncap * sizeof(intptr_t));
  if (!ns || !nw || !nf) rt_fatal("out of memory growing the port table");
  for (intptr_t i = 0; i < port_count; i++) {
    ns[i] = port_slots[i];
    nw[i] = port_weak[i];
    if (port_weak[i] && port_slots[i])
      GC_move_disappearing_link((void **)&port_slots[i], (void **)&ns[i]);
  }
  for (intptr_t i = 0; i < port_free_n; i++) nf[i] = port_free[i];
  if (port_slots) { GC_free(port_slots); GC_free(port_weak); GC_free(port_free); }
  port_slots = ns; port_weak = nw; port_free = nf; port_cap = ncap;
}

/* Collect the indices of weak entries the collector has cleared.  Called only when
 * the table is full and nothing is waiting for reuse, so each sweep is paid for by
 * the opens that filled the table since the last one. */
static void port_table_sweep(void) {
  port_free_n = 0;
  for (intptr_t i = 0; i < port_count; i++)
    if (port_weak[i] && !port_slots[i]) port_free[port_free_n++] = i;
}

/* Allocate a handle: a cleared one if any is waiting, else a fresh index.  A full
 * table is swept first, and doubles anyway unless the sweep reclaimed at least a
 * quarter of it -- otherwise a table of mostly-live ports would re-sweep after every
 * few opens and the cost per open would grow with the number of live ports, which is
 * the P21 shape (spec io-ports: opening cost must not depend on ports already open). */
static intptr_t port_alloc_slot(void) {
  port_slot *slot = (port_slot *)GC_MALLOC(sizeof(port_slot));
  if (!slot) rt_fatal("out of memory opening a port");
  slot->out = (sink){ NULL, NULL, 0, 0, 0 };
  slot->open = 1;
  if (port_free_n == 0 && port_count == port_cap) {
    port_table_sweep();
    if (port_free_n * 4 < port_cap || port_cap == 0) port_table_grow(port_cap ? port_cap * 2 : 8);
  }
  intptr_t i = port_free_n > 0 ? port_free[--port_free_n] : port_count++;
  port_slots[i] = slot;
  port_weak[i] = 0;
  return i + PORT_FIRST;
}

/* Resolve a handle to its live sink, or NULL.  The two reserved handles always
 * resolve; a table handle resolves only while it is in range AND open, so a use
 * after close-port lands on the caller's error path rather than in libc. */
static sink *port_sink(intptr_t h) {
  if (h == PORT_STDOUT) return sink_stdout();
  if (h == PORT_STDERR) return sink_stderr();
  intptr_t i = h - PORT_FIRST;
  if (i < 0 || i >= port_count) return NULL;
  port_slot *s = port_slot_at(i);
  return s && s->open ? &s->out : NULL;
}

/* Decode the port a Scheme-level output operation was handed.  The port passed to
 * a port-directed primitive is the PORT RECORD, and this is the ONE place that
 * knows the layout contract shared with src/prelude.scm:
 *
 *     a port record's FIELD 0 holds its handle, a fixnum.
 *
 * (A record is { HDR_RECORD, type-descriptor, field-count, field0, ... }, so field 0
 * is slot 3 -- it was slot 2 before the field count was added for bounds checking.)
 * Keeping the decode here means the four port-directed output primitives stay bare
 * primcalls -- no Scheme-side wrapper on the fast path -- at the cost of this one
 * documented coupling.  The check is structural (a record whose field 0 is a
 * fixnum naming a live handle), so it is memory-SAFE for any argument; it does not
 * prove the record is a port, and a non-port record whose field 0 happens to be a
 * live handle would write there.  That is a wrong-type bug, never a fault.
 * Returns NULL when the argument is not a usable port, and the caller traps. */
typedef val (*rt_apply_writer_t)(val, val, val, val, val);
typedef struct writer_context writer_context;
struct writer_context {
  val header;
  int active;
  sink *out;
  val object;
  val port;
  int display;
  enum print_policy policy;
  writer_context *previous;
};
static writer_context *rt_active_writer = NULL;
/* Tokens can escape through recur or a borrowed port. Retire their references,
 * but never reuse their identity for a later invocation. */
static void writer_context_retire(writer_context *w) {
  rt_active_writer = w->previous;
  w->active = 0;
  w->out = NULL;
  w->object = w->port = FALSE_V;
  w->previous = NULL;
}
static int is_writer_context(val v) {
  return tag_of(v) == TAG_EXT && ext_hdr(v) == HDR_WRITER_CONTEXT;
}
static writer_context *writer_context_arg(val v) {
  if (!is_writer_context(v)) rt_fatal("custom writer: invalid context");
  writer_context *c = (writer_context *)as_ptr(v);
  if (!c->active) rt_fatal("custom writer: expired context or borrowed port");
  return c;
}

static sink *output_handle_sink(val handle) {
  if (is_writer_context(handle)) return writer_context_arg(handle)->out;
  return tag_of(handle) == TAG_FIXNUM ? port_sink(UNFIX(handle)) : NULL;
}

static intptr_t rec_len(val r);                 /* fwd (defined with the records) */
static sink *port_arg_sink(val p) {
  if (tag_of(p) != TAG_EXT || ext_hdr(p) != HDR_RECORD) return NULL;
  if (rec_len(p) < 1) return NULL;              /* no field 0 to read */
  val h = as_ptr(p)[3];
  if (is_writer_context(h)) return writer_context_arg(h)->out;
  if (tag_of(h) != TAG_FIXNUM) return NULL;
  return port_sink(UNFIX(h));
}
static sink *port_arg_or_die(val p, const char *who) {
  sink *s = port_arg_sink(p);
  if (!s) rt_fatal(who);
  return s;
}

/* Open a file for textual output; returns the handle as a fixnum, or #f when the
 * file cannot be opened.  Reporting failure as a VALUE (rather than trapping) lets
 * the prelude raise a catchable R7RS error object with the offending path in it. */
val rt_port_open_output_file(val path) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  /* str_bytes is NUL-terminated (rt_make_string appends one for exactly this), so
   * it is directly a C path; a path with an embedded NUL simply truncates there. */
  FILE *f = fopen(str_bytes(path), "w");
  if (!f) return FALSE_V;
  intptr_t h = port_alloc_slot();
  port_slot_at(h - PORT_FIRST)->out.f = f;
  return FIX(h);
}

/* Open an in-memory output port (open-output-string): a buffer sink, and NO stream.
 * This is the line that closes P21 -- libc's list of `FILE` objects is never
 * touched, so what this costs does not depend on how many ports are already live.
 *
 * The buffer is allocated EAGERLY rather than on first write, because a non-NULL
 * `buf` is what distinguishes a string port from a file port (the role `memstate`
 * used to play), and because a port written to zero times must still hand
 * get-output-string an empty string rather than a #f meaning "not a string port".
 * An allocation failure is reported the same way a failed file open is -- as a
 * VALUE, so the prelude can raise a catchable error -- and is checked before a slot
 * is taken, so a failure leaves no dead handle behind. */
val rt_port_open_output_string(void) {
  char *buf = (char *)GC_MALLOC_ATOMIC(SINK_INIT_CAP);
  if (!buf) return FALSE_V;
  intptr_t h = port_alloc_slot();
  port_slot *s = port_slot_at(h - PORT_FIRST);
  s->out.f   = NULL;
  s->out.buf = buf;
  s->out.len = 0;
  s->out.cap = SINK_INIT_CAP;
  return FIX(h);
}

/* The address of a string port's slot, for the port record to keep (design D6), or
 * #f for any other handle.  Handing it out is what weakens the table entry: from here
 * on the record is what keeps the slot alive.  The address is a GC_MALLOC result,
 * so its low three bits are zero and, as a `val`, it carries the fixnum tag -- Scheme
 * never interprets it, and the conservative collector sees the slot through it.
 * A prelude that never asks (the previous generation's, during regeneration) leaves
 * every entry strong, which is exactly the old behavior. */
val rt_port_output_storage(val handle) {
  if (tag_of(handle) != TAG_FIXNUM) return FALSE_V;
  intptr_t i = UNFIX(handle) - PORT_FIRST;
  if (i < 0 || i >= port_count) return FALSE_V;
  port_slot *s = port_slot_at(i);
  if (!s || !s->out.buf) return FALSE_V;        /* dead, or a file port */
  if (!port_weak[i]) {
    port_slots[i] = (port_slot *)GC_HIDE_POINTER(s);
    port_weak[i] = 1;
    if (GC_general_register_disappearing_link((void **)&port_slots[i], s) == GC_NO_MEMORY)
      rt_fatal("out of memory registering a string port");
  }
  return (val)s;
}

/* The accumulated text of a string port, as a fresh Scheme string -- a straight copy
 * out of the port's own buffer, with no stream to flush first.  Returns #f for a
 * handle that is not a string port, so the prelude can raise a proper error for
 * get-output-string on a file port; a buffer sink IS the definition of a string
 * port, so `buf` is that test.
 *
 * Reads the slot DIRECTLY rather than through port_sink, because it deliberately
 * works AFTER close-port: write-then-close-then-collect is the natural idiom, and a
 * closed string port keeps its buffer (there was never a stream to release).  The
 * bytes are COPIED, so the returned string is a value in its own right rather than a
 * window on storage a later write could move. */
val rt_port_get_output_string(val handle) {
  intptr_t h = UNFIX(handle);
  intptr_t i = h - PORT_FIRST;
  if (tag_of(handle) != TAG_FIXNUM || i < 0 || i >= port_count) return FALSE_V;
  port_slot *s = port_slot_at(i);
  if (!s || !s->out.buf) return FALSE_V;        /* a file port: not a string port */
  return rt_make_string(s->out.buf, (intptr_t)s->out.len);
}

/* Flush a port's buffered output through to its destination.
 *
 * For a string port this is a DELIBERATE no-op returning success, not an accident of
 * a NULL check (design, Open Questions): a string port's buffer IS its destination,
 * so nothing sits between a write and the get-output-string that observes it, and
 * R7RS asks only that a flush make buffered output visible to other readers of the
 * destination -- which is vacuously true when there is no buffering in between. */
val rt_port_flush(val handle) {
  sink *s = is_writer_context(handle) ? writer_context_arg(handle)->out : port_sink(UNFIX(handle));
  if (s && s->f) fflush(s->f);
  return UNSPEC_V;
}

/* Close a port: flush and release the stream if there is one, then mark the slot
 * dead, so a later write finds no live sink and reports instead of faulting.
 * Closing an already-closed port is permitted and does nothing (R7RS), which falls
 * out of the `open` flag.  The reserved stdout/stderr handles are never closed -- a
 * program that closes (current-output-port) must not take the process's stdout with
 * it.
 *
 * A STRING PORT'S CLOSE RELEASES NOTHING.  There is no stream to close, and the
 * buffer stays reachable from the slot, so get-output-string keeps working
 * afterward -- the documented behavior, which now falls out of the design instead of
 * being arranged by it (design D3).  Freeing the buffer here is precisely what would
 * make that call impossible. */
val rt_port_close(val handle) {
  if (is_writer_context(handle)) {
    writer_context_arg(handle);
    rt_fatal("custom writer: cannot close a borrowed port");
  }
  intptr_t h = UNFIX(handle);
  if (tag_of(handle) != TAG_FIXNUM || h < PORT_FIRST) return UNSPEC_V;
  intptr_t i = h - PORT_FIRST;
  if (i < 0 || i >= port_count) return UNSPEC_V;
  port_slot *s = port_slot_at(i);
  if (!s || !s->open) return UNSPEC_V;
  if (s->out.f) { fflush(s->out.f); fclose(s->out.f); s->out.f = NULL; }
  s->open = 0; s->out.closed = 1;
  return UNSPEC_V;
}

/* --- port-directed output (change: scheme-io-library) ---------------------
 * The two-argument forms of display / write / newline / write-char, plus
 * write-string.  Each is the SAME print_val (or the same byte emission) as its
 * one-argument sibling with `out` chosen from the port rather than hardwired to
 * stdout -- which is the whole reason the printer already took a FILE *.  The
 * one-argument entry points above are untouched, so a program that never passes a
 * port emits byte-identical code. */
val rt_port_display(val v, val p) {
  print_val(port_arg_or_die(p, "display: not an open output port"), v,
            /*display=*/1, PRINT_ORDINARY, p);
  return UNSPEC_V;
}
val rt_port_write(val v, val p) {
  print_val(port_arg_or_die(p, "write: not an open output port"), v,
            /*display=*/0, PRINT_ORDINARY, p);
  return UNSPEC_V;
}
val rt_port_write_simple(val v, val p) {
  print_val(port_arg_or_die(p, "write-simple: not an open output port"), v,
            /*display=*/0, PRINT_SIMPLE, p);
  return UNSPEC_V;
}
val rt_port_write_shared(val v, val p) {
  print_val(port_arg_or_die(p, "write-shared: not an open output port"), v,
            /*display=*/0, PRINT_SHARED, p);
  return UNSPEC_V;
}
val rt_port_newline(val p) {
  sink_putc(port_arg_or_die(p, "newline: not an open output port"), '\n');
  return UNSPEC_V;
}
val rt_port_write_char(val c, val p) {
  sink *out = port_arg_or_die(p, "write-char: not an open output port");
  unsigned char buf[4];
  int n = utf8_encode(CHAR_CP(c), buf);
  sink_write(out, buf, (size_t)n);
  return UNSPEC_V;
}
/* write-string: the string's bytes, literally -- no quotes, no escapes.  This is
 * `display` narrowed to strings, NOT `write`; the one-argument form targets stdout. */
val rt_write_string(val s) {
  CHECK_TAG("write-string", s, is_string, "a string");
  sink_write(cur_out(), str_bytes(s), (size_t)str_len(s));
  return UNSPEC_V;
}
val rt_port_write_string(val s, val p) {
  CHECK_TAG("write-string", s, is_string, "a string");
  sink *out = port_arg_or_die(p, "write-string: not an open output port");
  sink_write(out, str_bytes(s), (size_t)str_len(s));
  return UNSPEC_V;
}

/* write-string with R7RS's optional START and END (6.13.3; change:
 * r7rs-small-alignment, B5).  The bounds are code-point indices checked as substring
 * checks them -- both may equal the length, and start may not exceed end -- and the
 * bytes between them go to the port directly, with no intermediate string. */
val rt_port_write_string_range(val s, val p, val start, val end) {
  CHECK_TAG("write-string", s, is_string, "a string");
  CHECK_FIXNUM("write-string", start);
  CHECK_FIXNUM("write-string", end);
  sink *out = port_arg_or_die(p, "write-string: not an open output port");
  intptr_t si = UNFIX(start), ei = UNFIX(end), n = str_cplen(s), so, eo;
  if (si < 0 || si > n)
    rt_fatalf("write-string: start out of range: %ld (length %ld)", (long)si, (long)n);
  if (ei < 0 || ei > n)
    rt_fatalf("write-string: end out of range: %ld (length %ld)", (long)ei, (long)n);
  if (si > ei)
    rt_fatalf("write-string: start greater than end: %ld > %ld", (long)si, (long)ei);
  if (str_len(s) == str_cplen(s)) { so = si; eo = ei; }
  else { so = cpidx_offset(s, si); eo = cpidx_offset(s, ei); }
  sink_write(out, str_bytes(s) + so, (size_t)(eo - so));
  return UNSPEC_V;
}
val rt_port_write_string_from(val s, val p, val start) {
  CHECK_TAG("write-string", s, is_string, "a string");
  return rt_port_write_string_range(s, p, start, FIX(str_cplen(s)));
}

/* --- vectors (tag-7 HDR_VECTOR: { HDR_VECTOR, length, elem... }) --------- */
static intptr_t vec_len(val v) { return (intptr_t)as_ptr(v)[1]; }
/* make-vector / make-string with the fill omitted: R7RS leaves the contents
 * unspecified, so any definite value serves.  0 and space are chosen over leaving the
 * memory as GC_MALLOC found it, so the result is reproducible and safe to print. */
val rt_make_vector(val k, val fill);
val rt_make_vector_1(val k) { return rt_make_vector(k, FIX(0)); }
val rt_make_vector(val k, val fill) {
  intptr_t n = UNFIX(k);
  if (n < 0) rt_size_error("make-vector", n);
  val *p = (val *)GC_MALLOC((size_t)(n + 2) * sizeof(val));
  p[0] = (val)HDR_VECTOR; p[1] = (val)n;
  for (intptr_t i = 0; i < n; i++) p[i + 2] = fill;
  return tag_ptr(p, TAG_EXT);
}
val rt_vector_ref(val v, val i) {
  CHECK_TAG("vector-ref", v, is_vector, "a vector");   /* before vec_len: design D1 */
  CHECK_FIXNUM("vector-ref", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("vector-ref", k, vec_len(v));
  return as_ptr(v)[2 + k];
}
val rt_vector_set(val v, val i, val x) {
  CHECK_TAG("vector-set!", v, is_vector, "a vector");
  CHECK_FIXNUM("vector-set!", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("vector-set!", k, vec_len(v));
  CHECK_MUTABLE("vector-set!", "vector", v);
  as_ptr(v)[2 + k] = x;
  return UNSPEC_V;
}
val rt_vector_length(val v) {
  CHECK_TAG("vector-length", v, is_vector, "a vector");
  return FIX(vec_len(v));
}
val rt_vector_p(val v) { return truthy(is_vector(v)); }

/* --- bytevectors (tag-7 HDR_BYTEVECTOR: { HDR_BYTEVECTOR, length, uchar *bytes })
 * The bytes live in a separate GC_MALLOC_ATOMIC buffer (no interior pointers, so
 * the collector need not scan it), mirroring how HDR_STRING stores its bytes.
 * Elements are raw bytes (0-255); indexing is a plain byte load/store. */
static intptr_t       bv_len(val v)   { return (intptr_t)as_ptr(v)[1]; }
static unsigned char *bv_bytes(val v) { return (unsigned char *)as_ptr(v)[2]; }
/* make-bytevector with the fill omitted (change: r7rs-small-alignment, B4): 0, as
 * make-vector's one-argument form uses. */
val rt_make_bytevector(val k, val fill);
val rt_make_bytevector_1(val k) { return rt_make_bytevector(k, FIX(0)); }
val rt_make_bytevector(val k, val fill) {
  intptr_t n = UNFIX(k);
  if (n < 0) rt_size_error("make-bytevector", n);
  unsigned char *bytes = (unsigned char *)GC_MALLOC_ATOMIC((size_t)(n > 0 ? n : 1));
  memset(bytes, (int)(UNFIX(fill) & 0xFF), (size_t)n);
  val *p = (val *)GC_MALLOC(3 * sizeof(val));
  p[0] = (val)HDR_BYTEVECTOR; p[1] = (val)n; p[2] = (val)bytes;
  return tag_ptr(p, TAG_EXT);
}
/* --- binary I/O edges (change: r7rs-small-alignment, design D7) ------------------
 * A binary port is a prelude record over a bytevector, exactly as a textual one is a
 * record over a string, so the runtime supplies only the four edges Scheme cannot:
 * whole-file reads and writes of raw bytes, and the UTF-8 conversions.  The file edges
 * report failure as a VALUE (#f), like rt_read_file, so the prelude raises a catchable
 * file error naming the path. */
static val make_bytevector_from(const unsigned char *src, intptr_t n) {
  unsigned char *bytes = (unsigned char *)GC_MALLOC_ATOMIC((size_t)(n > 0 ? n : 1));
  if (n > 0) memcpy(bytes, src, (size_t)n);
  val *p = (val *)GC_MALLOC(3 * sizeof(val));
  p[0] = (val)HDR_BYTEVECTOR; p[1] = (val)n; p[2] = (val)bytes;
  return tag_ptr(p, TAG_EXT);
}
/* The file's bytes, unmodified -- no UTF-8 decoding -- or #f when it cannot be opened. */
val rt_read_file_bytes(val path) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  FILE *f = fopen(str_bytes(path), "rb");
  if (!f) return FALSE_V;
  size_t cap = 4096, len = 0, n;
  unsigned char *buf = (unsigned char *)GC_MALLOC_ATOMIC(cap);
  while ((n = fread(buf + len, 1, cap - len, f)) > 0) {
    len += n;
    if (len == cap) {
      cap *= 2;
      unsigned char *nb = (unsigned char *)GC_MALLOC_ATOMIC(cap);
      memcpy(nb, buf, len);
      buf = nb;
    }
  }
  fclose(f);
  return make_bytevector_from(buf, (intptr_t)len);
}
/* Replace the file's contents with the first COUNT bytes of BV: #t, or #f when the file
 * cannot be written.  A binary output file port calls this at open (creating the file,
 * so an unwritable path fails there) and again on each flush and close. */
val rt_write_file_bytes(val path, val bv, val count) {
  if (tag_of(path) != TAG_EXT || ext_hdr(path) != HDR_STRING) return FALSE_V;
  CHECK_TAG("write-bytevector", bv, is_bytevector, "a bytevector");
  CHECK_FIXNUM("write-bytevector", count);
  intptr_t n = UNFIX(count);
  if (n < 0 || n > bv_len(bv)) rt_fatalf("write-bytevector: count out of range: %ld", (long)n);
  FILE *f = fopen(str_bytes(path), "wb");
  if (!f) return FALSE_V;
  size_t wrote = n > 0 ? fwrite(bv_bytes(bv), 1, (size_t)n, f) : 0;
  int closed = fclose(f);
  return truthy(wrote == (size_t)n && closed == 0);
}
/* --- binary output through a file sink (change: retention-output-and-jit-fixes,
 * designs D2 and D3, issue #290).  A binary output file port holds a handle to a
 * runtime file sink, the same port-table entry a textual output file port has, and
 * these two hand it bytes.  stdio buffers them, a flush writes only what is new, and
 * the entry stays strong until close, so libc writes any unflushed bytes at exit.
 * Each returns #t, or #f on a write error, and the prelude raises a file error.
 * putc_unlocked skips the stream lock: one thread runs Scheme and the runtime.  Bytes
 * go through fwrite, which locks once per call (there is no portable unlocked form). */
static FILE *binary_out_file(val handle, const char *who) {
  sink *s = tag_of(handle) == TAG_FIXNUM ? port_sink(UNFIX(handle)) : NULL;
  if (!s || !s->f) rt_fatal(who);
  return s->f;
}
val rt_port_write_u8(val handle, val byte) {
  FILE *f = binary_out_file(handle, "write-u8: not an open binary output file port");
  CHECK_FIXNUM("write-u8", byte);
  return truthy(putc_unlocked((int)(UNFIX(byte) & 0xff), f) != EOF);
}
val rt_port_write_bytes(val handle, val bv, val start, val end) {
  FILE *f = binary_out_file(handle, "write-bytevector: not an open binary output file port");
  CHECK_TAG("write-bytevector", bv, is_bytevector, "a bytevector");
  CHECK_FIXNUM("write-bytevector", start);
  CHECK_FIXNUM("write-bytevector", end);
  intptr_t si = UNFIX(start), ei = UNFIX(end);
  if (si < 0 || si > ei || ei > bv_len(bv))
    rt_fatalf("write-bytevector: range out of bounds: %ld to %ld (length %ld)", (long)si,
              (long)ei, (long)bv_len(bv));
  size_t n = (size_t)(ei - si);
  return truthy(n == 0 || fwrite(bv_bytes(bv) + si, 1, n, f) == n);
}

/* string->utf8: Emit strings ARE UTF-8, so this is a copy of the string's bytes. */
val rt_string_to_utf8(val s) {
  CHECK_TAG("string->utf8", s, is_string, "a string");
  return make_bytevector_from((const unsigned char *)str_bytes(s), str_len(s));
}
/* utf8->string: the bytes must be well-formed UTF-8 -- no stray continuation byte,
 * truncated sequence, overlong form, surrogate, or code point above U+10FFFF -- or the
 * call traps through the catchable error path, so a malformed range is an error rather
 * than a string the rest of the runtime would misindex. */
val rt_utf8_to_string(val bv) {
  CHECK_TAG("utf8->string", bv, is_bytevector, "a bytevector");
  const unsigned char *b = bv_bytes(bv);
  intptr_t n = bv_len(bv), i = 0;
  while (i < n) {
    unsigned char c = b[i];
    int len = c < 0x80 ? 1 : (c & 0xE0) == 0xC0 ? 2 : (c & 0xF0) == 0xE0 ? 3
            : (c & 0xF8) == 0xF0 ? 4 : 0;
    if (len == 0 || i + len > n) rt_fatalf("utf8->string: malformed UTF-8 at byte %ld", (long)i);
    unsigned long cp = len == 1 ? c : len == 2 ? (c & 0x1F) : len == 3 ? (c & 0x0F) : (c & 0x07);
    for (int k = 1; k < len; k++) {
      if ((b[i + k] & 0xC0) != 0x80)
        rt_fatalf("utf8->string: malformed UTF-8 at byte %ld", (long)i);
      cp = (cp << 6) | (b[i + k] & 0x3F);
    }
    if ((len == 2 && cp < 0x80) || (len == 3 && cp < 0x800) || (len == 4 && cp < 0x10000) ||
        cp > 0x10FFFF || (cp >= 0xD800 && cp <= 0xDFFF))
      rt_fatalf("utf8->string: malformed UTF-8 at byte %ld", (long)i);
    i += len;
  }
  return rt_make_string((const char *)b, n);
}

val rt_bytevector_u8_ref(val v, val i) {
  CHECK_TAG("bytevector-u8-ref", v, is_bytevector, "a bytevector");
  CHECK_FIXNUM("bytevector-u8-ref", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("bytevector-u8-ref", k, bv_len(v));
  return FIX(bv_bytes(v)[k]);
}
val rt_bytevector_u8_set(val v, val i, val b) {
  CHECK_TAG("bytevector-u8-set!", v, is_bytevector, "a bytevector");
  CHECK_FIXNUM("bytevector-u8-set!", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("bytevector-u8-set!", k, bv_len(v));
  CHECK_MUTABLE("bytevector-u8-set!", "bytevector", v);
  bv_bytes(v)[k] = (unsigned char)(UNFIX(b) & 0xFF);
  return UNSPEC_V;
}
val rt_bytevector_length(val v) {
  CHECK_TAG("bytevector-length", v, is_bytevector, "a bytevector");
  return FIX(bv_len(v));
}
val rt_bytevector_p(val v) { return truthy(is_bytevector(v)); }

/* Private entropy edge for (srfi 27).  A bounded binary device read works on
 * both supported hosts and uses the same libc edges as ordinary file input;
 * it adds no unused entropy import to a tree-shaken standalone executable.
 * Tests replace only the host read.  Short/interrupted reads are rejected,
 * with no partial Scheme result or state mutation. */
#ifndef EMIT_ENTROPY_READ
static size_t rt_entropy_read(unsigned char *buffer, size_t count) {
  FILE *input = fopen("/dev/urandom", "rb");
  if (!input) return 0;
  size_t received = fread(buffer, 1, count, input);
  int closed = fclose(input);
  return closed == 0 ? received : 0;
}
#define EMIT_ENTROPY_READ rt_entropy_read
#endif
val rt_random_entropy(val count) {
  CHECK_FIXNUM("random-entropy", count);
  intptr_t n = UNFIX(count);
  if (n < 1 || n > 256) return FALSE_V;
  unsigned char bytes[256];
  if (EMIT_ENTROPY_READ(bytes, (size_t)n) != (size_t)n) return FALSE_V;
  val result = rt_make_bytevector(count, FIX(0));
  memcpy(bv_bytes(result), bytes, (size_t)n);
  return result;
}

/* --- hashing (backs the prelude hash tables) ----------------------------
 * rt_hash maps any value to a NON-NEGATIVE tagged fixnum such that `equal?`
 * values hash equally -- the only property lookup correctness needs, since the
 * bucket scan falls back to `equal?` (so collisions are merely slow, never
 * wrong; it need not be a perfect hash).  Hashing is by value class: fixnums
 * and immediates by their canonical word; strings/symbols by an FNV-1a byte
 * hash of their contents (two `equal?` strings with distinct storage collide
 * into the same bucket); pairs/vectors by a depth-bounded shallow fold to stay
 * O(1)-ish.  Interned symbols with equal names are the same object, so name
 * hashing agrees with eq?/equal?. */
static const uintptr_t FNV_PRIME = 1099511628211u;
static const uintptr_t FNV_BASIS = 14695981039346656037u;
static uintptr_t fnv1a(const unsigned char *b, size_t n, uintptr_t h) {
  for (size_t i = 0; i < n; i++) { h ^= b[i]; h *= FNV_PRIME; }
  return h;
}
static uintptr_t hash_word(val v, int depth) {
  switch (tag_of(v)) {
    case TAG_FIXNUM: return (uintptr_t)UNFIX(v);
    case TAG_BOOL:                                  /* bool + char immediates */
    case TAG_NIL:    return (uintptr_t)v;           /* canonical word */
    case TAG_SYMBOL: { const char *nm = sym_name(v);
                       return fnv1a((const unsigned char *)nm, strlen(nm), FNV_BASIS); }
    case TAG_PAIR:
      if (depth <= 0) return FNV_BASIS;
      { uintptr_t h = FNV_BASIS;
        h = (h ^ hash_word(as_ptr(v)[0], depth - 1)) * FNV_PRIME;
        h = (h ^ hash_word(as_ptr(v)[1], depth - 1)) * FNV_PRIME;
        return h; }
    case TAG_EXT:
      if (ext_hdr(v) == HDR_STRING)
        return fnv1a((const unsigned char *)str_bytes(v), (size_t)str_len(v), FNV_BASIS);
      if (ext_hdr(v) == HDR_BYTEVECTOR)
        return fnv1a(bv_bytes(v), (size_t)bv_len(v), FNV_BASIS);
      if (ext_hdr(v) == HDR_VECTOR) {
        intptr_t n = vec_len(v);
        uintptr_t h = FNV_BASIS ^ (uintptr_t)n;
        if (depth > 0) {
          intptr_t lim = n < 8 ? n : 8;              /* bounded shallow fold */
          for (intptr_t i = 0; i < lim; i++)
            h = (h ^ hash_word(as_ptr(v)[i + 2], depth - 1)) * FNV_PRIME;
        }
        return h;
      }
      if (ext_hdr(v) == HDR_FLONUM)                  /* by value, to match equal? */
        return fnv1a((const unsigned char *)&as_ptr(v)[1], sizeof(double), FNV_BASIS);
      return (uintptr_t)ext_hdr(v);
    default: return (uintptr_t)v;                    /* closures/boxes: by identity word */
  }
}
val rt_hash(val v) {
  /* mask to 60 bits so the value stays non-negative after FIX's <<3 */
  return FIX((intptr_t)(hash_word(v, 4) & (uintptr_t)0x0FFFFFFFFFFFFFFFu));
}

/* Identity hashing never inspects an object's contents.  Boehm allocations do
 * not move, so the tagged word is stable for the lifetime of a live heap object;
 * immediates are canonical tagged words already.  Mix before truncating so
 * allocator alignment and adjacent addresses do not cluster in small bucket
 * vectors, and so the result is not a raw address-shaped value. */
val rt_eq_hash(val v) {
  uintptr_t x = (uintptr_t)v;
  x ^= x >> 33;
  x *= UINT64_C(0xff51afd7ed558ccd);
  x ^= x >> 33;
  x *= UINT64_C(0xc4ceb9fe1a85ec53);
  x ^= x >> 33;
  return FIX((intptr_t)(x & UINT64_C(0x0FFFFFFFFFFFFFFF)));
}

/* --- hash tables (tag-7 HDR_HASHTABLE: { HDR_HASHTABLE, spine }) ----------
 * An opaque wrapper around a mutable spine vector #(count buckets identity?); every
 * hash-table-* operation lives in the prelude over the spine.  The wrapper
 * exists only to give hash-table? a disjoint type and a distinct printed form
 * -- a bare vector could not be told apart from a user vector. */
val rt_make_hash_table(val spine) {
  val *p = (val *)GC_MALLOC(2 * sizeof(val));
  p[0] = (val)HDR_HASHTABLE; p[1] = spine;
  return tag_ptr(p, TAG_EXT);
}
val rt_hash_table_spine(val ht) {
  CHECK_TAG("hash-table (internal)", ht, is_hashtable, "a hash table");
  return as_ptr(ht)[1];
}
val rt_hash_table_p(val ht) { return truthy(is_hashtable(ht)); }

/* --- records (tag-7 HDR_RECORD: { HDR_RECORD, type-descriptor, field... }) ---
 * define-record-type lowers (in the frontend) to calls on these primitives.  A
 * type descriptor is a distinct heap object (HDR_RECORD_TYPE) minted once per
 * definition; two records share a type iff their descriptors are the same object
 * (eq?), which makes record types disjoint.  Records are identity types:
 * eqv?/equal? hold only for the same object (no field recursion). */
val rt_make_record_type(val name) {          /* name: a string value (for printing) */
  val *p = (val *)GC_MALLOC(5 * sizeof(val));
  p[0] = (val)HDR_RECORD_TYPE; p[1] = name;
  p[2] = FALSE_V; p[3] = 0; p[4] = FALSE_V;
  return tag_ptr(p, TAG_EXT);
}
/* Each registration retains its own module's ccc bridge, because independently
 * compiled Scheme units can use different closure register budgets. */
val rt_set_record_type_writer(rt_apply_writer_t fn, val exemplar, val adapter, val port_exemplar) {
  CHECK_TAG("set-record-type-writer!", exemplar, is_record, "a record");
  if (adapter != FALSE_V && tag_of(adapter) != TAG_CLOSURE)
    rt_fatal("set-record-type-writer!: expected a procedure or #f");
  CHECK_TAG("set-record-type-writer!", port_exemplar, is_record, "a port exemplar");
  if (rec_len(port_exemplar) < 6) rt_fatal("set-record-type-writer!: invalid port exemplar");
  val *td = as_ptr(as_ptr(exemplar)[1]);
  td[2] = adapter; td[3] = (val)(intptr_t)fn; td[4] = port_exemplar;
  return UNSPEC_V;
}

/* rt_make_record(td, fields): allocate { HDR_RECORD, td, count, field... } by
 * walking the field list (a proper list of tagged values) into the slots in order.
 * The list is walked twice: once for the count, which is recorded in slot 2 so the
 * accessors below have a length to check against. */
static intptr_t rec_len(val r) { return (intptr_t)as_ptr(r)[2]; }   /* fwd-declared above */
val rt_make_record(val td, val fields) {
  intptr_t n = 0;
  for (val c = fields; tag_of(c) == TAG_PAIR; c = as_ptr(c)[1]) n++;
  val *p = (val *)GC_MALLOC((size_t)(n + 3) * sizeof(val));
  p[0] = (val)HDR_RECORD; p[1] = td; p[2] = (val)n;
  intptr_t i = 0;
  for (val c = fields; tag_of(c) == TAG_PAIR; c = as_ptr(c)[1]) p[i++ + 3] = as_ptr(c)[0];
  return tag_ptr(p, TAG_EXT);
}
/* Checked though the check is provably redundant (design D6): the frontend
 * generates every field accessor with a compile-time constant index derived from
 * the record definition (`src/parse.ss:529`), so a well-formed compiler cannot emit
 * an out-of-range record access.  The value is in catching a COMPILER bug -- a
 * field-index miscalculation is exactly the mistake that would otherwise corrupt a
 * neighbouring object -- which is why the message says `internal`: these have no
 * user-facing Scheme spelling to name, and a user seeing one has found a bug in the
 * compiler rather than in their program. */
val rt_record_ref(val r, val i) {
  CHECK_TAG("record-ref (internal)", r, is_record, "a record");
  CHECK_FIXNUM("record-ref (internal)", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("record-ref (internal)", k, rec_len(r));
  return as_ptr(r)[3 + k];
}
val rt_record_set(val r, val i, val x) {
  CHECK_TAG("record-set! (internal)", r, is_record, "a record");
  CHECK_FIXNUM("record-set! (internal)", i);
  intptr_t k = UNFIX(i);
  CHECK_INDEX("record-set! (internal)", k, rec_len(r));
  as_ptr(r)[3 + k] = x;
  return UNSPEC_V;
}
val rt_record_of_type_p(val r, val td) {
  return truthy(is_record(r) && as_ptr(r)[1] == td);
}
val rt_record_p(val r) { return truthy(is_record(r)); }

/* --- multiple values (tag-7 HDR_MV: { HDR_MV, values-list }) --------------
 * A disjoint wrapper carrying the list of values produced by `values` when it
 * has other than one argument.  `values`/`call-with-values` live in the prelude
 * over these three primitives; the wrapper only needs to be a distinct type so
 * `%mv?` can tell a bundle apart from a legitimate single value.  Mirrors the
 * HDR_HASHTABLE shape { header, one field }.  (change: multiple-values) */
val rt_list_to_mv(val list) {
  val *p = (val *)GC_MALLOC(2 * sizeof(val));
  p[0] = (val)HDR_MV; p[1] = list;
  return tag_ptr(p, TAG_EXT);
}
val rt_mv_p(val v) { return truthy(is_mv(v)); }
val rt_mv_to_list(val v) {
  CHECK_TAG("call-with-values (internal)", v, is_mv, "a values bundle");
  return as_ptr(v)[1];
}

/* --- type predicates (self-hosting gap G9) -------------------------------- */
/* Each returns #t/#f by inspecting the tag (and, for tag-7 heap objects, the
 * header code -- guard the ext_hdr deref behind the TAG_EXT check, as vector? does).
 * The subset has a single number type (fixnums), so integer? and exact? coincide;
 * they are kept as distinct names for forward compatibility. */
val rt_symbol_p(val v)  { return truthy(tag_of(v) == TAG_SYMBOL); }
val rt_boolean_p(val v) { return truthy(is_bool(v)); }
/* Two number types now exist (change: inexact-numbers): exact? is fixnum-only,
 * inexact?/flonum? are flonum-only, number?/real? are either, and integer? spans
 * fixnums and integral-valued flonums (3.0 but not 2.5). */
val rt_integer_p(val v) { return truthy(is_integer_valued(v)); }
val rt_exact_p(val v)   { return truthy(tag_of(v) == TAG_FIXNUM); }
val rt_inexact_p(val v) { return truthy(is_flonum(v)); }
val rt_flonum_p(val v)  { return truthy(is_flonum(v)); }
val rt_number_p(val v)  { return truthy(is_number(v)); }
val rt_real_p(val v)    { return truthy(is_number(v)); }

/* --- classification, rounding, and libm (change: numeric-conformance) --------
 * Three families of primitive that all need C, added in one staged bootstrap
 * because the alternative was three separate regen cycles (see the change's
 * group 4).  All are permanently-internal `%`-ops: none is integrable, so
 * `sqrt`/`sin`/`log` stay OUT of the universal namespace -- R7RS puts them behind
 * `(import (scheme inexact))`, and the library wraps these.
 *
 * Every one takes its argument as a number, exact or inexact, and returns a
 * FLONUM (the rounding family excepted -- see below).  Out-of-domain arguments
 * follow IEEE 754 rather than trapping: a mathematically undefined or complex
 * result is a NaN, a divergent one an infinity.  Emit is real-only so no complex
 * result is available, R7RS 6.2.3 permits the inexact non-finite answer, and a NaN
 * stays testable with `nan?` where an uncatchable trap would not. */

/* Classification.  finite? is true of every EXACT integer as well as a finite
 * flonum; nan? only of a NaN.  A non-number traps -- these are predicates about
 * numbers, not type tests. */
val rt_finite_p(val v) {
  if (tag_of(v) == TAG_FIXNUM) return TRUE_V;
  if (is_flonum(v)) return truthy(isfinite(flo_val(v)));
  rt_fatal("finite?: not a number"); return NIL_V;
}
val rt_nan_p(val v) {
  if (tag_of(v) == TAG_FIXNUM) return FALSE_V;
  if (is_flonum(v)) return truthy(isnan(flo_val(v)));
  rt_fatal("nan?: not a number"); return NIL_V;
}

/* Rounding.  These take the FLONUM arm only: an exact integer is already rounded,
 * so the prelude returns it unchanged and never calls in here.  Keeping the work
 * in double means a magnitude too large for a fixnum rounds to itself instead of
 * raising an overflow diagnostic.  rt_flo_round is `rint`, which under the default
 * rounding mode is round-half-to-EVEN as R7RS 6.2.6 requires -- floor(x + 0.5)
 * would round 2.5 to 3.0 and 0.49999999999999994 up, both wrong. */
static double flo_arg(val v, const char *who) {
  if (!is_number(v)) { rt_fatalf("%s: not a number", who); return 0.0; }
  return to_double(v);
}
val rt_flo_floor(val v)    { return rt_make_flonum(floor(flo_arg(v, "floor"))); }
val rt_flo_ceiling(val v)  { return rt_make_flonum(ceil (flo_arg(v, "ceiling"))); }
val rt_flo_truncate(val v) { return rt_make_flonum(trunc(flo_arg(v, "truncate"))); }
val rt_flo_round(val v)    { return rt_make_flonum(rint (flo_arg(v, "round"))); }

/* libm, behind (scheme inexact).  One-argument forms; the optional-argument forms
 * (`log` with a base, two-argument `atan`) are composed in the library from these. */
val rt_sqrt(val v) { return rt_make_flonum(sqrt(flo_arg(v, "sqrt"))); }
val rt_exp(val v)  { return rt_make_flonum(exp (flo_arg(v, "exp"))); }
val rt_log(val v)  { return rt_make_flonum(log (flo_arg(v, "log"))); }
val rt_sin(val v)  { return rt_make_flonum(sin (flo_arg(v, "sin"))); }
val rt_cos(val v)  { return rt_make_flonum(cos (flo_arg(v, "cos"))); }
val rt_tan(val v)  { return rt_make_flonum(tan (flo_arg(v, "tan"))); }
val rt_asin(val v) { return rt_make_flonum(asin(flo_arg(v, "asin"))); }
val rt_acos(val v) { return rt_make_flonum(acos(flo_arg(v, "acos"))); }
val rt_atan(val v) { return rt_make_flonum(atan(flo_arg(v, "atan"))); }
val rt_atan2(val y, val x) {
  return rt_make_flonum(atan2(flo_arg(y, "atan"), flo_arg(x, "atan")));
}
/* pow serves `expt` once either argument is inexact; the exact-integer case is
 * repeated squaring in the prelude, which keeps an exact result exact. */
val rt_pow(val b, val e) {
  return rt_make_flonum(pow(flo_arg(b, "expt"), flo_arg(e, "expt")));
}

/* exact->inexact: fixnum -> flonum (flonum unchanged).  inexact->exact:
 * integral flonum -> fixnum (fixnum unchanged); a non-integral flonum traps,
 * since there are no exact rationals. */
val rt_exact_to_inexact(val v) {
  if (tag_of(v) == TAG_FIXNUM) return rt_make_flonum((double)UNFIX(v));
  if (is_flonum(v)) return v;
  rt_fatal("exact->inexact: not a number"); return NIL_V;
}
val rt_inexact_to_exact(val v) {
  if (tag_of(v) == TAG_FIXNUM) return v;
  if (is_flonum(v)) {
    double d = flo_val(v);
    if (is_integer_valued(v)) {
      /* Range-check BEFORE the cast (change: fixnum-overflow-trap, design D5):
       * a double outside intptr_t makes (intptr_t)d undefined, and one merely
       * outside the fixnum range would lose its top bits in FIX.  The bounds are
       * compared in double, where both are exactly representable powers of two. */
      if (!(d >= (double)FIXNUM_MIN && d < (double)FIXNUM_MAX)) {
        rt_fatalf("inexact->exact: value outside fixnum range: %g", d);
        return NIL_V;
      }
      return FIX((intptr_t)d);
    }
    rt_fatal("inexact->exact: not an integer"); return NIL_V;
  }
  rt_fatal("inexact->exact: not a number"); return NIL_V;
}
val rt_string_p(val v)  { return truthy(is_string(v)); }
val rt_char_p(val v)    { return truthy(is_char(v)); }

/* structural equality: eqv? fast path (immediates, interned symbols/chars, same
 * object), then recurse into pairs, compare string content by bytes (UTF-8, so
 * byte equality == codepoint equality), and recurse element-wise into vectors.
 *
 * A call-local open-addressed set records ordered pairs of aggregate objects
 * already being compared.  Reaching the same comparison again is the back edge
 * of a cyclic graph and succeeds coinductively; a differing leaf or vector length
 * is still found before that edge can make the whole comparison succeed.  The
 * table is lazy, so scalar/string-only equality keeps its old allocation-free
 * fast path. */
typedef struct {
  val left;
  val right;
  unsigned char used;
} equal_slot;

typedef struct {
  equal_slot *slots;
  size_t cap;
  size_t used;
} equal_seen;

static size_t equal_hash(val a, val b) {
  uintptr_t x = (uintptr_t)a >> 3;
  uintptr_t y = (uintptr_t)b >> 3;
  x ^= x >> 30; x *= UINT64_C(0xbf58476d1ce4e5b9);
  y ^= y >> 27; y *= UINT64_C(0x94d049bb133111eb);
  return (size_t)(x ^ (y + UINT64_C(0x9e3779b97f4a7c15) + (x << 6) + (x >> 2)));
}

static void equal_seen_grow(equal_seen *seen) {
  size_t oldcap = seen->cap;
  equal_slot *old = seen->slots;
  size_t cap = oldcap ? oldcap * 2 : 32;
  equal_slot *slots = (equal_slot *)GC_MALLOC(cap * sizeof(equal_slot));
  memset(slots, 0, cap * sizeof(equal_slot));
  for (size_t i = 0; i < oldcap; i++) {
    if (!old[i].used) continue;
    size_t j = equal_hash(old[i].left, old[i].right) & (cap - 1);
    while (slots[j].used) j = (j + 1) & (cap - 1);
    slots[j] = old[i];
  }
  seen->slots = slots;
  seen->cap = cap;
}

/* Return 1 when (a,b) was already present; otherwise insert it and return 0. */
static int equal_seen_before(equal_seen *seen, val a, val b) {
  if (!seen->cap || (seen->used + 1) * 4 >= seen->cap * 3)
    equal_seen_grow(seen);
  size_t i = equal_hash(a, b) & (seen->cap - 1);
  while (seen->slots[i].used) {
    if (seen->slots[i].left == a && seen->slots[i].right == b) return 1;
    i = (i + 1) & (seen->cap - 1);
  }
  seen->slots[i].left = a;
  seen->slots[i].right = b;
  seen->slots[i].used = 1;
  seen->used++;
  return 0;
}

static val equal_walk(val a, val b, equal_seen *seen) {
  if (a == b) return TRUE_V;
  if (tag_of(a) == TAG_PAIR && tag_of(b) == TAG_PAIR) {
    if (equal_seen_before(seen, a, b)) return TRUE_V;
    if (equal_walk(as_ptr(a)[0], as_ptr(b)[0], seen) != TRUE_V) return FALSE_V;
    return equal_walk(as_ptr(a)[1], as_ptr(b)[1], seen);
  }
  if (tag_of(a) == TAG_EXT && tag_of(b) == TAG_EXT) {
    if (ext_hdr(a) == HDR_STRING && ext_hdr(b) == HDR_STRING) {
      intptr_t la = str_len(a);
      if (la != str_len(b)) return FALSE_V;
      return truthy(memcmp(str_bytes(a), str_bytes(b), (size_t)la) == 0);
    }
    if (ext_hdr(a) == HDR_VECTOR && ext_hdr(b) == HDR_VECTOR) {
      intptr_t la = vec_len(a);
      if (la != vec_len(b)) return FALSE_V;
      if (equal_seen_before(seen, a, b)) return TRUE_V;
      for (intptr_t i = 0; i < la; i++)
        if (equal_walk(as_ptr(a)[i + 2], as_ptr(b)[i + 2], seen) != TRUE_V) return FALSE_V;
      return TRUE_V;
    }
    if (ext_hdr(a) == HDR_BYTEVECTOR && ext_hdr(b) == HDR_BYTEVECTOR) {
      intptr_t la = bv_len(a);
      if (la != bv_len(b)) return FALSE_V;
      return truthy(memcmp(bv_bytes(a), bv_bytes(b), (size_t)la) == 0);
    }
    if (ext_hdr(a) == HDR_FLONUM && ext_hdr(b) == HDR_FLONUM)
      return truthy(flo_val(a) == flo_val(b));   /* equal? on flonums: by value */
  }
  return FALSE_V;
}

val rt_equal(val a, val b) {
  equal_seen seen = { NULL, 0, 0 };
  return equal_walk(a, b, &seen);
}

/* --- error: report who/message/irritants and abort (error-and-guard-conditions)
 * The prelude formats "who: message" in-language and passes it as `prefix`; the
 * irritants (arbitrary values) are rendered here into rt_trap_msg with the same
 * tag-walking as rt_write, then we trap exactly like rt_arity_error -- under the
 * REPL host the longjmp unwinds and the session survives; standalone we exit(1).
 * The message is copied whole (up to RT_TRAP_MESSAGE_MAX bytes); the irritants are
 * rendered under RT_TRAP_IRRITANT_BUDGET bytes past it (a compact, possibly truncated
 * diagnostic; design: "compact form" over a full writer; retention-output-and-jit-fixes
 * D4). */
static void err_put(char *buf, size_t cap, size_t *off, const char *s, size_t n) {
  for (size_t i = 0; i < n && *off + 1 < cap; i++) buf[(*off)++] = s[i];
  buf[*off] = '\0';
}
/* THE TRAP FORMATTER IS BOUNDED, NOT LABELLED (change: host-runtime-corrections, issue
 * #90; design D1).  `err_put` already respects `cap`, so a full buffer stopped the COPYING
 * -- but every loop here kept WALKING, so a cyclic irritant spun forever having emitted
 * nothing at all: `(error "boom" x)` on a circular list produced zero bytes and never
 * returned.  Measured, not theorised.
 *
 * `write` answers this with datum labels; this path must not.  It formats into the static
 * `rt_trap_msg` with no allocation, because it runs while a trap is being delivered and the
 * heap is the thing least worth trusting; a visited set here would be allocation on exactly
 * the wrong path, to make a diagnostic nobody reads back round-trip.  A bound is all it
 * needs, and the bound is the cap passed down: the irritant budget past the message
 * (retention-output-and-jit-fixes D4), which is what the whole buffer was before.
 *
 * One check does both jobs.  Gating on "the buffer is full" at function entry AND in every
 * loop terminates a cycle (the walk stops once the text stops) and also caps recursion
 * depth: each level emits at least one byte before descending, so depth cannot exceed the
 * capacity.  A few bytes of headroom are reserved so a truncated render can say `...`
 * rather than simply stopping mid-datum. */
static int err_full(size_t cap, size_t *off) { return *off + 5 >= cap; }

/* The capacity that leaves room for `budget` more bytes after `off`, within `cap`. */
static size_t err_cap(size_t cap, size_t off, size_t budget) {
  return off + budget + 1 < cap ? off + budget + 1 : cap;
}

static void err_write(char *buf, size_t cap, size_t *off, val v) {
  char tmp[32];
  if (err_full(cap, off)) return;
  switch (tag_of(v)) {
    case TAG_FIXNUM:
      err_put(buf, cap, off, tmp, (size_t)snprintf(tmp, sizeof tmp, "%ld", (long)UNFIX(v)));
      break;
    case TAG_BOOL:
      if (is_char(v)) {                                  /* char shares tag 001 */
        unsigned char cb[4]; int cn = utf8_encode(CHAR_CP(v), cb);
        err_put(buf, cap, off, "#\\", 2);
        err_put(buf, cap, off, (const char *)cb, (size_t)cn);
      } else if (is_eof(v)) {          /* eof object shares tag 001; not a boolean */
        err_put(buf, cap, off, "#<eof>", 6);
      } else {
        err_put(buf, cap, off, v == FALSE_V ? "#f" : "#t", 2);
      }
      break;
    case TAG_NIL:  err_put(buf, cap, off, "()", 2); break;
    case TAG_PAIR: {
      err_put(buf, cap, off, "(", 1);
      val cur = v; int first = 1;
      while (tag_of(cur) == TAG_PAIR && !err_full(cap, off)) {
        if (!first) err_put(buf, cap, off, " ", 1);
        first = 0;
        err_write(buf, cap, off, as_ptr(cur)[0]);
        cur = as_ptr(cur)[1];
      }
      if (tag_of(cur) == TAG_PAIR) {                    /* stopped on the bound: say so */
        err_put(buf, cap, off, " ...", 4);
      } else if (cur != NIL_V) {
        err_put(buf, cap, off, " . ", 3); err_write(buf, cap, off, cur);
      }
      err_put(buf, cap, off, ")", 1);
      break;
    }
    case TAG_SYMBOL: err_put(buf, cap, off, sym_name(v), strlen(sym_name(v))); break;
    case TAG_EXT:
      if (ext_hdr(v) == HDR_STRING) { err_put(buf, cap, off, str_bytes(v), (size_t)str_len(v)); break; }
      if (ext_hdr(v) == HDR_ERROR) {                       /* message, then irritants */
        val msg = as_ptr(v)[1], irritants = as_ptr(v)[2];
        /* The message whole, then the irritants under their own budget (design D4).  A
         * nested error object, written as an irritant, gets the caller's smaller cap. */
        size_t mcap = err_cap(cap, *off, RT_TRAP_MESSAGE_MAX);
        err_put(buf, mcap, off, str_bytes(msg), (size_t)str_len(msg));
        size_t icap = err_cap(cap, *off, RT_TRAP_IRRITANT_BUDGET);
        /* bounded for the same reason as the spine above: an irritant LIST can be
         * circular too, and this loop is where `(error "msg" <cyclic>)` used to spin */
        val cur = irritants;
        for (; tag_of(cur) == TAG_PAIR && !err_full(icap, off); cur = as_ptr(cur)[1]) {
          err_put(buf, icap, off, " ", 1);
          err_write(buf, icap, off, as_ptr(cur)[0]);
        }
        if (tag_of(cur) == TAG_PAIR) err_put(buf, icap, off, " ...", 4);
        break;
      }
      if (ext_hdr(v) == HDR_FLONUM) {
        char fb[40]; int fn = flonum_format(flo_val(v), fb);
        err_put(buf, cap, off, fb, (size_t)fn);
        break;
      }
      err_put(buf, cap, off, "#<obj>", 6);
      break;
    default: err_put(buf, cap, off, "#<obj>", 6); break;
  }
}

/* --- R7RS exceptions subset: error objects, raise, guard (r7rs-exceptions-subset)
 * A `guard` pushes an escape frame (a setjmp) via rt_run_guarded; `raise` (and
 * `error`, which raises an error object) longjmps to the nearest frame, else
 * falls back to the outermost trap (rt_trap) exactly as before -- so uncaught
 * behavior (REPL host survives; standalone exits non-zero) is unchanged.  guard
 * is only an upward, one-shot escape, so setjmp/longjmp suffices (no call/cc).
 * Validated by a setjmp/longjmp guard prototype during design. */
#define RT_GUARD_MAX 256

/* --- escape frames (change: dynamic-extent, rung 3) -------------------------
 * ONE frame stack serves `guard` and escape continuations, because they are the
 * same thing: a setjmp point that a later longjmp delivers a value to.  What the
 * stack gained for continuations is a per-frame GENERATION ID.
 *
 * A continuation object holds its frame's id, not its index.  Invoking it scans
 * the LIVE frames for that id: if the capturing call has already returned, the id
 * is gone and the escape is refused instead of longjmping into a dead frame --
 * which would be undefined behaviour attributed to anything but the continuation.
 * Ids are never reused (monotonic), so a recycled index cannot alias.
 *
 * Under design D4 `raise` no longer longjmps -- it calls the current handler in
 * Scheme -- so the ONLY thing that transfers here is an escape, and the payload is
 * uniformly "the value escaped with". */
static jmp_buf  rt_esc_env[RT_GUARD_MAX];
static val      rt_esc_value[RT_GUARD_MAX];   /* held only across an immediate longjmp */
static intptr_t rt_esc_id[RT_GUARD_MAX];
static intptr_t rt_esc_next_id = 1;           /* monotonic; 0 is never a live id */
static int      rt_guard_depth = 0;
static intptr_t rt_esc_print_depth[RT_GUARD_MAX];

/* Reset the frame stack; a host calls this after catching an outermost trap so a
 * longjmp that bypassed rt_run_guarded's pop does not leave stale frames. */
void rt_guard_reset(void) { rt_print_restore(0); rt_guard_depth = 0; rt_trap_in_flight = 0; }

/* A nested compiler call owns only frames above its entry checkpoint.  Restoring
 * this depth retains the caller's live guard/continuation frames and trap-delivery
 * state, whereas the top-level reset would invalidate them. */
intptr_t rt_guard_checkpoint(void) {
  return (rt_print_depth << 16) | ((intptr_t)rt_guard_depth << 1) | rt_trap_in_flight;
}
void rt_guard_restore(intptr_t token) {
  rt_print_restore(token >> 16);
  rt_guard_depth = (int)((token & 65535) >> 1);
  rt_trap_in_flight = (int)(token & 1);
}

/* The innermost live frame's id, for the thunk that was just entered under
 * rt_run_guarded -- this is how `call/cc` learns which frame is its own. */
val rt_escape_frame(void) {
  if (rt_guard_depth <= 0) rt_fatal("escape frame requested outside any frame");
  return FIX(rt_esc_id[rt_guard_depth - 1]);
}

/* Escape to the frame with ID, delivering VALUE.  Does not return on success.
 * Returns #f when no LIVE frame carries that id -- the continuation's extent has
 * ended.  Refusing here rather than jumping is what makes an escape-only `call/cc`
 * incomplete instead of unsound; the caller turns the #f into a Scheme error, so
 * the diagnostic travels the ordinary handler path (design D1/D4). */
/* Is a continuation still invocable -- is its frame still live?  This must be
 * checked BEFORE unwinding: unwinding to a dead continuation's wind depth tears
 * down dynamic state for a transfer that cannot happen, and in particular runs the
 * `after` that pops the very handler which should report the error. */
val rt_escape_live_p(val id_v) {
  intptr_t id = UNFIX(id_v);
  for (int i = rt_guard_depth - 1; i >= 0; i--)
    if (rt_esc_id[i] == id) return TRUE_V;
  return FALSE_V;
}

val rt_escape_to(val id_v, val value) {
  intptr_t id = UNFIX(id_v);
  for (int i = rt_guard_depth - 1; i >= 0; i--) {
    if (rt_esc_id[i] == id) {
      rt_esc_value[i] = value;
      rt_print_restore(rt_esc_print_depth[i]);
      _longjmp(rt_esc_env[i], 1);
    }
  }
  return FALSE_V;
}

/* --- the error-object KIND (change: catchable-errors-with-kinds, design D1) ---
 * The kind says what RAISED the object, and is the whole of what `read-error?` and
 * `file-error?` answer over.  Four of them, interned once: a symbol is open (a fifth
 * costs a string), canonicalized by rt_intern so the comparison is one word, and
 * kept alive with no extra rooting because intern_table is already an uncollectable
 * scanned array.  It is reached from Scheme only through %error-object-kind, an
 * internal primitive -- no public accessor freezes this encoding. */
#define KIND_ERROR   0
#define KIND_READ    1
#define KIND_FILE    2
#define KIND_RUNTIME 3
static val rt_kinds[4];
static int rt_kinds_ready = 0;
static val rt_kind(int which) {
  if (!rt_kinds_ready) {
    rt_kinds[KIND_ERROR]   = rt_intern("error");
    rt_kinds[KIND_READ]    = rt_intern("read");
    rt_kinds[KIND_FILE]    = rt_intern("file");
    rt_kinds[KIND_RUNTIME] = rt_intern("runtime");
    rt_kinds_ready = 1;
  }
  return rt_kinds[which];
}

val rt_make_error_object_kind(val message, val irritants, val kind) {
  val *p = (val *)GC_MALLOC(4 * sizeof(val));
  p[0] = HDR_ERROR; p[1] = message; p[2] = irritants; p[3] = kind;
  return tag_ptr(p, TAG_EXT);
}
/* The two-argument entry point stays, defaulting to the plain kind: it is what
 * `error` and rt_error build, and keeping it spares every existing caller. */
val rt_make_error_object(val message, val irritants) {
  return rt_make_error_object_kind(message, irritants, rt_kind(KIND_ERROR));
}
val rt_error_object_p(val v) { return truthy(is_error_obj(v)); }
val rt_error_object_kind(val v) {
  CHECK_TAG("%error-object-kind", v, is_error_obj, "an error object");
  return as_ptr(v)[3];
}
/* User-facing, and reached from inside a `guard` clause -- the one construct a
 * program uses to recover from a failure, so an unchecked read here crashed the
 * recovery path itself. */
val rt_error_object_message(val v) {
  CHECK_TAG("error-object-message", v, is_error_obj, "an error object");
  return as_ptr(v)[1];
}
val rt_error_object_irritants(val v) {
  CHECK_TAG("error-object-irritants", v, is_error_obj, "an error object");
  return as_ptr(v)[2];
}

/* An UNHANDLED raise: render and trap.  Under design D4 (change: dynamic-extent)
 * `raise` is Scheme-level -- it calls the current handler off the Scheme handler
 * stack -- so control only reaches here when no handler is installed.  The old
 * longjmp-to-the-nearest-frame branch is gone: frames now carry escape VALUES, and
 * a `guard` escapes to its own frame from its handler like any other escape, so a
 * raise must never transfer here or it would be delivered as an escape value. */
val rt_raise(val obj) {
  /* An error object bounds its own parts (err_write's HDR_ERROR arm); any other raised
   * object is all irritant, so it gets the irritant budget. */
  size_t off = 0;
  err_write(rt_trap_msg, is_error_obj(obj) ? sizeof rt_trap_msg
                         : err_cap(sizeof rt_trap_msg, 0, RT_TRAP_IRRITANT_BUDGET), &off, obj);
  /* WHOEVER CATCHES IT REPORTS IT (change: add-static-error-context, design D6).  A host
   * that set rt_trap reports from rt_trap_msg itself; printing here as well is what made
   * every hosted error appear twice.  Only the hostless path -- a built executable --
   * reports from the runtime. */
  if (rt_trap) _longjmp(*rt_trap, 1);
  rt_report_uncaught(stderr);
  exit(1);
  return NIL_V;   /* unreachable; keeps the i64-returning call site well-typed */
}

/* The emitter-synthesized ccc trampoline @__apply0 (per module) has this type;
 * it does the fastcc 0-arg call into the guarded thunk closure. */
typedef val (*rt_apply0_t)(val);

/* --- runtime traps as conditions (change: catchable-errors-with-kinds, D3) ----
 * The runtime hands a trap off ONCE and is then out of the loop: it builds an error
 * object, parks it, and calls the installed raiser thunk.  From that call onward the
 * transfer is Scheme's -- `raise` walks *handlers*, a `guard` handler escapes, and
 * the escape path runs the dynamic-wind `after` thunks.  This is why dynamic-extent's
 * design D4 stands: what was rejected there was a C-driven UNWINDING LOOP calling
 * back into Scheme per `after`, not a single hand-off.
 *
 * The raiser is a THUNK, not a one-argument procedure, and the object travels through
 * a cell instead.  That is what lets it be invoked through the module's existing
 * @__apply0 trampoline (the same pointer rt_run_guarded is handed), rather than
 * needing a second trampoline whose positional-slot count would have to agree with
 * whatever arity the installing module happened to have.
 *
 * Both cells are GC_MALLOC_UNCOLLECTABLE single slots -- scanned roots, following
 * rt_repl_cell in this same file -- so the closure and the pending object survive a
 * collection triggered between install and delivery. */
static val *rt_raiser_cell   = NULL;      /* [1]: the installed raiser thunk */
static val *rt_trap_obj_cell = NULL;      /* [1]: the object being delivered */
static rt_apply0_t rt_raiser_fn = NULL;   /* the installing module's ccc trampoline */

/* --- selecting the raiser per host entry (change: host-runtime-corrections, issue #97) ---
 * The cell above is ONE global, but a host process holds more than one instance of the
 * standard library: `build/emit` links its own baked `(scheme base)`, and a REPL session
 * JITs a second one for the code it compiles.  Each `__init` arms the raiser, so the LAST
 * one to initialize wins -- and from the first session onward, a trap inside the COMPILER
 * was raised into the SESSION's handler chain, which is empty while compiling.
 *
 * That is not merely a mis-attributed message.  `compile-one-form` (src/repl-core.ss) wraps
 * every per-form compile in a `guard` whose handler RESTORES A SESSION SNAPSHOT -- the env,
 * the macro environment, the known set, the counter -- so that a failing form cannot leave
 * the session half-mutated (design D3 of the REPL work).  A trap that walks the wrong
 * chain bypasses that handler, so the session survives with state from a form that failed.
 *
 * THE FIRST RAISER ARMED IN THE PROCESS IS THE HOST'S OWN, by construction: the host's
 * linked-in standard library initializes before any JIT'd module can be added, let alone
 * run.  Remembering it costs one cell and spares the host from having to know its own
 * startup order -- it just asks to run "as the host" around a compile call.
 *
 * The saved thunks live in an UNCOLLECTABLE, SCANNED array for the same reason the live
 * cell does: a saved closure must survive a collection between save and restore.  Function
 * pointers are not GC objects, so those ride a plain static array. */
#define RT_RAISER_DEPTH 8
static val         *rt_raiser_first_cell = NULL;              /* [1]: first armed thunk */
static rt_apply0_t  rt_raiser_first_fn   = NULL;
static val         *rt_raiser_saved      = NULL;              /* [RT_RAISER_DEPTH] */
static rt_apply0_t  rt_raiser_saved_fn[RT_RAISER_DEPTH];
static int          rt_raiser_sp = 0;

/* Install the raiser.  FN is the caller module's @__apply0, passed by the emitter's
 * special case for %set-trap-raiser! exactly as it is for %run-guarded. */
val rt_set_trap_raiser(rt_apply0_t fn, val thunk) {
  rt_repl_cell(&rt_raiser_cell, FALSE_V)[0] = thunk;
  /* Allocate the object cell HERE rather than letting rt_trap_deliver do it lazily:
   * that keeps the uncollectable allocation off the trap path, where the less that
   * happens before the hand-off the better. */
  rt_repl_cell(&rt_trap_obj_cell, FALSE_V);
  rt_raiser_fn = fn;
  if (rt_raiser_first_fn == NULL) {          /* the host's own instance; see above */
    rt_repl_cell(&rt_raiser_first_cell, FALSE_V)[0] = thunk;
    rt_raiser_first_fn = fn;
  }
  return UNSPEC_V;
}

/* Run the next stretch of code as the HOST's instance: save whatever raiser is current and
 * install the first-armed one.  Returns a token for rt_raiser_leave_host, or -1 when there
 * is nothing to swap (no raiser armed yet, or the nesting depth is exhausted -- in which
 * case the current raiser simply stays, which is the pre-existing behaviour). */
intptr_t rt_raiser_enter_host(void) {
  if (rt_raiser_first_fn == NULL || rt_raiser_sp >= RT_RAISER_DEPTH) return -1;
  if (!rt_raiser_saved)
    rt_raiser_saved = (val *)GC_MALLOC_UNCOLLECTABLE(RT_RAISER_DEPTH * sizeof(val));
  int t = rt_raiser_sp++;
  rt_raiser_saved[t]    = rt_repl_cell(&rt_raiser_cell, FALSE_V)[0];
  rt_raiser_saved_fn[t] = rt_raiser_fn;
  rt_repl_cell(&rt_raiser_cell, FALSE_V)[0] = rt_repl_cell(&rt_raiser_first_cell, FALSE_V)[0];
  rt_raiser_fn = rt_raiser_first_fn;
  return t;
}

/* Put back the raiser that rt_raiser_enter_host displaced.  Safe to call after a longjmp
 * out of the bracketed call: the token pops the stack back to where it was, so an
 * abandoned entry leaks no depth. */
void rt_raiser_leave_host(intptr_t t) {
  if (t < 0 || t >= RT_RAISER_DEPTH) return;
  rt_raiser_sp = (int)t;
  rt_repl_cell(&rt_raiser_cell, FALSE_V)[0] = rt_raiser_saved[t];
  rt_raiser_fn = rt_raiser_saved_fn[t];
}

/* The object the raiser is being asked to raise. */
val rt_trap_object(void) { return rt_repl_cell(&rt_trap_obj_cell, FALSE_V)[0]; }

static void rt_trap_deliver(void) {
  /* A trap with an irritant (rt_immutable_error) carries it in the error object.  Its
   * uncaught form is the message, a space, and the written irritant: the bytes err_write
   * gives the same error object when an unhandled raise reports it. */
  val irritants = NIL_V;
  if (rt_trap_has_irritant) {
    rt_trap_has_irritant = 0;
    if (rt_raiser_fn && !rt_trap_in_flight) {
      irritants = rt_cons(rt_trap_irritant, NIL_V);
    } else {
      size_t off = strlen(rt_trap_msg);
      size_t icap = err_cap(sizeof rt_trap_msg, off, RT_TRAP_IRRITANT_BUDGET);
      err_put(rt_trap_msg, icap, &off, " ", 1);
      err_write(rt_trap_msg, icap, &off, rt_trap_irritant);
    }
    rt_trap_irritant = FALSE_V;
  }
  if (rt_raiser_fn && !rt_trap_in_flight) {
    rt_trap_in_flight = 1;
    /* '() irritants for every other trap, deliberately: err_write's HDR_ERROR arm emits
     * the message and then one space-prefixed irritant each, so an empty list makes an
     * UNCAUGHT trap render exactly the bytes fprintf("%s\n", rt_trap_msg) used to
     * (design D7). */
    rt_repl_cell(&rt_trap_obj_cell, FALSE_V)[0] =
      rt_make_error_object_kind(rt_make_string(rt_trap_msg, (intptr_t)strlen(rt_trap_msg)),
                                irritants, rt_kind(KIND_RUNTIME));
    rt_raiser_fn(rt_raiser_cell[0]);
    /* A raiser does not return: a handler escapes, and an unhandled raise reports and
     * transfers from rt_raise.  Falling through anyway costs nothing and keeps this
     * function non-returning by construction. */
    rt_trap_in_flight = 0;
  }
  /* Same ownership rule as rt_raise: a host that will catch the trap reports it. */
  if (rt_trap) _longjmp(*rt_trap, 1);
  rt_report_uncaught(stderr);
  exit(1);
}

/* Run THUNK guarded: push a frame, setjmp, call it through the module's ccc
 * trampoline FN.  Returns (#f . value) on normal completion, (#t . object) if a
 * raise landed here.  Frame is popped on both paths (and any deeper abandoned
 * frames are discarded on the caught path). */
val rt_run_guarded(rt_apply0_t fn, val thunk) {
  if (rt_guard_depth >= RT_GUARD_MAX) rt_fatal("escape/guard nesting too deep");
  int i = rt_guard_depth++;
  rt_esc_print_depth[i] = rt_print_depth;
  rt_esc_id[i] = rt_esc_next_id++;      /* never reused: see rt_escape_to */
  if (_setjmp(rt_esc_env[i]) == 0) {
    val v = fn(thunk);
    rt_guard_depth = i;
    return rt_cons(FALSE_V, v);
  } else {
    val o = rt_esc_value[i];
    rt_guard_depth = i;
    /* One of the two places a delivered trap's longjmp LANDS (design D4).  Clearing
     * here, not after the raiser call, is what re-arms the mechanism for the next
     * trap -- a handler that escapes never returns to rt_trap_deliver's frame. */
    rt_trap_in_flight = 0;
    return rt_cons(TRUE_V, o);
  }
}

/* error: (error message obj ...) -- raise a fresh error object (R7RS signature).
 * The prelude passes the message string and the irritant list. */
val rt_error(val message, val irritants) {
  return rt_raise(rt_make_error_object(message, irritants));
}

/* --- value printer (tag-walking, design R1) ----------------------------
 * One recursive printer serves both `write` and `display` style (change:
 * fix-display-non-string).  `display` gates ONLY the two arms that differ:
 * strings print their raw contents (no surrounding quotes) and characters print
 * as the raw character (no `#\` prefix); every other arm is identical, and
 * compound values recurse in the SAME mode so nested strings/chars follow suit.
 * Dispatch is on the runtime tag, so no value is ever read as the wrong type --
 * `display` of a non-string is memory-safe, not a segfault.
 *
 * `out` is the destination stream: stdout for display/write/the final-value
 * print, stderr for the embedded compiler's narration (rt_stderr_write, change:
 * emit-dump-stages).  It is a parameter rather than a hardwired stdout so that
 * narration and data share ONE printer -- the alternative was a second
 * stderr-only printer to keep in sync with this one. */
/* Would NAME read back as this same symbol without |bars| (change:
 * reader-lexical-conformance, design D7)?  Write style has to produce readable output,
 * and `(write (string->symbol "a b"))` used to print `a b` -- two symbols when read
 * back -- because the printer emitted no bars and the reader accepted none.  Both
 * halves land together; this is the printer's half.
 *
 * The test deliberately UNDER-fires rather than over-fires, and mirrors what
 * src/prelude.scm's reader actually does with a token: a name needs bars when it is
 * empty, holds a delimiter or a character the reader would dispatch on, or begins the
 * way a number begins.  Every symbol the compiler itself prints -- mangled names
 * (`lib.name:x`), gensyms, IL keywords -- fails all of those, so no existing dump or
 * REPL echo changes shape.  `display` never consults this: it writes the raw name. */
/* ASCII case-insensitive equality against a lowercase literal.  Local rather than
 * strcasecmp so no new header (and no locale) enters the runtime for one comparison. */
static int ci_streq(const char *s, const char *lower) {
  size_t i = 0;
  for (; lower[i]; i++) {
    unsigned char c = (unsigned char)s[i];
    if (c >= 'A' && c <= 'Z') c = (unsigned char)(c - 'A' + 'a');
    if (c != (unsigned char)lower[i]) return 0;
  }
  return s[i] == '\0';
}

/* ci_streq for a prefix: does S begin with the lowercase literal? */
static int ci_prefix(const char *s, const char *lower) {
  for (size_t i = 0; lower[i]; i++) {
    unsigned char c = (unsigned char)s[i];
    if (c >= 'A' && c <= 'Z') c = (unsigned char)(c - 'A' + 'a');
    if (c != (unsigned char)lower[i]) return 0;
  }
  return 1;
}
/* R7RS 7.1.1 <sign subsequent> = <initial> | <explicit sign> | @, where <initial> is a
 * letter or a <special initial>.  A byte >= 0x80 is part of a UTF-8 identifier
 * character, which R7RS lets an implementation treat as an <initial>. */
static int is_sign_subsequent(unsigned char c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c >= 0x80 ||
         (c != 0 && strchr("!$%&*/:<=>?^_~+-@", (char)c) != NULL);
}
/* <dot subsequent> = <sign subsequent> | . */
static int is_dot_subsequent(unsigned char c) { return c == '.' || is_sign_subsequent(c); }

static int sym_needs_bars(const char *s) {
  size_t n = strlen(s);
  if (n == 0) return 1;                                  /* the empty symbol */
  for (size_t i = 0; i < n; i++) {
    unsigned char c = (unsigned char)s[i];
    if (c <= ' ' || c == 0x7f) return 1;                 /* whitespace and controls */
    if (strchr("()[]{}\"'`,;|\\", (char)c)) return 1;     /* delimiters and datum starts */
  }
  if (s[0] == '#') return 1;                             /* the reader dispatches on # */
  if (s[0] >= '0' && s[0] <= '9') return 1;              /* would begin a number */
  if (s[0] == '.' && (n == 1 || (s[1] >= '0' && s[1] <= '9')))
    return 1;                        /* the dotted-pair marker, and .5 -- but NOT `...` */
  if ((s[0] == '+' || s[0] == '-') && n > 1) {
    /* R7RS 7.1.1's <peculiar identifier> (change: r7rs-small-alignment, B12): after
     * the sign comes a <sign subsequent>, or `.` and a <dot subsequent>.  Anything else
     * -- a digit, `+.5`, `+.` -- is not an identifier in a portable reader.  Emit's own
     * reader is more lenient (it has no complex numbers, so `+i` reads as a symbol
     * here), but `write` must produce text EVERY R7RS reader reads back as this symbol,
     * so the test follows the standard's grammar rather than our reader's.  Erring
     * toward bars is the safe direction: a barred name always reads back. */
    unsigned char c1 = (unsigned char)s[1];
    if (c1 == '.') {
      if (n == 2 || !is_dot_subsequent((unsigned char)s[2])) return 1;
    } else if (!is_sign_subsequent(c1)) {
      return 1;
    }
    /* The standard's exceptions to that rule, parsed as numbers: +i, -i, and the
     * <infnan> spellings -- CASE-INSENSITIVELY, as rd-nonfinite reads them (change:
     * r7rs-lexical-conformance).  A name merely BEGINNING with an infnan is barred too:
     * `+inf.0i` and `-nan.0+i` are complex numbers to a reader that has them. */
    if (ci_streq(s + 1, "i") || ci_prefix(s + 1, "inf.0") || ci_prefix(s + 1, "nan.0"))
      return 1;
  }
  return 0;
}

/* --- datum labels: the printer terminates on a cycle -----------------------
 * (change: host-runtime-corrections, issue #90.)  R7RS 6.13.3 requires `write` to use
 * datum labels for a structure containing a cycle, so its output is finite and reads back
 * as the same structure.  Before this the pair arm followed `cdr` until a non-pair and the
 * vector arm recursed on elements, so a cycle -- constructible since `set-car!`/`set-cdr!`
 * landed -- printed forever.  Measured, on all four routes: stdout, a string port (worse,
 * since the output accumulates in the port's buffer and grows the heap), and both write and
 * display.
 *
 * ONLY A CYCLE IS LABELLED, not every shared node.  A node revisited while it is still on
 * the current path is a back-edge target and gets a label; a node revisited after it has
 * been fully explored is acyclic sharing and is printed in full a second time.  That is the
 * `write` / `write-shared` distinction (R7RS 6.13.3), and labelling all sharing here would
 * make `write` do `write-shared`'s job.  Labelling back-edge targets alone is sufficient
 * for termination: every cycle contains one, and the second visit prints `#N#`.
 *
 * Each traversal owns its table. Nested writes and custom child rendering cannot
 * overwrite the outer graph's labels. Contexts and tables are GC scanned so a
 * callback's allocation can safely trigger collection during rendering.
 *
 * Not addressed here, and pre-existing: `print_val` recurses on cars and vector elements, so
 * a datum nested a million deep can still exhaust the C stack.  The scan mirrors the
 * printer exactly -- iterative along a pair spine, recursive into cars and elements -- so it
 * adds no new depth of its own. */
typedef struct {
  val           key;
  int           label;         /* -1 until the node is found to be a back-edge target */
  unsigned      count;         /* incoming occurrences seen by the shared prepass */
  unsigned char onpath;        /* on the current DFS path (scan only) */
  unsigned char printed;       /* `#N=` already emitted (print only) */
  unsigned      gen;           /* entry is live iff gen == pl_gen */
} pl_slot;

#define PL_STATIC_SLOTS 128u   /* power of two */
#define PL_RETAIN_SLOTS 4096u  /* bound the idle outermost table */

/* Contexts need stable lifetime across host traps that bypass C stack frames.
 * Reuse the outermost context; nested traversals have independent GC storage. */
typedef struct print_context print_context;
struct print_context {
  print_context *previous;
  writer_context *writer_mark;
  pl_slot *tab;
  size_t cap, used;
  unsigned gen;
  int next_label, any;
  sink *out;
  val port;
  int display;
  enum print_policy policy;
};
static print_context *pl_current = NULL;
static pl_slot pl_outer_tab[PL_STATIC_SLOTS];
/* Track occupied outer slots so a small print after a large one clears only
 * its own keys. Indices contain no Scheme references and need no retirement. */
_Static_assert(PL_RETAIN_SLOTS <= UINT16_MAX, "printer indices fit in uint16_t");
static uint16_t pl_outer_used[PL_RETAIN_SLOTS];
/* Lazy initialization keeps the cache in zero-fill storage rather than adding
 * an initialized writable-data segment to otherwise small executables. */
static print_context pl_outer;
#define pl_tab (pl_current->tab)
#define pl_cap (pl_current->cap)
#define pl_used (pl_current->used)
#define pl_gen (pl_current->gen)
#define pl_next_label (pl_current->next_label)
#define pl_any (pl_current->any)

static void rt_print_restore(intptr_t depth) {
  while (pl_current && rt_print_depth > depth) {
    print_context *ctx = pl_current;
    while (rt_active_writer != pl_current->writer_mark) {
      writer_context_retire(rt_active_writer);
    }
    pl_current = ctx->previous;
    rt_print_depth--;
    if (ctx == &pl_outer) {
      if (ctx->cap > PL_RETAIN_SLOTS) {
        ctx->tab = pl_outer_tab;
        ctx->cap = PL_STATIC_SLOTS;
      } else if (ctx->used) {
        /* Generations alone leave stale pointers visible to the collector.
         * Clear inactive keys as well as labels, including after an unwind. */
        for (size_t i = 0; i < ctx->used; i++)
          memset(&ctx->tab[pl_outer_used[i]], 0, sizeof(pl_slot));
      }
      ctx->used = 0;
      ctx->gen = 1;
      ctx->next_label = ctx->any = 0;
    } else {
      ctx->tab = NULL;
    }
    ctx->previous = NULL;
    ctx->writer_mark = NULL;
    ctx->out = NULL;
    ctx->port = FALSE_V;
  }
}

static int pl_labelable(val v) { return tag_of(v) == TAG_PAIR || is_vector(v); }

static size_t pl_hash(val v) {
  uintptr_t x = (uintptr_t)v >> 3;
  x *= (uintptr_t)0x9E3779B97F4A7C15ull;      /* fibonacci mix; pointers are not random */
  return (size_t)(x >> 17);
}

static void pl_grow(void);

/* Find V's slot, creating it when CREATE.  The returned pointer is invalidated by any
 * later create, so callers use it before recursing (they do). */
static pl_slot *pl_find(val v, int create) {
  size_t mask = pl_cap - 1, i = pl_hash(v) & mask;
  for (;;) {
    pl_slot *s = &pl_tab[i];
    if (s->gen != pl_gen) {                   /* empty in this generation */
      if (!create) return NULL;
      if ((pl_used + 1) * 2 >= pl_cap) { pl_grow(); return pl_find(v, 1); }
      s->gen = pl_gen; s->key = v; s->label = -1; s->count = 0;
      s->onpath = 0; s->printed = 0;
      if (pl_current == &pl_outer && pl_cap <= PL_RETAIN_SLOTS)
        pl_outer_used[pl_used] = (uint16_t)i;
      pl_used++;
      return s;
    }
    if (s->key == v) return s;
    i = (i + 1) & mask;
  }
}

/* Double this traversal's table and rehash the live entries. The collector
 * reclaims earlier tables once this traversal no longer references them. */
static void pl_grow(void) {
  size_t ncap = pl_cap * 2;
  pl_slot *ntab = (pl_slot *)GC_MALLOC(ncap * sizeof(pl_slot));
  pl_slot *otab = pl_tab; size_t ocap = pl_cap;
  pl_tab = ntab; pl_cap = ncap;
  size_t mask = ncap - 1;
  size_t occupied = 0;
  int track_outer = pl_current == &pl_outer && ncap <= PL_RETAIN_SLOTS;
  for (size_t i = 0; i < ocap; i++) {
    if (otab[i].gen != pl_gen) continue;
    size_t j = pl_hash(otab[i].key) & mask;
    while (ntab[j].gen == pl_gen) j = (j + 1) & mask;
    ntab[j] = otab[i];
    if (track_outer) pl_outer_used[occupied++] = (uint16_t)j;
  }
  /* The static initial table stays rooted after growing into a heap table. */
  if (otab == pl_outer_tab) memset(otab, 0, sizeof(pl_outer_tab));
}

/* Pass 1: find every node that is reachable from itself, and label it. */
static void pl_scan(val v, enum print_policy policy) {
  if (!pl_labelable(v)) return;
  if (tag_of(v) == TAG_PAIR) {
    /* Iterate the spine, exactly as the printer does, so a long list costs no C stack.
     * Cars recurse; their depth is the datum's nesting, not its length. */
    val cur = v; intptr_t pushed = 0;
    while (tag_of(cur) == TAG_PAIR) {
      pl_slot *s = pl_find(cur, 1);
      s->count++;
      if (policy == PRINT_SHARED && s->count == 2 && s->label < 0) {
        s->label = pl_next_label++; pl_any = 1;
      }
      if (s->onpath) {                          /* back edge: this node closes a cycle */
        if (s->label < 0) { s->label = pl_next_label++; pl_any = 1; }
        break;
      }
      if (s->printed) break;                    /* already fully explored (see below) */
      s->onpath = 1; pushed++;
      pl_scan(as_ptr(cur)[0], policy);
      cur = as_ptr(cur)[1];
    }
    if (tag_of(cur) != TAG_PAIR && cur != NIL_V) pl_scan(cur, policy);
    /* Unwind EXACTLY the nodes this invocation pushed -- the first `pushed` of the spine
     * starting at v -- and no others.  Clearing "while the node is still on the path"
     * instead is wrong, and subtly: a car that points back at an ancestor re-enters
     * pl_scan on a node the OUTER walk owns, and that nested call would clear the outer
     * walk's marks on its way out.  The outer walk then unwinds nothing, leaving a later
     * spine node marked on-path forever -- so the next node to reach it looks like a back
     * edge and gets a label it should not have.  A spurious `#0=` on acyclic data, from a
     * shape as ordinary as a cycle through a car plus sharing further down the list.
     *
     * `printed` doubles as the "fully explored" mark during the scan; it is only read by
     * the print pass, which runs after, and reusing it keeps the slot to four fields. */
    for (val c = v; pushed > 0; c = as_ptr(c)[1], pushed--) {
      pl_slot *s = pl_find(c, 0);
      if (s) { s->onpath = 0; s->printed = 1; }
    }
  } else {
    pl_slot *s = pl_find(v, 1);
    s->count++;
    if (policy == PRINT_SHARED && s->count == 2 && s->label < 0) {
      s->label = pl_next_label++; pl_any = 1;
    }
    if (s->onpath) {
      if (s->label < 0) { s->label = pl_next_label++; pl_any = 1; }
      return;
    }
    if (s->printed) return;
    s->onpath = 1;
    intptr_t len = (intptr_t)as_ptr(v)[1];
    for (intptr_t i = 0; i < len; i++) pl_scan(as_ptr(v)[i + 2], policy);
    s = pl_find(v, 0);                  /* re-find: a nested scan may have grown the table */
    if (s) { s->onpath = 0; s->printed = 1; }
  }
}

/* Between the two passes: `printed` was the scan's "explored" mark, so clear it before the
 * print pass gives it its real meaning.  Only labelled nodes matter, and there are few. */
static void pl_reset_printed(void) {
  for (size_t i = 0; i < pl_cap; i++)
    if (pl_tab[i].gen == pl_gen) pl_tab[i].printed = 0;
}

static void print_node(sink *out, val v, int display);

static void print_val(sink *out, val v, int display, enum print_policy policy, val port) {
  /* Atomic output dominates compiler assembly; keep its allocation-free path. */
  if (!pl_labelable(v) &&
      !(is_record(v) && as_ptr(as_ptr(v)[1])[2] != FALSE_V)) {
    print_node(out, v, display);
    return;
  }
  intptr_t previous_depth = rt_print_depth;
  print_context *ctx;
  if (!pl_current) {
    ctx = &pl_outer;
    if (!ctx->tab) {
      ctx->tab = pl_outer_tab;
      ctx->cap = PL_STATIC_SLOTS;
      ctx->gen = 1;
    }
  } else {
    ctx = (print_context *)GC_MALLOC(sizeof(print_context));
    ctx->cap = PL_STATIC_SLOTS;
    ctx->gen = 1;
  }
  ctx->previous = pl_current;
  ctx->writer_mark = rt_active_writer;
  ctx->out = out; ctx->port = port; ctx->display = display; ctx->policy = policy;
  pl_current = ctx;
  rt_print_depth++;
  if (policy != PRINT_SIMPLE && pl_labelable(v)) {
    if (!ctx->tab) ctx->tab = (pl_slot *)GC_MALLOC(ctx->cap * sizeof(pl_slot));
    pl_scan(v, policy);
    if (pl_any) pl_reset_printed();
  }
  print_node(out, v, display);
  rt_print_restore(previous_depth);
}

val rt_custom_write_recur(val token, val child) {
  writer_context *w = writer_context_arg(token);
  print_val(w->out, child, w->display, w->policy, w->port);
  return UNSPEC_V;
}

/* The wrapper for native destinations uses the normal Scheme port descriptor
 * supplied at registration, but its handle is a checked callback token. */
static val writer_borrowed_port(val prototype, val token) {
  intptr_t n = rec_len(prototype);
  val *copy = (val *)GC_MALLOC((size_t)(n + 3) * sizeof(val));
  memcpy(copy, as_ptr(prototype), (size_t)(n + 3) * sizeof(val));
  copy[3] = token;
  return tag_ptr(copy, TAG_EXT);
}

static void print_custom_record(sink *out, val object, int display) {
  val *td = as_ptr(as_ptr(object)[1]);
  for (writer_context *w = rt_active_writer; w; w = w->previous) {
    if (w->object == object) {
      val name = td[1];
      sink_puts(out, "#<cycle ");
      sink_write(out, str_bytes(name), (size_t)str_len(name));
      sink_putc(out, '>');
      return;
    }
  }
  writer_context *w = (writer_context *)GC_MALLOC(sizeof(writer_context));
  w->header = HDR_WRITER_CONTEXT;
  w->active = 1; w->out = out; w->object = object;
  w->display = display; w->policy = pl_current->policy;
  w->previous = rt_active_writer;
  val token = tag_ptr((val *)w, TAG_EXT);
  val port = pl_current->port;
  if (port == FALSE_V || is_writer_context(as_ptr(port)[3]))
    port = writer_borrowed_port(td[4], token);
  w->port = port;
  rt_active_writer = w;
  const char *mode = display ? "display" :
      w->policy == PRINT_SIMPLE ? "write-simple" :
      w->policy == PRINT_SHARED ? "write-shared" : "write";
  rt_apply_writer_t apply = (rt_apply_writer_t)(intptr_t)td[3];
  apply(td[2], object, port, rt_intern(mode), token);
  writer_context_retire(w);
}

static void print_node(sink *out, val v, int display) {
  /* A labelled node prints `#N=` at its first occurrence and `#N#` at every later one.
   * Gated on pl_any, so a datum with no cycle does not pay a lookup per node. */
  if (pl_labelable(v) && pl_current && pl_any) {
    pl_slot *s = pl_find(v, 0);
    if (s && s->label >= 0) {
      if (s->printed) { sink_printf(out, "#%d#", s->label); return; }
      s->printed = 1;
      sink_printf(out, "#%d=", s->label);
    }
  }
  switch (tag_of(v)) {
    case TAG_FIXNUM: sink_printf(out, "%ld", (long)UNFIX(v)); break;
    case TAG_BOOL:
      if (is_char(v)) {                                  /* char shares tag 001 */
        intptr_t cp = CHAR_CP(v);
        unsigned char buf[4];
        int n = utf8_encode(cp, buf);
        /* WRITE NAMES EVERY R7RS CHARACTER AND HEX-ESCAPES THE REST (change:
         * host-runtime-corrections, issue #94).  Only `space` and `newline` were named, so
         * every other control character was written as `#\` plus its RAW BYTE: `#\<BEL>`
         * rang the terminal, `#\<ESC>` could start an escape sequence, and `#\<NUL>` put a
         * literal zero byte in the stream -- enough to make ordinary text tooling classify
         * a transcript as binary and show nothing at all.  R7RS 6.13.3 asks only that write
         * round-trip, which the raw byte technically did; this is the legibility and safety
         * half, and it is why the change owns a user-visible output move.
         *
         * The names are R7RS 6.6's, in the R7RS spelling even where the reader also accepts
         * an alias (`escape`, not `altmode`/`esc`), so output stays portable.  The reader's
         * table is `rd-char-name` in src/prelude.scm and cannot be shared with this one --
         * that is in-language, this is C -- so a round-trip test is what holds the two
         * together (design D6).
         *
         * `display` is untouched: it writes the raw character in every case, which
         * write-char and the port procedures depend on. */
        if (display) { sink_write(out, buf, (size_t)n); break; }
        switch (cp) {
          case 0x00: sink_puts(out, "#\\null");      break;
          case 0x07: sink_puts(out, "#\\alarm");     break;
          case 0x08: sink_puts(out, "#\\backspace"); break;
          case 0x09: sink_puts(out, "#\\tab");       break;
          case 0x0a: sink_puts(out, "#\\newline");   break;
          case 0x0d: sink_puts(out, "#\\return");    break;
          case 0x1b: sink_puts(out, "#\\escape");    break;
          case 0x20: sink_puts(out, "#\\space");     break;
          case 0x7f: sink_puts(out, "#\\delete");    break;
          default:
            /* Any other non-graphic codepoint -- the C0 controls, and the C1 block, which
             * is equally unprintable -- as `#\xHH`, the one spelling that makes an
             * arbitrary control character legible AND readable (the reader accepts it since
             * change: r7rs-lexical-conformance).  Everything else prints literally, so a
             * letter, a digit, and `#\λ` are unaffected. */
            if (cp < 0x20 || (cp >= 0x80 && cp <= 0x9f)) sink_printf(out, "#\\x%lx", (unsigned long)cp);
            else { sink_puts(out, "#\\"); sink_write(out, buf, (size_t)n); }
            break;
        }
      } else if (is_unspec(v)) {                /* unspecified value shares tag 001 */
        /* Non-readable, like #<procedure>: there is no reader syntax, so `write` cannot
         * round-trip it and `display` has nothing rawer to show.  Both modes print the
         * same text.  The REPL suppresses the ECHO of this value (src/emit.cpp), but an
         * explicit (write (if #f #f)) still lands here and prints. */
        sink_puts(out, "#<unspecified>");
      } else if (is_eof(v)) {                   /* eof object shares tag 001 */
        /* Non-readable, like #<unspecified>: no reader syntax, so write cannot
         * round-trip it and display has nothing rawer to show.  Printing it must be
         * safe -- a program that displays whatever read-char returned lands here at
         * end of input -- so it gets an arm rather than falling into the boolean
         * arm below, which would print it as "#t". */
        sink_puts(out, "#<eof>");
      } else {
        sink_puts(out, v == FALSE_V ? "#f" : "#t");   /* not a literal: chosen above */
      }
      break;
    case TAG_NIL:    sink_puts(out, "()"); break;
    case TAG_PAIR: {
      sink_putc(out, '(');
      val cur = v; int first = 1;
      while (tag_of(cur) == TAG_PAIR) {
        /* A LABELLED SPINE NODE IS DELEGATED, and this is what makes a cyclic LIST
         * terminate (issue #90).  The spine is walked iteratively -- so a long list costs
         * no C stack -- which means the label check at print_node's entry is never reached
         * for the nodes this loop steps to.  Without the check here, the label on the head
         * of a cycle was emitted once and then the loop walked the ring forever:
         * `#0=(1 2 1 2 1 2 ...`.  Only a cycle target carries a label, so delegating on one
         * is exactly the point where the list closes back on itself, and it renders as the
         * improper tail it actually is: `#0=(1 2 . #0#)`. */
        if (!first) {
          if (pl_any) {
            pl_slot *s = pl_find(cur, 0);
            if (s && s->label >= 0) {
              sink_puts(out, " . ");
              print_node(out, cur, display);
              cur = NIL_V;                      /* tail already printed */
              break;
            }
          }
          sink_putc(out, ' ');
        }
        first = 0;
        print_node(out, as_ptr(cur)[0], display);
        cur = as_ptr(cur)[1];
      }
      if (cur != NIL_V) { sink_puts(out, " . "); print_node(out, cur, display); }
      sink_putc(out, ')');
      break;
    }
    case TAG_CLOSURE: sink_puts(out, "#<procedure>"); break;
    case TAG_BOX:     sink_puts(out, "#<box>"); break;
    case TAG_SYMBOL: {
      const char *nm = sym_name(v);
      if (display || !sym_needs_bars(nm)) { sink_puts(out, nm); break; }
      sink_putc(out, '|');
      for (const char *p = nm; *p; p++) {
        if (*p == '|' || *p == '\\') sink_putc(out, '\\');   /* the two the reader unescapes */
        sink_putc(out, *p);
      }
      sink_putc(out, '|');
      break;
    }
    case TAG_EXT:
      switch (ext_hdr(v)) {
        case HDR_STRING:
          if (display) {
            sink_write(out, str_bytes(v), (size_t)str_len(v));
          } else {
            /* write style ESCAPES (change: emit-dump-stages).  R7RS requires written
             * output to read back as the same datum, and this arm used to emit the raw
             * bytes inside quotes -- so `(write "a\"b")` produced "a"b", which no reader
             * can read.  It also made the stage dump (which prints IL forms in write
             * style) invalid data whenever a string constant held a quote or backslash.
             * Escapes are the ones this project's own reader understands
             * (src/prelude.scm's read-from-string: \" \\ \n \t \r), so a dump round-trips
             * through either reader.  Iterating bytes is safe for UTF-8: continuation
             * bytes are all >= 0x80 and pass through verbatim. */
            const char *b = str_bytes(v);
            intptr_t n = str_len(v);
            sink_putc(out, '"');
            for (intptr_t i = 0; i < n; i++) {
              unsigned char c = (unsigned char)b[i];
              switch (c) {
                case '"':  sink_puts(out, "\\\""); break;
                case '\\': sink_puts(out, "\\\\"); break;
                case '\n': sink_puts(out, "\\n");  break;
                case '\t': sink_puts(out, "\\t");  break;
                case '\r': sink_puts(out, "\\r");  break;
                default:   sink_putc(out, (int)c); break;
              }
            }
            sink_putc(out, '"');
          }
          break;
        case HDR_VECTOR: {
          intptr_t len = (intptr_t)as_ptr(v)[1];
          sink_puts(out, "#(");
          for (intptr_t i = 0; i < len; i++) {
            if (i) sink_putc(out, ' ');
            print_node(out, as_ptr(v)[i + 2], display);
          }
          sink_putc(out, ')');
          break;
        }
        case HDR_BYTEVECTOR: {
          intptr_t len = (intptr_t)as_ptr(v)[1];
          unsigned char *bytes = (unsigned char *)as_ptr(v)[2];
          sink_puts(out, "#u8(");
          for (intptr_t i = 0; i < len; i++) {
            if (i) sink_putc(out, ' ');
            sink_printf(out, "%d", bytes[i]);
          }
          sink_putc(out, ')');
          break;
        }
        case HDR_ERROR: {
          val msg = as_ptr(v)[1];
          sink_puts(out, "#<error ");
          sink_write(out, str_bytes(msg), (size_t)str_len(msg));
          sink_putc(out, '>');
          break;
        }
        case HDR_HASHTABLE: {
          val spine = as_ptr(v)[1];             /* #(count buckets _) */
          intptr_t count = UNFIX(as_ptr(spine)[2]);  /* vector elem 0 = count */
          sink_printf(out, "#<hash-table %ld>", (long)count);
          break;
        }
        case HDR_RECORD: {
          if (as_ptr(as_ptr(v)[1])[2] != FALSE_V) {
            print_custom_record(out, v, display);
            break;
          }
          val td = as_ptr(v)[1], nm = as_ptr(td)[1];  /* descriptor -> name string */
          sink_puts(out, "#<record ");
          sink_write(out, str_bytes(nm), (size_t)str_len(nm));
          sink_putc(out, '>');
          break;
        }
        case HDR_RECORD_TYPE: {
          val nm = as_ptr(v)[1];
          sink_puts(out, "#<record-type ");
          sink_write(out, str_bytes(nm), (size_t)str_len(nm));
          sink_putc(out, '>');
          break;
        }
        case HDR_MV:  sink_puts(out, "#<values>"); break;   /* stray bundle: print safely */
        case HDR_FLONUM: {                          /* inexact real, always with a '.' */
          char buf[40]; int n = flonum_format(flo_val(v), buf);
          sink_write(out, buf, (size_t)n);
          break;
        }
        default: sink_printf(out, "#<ext:%ld>", (long)ext_hdr(v));
      }
      break;
    default:          sink_printf(out, "#<unknown:%ld>", (long)v);
  }
}

/* write-style value printer (quoted strings, `#\`-prefixed chars): the standalone
 * entry uses this to print a program's final value. */
void rt_write(val v) { print_val(sink_stdout(), v, /*display=*/0, PRINT_ORDINARY, FALSE_V); }

/* --- entry: exit code = ran/failed, stdout = value (design R1) ----------
 * The standalone AOT/JIT executables use this main.  The persistent REPL host
 * provides its own main and drives scheme code itself, so it compiles the
 * runtime with -DRT_NO_MAIN to omit this (and the scheme_entry it expects).
 *
 * -DRT_FILTER_MAIN builds a *filter* main that runs the program purely for its
 * effects and suppresses the final-value print -- EVERY final value, not just the
 * unspecified one, which is what still distinguishes it from the default main below.
 * A text filter (e.g. the self-hosted `schemec`, whose entry is `(display
 * (compile-source-string (read-all-stdin)))`) does its own output via `display`;
 * printing the entry's value afterward would corrupt the output stream. */
/* --- the Scheme stack (change: fix-arity-stack-and-scheme-time, design D2/D3) ----
 * Scheme code runs on a thread whose stack this runtime maps itself: 1024 MB by
 * default, or EMIT_STACK_SIZE megabytes.  The mapping is reserved, not committed --
 * pages are touched only as the stack grows -- so a small program's footprint is
 * unchanged.  A non-tail frame is ~64 bytes, so the default holds ~16M frames where
 * the 8 MB main-thread default held ~130K (issue #216).  Both the standalone main
 * below and the emit host (src/emit.cpp) enter Scheme through rt_run_on_big_stack,
 * so the depth a program reaches under `emit run` is the depth its executable
 * reaches.
 *
 * The lowest page of the mapping is a PROT_NONE guard.  A fault there (or in the
 * page just below the mapping, for a frame that steps over the guard) is stack
 * exhaustion: the handler, running on its own alternate signal stack, writes a
 * diagnostic, flushes stdout so output the program already wrote survives, and
 * exits 1 -- the status of an uncaught runtime trap.  It does not longjmp into the
 * trap path: exhaustion often happens inside the allocator, and unwinding out of it
 * would leave libgc's lock held.  Any other fault is handed back to the handler
 * that was installed before, so a real crash still crashes. */
#define RT_STACK_DEFAULT_MB 1024
#define RT_STACK_MAX_MB     (1 << 20)          /* 1 TB: keeps size arithmetic in range */

static char *rt_stack_low;                     /* lowest byte of the mapping */
static size_t rt_stack_guard;                  /* bytes of PROT_NONE at rt_stack_low */
static char rt_stack_msg[160];
static size_t rt_stack_msg_len;
static struct sigaction rt_prev_segv, rt_prev_bus;

static void rt_stack_fault(int sig, siginfo_t *info, void *ctx) {
  (void)ctx;
  char *addr = (char *)info->si_addr;
  if (rt_stack_low && addr >= rt_stack_low - rt_stack_guard &&
      addr < rt_stack_low + rt_stack_guard) {
    ssize_t ignored = write(2, rt_stack_msg, rt_stack_msg_len);
    (void)ignored;
    fflush(stdout);
    _exit(1);
  }
  /* Not ours: restore the previous action and return, so the faulting instruction
   * re-executes under it (libgc's handler, or the default crash). */
  sigaction(sig, sig == SIGBUS ? &rt_prev_bus : &rt_prev_segv, NULL);
}

/* EMIT_STACK_SIZE: a positive decimal number of megabytes.  Anything else is reported
 * and exits 2 before any Scheme code runs. */
static size_t rt_stack_megabytes(void) {
  const char *s = getenv("EMIT_STACK_SIZE");
  if (!s) return RT_STACK_DEFAULT_MB;
  size_t mb = 0;
  const char *p = s;
  if (!*p) goto bad;
  for (; *p; p++) {
    if (*p < '0' || *p > '9') goto bad;
    mb = mb * 10 + (size_t)(*p - '0');
    if (mb > RT_STACK_MAX_MB) goto bad;
  }
  if (mb == 0) goto bad;
  return mb;
bad:
  fprintf(stderr, "emit: invalid EMIT_STACK_SIZE '%s': expected a positive number of megabytes"
                  " (at most %d)\n", s, RT_STACK_MAX_MB);
  exit(2);
}

typedef struct {
  int (*body)(int, char **);
  int argc;
  char **argv;
  int status;
} rt_stack_job;

static void *rt_stack_thread(void *arg) {
  rt_stack_job *job = (rt_stack_job *)arg;
  struct GC_stack_base sb;
  GC_get_stack_base(&sb);
  GC_register_my_thread(&sb);
  /* The alternate stack is plain malloc memory: the handler never allocates, and the
   * collector need not scan it. */
  size_t alt_size = SIGSTKSZ > 65536 ? (size_t)SIGSTKSZ : 65536;
  stack_t alt = {0};
  alt.ss_sp = malloc(alt_size);
  alt.ss_size = alt_size;
  if (alt.ss_sp && sigaltstack(&alt, NULL) == 0) {
    struct sigaction sa;
    memset(&sa, 0, sizeof sa);
    sa.sa_sigaction = rt_stack_fault;
    sa.sa_flags = SA_SIGINFO | SA_ONSTACK;
    sigemptyset(&sa.sa_mask);
    sigaction(SIGSEGV, &sa, &rt_prev_segv);
    sigaction(SIGBUS, &sa, &rt_prev_bus);
  }
  job->status = job->body(job->argc, job->argv);
  GC_unregister_my_thread();
  return NULL;
}

int rt_run_on_big_stack(int (*body)(int, char **), int argc, char **argv) {
  GC_INIT();
  size_t mb = rt_stack_megabytes();
  size_t size = mb << 20;
  long page = sysconf(_SC_PAGESIZE);
  rt_stack_guard = page > 0 ? (size_t)page : 4096;
  rt_stack_job job = {body, argc, argv, 1};
  int flags = MAP_PRIVATE | MAP_ANON;
#ifdef MAP_NORESERVE
  flags |= MAP_NORESERVE;
#endif
  void *mem = mmap(NULL, size, PROT_READ | PROT_WRITE, flags, -1, 0);
  pthread_attr_t attr;
  pthread_t th;
  if (mem != MAP_FAILED && mprotect(mem, rt_stack_guard, PROT_NONE) == 0 &&
      pthread_attr_init(&attr) == 0) {
    rt_stack_low = (char *)mem;
    snprintf(rt_stack_msg, sizeof rt_stack_msg,
             "emit: stack overflow (stack size %zu MB; set EMIT_STACK_SIZE to raise it)\n", mb);
    rt_stack_msg_len = strlen(rt_stack_msg);
    GC_allow_register_threads();
    int ok = pthread_attr_setstack(&attr, mem, size) == 0 &&
             pthread_create(&th, &attr, rt_stack_thread, &job) == 0;
    pthread_attr_destroy(&attr);
    if (ok) {
      pthread_join(th, NULL);
      return job.status;
    }
    rt_stack_low = NULL;
    munmap(mem, size);
  } else if (mem != MAP_FAILED) {
    munmap(mem, size);
  }
  fprintf(stderr, "emit: could not reserve a %zu MB stack; running on the default stack"
                  " (lower EMIT_STACK_SIZE to avoid this)\n", mb);
  return body(argc, argv);
}

#ifndef RT_NO_MAIN
extern val scheme_entry(void);

static int rt_main(int argc, char **argv) {
  GC_INIT();
  rt_set_command_line(argc, (const char *const *)argv);
  jmp_buf jb;
  rt_trap = &jb;
  if (_setjmp(jb) != 0) {
    rt_guard_reset();
    rt_trap = NULL;
    /* This main is a host like any other: it caught the error, so it reports it, once,
     * with the formatter `emit run` uses (design D6).  Program output first, so the
     * report follows what the program had written by the time it failed. */
    fflush(stdout);
    rt_report_uncaught(stderr);
    return 1;
  }
#ifdef RT_FILTER_MAIN
  scheme_entry();          /* run for effect; the program handles its own I/O */
#else
  val result = scheme_entry();
  /* Suppress THE unspecified value -- no written form, no newline -- so a program
   * ending in output delivers exactly its own bytes (change: emit-cli-front-door,
   * design D4).  This is the REPL's echo-suppression rule stated for programs, and
   * emit run's in-process path carries the identical guard, so a delivered
   * executable and the development path stay byte-identical on stdout (design D5).
   * A reporting policy, not a property of the value: an explicit (write (if #f #f))
   * goes through print_val and still renders #<unspecified>.  #f and () are
   * legitimate final values and still print. */
  if (!is_unspec(result)) {
    rt_write(result);
    printf("\n");
  }
#endif
  rt_trap = NULL;
  return 0;
}

/* Scheme runs on the large stack (rt_run_on_big_stack above), never on this thread's. */
int main(int argc, char **argv) { return rt_run_on_big_stack(rt_main, argc, argv); }
#endif
