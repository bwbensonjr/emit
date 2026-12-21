# Closing comments

Drafts for the issues this change fixes, to post when its pull request merges. The pull request
body carries `Fixes #282` and `Fixes #283`.

## #282

Fixed in 0.24.0 (change `reader-input-on-demand`, `docs/PERFORMANCE.md` P39).

The prompt no longer re-scans its buffer after every line. The reader now asks for more input
when it reaches the end of its text, and the standard input port supplies it a line at a time, so
`emit repl` reads each form once with the reader itself (compiler mode 31). The
input-completeness probe, its per-line copy of the buffer, and the host's byte-offset conversion
are gone.

macOS arm64 (Apple M3), LLVM 23.1.4, median of 3 wall-clock runs including startup, a piped
`begin` of one-line definitions:

| lines in the form | piped, 0.23.3 | piped, 0.24.0 | through `load`, 0.24.0 |
|---:|---:|---:|---:|
| 1,000 | 1.36 s | 0.60 s | 0.61 s |
| 2,000 | 4.06 s | 1.05 s | 1.09 s |
| 4,000 | 14.35 s | 2.34 s | 2.38 s |

Doubling the form now roughly doubles the time (2.2x, against 3.5x before), and piping costs what
`load` does. The same 4,000-line form with a non-ASCII comment before it went from 23.56 s to
2.35 s. The reader's own speed over the compiler's source is unchanged (15.3 ms -> 15.2 ms).

## #283

Fixed in 0.24.0 (change `reader-input-on-demand`).

Standard input is now read a line at a time as it is asked for, and the prompt stops reading at
the end of each form, so code run at the prompt reads the input after its form:

```
$ printf '(read-line)\nhello world\n(+ 1 2)\n(+ 3 4)\n' | build/emit repl 2>/dev/null
"hello world"
3
7
```

When only whitespace or a comment follows a form on its line, that rest of the line goes with
the form, so `(read-line) ; ask for a name` followed by `Ada` returns `"Ada"`. The prompt is
printed only while the REPL waits for a form. The same on-demand port serves `emit run` and
`emit build` executables, so an interactive program gets each line as it is typed.

One detail found while fixing it: `emit repl` holds two instances of the standard library, the
compiler's and the session's, each with its own stdin port. The prompt reads through the
session's port, which the host fetches at startup, so the prompt and the code share one cursor.
