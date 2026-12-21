# Spec Delta

## REMOVED Requirements

### Requirement: The input-completeness probe agrees with the reader about comments and quoted identifiers

**Reason**: The probe existed because the reader could not wait for more input, so a host reading a
stream needed a second scanner to decide whether the text so far held a whole form. That scanner
rescanned its whole buffer after every line, which made a long form quadratic to enter (#282). The
reader now asks the standard input port for more input when it reaches the end of its buffer, so
the REPL reads each form with the reader itself, and no second scanner, divergent by design or
otherwise, remains to agree with it. The multi-line entry this requirement protected is now
specified in `interactive-repl`, "The prompt reads each form with the reader from standard input".

**Migration**: Compiler mode 2 is removed. A host that drove it to frame forms from its own line
buffer instead asks the compiler to read the next form from the standard input port, which
returns the form's source text for the host's existing per-form processing. `emit repl` was the
only host using mode 2.
