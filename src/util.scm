;;; util.scm -- generic helpers shared across passes, flattened out of util.ss
;;; (change: self-hosting-completion).  Bare top-level `define`s, no `(library ...)`
;;; wrapper, so the source concatenates with no Chez assembler.

;; order-preserving set ops (lists as sets)
(define (union a b)
  (let loop ([b b] [acc (reverse a)])
    (cond
      [(null? b) (reverse acc)]
      [(memq (car b) acc) (loop (cdr b) acc)]
      [else (loop (cdr b) (cons (car b) acc))])))
(define (union* ls) (fold-left union '() ls))
(define (diff a b) (filter (lambda (x) (not (memq x b))) a))
(define (mem? x s) (and (memq x s) #t))

;; ---- list indexes ----
;; A table kept beside a list that grows at the front, answering what a search of the list
;; would (issue #270; change: repl-incremental-session-index, design D2).  The list stays
;; the state of record.  The index remembers the list it was built from, and when asked
;; about a list:
;;   - the same list: the table answers as it is;
;;   - a list that reaches the remembered one by walking from its front: only the new front
;;     is added;
;;   - any other list -- one restored after a failed form, filtered, or replaced: the table
;;     is rebuilt from it.
;; So a caller never updates the table itself; it changes the list and asks again.  KIND
;; is `member` (each element maps to #t), `first` (each key of an association list maps to
;; its first entry, the pair `assq` finds) or `cdr` (each value of an association list maps
;; to #t).
(define (make-list-index kind) (vector kind #f #f))

;; How many times an index was rebuilt rather than extended; read only by the units test.
(define *list-index-rebuilds* 0)

;; Add ITEMS, oldest first, so that a newer `first` entry overwrites an older one.
(define (list-index-add! kind table items)
  (cond
    [(eq? kind 'first) (for-each (lambda (p) (hash-table-set! table (car p) p)) items)]
    [(eq? kind 'cdr) (for-each (lambda (p) (hash-table-set! table (cdr p) #t)) items)]
    [else (for-each (lambda (x) (hash-table-set! table x #t)) items)]))

;; The elements of LST in front of HEAD, oldest first, or #f when HEAD is not a tail of LST.
(define (list-index-front lst head)
  (let loop ([l lst] [acc '()])
    (cond [(eq? l head) acc] [(pair? l) (loop (cdr l) (cons (car l) acc))] [else #f])))

(define (list-index-table index lst)
  (let ([kind (vector-ref index 0)]
        [head (vector-ref index 1)]
        [table (vector-ref index 2)])
    (cond
      [(and table (eq? head lst)) table]
      [(and table (list-index-front lst head)) =>
                                               (lambda (front)
                                                 (list-index-add! kind table front)
                                                 (vector-set! index 1 lst)
                                                 table)]
      [else (when table (set! *list-index-rebuilds* (+ *list-index-rebuilds* 1)))
            (let ([fresh (make-eq-hash-table)])
              (list-index-add! kind fresh (reverse lst))
              (vector-set! index 1 lst)
              (vector-set! index 2 fresh)
              fresh)])))

;; LST with each of ITEMS that INDEX says is absent consed onto its front, in order.  An
;; item already present leaves LST as it is, so a list that gains nothing keeps its identity.
(define (list-index-cons-new lst items index)
  (let loop ([items items] [lst lst])
    (cond
      [(null? items) lst]
      [(hash-table-ref/default (list-index-table index lst) (car items) #f)
        (loop (cdr items) lst)]
      [else (loop (cdr items) (cons (car items) lst))])))

;; ---- order-pinned map (issue #11) -----------------------------------------
;; R7RS leaves the ORDER in which `map` applies its procedure unspecified, and the
;; two hosts genuinely differ: Chez applies in back-to-front PAIRS once the list is
;; longer than three -- (map tick '(0 1 2 3 4 5 6 7)) yields (7 8 5 6 3 4 1 2) --
;; while the prelude's `map` is strictly left-to-right.  So any `map` over a
;; SIDE-EFFECTING procedure (one that allocates a temp, emits an instruction, or
;; bumps the gensym counter) produces different output on the Chez-hosted driver
;; than on the shipped self-hosted paths, for any list of more than three elements.
;;
;; That broke the cross-path byte-identity of library units (issue #11: `apply`
;; spills K=8 slots through exactly such a map) and is the mechanism behind the
;; operand-order divergence in issue #6 (a call with more than three arguments has
;; its operands EMITTED, and therefore evaluated, in a different order per host).
;;
;; `map-lr` pins the order to left-to-right on both hosts.  Use it -- never `map` --
;; wherever the procedure has an effect; plain `map` stays fine for pure rewrites.
;; (`for-each` needs no equivalent: R7RS specifies it left-to-right.)
(define (map-lr f xs)
  (let loop ([xs xs] [acc '()])
    (if (null? xs) (reverse acc) (loop (cdr xs) (cons (f (car xs)) acc)))))

;; two-list sibling, for the `(map f as bs)` shape; same guarantee.
(define (map-lr2 f xs ys)
  (let loop ([xs xs] [ys ys] [acc '()])
    (if (or (null? xs) (null? ys))
        (reverse acc)
        (loop (cdr xs) (cdr ys) (cons (f (car xs) (car ys)) acc)))))

;; deterministic gensym: a monotonic counter, reset per compile so output
;; (renamed IL, .ll labels) is stable and readable.
(define counter 0)
(define (reset-counter!) (set! counter 0))
(define (next!) (let ([n counter]) (set! counter (+ n 1)) n))
;; fresh variable, e.g. (fresh-name 'x) => x.7
(define (fresh-name base)
  (string->symbol (string-append (symbol->string base) "." (number->string (next!)))))
;; fresh code label string, e.g. (fresh-label "code") => "code_3"
(define (fresh-label base) (string-append base "_" (number->string (next!))))

;; ---- module-qualified symbol naming (change: module-resolution-scaffold) ----
;; A compilation unit's own emitted symbols -- top-level globals and lifted
;; code-block labels -- are named through `mangle`, a PURE function of the unit's
;; library name and the internal name, with no dependence on compile order or the
;; gensym counter.  For a library named (p1 p2 ... pn) and internal name x it
;; returns "p1.p2.....pn:x" (parts joined by ".", then ":", then the name).
;;
;; The PROGRAM (non-library) unit is the empty-prefix unit `program-unit`; for it
;; `mangle` returns the internal name UNCHANGED, so a library-free program's
;; emitted symbols are byte-identical to before this scaffolding.  Stage 1 passes
;; a real library name to get "scheme.base:map" and the like.
;; the empty-prefix (non-library) unit
(define program-unit '())

;; Does this symbol name a binding in ANOTHER unit -- i.e. has `mangle` already
;; qualified it?  The separator is ":", and a unit's own names never contain one
;; (they are plain names, or REPL generations `x.gN`), so a colon is exactly the
;; "belongs to some other unit" test.  emit.ss's `global-operand` and
;; `label-operand` key on the same encoding; this is the resolver-side reader of it
;; (issue #5, and the immutability argument cross-unit direct calls rest on).
(define (unit-qualified? s)
  (let* ([str (if (symbol? s) (symbol->string s) s)] [n (string-length str)])
    (let loop ([i 0])
      (cond [(= i n) #f] [(char=? (string-ref str i) #\:) #t] [else (loop (+ i 1))]))))

(define (library-name-component->string component)
  (cond
    [(symbol? component) (symbol->string component)]
    [(and (integer? component) (exact? component) (>= component 0))
      (number->string component)]
    [else (error 'library-name
                 "expected an identifier or nonnegative exact integer"
                 component)]))

(define (mangle library-name internal-name)
  (let ([x (if (symbol? internal-name) (symbol->string internal-name) internal-name)])
    (if (null? library-name)
        x ; empty prefix: round-trip unchanged
        (let loop ([parts (cdr library-name)]
                   [acc (library-name-component->string (car library-name))])
          (if (null? parts)
              (string-append acc ":" x)
              (loop (cdr parts)
                    (string-append acc
                                   "."
                                   (library-name-component->string (car parts)))))))))
