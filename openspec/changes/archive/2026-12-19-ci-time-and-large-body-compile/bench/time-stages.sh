#!/usr/bin/env bash
# time-stages.sh [COMPILER_SOURCE_ROOT] -- ARGS...
# Run the Chez-hosted driver with each frontend pass wrapped in a timer, without editing
# the compiler.  The pipeline runs every pass inside one let* and prints its dumps only at
# the end, so stage announcements cannot be timed; this copies src/compile.ss, drops its
# final (main ...) call, rebinds each pass to a timed wrapper, then calls main.  Each pass
# call prints "pass NAME SECONDS" on stderr; libraries compiled during the run print too,
# so use a warm EMIT_CACHE.  Run from a checkout root: the driver includes src/... paths.
set -euo pipefail
root="${1:-.}"; shift
[ "${1:-}" = -- ] && shift
script="$(mktemp -t time-stages).ss"
trap 'rm -f "$script"' EXIT
sed '$d' "$root/src/compile.ss" > "$script"
cat >> "$script" <<'SCM'
(define-syntax time-pass!
  (syntax-rules ()
    [(_ name)
     (set! name
       (let ([f name])
         (lambda args
           (let* ([t0 (current-time 'time-monotonic)]
                  [r (apply f args)]
                  [t1 (current-time 'time-monotonic)]
                  [d (time-difference t1 t0)])
             (fprintf (current-error-port) "pass ~a ~,3f\n" 'name
                      (+ (time-second d) (/ (time-nanosecond d) 1e9)))
             r))))]))
(time-pass! collect-toplevel)
(time-pass! frontend-expand-forms)
(time-pass! parse-program)
(time-pass! rename-program)
(time-pass! recognize-let)
(time-pass! convert-assignments)
(time-pass! simplify)
(time-pass! convert-closures)
(time-pass! lower-program)
(time-pass! emit-program)
(main (command-line-arguments))
SCM
cd "$root"
exec chez --libdirs src --script "$script" "$@"
