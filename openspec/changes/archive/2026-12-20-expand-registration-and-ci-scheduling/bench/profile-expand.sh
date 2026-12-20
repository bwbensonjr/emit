#!/usr/bin/env bash
# profile-expand.sh SRC_ROOT FIXTURE OUTPREFIX -- source-profile frontend-expand-forms under Chez,
# counting the list elements assq/assoc/memq/memp/member walk during the program's own expansion.
# Writes OUTPREFIX.steps (the largest expansion's counts) and OUTPREFIX.counts (count, file,
# line).  Run from the checkout root, with an absolute FIXTURE path; uses build/ersc/chez-cache.
set -euo pipefail
root="$(cd "$1" && pwd)"; fx="$2"; out="$3"
repo="$PWD"
script="$(mktemp -t prof).ss"
trap 'rm -f "$script"' EXIT
{
  echo '(import (chezscheme))'
  cat <<'SCM'
(define scan-on #f)
(define scan-steps (make-eq-hashtable))
(define (scan-count! name l r)
  (when scan-on
    (hashtable-update! scan-steps name
      (lambda (v) (+ v (- (length l) (if (pair? r) (- (length r) 1) 0)))) 0)))
(define assq (let ([p #%assq]) (lambda (k l) (let ([r (p k l)]) (scan-count! 'assq l (and r (memq r l))) r))))
(define assoc (let ([p #%assoc]) (lambda (k l) (let ([r (p k l)]) (scan-count! 'assoc l (and r (memq r l))) r))))
(define memq (let ([p #%memq]) (lambda (k l) (let ([r (p k l)]) (scan-count! 'memq l r) r))))
(define member (let ([p #%member]) (lambda (k l) (let ([r (p k l)]) (scan-count! 'member l r) r))))
(define memp (let ([p #%memp]) (lambda (f l) (let ([r (p f l)]) (scan-count! 'memp l r) r))))
(compile-profile 'source)
SCM
  sed -e '1,/^(import (chezscheme))/{/^(import (chezscheme))/d;}' -e '$d' "$root/src/compile.ss"
  cat <<'SCM'
(compile-profile #f)
(define best-steps #f)
(set! frontend-expand-forms
  (let ([f frontend-expand-forms])
    (lambda args
      (hashtable-clear! scan-steps)
      (set! scan-on #t)
      (let ([r (apply f args)])
        (set! scan-on #f)
        (let ([total (apply + (vector->list (hashtable-values scan-steps)))])
          (when (or (not best-steps) (> total (car best-steps)))
            (let-values ([(ks vs) (hashtable-entries scan-steps)])
              (set! best-steps (cons total (map cons (vector->list ks) (vector->list vs)))))))
        r))))
(profile-clear)
(main (command-line-arguments))
(with-output-to-file (string-append (getenv "PROF_OUT") ".steps") (lambda () (write best-steps) (newline)) 'replace)
(with-output-to-file (string-append (getenv "PROF_OUT") ".counts")
  (lambda ()
    (for-each (lambda (e) (apply printf "~a ~a ~a\n" (list (car e) (cadr e) (list-ref e 4))))
      (filter (lambda (e) (and (string? (cadr e)) (> (car e) 0) (list-ref e 4))) (profile-dump-list #t))))
  'replace)
SCM
} > "$script"
cd "$root"
PROF_OUT="$out" EMIT_CACHE="$repo/build/ersc/chez-cache" chez --libdirs src --script "$script" \
  "$fx" --manifest "$repo/emit-libs.scm" -L "$repo/lib" -o "$out.exe" > "$out.log" 2>&1
echo "profile-expand: $fx -> $out.steps $out.counts" >&2
