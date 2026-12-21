/* File sources: the runtime half of streaming file input ports (change:
 * repl-memory-and-streaming-file-ports, design D4 to D8 and D12; task 3.2).
 *
 * Driven from C over files in the directory named by argv[1]:
 *   - a small regular file comes back whole, as a string or a bytevector, holding no
 *     descriptor;
 *   - text whose 64 KiB chunk boundaries fall inside 2-, 3- and 4-byte characters, at every
 *     split position, refills into views that hold only whole characters and end equal to
 *     the whole text, as rt_make_string sees it;
 *   - binary mode over bytes that are not valid UTF-8 refills into bytevector views equal
 *     to the file, and drops count bytes;
 *   - a named pipe delivers a short read before its writer closes, in both modes, and end
 *     of input closes the descriptor;
 *   - abandoned buffers are closed by their finalizer when open runs out of descriptors;
 *   - a buffer keeps no codepoint index while it has held only ASCII, and the index the
 *     first multi-byte character builds, ASCII prefix included, finds every character, as
 *     does the index rebuilt after a drop.
 * Narration on stdout; an assertion failure aborts. */
#define RT_NO_MAIN
#include "../src/runtime/runtime.c"
#include <assert.h>
#include <sys/resource.h>

static const char *dir;
static char path_buf[4096];

static const char *path_of(const char *name) {
  snprintf(path_buf, sizeof path_buf, "%s/%s", dir, name);
  return path_buf;
}

static void write_file(const char *name, const char *bytes, intptr_t n) {
  FILE *f = fopen(path_of(name), "wb");
  assert(f);
  assert(fwrite(bytes, 1, (size_t)n, f) == (size_t)n);
  fclose(f);
}

static val open_source(const char *name, int binary) {
  return rt_file_source_open(rt_make_string(path_of(name), (intptr_t)strlen(path_of(name))),
                             binary ? TRUE_V : FALSE_V);
}

static int fd_open(int fd) { return fcntl(fd, F_GETFD) != -1; }

/* Refill a text source to its end, checking each view holds whole characters, and answer
 * the last view. */
static val drain_text(val ref, int *refills) {
  val last = FALSE_V, v;
  *refills = 0;
  while ((v = rt_input_refill(ref)) != FALSE_V) {
    assert(is_string(v));
    const unsigned char *u = (const unsigned char *)str_bytes(v);
    assert(utf8_whole_prefix(u, 0, str_len(v)) == str_len(v));
    assert(str_cplen(v) == utf8_count(u, str_len(v)));
    last = v;
    ++*refills;
  }
  return last;
}

static void check_split_characters(void) {
  const char *chars[] = {"\xc3\xa9", "\xe2\x82\xac", "\xf0\x9f\x98\x80"};
  int cases = 0;
  for (int w = 2; w <= 4; w++) {
    for (int j = 1; j < w; j++) {
      /* The character starts j bytes before the first chunk boundary, and again before
       * the second, so both refills split it after j of its w bytes. */
      intptr_t n = 2 * INBUF_CHUNK + 1000;
      char *text = (char *)malloc((size_t)n);
      memset(text, 'a', (size_t)n);
      for (intptr_t i = 99; i < n; i += 100) text[i] = '\n';
      memcpy(text + INBUF_CHUNK - j, chars[w - 2], (size_t)w);
      memcpy(text + 2 * INBUF_CHUNK - j, chars[w - 2], (size_t)w);
      write_file("split.txt", text, n);
      val ref = open_source("split.txt", 0);
      assert(tag_of(ref) == TAG_FIXNUM && ref != FALSE_V);
      int refills;
      val last = drain_text(ref, &refills);
      val whole = rt_make_string(text, n);
      assert(refills >= 3);
      assert(str_len(last) == n && memcmp(str_bytes(last), text, (size_t)n) == 0);
      assert(str_cplen(last) == str_cplen(whole));
      for (intptr_t k = INBUF_CHUNK - 8; k < INBUF_CHUNK + 8; k++)
        assert(rt_string_ref(last, FIX(k)) == rt_string_ref(whole, FIX(k)));
      assert(((inbuf *)(uintptr_t)ref)->fd == -1);   /* end of input closed it */
      free(text);
      cases++;
    }
  }
  printf("file source: %d chunk splits inside 2-, 3- and 4-byte characters read whole characters\n",
         cases);
}

