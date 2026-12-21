/* The standard input buffer's views (change: reader-input-on-demand, design D3).
 *
 * A controlled line hook feeds the buffer far past its first capacity, mixing ASCII lines
 * with lines of two-, three- and four-byte characters.  Every view is kept, and after the
 * last refill each one must still read exactly its own characters through string-ref and
 * substring, with its own lengths: growth moves the buffer to a new array without
 * touching what an older view points at.  Then it drops a consumed prefix and checks the
 * rest, and checks that read-all-stdin starts at the port's cursor. */
#define RT_NO_MAIN
#include "../src/runtime/runtime.c"
#include <assert.h>

#define LINES 2000
static char lines[LINES][64];
static int next_line;

static const char *fixture_line(intptr_t *len) {
  if (next_line == LINES) return NULL;
  *len = (intptr_t)strlen(lines[next_line]);
  return lines[next_line++];
}

/* The expected text of the first K lines, as codepoints. */
static intptr_t expect_cp[LINES * 64];
static intptr_t expect_len;

static void decode_into_expect(const char *s) {
  const unsigned char *u = (const unsigned char *)s;
  intptr_t i = 0, n = (intptr_t)strlen(s);
  while (i < n) {
    expect_cp[expect_len++] = utf8_decode_at(u, i);
    i += utf8_seq_len(u[i]);
  }
}

int main(void) {
  GC_INIT();
  const char *pieces[] = {"caf\xc3\xa9", "\xe2\x82\xac", "\xf0\x9f\x98\x80", "x"};
  for (int i = 0; i < LINES; i++)
    snprintf(lines[i], sizeof lines[i], "(define line-%d \"%s\")\n", i, pieces[i % 4]);

  rt_set_stdin_line_hook(fixture_line);
  val port = rt_make_record(FALSE_V, rt_cons(FALSE_V, rt_cons(TRUE_V, rt_cons(FALSE_V,
                            rt_cons(FIX(0), rt_cons(FALSE_V, NIL_V))))));
  static val views[LINES];
  static intptr_t view_lens[LINES];
  const char *first_bytes = NULL;
  int moved = 0;
  for (int i = 0; i < LINES; i++) {
    val v = rt_stdin_refill(port);
    assert(v != FALSE_V && is_string(v));
    decode_into_expect(lines[i]);
    views[i] = v;
    view_lens[i] = expect_len;
    assert(str_cplen(v) == expect_len);
    if (!first_bytes) first_bytes = str_bytes(v);
    if (str_bytes(v) != first_bytes) moved = 1;
  }
  assert(rt_stdin_refill(port) == FALSE_V);   /* end of input, and it stays ended */
  assert(rt_stdin_refill(port) == FALSE_V);
  assert(moved);                              /* the buffer outgrew its first array */

  for (int i = 0; i < LINES; i++) {
    val v = views[i];
    assert(str_cplen(v) == view_lens[i]);
    assert(UNFIX(rt_string_length(v)) == view_lens[i]);
    for (intptr_t k = 0; k < view_lens[i]; k += (i < 50 ? 1 : 97))
      assert(CHAR_CP(rt_string_ref(v, FIX(k))) == expect_cp[k]);
    assert(CHAR_CP(rt_string_ref(v, FIX(view_lens[i] - 1))) == '\n');
    /* a substring is a fresh string with the same characters */
    intptr_t a = view_lens[i] / 3, b = view_lens[i];
    val sub = rt_substring(v, FIX(a), FIX(b));
    assert(str_cplen(sub) == b - a);
    assert(CHAR_CP(rt_string_ref(sub, FIX(0))) == expect_cp[a]);
    assert(str_bytes(sub)[str_len(sub)] == '\0');
  }
  printf("stdin buffer: %d views over %ld codepoints, each reads its own text\n", LINES,
         (long)expect_len);

  /* Drop the first half; the rest keeps its characters and the old views are untouched. */
  intptr_t half = expect_len / 2;
  val rest = rt_stdin_drop(FIX(half));
  assert(str_cplen(rest) == expect_len - half);
  for (intptr_t k = 0; k < expect_len - half; k += 89)
    assert(CHAR_CP(rt_string_ref(rest, FIX(k))) == expect_cp[half + k]);
  assert(CHAR_CP(rt_string_ref(views[LINES - 1], FIX(0))) == expect_cp[0]);
  printf("stdin buffer: dropping %ld codepoints leaves %ld, older views unchanged\n",
         (long)half, (long)(expect_len - half));

  /* read-all-stdin starts at the port's cursor: point it 10 characters into the rest. */
  as_ptr(port)[3 + 2] = rest;
  as_ptr(port)[3 + 3] = FIX(10);
  val all = rt_read_all_stdin();
  assert(str_cplen(all) == expect_len - half - 10);
  assert(CHAR_CP(rt_string_ref(all, FIX(0))) == expect_cp[half + 10]);
  assert(UNFIX(as_ptr(port)[3 + 3]) == str_cplen(rest));   /* the port is at its end */
  printf("stdin buffer: read-all-stdin returns the %ld unread codepoints\n",
         (long)str_cplen(all));

  /* Dropping everything leaves an empty buffer, as the REPL does after a form that ends its
   * input's last line: the empty view is a valid string. */
  val none = rt_stdin_drop(FIX(str_cplen(rest)));
  assert(str_cplen(none) == 0 && str_len(none) == 0);
  assert(str_bytes(none)[0] == '\0');
  printf("stdin buffer: dropping all of it leaves an empty view\n");
  return 0;
}