static void check_drop(void) {
  intptr_t n = 3 * INBUF_CHUNK;
  char *text = (char *)malloc((size_t)n);
  for (intptr_t i = 0; i < n; i++) text[i] = (char)('a' + i % 26);
  memcpy(text + 1000, "\xe2\x82\xac", 3);
  write_file("drop.txt", text, n);
  val ref = open_source("drop.txt", 0);
  val v1 = rt_input_refill(ref);
  intptr_t len1 = str_cplen(v1);
  val rest = rt_input_drop(ref, FIX(2000));
  assert(str_cplen(rest) == len1 - 2000);
  assert(rt_string_ref(rest, FIX(0)) == rt_string_ref(v1, FIX(2000)));
  val v2 = rt_input_refill(ref);
  assert(str_cplen(v2) > str_cplen(rest));
  assert(str_cplen(v1) == len1);   /* the older view is unchanged */
  rt_input_close(ref);
  assert(((inbuf *)(uintptr_t)ref)->fd == -1);
  assert(rt_input_refill(ref) == FALSE_V);
  free(text);
  printf("file source: dropping a consumed prefix keeps the rest; close ends input\n");
}

/* The codepoint index of a buffer that held only ASCII at first (task 5.5): no index while
 * it is ASCII, then one built at the first multi-byte character whose every breadcrumb,
 * across the ASCII prefix and the ASCII runs between characters, finds the character
 * rt_make_string's own index finds. */
static void check_index(void) {
  const char *chars[] = {"\xc3\xa9", "\xe2\x82\xac", "\xf0\x9f\x98\x80"};
  intptr_t n = 3 * INBUF_CHUNK;
  char *text = (char *)malloc((size_t)n);
  intptr_t at = 0;
  memset(text, 'b', (size_t)INBUF_CHUNK + 37);   /* the first chunk is all ASCII */
  at = INBUF_CHUNK + 37;
  for (int i = 0; at + 64 < n; i++) {
    int w = 2 + i % 3;
    memcpy(text + at, chars[w - 2], (size_t)w);
    at += w;
    intptr_t run = (i * 7) % 61;                  /* ASCII runs of 0 to 60 bytes */
    memset(text + at, 'a' + i % 26, (size_t)run);
    at += run;
  }
  n = at;
  write_file("index.txt", text, n);
  val ref = open_source("index.txt", 0);
  inbuf *b = (inbuf *)(uintptr_t)ref;
  val v1 = rt_input_refill(ref);
  assert(str_len(v1) == str_cplen(v1) && as_ptr(v1)[4] == (val)NULL && b->idx == NULL);
  int refills;
  val last = drain_text(ref, &refills);
  val whole = rt_make_string(text, n);
  assert(str_cplen(last) == str_cplen(whole) && b->idx != NULL);
  intptr_t cps = str_cplen(whole);
  for (intptr_t k = 0; k < cps; k++) {
    assert(rt_string_ref(last, FIX(k)) == rt_string_ref(whole, FIX(k)));
    assert(inbuf_offset(b, k) == cpidx_offset(whole, k));
  }
  /* A drop at an odd codepoint rebuilds the index over the rest. */
  intptr_t cut = cps / 3 + 5;
  val rest = rt_input_drop(ref, FIX(cut));
  for (intptr_t k = 0; k < cps - cut; k++)
    assert(rt_string_ref(rest, FIX(k)) == rt_string_ref(whole, FIX(k + cut)));
  free(text);
  printf("file source: the codepoint index starts at the first multi-byte character and finds "
         "all %ld characters\n", (long)cps);
}

static void check_binary(void) {
  intptr_t n = 200000;
  unsigned char *bytes = (unsigned char *)malloc((size_t)n);
  uint32_t x = 289;
  for (intptr_t i = 0; i < n; i++) {
    x = x * 1103515245u + 12345u;
    bytes[i] = (unsigned char)(x >> 16);
  }
  bytes[INBUF_CHUNK - 1] = 0xF0;   /* a lead byte at the chunk boundary: never carried */
  write_file("bytes.bin", (const char *)bytes, n);
  val ref = open_source("bytes.bin", 1);
  val v, last = FALSE_V;
  int refills = 0;
  while ((v = rt_input_refill(ref)) != FALSE_V) {
    assert(is_bytevector(v));
    if (refills == 0) assert(bv_len(v) == INBUF_CHUNK);
    last = v;
    refills++;
  }
  assert(bv_len(last) == n && memcmp(bv_bytes(last), bytes, (size_t)n) == 0);
  val rest = rt_input_drop(ref, FIX(5));
  assert(bv_len(rest) == n - 5 && bv_bytes(rest)[0] == bytes[5]);

  write_file("small.bin", (const char *)bytes, 1000);
  val whole = open_source("small.bin", 1);
  assert(is_bytevector(whole) && bv_len(whole) == 1000);
  assert(memcmp(bv_bytes(whole), bytes, 1000) == 0);
  free(bytes);
  printf("file source: %d binary refills over %ld bytes that are not UTF-8; a small file reads whole\n",
         refills, (long)n);
}

static void check_small_text(void) {
  write_file("small.txt", "caf\xc3\xa9\n", 6);
  int probe = open("/dev/null", O_RDONLY);
  close(probe);
  val s = open_source("small.txt", 0);
  assert(is_string(s) && str_len(s) == 6 && str_cplen(s) == 5);
  int after = open("/dev/null", O_RDONLY);
  assert(after == probe);   /* no descriptor left behind */
  close(after);
  write_file("empty.txt", "", 0);
  val e = open_source("empty.txt", 0);
  assert(is_string(e) && str_len(e) == 0);
  assert(rt_file_source_open(rt_make_string("/no/such/file", 13), FALSE_V) == FALSE_V);
  printf("file source: a small regular file reads whole and holds no descriptor\n");
}

/* A writer process for the named pipe: sends FIRST, waits for a byte on SYNC, sends
 * SECOND and exits, closing the pipe. */
static void check_fifo(int binary) {
  const char *fifo = path_of(binary ? "pipe-b" : "pipe-t");
  char fifo_path[4096];
  snprintf(fifo_path, sizeof fifo_path, "%s", fifo);
  unlink(fifo_path);
  assert(mkfifo(fifo_path, 0600) == 0);
  int sync[2];
  assert(pipe(sync) == 0);
  pid_t pid = fork();
  if (pid == 0) {
    close(sync[1]);
    int w = open(fifo_path, O_WRONLY);
    if (w < 0) _exit(2);
    if (write(w, "a\n", 2) != 2) _exit(3);
    char c;
    if (read(sync[0], &c, 1) != 1) _exit(4);
    if (write(w, "b\n", 2) != 2) _exit(5);
    close(w);
    _exit(0);
  }
  close(sync[0]);
  val ref = rt_file_source_open(rt_make_string(fifo_path, (intptr_t)strlen(fifo_path)),
                                binary ? TRUE_V : FALSE_V);
  assert(tag_of(ref) == TAG_FIXNUM && ref != FALSE_V);
  inbuf *b = (inbuf *)(uintptr_t)ref;
  int fd = b->fd;
  val v = rt_input_refill(ref);          /* returns the short read: the writer still waits */
  intptr_t len = binary ? bv_len(v) : str_len(v);
  assert(len == 2);
  assert(rt_input_ready(ref) == FALSE_V); /* nothing more until the writer sends it */
  assert(write(sync[1], "x", 1) == 1);
  v = rt_input_refill(ref);
  len = binary ? bv_len(v) : str_len(v);
  assert(len == 4);
  assert(rt_input_refill(ref) == FALSE_V);
  assert(b->fd == -1 && !fd_open(fd));
  int status;
  waitpid(pid, &status, 0);
  assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
  close(sync[1]);
  unlink(fifo_path);
  printf("file source: a named pipe delivers a short read before its writer closes (%s)\n",
         binary ? "binary" : "text");
}

/* Abandon many streaming buffers under a low descriptor limit.  Without the finalizer
 * and the collect-and-retry in open, the 65th would fail. */
static void open_and_abandon(int count) {
  for (int i = 0; i < count; i++) {
    val ref = open_source("drop.txt", 0);
    assert(ref != FALSE_V);
    assert(rt_input_refill(ref) != FALSE_V);
  }
}
static void check_finalizer(void) {
  struct rlimit old, low;
  assert(getrlimit(RLIMIT_NOFILE, &old) == 0);
  low = old;
  low.rlim_cur = 64;
  assert(setrlimit(RLIMIT_NOFILE, &low) == 0);
  open_and_abandon(2000);
  assert(setrlimit(RLIMIT_NOFILE, &old) == 0);
  printf("file source: 2000 abandoned streaming buffers under a limit of 64 descriptors\n");
}

int main(int argc, char **argv) {
  GC_INIT();
  assert(argc == 2);
  dir = argv[1];
  check_small_text();
  check_split_characters();
  check_drop();
  check_index();
  check_binary();
  check_fifo(0);
  check_fifo(1);
  check_finalizer();
  return 0;
}
