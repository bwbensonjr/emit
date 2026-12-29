;;; emit.ss (tasks 5.1-5.4) -- lower L-code to textual LLVM IR (opaque ptrs).
;;;
;;; Value = i64 tagged word (matches src/runtime/runtime.c).  Every Scheme
;;; function shares ONE prototype so musttail is legal (LLVM requires matching
;;; caller/callee prototypes):
;;;   fastcc i64 (i64 self, i64 argc, i64 a0 ... i64 a{K-1}, ptr overflow)
;;; The CC is `fastcc`, not `tailcc` (change: fix-high-arity-call-convention):
;;; a non-tail `call tailcc` with a stack-passed argument (which happens once
;;; K+3 > 8 args, i.e. K >= 6, exceed the arm64 argument registers) fails to
;;; preserve the caller's live arguments; `fastcc` preserves them.  Every tail
;;; call here is `musttail` (see finish-call), which `fastcc` still guarantees,
;;; so bounded-stack tail loops are unaffected.
;;; K = max fixed arity in the program.  self is the called closure (arg0), from
;;; which free variables are loaded.  argc is the actual argument count; the
;;; first K args ride in the positional slots (padded with 0 when fewer) and any
;;; excess spills through the overflow vector (null when there is none).  A
;;; fixed-arity callee checks argc == f; a variadic callee (argc >= f) rebuilds
;;; its rest list from the positional excess + overflow.  The top-level
;;; @scheme_entry is ccc (called from C main); its calls are regular, not tail.

;; --- output state (reset per program) ---
(define emit-lines '())
(define call-spill-words 0)
(define (emit! s) (set! emit-lines (cons s emit-lines)))
(define temp-n 0)
(define lbl-n 0)
(define current-bb "entry")
(define (fresh-temp)
  (set! temp-n (+ temp-n 1))
  (string-append "%t" (number->string temp-n)))
(define (fresh-bb base)
  (set! lbl-n (+ lbl-n 1))
  (string-append base (number->string lbl-n)))
(define (start-bb name) (emit! (string-append name ":")) (set! current-bb name))
(define (reset-emit!)
  (set! *emit-owned-globals* '())
  (set! temp-n 0)
  (set! lbl-n 0)
  (set! emit-lines '())
  (set! current-bb "entry")
  (set! *fset* '()))

;; --- private byte-array constants (module-level globals, reset per program) ---
;; Symbol names and string literals both become private constant globals holding
;; their UTF-8 bytes; a symbol adds a per-site interned-symbol slot, a string a static
;; string object around the bytes (design D3).  Globals are accumulated here and
;; prepended to the module by emit-program.
;; list of "@.str.*.N = ..." definition lines
(define sym-globals '())

;; alist: symbol name-string -> "@.str.sym.N"
(define sym-table '())

(define sym-n 0)
(define clo-table '()) ; code label -> its static closure constant (design D4)
(define flo-table '()) ; ir-double text -> its constant flonum object (design D5)
;; string text -> its static immutable string object (change:
;; immutable-literals-and-hot-path-sweep, design D3).  An equal? hash table, made on the
;; first string literal: a unit such as the compiler has thousands of them.
(define str-table #f)
(define slot-table '()) ; symbol name -> its interned-symbol cache slot (design D5)
(define loc-table '()) ; file name -> its private C-string global (design D3)
(define cache-pair-literals? #f)
(define literal-slot-table #f)
(define unit-fixed-calls #f)
(define (reset-symbols!)
  (set! sym-globals '())
  (set! sym-table '())
  (set! loc-table '())
  (set! clo-table '())
  (set! flo-table '())
  (set! str-table #f)
  (set! slot-table '())
  (set! cache-pair-literals? #f)
  (set! literal-slot-table #f)
  (set! unit-fixed-calls #f)
  (set! sym-n 0))
(define (symbol-globals) (concat-strings (reverse sym-globals)))

;; --- C-string escaping, expressed in the self-hostable subset -------------
;; (change: emit-cstring-in-language) No string->utf8/bytevector ops, no radix
;; number->string, no string-upcase, no #x literals -- just string/char access
;; and quotient/remainder, so the emitter can compile itself.  Output is
;; byte-for-byte identical to the previous bytevector-based version.
(define hex-digits "0123456789ABCDEF")
(define (hex2 b) ; byte 0..255 -> two uppercase hex digits
  (string-append (string (string-ref hex-digits (quotient b 16)))
                 (string (string-ref hex-digits (remainder b 16)))))

;; Unicode scalar -> list of its UTF-8 byte values (1..4), via base-64 digit math
;; (192=0xC0, 224=0xE0, 240=0xF0 lead bytes; 128=0x80 continuation).  Reproduces
;; exactly what string->utf8 produced.
(define (utf8-bytes cp)
  (cond
    [(< cp 128) (list cp)]
    [(< cp 2048) (list (+ 192 (quotient cp 64)) (+ 128 (remainder cp 64)))]
    [(< cp 65536) (list (+ 224 (quotient cp 4096))
                        (+ 128 (remainder (quotient cp 64) 64))
                        (+ 128 (remainder cp 64)))]
    [else (list (+ 240 (quotient cp 262144))
                (+ 128 (remainder (quotient cp 4096) 64))
                (+ 128 (remainder (quotient cp 64) 64))
                (+ 128 (remainder cp 64)))]))

(define (byte-escape b) ; one UTF-8 byte -> its c"..." fragment
  (if (and (>= b 32) (<= b 126) (not (= b 34)) (not (= b 92)))
      (string (integer->char b)) ; printable ASCII except " (34) and \ (92)
      (string-append "\\" (hex2 b)))) ; everything else -> \XX

;; escape a name for an LLVM c"..." literal; return (list escaped byte-count),
;; the count including the trailing NUL.  Walk the string by Unicode scalar,
;; encode each to UTF-8 bytes, escape each byte.  Printable ASCII except " and \
;; go through verbatim; everything else (incl. UTF-8 bytes) as \XX.
(define (llvm-cstring name)
  (let ([n (string-length name)])
    (let loop ([i 0] [nbytes 0] [acc '()])
      (if (= i n)
          (list (apply string-append (reverse acc)) (+ nbytes 1))
          (let ([bs (utf8-bytes (char->integer (string-ref name i)))])
            (loop (+ i 1)
                  (+ nbytes (length bs))
                  (append (reverse (map byte-escape bs)) acc)))))))

;; emit a private constant global (prefix + counter) holding s's UTF-8 bytes and
;; a trailing NUL; return (list @global byte-length-without-NUL).
(define (emit-cstring-global prefix s)
  (let* ([esc+len (llvm-cstring s)] ; len includes the trailing NUL
         [esc (car esc+len)]
         [len (cadr esc+len)]
         [g (string-append prefix (number->string sym-n))]
         [def (string-append g
                             " = private unnamed_addr constant ["
                             (number->string len)
                             " x i8] c\""
                             esc
                             "\\00\"\n")])
    (set! sym-n (+ sym-n 1))
    (set! sym-globals (cons def sym-globals))
    (list g (- len 1))))

;; A source file name as a C string, emitted once per module however many forms and
;; procedures name it (change: add-static-error-context, design D3).
(define (location-file-global file)
  (cond
    [(assoc file loc-table) => cdr]
    [else (let ([g (car (emit-cstring-global "@.str.loc." file))])
            (set! loc-table (cons (cons file g) loc-table))
            g)]))

;; A quoted symbol's cache slot (change: remove-hot-path-overheads, design D5): one
;; `i64` per symbol per unit, zero until the first evaluation interns the name and stores
;; the symbol.  Every later evaluation is a load and a test instead of rt_intern's hash
;; of the name.  The intern table is uncollectable and scanned, and the collector never
;; moves an object, so the cached symbol stays valid with no root for the slot -- in JIT
;; memory too.
(define (symbol-slot-global name)
  (cond
    [(assoc name slot-table) => cdr]
    [else (let* ([slot (string-append "@.sym.slot." (number->string sym-n))]
                 [def (string-append slot " = private global i64 0, align 8\n")])
            (set! sym-n (+ sym-n 1))
            (set! sym-globals (cons def sym-globals))
            (set! slot-table (cons (cons name slot) slot-table))
            slot)]))

(define (symbol-global name) ; dedup the name's global, return its @operand
  (cond
    [(assoc name sym-table) => cdr]
    [else (let* ([g+len (emit-cstring-global "@.str.sym." name)] [g (car g+len)])
            (set! sym-table (cons (cons name g) sym-table))
            g)]))

;; --- constants and primitives (must match runtime.c tags) ---
;; THE unspecified value as an inline operand (change: unspecified-value).  A pure
;; operand -- no emission, no call, no temp -- so it needs no `declare`.  MUST match
;; UNSPEC_V in src/runtime/runtime.c: (SUB_UNSPEC << 3) | TAG_BOOL = (2 << 3) | 1 = 17.
;; The one place this literal appears in the emitter; `%unspec` primcalls and
;; `global-set!` both route through here.
(define (encode-const-unspec) "17")

;; A fixnum's tagged word is d<<3, i.e. d*8 -- but computing that product in the
;; COMPILER'S OWN arithmetic overflows once |d| >= 2^57, because the compiler's
;; fixnums are the very 61-bit payload it is encoding for and they wrap silently
;; (rt_mul: no overflow check, no bignums).  Self-hosted, `(number->string (* d 8))`
;; therefore emitted a wrapped literal -- `(display 1152921504606846975)` compiled to
;; the operand -8 and printed -1 -- while the Chez-hosted build, whose bignums make
;; the product exact, got it right.  A silently wrong value AND a dev->ship
;; divergence (GitHub issue #7).
;;
;; So do the multiply in DECIMAL, on the digit string, where nothing can overflow:
;; each step is one digit times 8 plus a carry below 8.  For every literal the old
;; expression already got right this returns the identical string, so emitted IR is
;; unchanged wherever it was correct.
(define (times-8-decimal digits) ; "123" -> "984"
  (let loop ([i (- (string-length digits) 1)] [carry 0] [acc '()])
    (if (< i 0)
        (list->string (if (= carry 0) acc (cons (integer->char (+ 48 carry)) acc)))
        (let ([v (+ (* (- (char->integer (string-ref digits i)) 48) 8) carry)])
          (loop (- i 1)
                (quotient v 10)
                (cons (integer->char (+ 48 (remainder v 10))) acc))))))

;; d -> the decimal text of its tagged word.  The sign is handled on the STRING, so
;; the most negative fixnum never has to be negated (which would itself overflow).
(define (fixnum-word d)
  (let ([s (number->string d)])
    (if (char=? (string-ref s 0) #\-)
        (string-append "-" (times-8-decimal (substring s 1 (string-length s))))
        (times-8-decimal s))))

;; --- flonum literal text (change: numeric-conformance, design D1) -------------
;; The same lesson as fixnum-word above, for inexact literals: text the emitter
;; puts in its output must not be whatever the HOST printer happened to produce.
;; Two defects rode on `(number->string d)` (GitHub issue #24):
;;
;;   1. LLVM rejects a `double` constant carrying neither '.' nor the 0x form, so
;;      `(* 100.0 2.0)` emitted `fmul double 1e+02, 2.0` and the module would not
;;      parse -- self-hosted only, because Chez prints `100.0`.
;;   2. Even where it parsed, the emitted TEXT differed by path: Chez prints
;;      `1e15`/`1.23e-4`/`5e-324|1` where Emit's %g loop prints
;;      `1e+15`/`0.000123`/`5e-324`.  Same value, same digits, different framing --
;;      and IR text that depends on which path compiled it is a fidelity break
;;      whether or not it parses.
;;
;; Both printers produce the SHORTEST ROUND-TRIPPABLE DIGITS (which are unique);
;; only the framing differs.  So we decompose their output into sign + digits +
;; decimal point position -- string operations only, no float arithmetic -- and
;; re-frame it canonically.  Chez also appends `|BITS` to a subnormal
;; (`5e-324|1`), which is stripped as part of the decomposition.
;;
;; Framing rule: emit whichever of the positional and scientific spellings is
;; SHORTER, positional on a tie.  A deterministic function of (digits, point) with
;; no magic threshold, it keeps the literals that actually occur readable
;; (`100.0`, `15.0`, `2.5`) while never spelling out `1e18` as twenty digits, and
;; it minimizes IR size, which is a design concern here.

;; "12" 3 -> "000"   (n zero characters)
(define (zeros n)
  (let loop ([i n] [acc ""]) (if (<= i 0) acc (loop (- i 1) (string-append acc "0")))))

(define (all-zeros? s)
  (let loop ([i 0])
    (cond
      [(>= i (string-length s)) #t]
      [(char=? (string-ref s i) #\0) (loop (+ i 1))]
      [else #f])))

;; index of the first occurrence of char c in s, or -1
(define (str-index s c)
  (let loop ([i 0])
    (cond
      [(>= i (string-length s)) -1]
      [(char=? (string-ref s i) c) i]
      [else (loop (+ i 1))])))

;; "-123" -> -123.  Only ever applied to a printed exponent, so it is small and
;; cannot overflow; kept local so the emitter needs no string->number.
(define (digits->int s)
  (let* ([neg? (char=? (string-ref s 0) #\-)]
         [start (if (or neg? (char=? (string-ref s 0) #\+)) 1 0)])
    (let loop ([i start] [n 0])
      (if (>= i (string-length s))
          (if neg? (- 0 n) n)
          (loop (+ i 1) (+ (* n 10) (- (char->integer (string-ref s i)) 48)))))))

;; A printed flonum -> (SIGN DIGITS POINT), where the value is
;; SIGN 0.DIGITS x 10^POINT, DIGITS has no leading or trailing zero, and DIGITS is
;; "" exactly for zero.  Handles both paths' framing and Chez's `|BITS` suffix.
(define (flonum-parts s0)
  (let* ([bar (str-index s0 #\|)] ; Chez subnormal annotation
         [s1 (if (< bar 0) s0 (substring s0 0 bar))]
         [neg? (char=? (string-ref s1 0) #\-)]
         [sign (if neg? "-" "")]
         [s (if (or neg? (char=? (string-ref s1 0) #\+))
                (substring s1 1 (string-length s1))
                s1)]
         [epos (let ([l (str-index s #\e)]) (if (< l 0) (str-index s #\E) l))]
         [mant (if (< epos 0) s (substring s 0 epos))]
         [ex (if (< epos 0) 0 (digits->int (substring s (+ epos 1) (string-length s))))]
         [dot (str-index mant #\.)]
         [ipart (if (< dot 0) mant (substring mant 0 dot))]
         [fpart (if (< dot 0) "" (substring mant (+ dot 1) (string-length mant)))]
         [raw (string-append ipart fpart)]
         [point (+ (string-length ipart) ex)])
    (if (all-zeros? raw)
        (list sign "" 0)
        ;; strip leading zeros (each one moves the point left), then trailing ones
        (let* ([lead (let loop ([i 0])
                       (if (char=? (string-ref raw i) #\0) (loop (+ i 1)) i))]
               [d1 (substring raw lead (string-length raw))]
               [p (- point lead)]
               [end (let loop ([i (string-length d1)])
                      (if (char=? (string-ref d1 (- i 1)) #\0) (loop (- i 1)) i))])
          (list sign (substring d1 0 end) p)))))

;; digits+point -> "123.45" / "0.00123" / "12300.0" (always exactly one '.')
(define (positional-text digits point)
  (let ([n (string-length digits)])
    (cond
      [(<= point 0) (string-append "0." (zeros (- 0 point)) digits)]
      [(>= point n) (string-append digits (zeros (- point n)) ".0")]
      [else
        (string-append (substring digits 0 point) "." (substring digits point n))])))

;; digits+point -> "1.2345e17" (one digit before the '.', bare '-' exponent)
(define (scientific-text digits point)
  (let ([n (string-length digits)])
    (string-append (substring digits 0 1)
                   "."
                   (if (= n 1) "0" (substring digits 1 n))
                   "e"
                   (number->string (- point 1)))))

;; The canonical decimal for a FINITE flonum: shorter spelling wins, ties to
;; positional.  Always carries a '.', so LLVM never reads it as an integer.
(define (canonical-decimal d)
  (let* ([parts (flonum-parts (number->string d))]
         [sign (car parts)]
         [digits (cadr parts)]
         [point (caddr parts)])
    (if (string=? digits "")
        (string-append sign "0.0")
        (let ([pos (positional-text digits point)] [sci (scientific-text digits point)])
          (string-append sign
                         (if (<= (string-length pos) (string-length sci)) pos sci))))))

;; The non-finite values, classified off the PRINTED text: both paths print
;; +inf.0/-inf.0/+nan.0, so this needs no float comparison (and no primitive that
;; the Chez host, which EVALUATES this file, would not have).
(define (flonum-inf+nan-text s)
  (cond
    [(string=? s "+inf.0") "inf"]
    [(string=? s "-inf.0") "-inf"]
    [(string=? s "+nan.0") "nan"]
    [(string=? s "-nan.0") "nan"]
    [else #f]))

;; d -> the operand text for a `double` position in emitted IR.  A non-finite
;; value has no decimal spelling LLVM accepts, so it emits the hexadecimal
;; bit-pattern form (which is exactly the IEEE-754 bits of the double).
(define (ir-double d)
  (let ([s (number->string d)])
    (cond
      [(string=? s "+inf.0") "0x7FF0000000000000"]
      [(string=? s "-inf.0") "0xFFF0000000000000"]
      [(flonum-inf+nan-text s) "0x7FF8000000000000"] ; the NaNs
      [else (canonical-decimal d)])))

;; A flonum literal as a constant object (change: remove-hot-path-overheads, design D5):
;; `{ HDR_FLONUM, double }`, the layout rt_make_flonum builds on the heap, written once per
;; distinct literal per unit and tagged TAG_EXT (7) at each use.  Evaluating the literal
;; therefore neither parses text nor allocates.  The double is spelled by ir-double, the one
;; canonical, path-independent formatter, so the Chez driver and the self-hosted compiler
;; emit the same bytes.  Nothing writes into an existing flonum (every arithmetic result is
;; a fresh rt_make_flonum), so the object can be `constant`.  It holds no heap pointer, so it
;; needs no GC root.  It replaces a call of rt_flonum_lit, which ran strtod on the decimal
;; text and allocated at every evaluation.  HDR_FLONUM (8) must match src/runtime/runtime.c.
(define (flonum-literal-global d)
  (let ([text (ir-double d)])
    (cond
      [(assoc text flo-table) => cdr]
      [else (let* ([g (string-append "@.flo." (number->string sym-n))]
                   [def (string-append
                          g
                          " = private constant { i64, double } { i64 8, double "
                          text
                          " }, align 8\n")])
              (set! sym-n (+ sym-n 1))
              (set! sym-globals (cons def sym-globals))
              (set! flo-table (cons (cons text g) flo-table))
              g)])))

;; --- static immutable literals (change: immutable-literals-and-hot-path-sweep, design D3) ---
;; A string, a bytevector, and a vector whose elements are all static-encodable become
;; private globals laid out as the runtime lays out the heap object, with HDR_IMMUTABLE
;; (1 << 16, src/runtime/runtime.c) ORed into the header so every store refuses them.  They
;; are 8-byte aligned so the TAG_EXT tag fits, and they hold no heap pointer, so they need
;; no GC root, in JIT memory too.  The one word written later is a non-ASCII string's
;; codepoint index, which the runtime allocates uncollectable for an immutable string
;; (design D4); that string is therefore a writable `global`, and every other static
;; object is `constant`.
(define (immutable-header code) (number->string (+ code 65536)))

;; The tagged value of static object G inside another global's initializer, as a constant
;; expression: G + 7 is G | TAG_EXT because G is 8-aligned.
(define (static-object-const g)
  (string-append "ptrtoint (ptr getelementptr (i8, ptr " g ", i64 7) to i64)"))

;; The tagged value of static object G at a use site.
(define (static-object-operand g)
  (let* ([raw (fresh-temp)] [t (fresh-temp)])
    (emit! (string-append raw " = ptrtoint ptr " g " to i64"))
    (emit! (string-append t " = or i64 " raw ", 7"))
    t))

;; `{ HDR_STRING|HDR_IMMUTABLE, byte-length, cp-length, bytes, index }`, one per distinct
;; text per unit, as R7RS permits for literals.  The bytes keep rt_make_string's
;; trailing NUL.
(define (static-string-global d)
  (or (and str-table (hash-table-ref/default str-table d #f))
      (let* ([g+len (emit-cstring-global "@.str.lit." d)]
             [bytes (car g+len)]
             [blen (cadr g+len)]
             [cplen (string-length d)]
             [g (string-append "@.str.obj." (number->string sym-n))]
             [def (string-append
                    g
                    (if (= blen cplen) " = private constant " " = private global ")
                    "{ i64, i64, i64, ptr, ptr } { i64 "
                    (immutable-header 0)
                    ", i64 "
                    (number->string blen)
                    ", i64 "
                    (number->string cplen)
                    ", ptr "
                    bytes
                    ", ptr null }, align 8\n")])
        (set! sym-n (+ sym-n 1))
        (set! sym-globals (cons def sym-globals))
        (unless str-table (set! str-table (make-hash-table)))
        (hash-table-set! str-table d g)
        g)))

;; The c"..." body of a bytevector's bytes.  An empty one gets one zero byte, as
;; rt_make_bytevector allocates one.
(define (bytevector-cstring d)
  (let ([n (bytevector-length d)])
    (if (= n 0)
        "\\00"
        (let loop ([i (- n 1)] [acc '()])
          (if (< i 0)
              (concat-strings acc)
              (loop (- i 1) (cons (byte-escape (bytevector-u8-ref d i)) acc)))))))

;; `{ HDR_BYTEVECTOR|HDR_IMMUTABLE, length, bytes }`.
(define (static-bytevector-global d)
  (let* ([n (bytevector-length d)]
         [suffix (number->string sym-n)]
         [bytes (string-append "@.bv.bytes." suffix)]
         [g (string-append "@.bv.obj." suffix)]
         [def (string-append bytes
                             " = private unnamed_addr constant ["
                             (number->string (if (= n 0) 1 n))
                             " x i8] c\""
                             (bytevector-cstring d)
                             "\"\n"
                             g
                             " = private constant { i64, i64, ptr } { i64 "
                             (immutable-header 1)
                             ", i64 "
                             (number->string n)
                             ", ptr "
                             bytes
                             " }, align 8\n")])
    (set! sym-n (+ sym-n 1))
    (set! sym-globals (cons def sym-globals))
    g))

;; `{ HDR_VECTOR|HDR_IMMUTABLE, length, e0, ... }`.  The global is named, and published in
;; the static memo, before its elements are encoded, so a cycle back to D refers to it.
(define (static-vector-global d)
  (let ([g (string-append "@.vec.obj." (number->string sym-n))] [n (vector-length d)])
    (set! sym-n (+ sym-n 1))
    (static-memo-put! d g)
    (let* ([elems
             (let loop ([i 0] [acc '()])
               (if (= i n)
                   (reverse acc)
                   (loop (+ i 1)
                         (cons (string-append "i64 "
                                              (static-element-const (vector-ref d i)))
                               acc))))]
           [words (cons (string-append "i64 " (immutable-header 2))
                        (cons (string-append "i64 " (number->string n)) elems))]
           [def (string-append g
                               " = private constant ["
                               (number->string (+ n 2))
                               " x i64] ["
                               (comma-join words)
                               "], align 8\n")])
      (set! sym-globals (cons def sym-globals))
      g)))

;; A static vector's element as an initializer word: an immediate's own word, or a nested
;; static object's tagged constant expression.
(define (static-element-const e)
  (cond
    [(string? e) (static-object-const (static-string-global e))]
    [(or (vector? e) (bytevector? e)) (static-object-const (static-global e))]
    [(and (real? e) (not (exact? e))) (static-object-const (flonum-literal-global e))]
    ;; an immediate: encode-const* returns its word and emits nothing
    [else (encode-const* e)]))

;; A vector's or bytevector's static global, once per object within one outer constant.
(define (static-global d)
  (or (static-memo-ref d)
      (if (vector? d)
          (static-vector-global d)
          (let ([g (static-bytevector-global d)]) (static-memo-put! d g) g))))

;; Per outer constant, like the identity memo below: a static object's global by identity,
;; and each vector's classification, 'static or 'dynamic.
(define *static-memo* #f)
(define *static-class* #f)
(define (static-memo-ref d)
  (and *static-memo* (hash-table-ref/default *static-memo* d #f)))
(define (static-memo-put! d g)
  (unless *static-memo* (set! *static-memo* (make-eq-hash-table)))
  (hash-table-set! *static-memo* d g))
(define (static-class v)
  (and *static-class* (hash-table-ref/default *static-class* v #f)))
(define (static-class-set! v c)
  (unless *static-class* (set! *static-class* (make-eq-hash-table)))
  (hash-table-set! *static-class* v c))

;; Whether vector D is static-encodable: no symbol or pair is reachable from it through
;; vector elements.  Every vector reachable that way is classified at once, so a cycle needs
;; no special case and the work is linear: collect them with the vectors that contain each,
;; mark the ones holding a symbol or a pair (or an already-dynamic vector) dynamic, and
;; spread "dynamic" back to every container.
(define (vector-static? d)
  (unless (static-class d) (classify-vectors! d))
  (eq? (static-class d) 'static))

(define (classify-vectors! root)
  (let ([parents (make-eq-hash-table)] [members '()] [bad '()])
    (hash-table-set! parents root '())
    (let loop ([stack (list root)])
      (unless (null? stack)
        (let ([v (car stack)])
          (set! members (cons v members))
          (let scan ([i 0] [stack (cdr stack)])
            (if (= i (vector-length v))
                (loop stack)
                (let ([e (vector-ref v i)])
                  (cond
                    [(or (symbol? e)
                         (pair? e)
                         (and (vector? e) (eq? (static-class e) 'dynamic)))
                      (set! bad (cons v bad))
                      (scan (+ i 1) stack)]
                    [(and (vector? e) (not (static-class e)))
                      (let ([ps (hash-table-ref/default parents e #f)])
                        (hash-table-set! parents e (cons v (or ps '())))
                        (scan (+ i 1) (if ps stack (cons e stack))))]
                    [else (scan (+ i 1) stack)])))))))
    (for-each (lambda (v) (static-class-set! v 'static)) members)
    (let spread ([work bad])
      (unless (null? work)
        (let ([v (car work)])
          (if (eq? (static-class v) 'dynamic)
              (spread (cdr work))
              (begin
                (static-class-set! v 'dynamic)
                (spread (append (hash-table-ref/default parents v '())
                                (cdr work))))))))))

;; One quoted datum is a graph, not necessarily a tree: datum labels can make an
;; aggregate cyclic or make two edges share the same string/pair/vector/bytevector.
;; The identity memo is reset at each outer constant and is keyed by eq? deliberately --
;; structurally equal but distinct source objects must not be coalesced.  It is an eq hash
;; table, so lowering is linear in the datum's size (change:
;; immutable-literals-and-hot-path-sweep, design D5; docs/PERFORMANCE.md P18): the
;; association list it replaced made one large quoted list quadratic.  Under Chez the three
;; table names come from src/chez-host.ss; Emit's collector does not move objects, so a
;; datum's eq hash is stable for the table's lifetime on both hosts.
;; The table is made on the first heap object, so the many immediate constants cost nothing.
(define *const-memo* #f)
(define (const-memo-ref d)
  (and *const-memo* (hash-table-ref/default *const-memo* d #f)))
(define (const-memo-put! d operand)
  (unless *const-memo* (set! *const-memo* (make-eq-hash-table)))
  (hash-table-set! *const-memo* d operand))

(define (encode-const d)
  (set! *const-memo* #f)
  (set! *static-memo* #f)
  (set! *static-class* #f)
  (if (and cache-pair-literals?
           (or (pair? d)
               (and (vector? d) (not (vector-static? d)) (vector-reaches-pair? d))))
      (encode-cached-pair-graph d)
      (encode-const* d)))

;; A vector can contain a pair through other vectors, including cycles. Pairs
;; already qualify on their own, so a search can stop at the first one it sees.
(define (vector-reaches-pair? root)
  (let ([seen (make-eq-hash-table)])
    (let visit ([d root])
      (cond
        [(pair? d) #t]
        [(or (not (vector? d)) (hash-table-ref/default seen d #f)) #f]
        [else (hash-table-set! seen d #t)
              (let loop ([i 0])
                (and (< i (vector-length d))
                     (or (visit (vector-ref d i)) (loop (+ i 1)))))]))))

;; Repeated emission of one source datum (e.g. ordinary and optional entries)
;; uses the same slot. Distinct literal graphs are never structurally merged.
(define (literal-slot d)
  (unless literal-slot-table
    (set! literal-slot-table (make-eq-hash-table))
    (set! sym-globals (cons "declare ptr @rt_literal_cache_new(i64)\n" sym-globals)))
  (or
    (hash-table-ref/default literal-slot-table d #f)
    (let ([slot (string-append "@.emit.litcache." (number->string sym-n))])
      (set! sym-n (+ sym-n 1))
      (set! sym-globals
        (cons
          (string-append
            slot
            " = private global ptr null, section \"__DATA,__emit_literal,zerofill\", align 8\n")
          sym-globals))
      (hash-table-set! literal-slot-table d slot)
      slot)))

(define (encode-cached-pair-graph d)
  (let* ([slot (literal-slot d)]
         [cell (fresh-temp)]
         [empty (fresh-temp)]
         [from current-bb]
         [miss (fresh-bb "literal.init")]
         [ready (fresh-bb "literal.ready")])
    (emit! (string-append cell " = load ptr, ptr " slot))
    (emit! (string-append empty " = icmp eq ptr " cell ", null"))
    (emit! (string-append "br i1 " empty ", label %" miss ", label %" ready))
    (start-bb miss)
    (let* ([value (encode-const* d)] [new-cell (fresh-temp)] [built current-bb])
      (emit!
        (string-append new-cell " = call ptr @rt_literal_cache_new(i64 " value ")"))
      (emit! (string-append "store ptr " new-cell ", ptr " slot))
      (emit! (string-append "br label %" ready))
      (start-bb ready)
      (let* ([root (fresh-temp)] [value (fresh-temp)])
        (emit! (string-append root
                              " = phi ptr [ "
                              cell
                              ", %"
                              from
                              " ], [ "
                              new-cell
                              ", %"
                              built
                              " ]"))
        (emit! (string-append value " = load i64, ptr " root))
        value))))

;; Immediates encode inline to an operand with no emission.  Heap constants are
;; memoized by object identity; recursive aggregates publish their allocation
;; before their edges are encoded, which gives a back edge an existing operand.
(define (encode-const* d)
  (let ([prior (and (or (pair? d)
                        (or (string? d)
                            (or (vector? d)
                                (or (bytevector? d) (and (real? d) (not (exact? d)))))))
                    (const-memo-ref d))])
    (if
      prior
      prior
      (cond
        [(and (integer? d) (exact? d)) (fixnum-word d)] ; fixnum: n<<3
        [(eq? d #t) "257"] ; TRUE_V  (subtype BOOL, payload 1)
        [(eq? d #f) "1"] ; FALSE_V (subtype BOOL, payload 0)
        [(null? d) "2"] ; NIL_V
        [(char? d) ; immediate char: (cp<<8)|(SUB_CHAR<<3)|TAG_BOOL
          (number->string (+ (* (char->integer d) 256) 9))]
        ;; Interned on the first evaluation only (symbol-slot-global above).  let*: each
        ;; init bumps a counter, so the order is fixed on every path (issue #11).
        [(symbol? d)
          (let* ([name (symbol->string d)]
                 [g (symbol-global name)]
                 [slot (symbol-slot-global name)]
                 [v (fresh-temp)]
                 [z (fresh-temp)]
                 [from current-bb]
                 [ib (fresh-bb "intern")]
                 [jb (fresh-bb "interned")]
                 [i (fresh-temp)]
                 [t (fresh-temp)])
            (emit! (string-append v " = load i64, ptr " slot))
            (emit! (string-append z " = icmp eq i64 " v ", 0"))
            (emit! (string-append "br i1 " z ", label %" ib ", label %" jb))
            (start-bb ib)
            (emit! (string-append i " = call i64 @rt_intern(ptr " g ")"))
            (emit! (string-append "store i64 " i ", ptr " slot))
            (emit! (string-append "br label %" jb))
            (start-bb jb)
            (emit!
              (string-append t " = phi i64 [ " v ", %" from " ], [ " i ", %" ib " ]"))
            t)]
        ;; A string literal is a static immutable string object, one per distinct text
        ;; per unit (design D3): evaluating it neither copies nor allocates.
        [(string? d) (let ([t (static-object-operand (static-string-global d))])
                       (const-memo-put! d t)
                       t)]
        [(pair? d) ; allocate, publish, fill
          (let ([t (fresh-temp)])
            (emit! (string-append t
                                  " = call i64 @rt_cons(i64 "
                                  (encode-const-unspec)
                                  ", i64 "
                                  (encode-const-unspec)
                                  ")"))
            (const-memo-put! d t)
            (let* ([a (encode-const* (car d))] [sa (fresh-temp)])
              (emit!
                (string-append sa " = call i64 @rt_set_car(i64 " t ", i64 " a ")")))
            (let* ([dd (encode-const* (cdr d))] [sd (fresh-temp)])
              (emit!
                (string-append sd " = call i64 @rt_set_cdr(i64 " t ", i64 " dd ")")))
            t)]
        ;; A vector whose elements are all static-encodable, and every bytevector, is a
        ;; static immutable object (design D3).  A vector that reaches a symbol or a pair
        ;; through its elements is built at run time, ALLOCATE-THEN-FILL like a pair:
        ;; rt_make_vector, published in the memo so a cycle back to it finds the operand,
        ;; one rt_vector_set per element, then rt_freeze, which makes it immutable only once
        ;; it is filled.  The fill value is never observable: every slot is assigned
        ;; before the vector escapes.
        [(vector? d)
          (if (vector-static? d)
              (let ([t (static-object-operand (static-global d))])
                (const-memo-put! d t)
                t)
              (let ([t (fresh-temp)] [n (vector-length d)])
                (emit! (string-append t
                                      " = call i64 @rt_make_vector(i64 "
                                      (fixnum-word n)
                                      ", i64 "
                                      (encode-const-unspec)
                                      ")"))
                (const-memo-put! d t)
                (let loop ([i 0])
                  (if (>= i n)
                      (let ([f (fresh-temp)])
                        (emit! (string-append f " = call i64 @rt_freeze(i64 " t ")"))
                        t)
                      (let ([e (encode-const* (vector-ref d i))] [s (fresh-temp)])
                        (emit! (string-append s
                                              " = call i64 @rt_vector_set(i64 "
                                              t
                                              ", i64 "
                                              (fixnum-word i)
                                              ", i64 "
                                              e
                                              ")"))
                        (loop (+ i 1)))))))]
        [(bytevector? d)
          (let ([t (static-object-operand (static-global d))]) (const-memo-put! d t) t)]
        ;; inexact real (flonum) literal (change: inexact-numbers): emit its canonical
        ;; decimal as a C string constant and rebuild the flonum at runtime with
        ;; A constant flonum object (flonum-literal-global above), tagged TAG_EXT.  Placed
        ;; after the exact/char/symbol/string/pair clauses; an integral flonum (3.0)
        ;; reaches here because it fails clause 1's exact? test.
        [(and (real? d) (not (exact? d)))
          (let ([t (static-object-operand (flonum-literal-global d))])
            (const-memo-put! d t)
            t)]
        [else (error 'emit "bad const" d)]))))

(define prim-table
  '((%+ "rt_add") (%- "rt_sub") (%* "rt_mul") (%/ "rt_div") (%quotient "rt_quotient")
    (%remainder "rt_remainder") (%modulo "rt_modulo") (%= "rt_num_eq") (%< "rt_lt")
    (%flonum? "rt_flonum_p") (%number? "rt_number_p") (%real? "rt_real_p")
    (%inexact? "rt_inexact_p") (%exact->inexact "rt_exact_to_inexact")
    (%inexact->exact "rt_inexact_to_exact") (%string->flonum "rt_string_to_flonum")
    (%flonum->string "rt_flonum_to_string")
    ;; classification, rounding, and libm (change: numeric-conformance).  All
    ;; permanently-internal: the prelude and (scheme inexact) wrap them, so none is
    ;; integrable and none of these names is in scope for a user program.
    (%finite? "rt_finite_p") (%nan? "rt_nan_p") (%flo-floor "rt_flo_floor")
    (%flo-ceiling "rt_flo_ceiling") (%flo-truncate "rt_flo_truncate")
    (%flo-round "rt_flo_round") (%sqrt "rt_sqrt") (%exp "rt_exp") (%log "rt_log")
    (%sin "rt_sin") (%cos "rt_cos") (%tan "rt_tan") (%asin "rt_asin") (%acos "rt_acos")
    (%atan "rt_atan") (%atan2 "rt_atan2") (%pow "rt_pow") (%write-char "rt_write_char")
    (%cons "rt_cons") (%car "rt_car") (%cdr "rt_cdr") (%set-car! "rt_set_car")
    (%set-cdr! "rt_set_cdr") (%null? "rt_null_p") (%pair? "rt_pair_p") (%eq? "rt_eq_p")
    (%procedure? "rt_procedure_p") (%eqv? "rt_eqv_p") (%equal? "rt_equal")
    (%not "rt_not") (box "rt_box") (unbox "rt_unbox") (set-box! "rt_set_box")
    (%char->integer "rt_char_to_integer") (%integer->char "rt_integer_to_char")
    (%string-length "rt_string_length") (%string-ref "rt_string_ref")
    (%substring "rt_substring") (%string->symbol "rt_string_to_symbol")
    (%string=? "rt_string_eq") (%string-append "rt_string_append")
    (%string-append-list "rt_string_append_list") (%mutable? "rt_mutable_p")
    (%symbol->string "rt_symbol_to_string") (%list->string "rt_list_to_string")
    (%make-string "rt_make_string_fill") (%make-string-1 "rt_make_string_1")
    (%make-vector-1 "rt_make_vector_1") (%make-bytevector-1 "rt_make_bytevector_1")
    (%string-copy-from "rt_string_copy_from") (%string-set! "rt_string_set")
    (%string-copy "rt_string_copy") (%make-vector "rt_make_vector")
    (%vector-ref "rt_vector_ref") (%vector-set! "rt_vector_set")
    (%vector-length "rt_vector_length") (%vector? "rt_vector_p")
    (%make-bytevector "rt_make_bytevector") (%bytevector-u8-ref "rt_bytevector_u8_ref")
    (%bytevector-u8-set! "rt_bytevector_u8_set")
    (%bytevector-length "rt_bytevector_length") (%bytevector? "rt_bytevector_p")
    (%hash "rt_hash") (%eq-hash "rt_eq_hash") (%make-hash-table "rt_make_hash_table")
    (%hash-table? "rt_hash_table_p") (%hash-table-spine "rt_hash_table_spine")
    (%make-record-type "rt_make_record_type") (%make-record "rt_make_record")
    (%custom-write-recur "rt_custom_write_recur") (%record-ref "rt_record_ref")
    (%record-set! "rt_record_set") (%record-of-type? "rt_record_of_type_p")
    (%record? "rt_record_p") (%list->mv "rt_list_to_mv") (%mv? "rt_mv_p")
    (%mv->list "rt_mv_to_list") (%symbol? "rt_symbol_p") (%string? "rt_string_p")
    (%char? "rt_char_p") (%boolean? "rt_boolean_p") (%integer? "rt_integer_p")
    (%exact? "rt_exact_p") (%read-all-stdin "rt_read_all_stdin") (%display "rt_display")
    ;; change: reader-input-on-demand -- the standard input port's on-demand buffer
    (%stdin-refill "rt_stdin_refill") (%stdin-drop "rt_stdin_drop")
    (%stdin-ready? "rt_stdin_ready")
    ;; change: repl-memory-and-streaming-file-ports -- file sources over the same buffer
    (%file-source-open "rt_file_source_open") (%input-refill "rt_input_refill")
    (%input-drop "rt_input_drop") (%input-ready? "rt_input_ready")
    (%input-close "rt_input_close") (%write "rt_write_val") (%newline "rt_newline")
    (%write-simple "rt_write_simple_val") (%write-shared "rt_write_shared_val")
    ;; change: scheme-io-library -- eof object, file/handle edge prims, and the
    ;; port-directed forms of the output procedures (the same printer, with `out`
    ;; taken from the port instead of hardwired to stdout).
    (%eof-object "rt_eof_object") (%eof-object? "rt_eof_object_p")
    (%read-file "rt_read_file") (%read-file-bytes "rt_read_file_bytes")
    (%write-file-bytes "rt_write_file_bytes") (%string->utf8 "rt_string_to_utf8")
    (%utf8->string "rt_utf8_to_string")
    (%port-open-output-file "rt_port_open_output_file")
    (%port-open-output-string "rt_port_open_output_string")
    (%port-output-storage "rt_port_output_storage")
    (%port-get-output-string "rt_port_get_output_string") (%port-flush "rt_port_flush")
    (%port-close "rt_port_close") (%set-current-output! "rt_set_current_output")
    (%write-string "rt_write_string") (%display-port "rt_port_display")
    (%write-port "rt_port_write") (%write-simple-port "rt_port_write_simple")
    (%write-shared-port "rt_port_write_shared") (%newline-port "rt_port_newline")
    (%write-char-port "rt_port_write_char") (%write-string-port "rt_port_write_string")
    (%write-string-from "rt_port_write_string_from")
    (%write-string-range "rt_port_write_string_range") (%no-prelude? "rt_no_prelude_p")
    ;; change: retention-output-and-jit-fixes -- a binary output file port's bytes go
    ;; to its runtime file sink (design D3, issue #290).
    (%port-write-u8 "rt_port_write_u8") (%port-write-bytes "rt_port_write_bytes")
    (%command-line "rt_command_line") (%platform-features "rt_platform_features")
    (%get-environment-variable "rt_get_environment_variable")
    (%get-environment-variables "rt_get_environment_variables")
    (%current-jiffy "rt_current_jiffy") (%current-second "rt_current_second")
    (%process-exit "rt_process_exit")
    (%process-emergency-exit "rt_process_emergency_exit") (%dump-level "rt_dump_level")
    (%stderr-write "rt_stderr_write") (repl-mode "rt_repl_mode")
    (repl-input "rt_repl_input") (repl-state-ref "rt_repl_state_ref")
    (repl-state-set! "rt_repl_state_set") (%error-abort "rt_error") (%raise "rt_raise")
    ;; change: dynamic-extent -- escape frames back call/cc AND guard (design D4)
    (%make-error-object "rt_make_error_object") (%escape-frame "rt_escape_frame")
    (%escape-to "rt_escape_to") (%escape-live? "rt_escape_live_p")
    (%error-object? "rt_error_object_p")
    (%error-object-message "rt_error_object_message")
    (%error-object-irritants "rt_error_object_irritants")
    ;; change: catchable-errors-with-kinds.  %set-trap-raiser! is NOT here: like
    ;; %run-guarded it needs the module's own @__apply0 pointer, so it is emitted by
    ;; the special case in emit-primcall.
    (%make-error-object/kind "rt_make_error_object_kind")
    (%error-object-kind "rt_error_object_kind") (%trap-object "rt_trap_object")
    (%file-exists? "rt_file_exists_p") (%delete-file "rt_delete_file")
    ;; change: add-filesystem-access -- private raw operations wrapped by the
    ;; ordinary (emit filesystem) library.
    (%filesystem-directory-list "rt_filesystem_directory_list")
    (%filesystem-directory-status "rt_filesystem_directory_status")
    (%filesystem-symlink-status "rt_filesystem_symlink_status")
    (%filesystem-replace-file "rt_filesystem_replace_file")
    ;; change: emit-pkg -- directory creation/removal for (emit filesystem) and
    ;; the spawn/read/wait edges behind the ordinary (emit process) library.
    (%filesystem-create-directory "rt_filesystem_create_directory")
    (%filesystem-delete-directory "rt_filesystem_delete_directory")
    (%process-spawn "rt_process_spawn") (%process-read-all "rt_process_read_all")
    (%process-wait "rt_process_wait") (%random-entropy "rt_random_entropy")
    (%load-request "rt_load_request") (%load-invoke "rt_load_invoke")))

;; --- string helpers ---
;; Through concat-strings (below), so a static vector literal's thousands of words join in
;; linear time; a right fold over string-append recopied the joined tail at every step.
(define (comma-join lst)
  (if (null? lst)
      ""
      (let loop ([xs (cdr lst)] [acc (list (car lst))])
        (if (null? xs)
            (concat-strings (reverse acc))
            (loop (cdr xs) (cons (car xs) (cons ", " acc)))))))
(define (i64s ops) (comma-join (map (lambda (o) (string-append "i64 " o)) ops)))
(define (label-line? l)
  (let ([n (string-length l)]) (and (> n 0) (char=? (string-ref l (- n 1)) #\:))))
;; Joined by halves, not by `(apply string-append ...)`: applied to a list, the
;; variadic `string-append` folds left over binary appends, so each step recopies
;; everything joined so far and a function of n lines costs O(n^2) bytes.  Chez
;; hides that, Emit's own prelude does not -- a symbol-heavy table such as the
;; Unicode category vector made the self-hosted compiler 8x slower than under Chez.
;; Halving copies each byte once per level, O(n log n).  Every list of module text
;; -- lines, function bodies, global definitions, declarations -- goes through
;; concat-strings for the same reason.
(define (concat-strings strs) (join-strings (list->vector strs) 0 (length strs)))
(define (join-strings v lo hi) ; v[lo..hi) concatenated
  (let ([n (- hi lo)])
    (cond
      [(= n 0) ""]
      [(= n 1) (vector-ref v lo)]
      [else (let ([mid (+ lo (quotient n 2))])
              (string-append (join-strings v lo mid) (join-strings v mid hi)))])))
(define (lines->string lines)
  (let ([v (list->vector (map (lambda (l)
                                (if (label-line? l)
                                    (string-append l "\n")
                                    (string-append "  " l "\n")))
                              lines))])
    (join-strings v 0 (vector-length v))))

(define (start-function)
  (set! emit-lines '())
  (set! call-spill-words 0)
  (start-bb "entry"))

(define (function-lines)
  (let ([lines (reverse emit-lines)])
    (lines->string (if (zero? call-spill-words)
                       lines
                       (cons (car lines)
                             (cons (string-append "%callspill = alloca i64, i64 "
                                                  (number->string call-spill-words)
                                                  ", align 8")
                                   (cdr lines)))))))

;; LLVM global operand for a code label (change: module-artifacts-vertical-slice).
;; A program-unit label ("code_N") is a legal unquoted identifier and stays
;; `@code_N` (byte-identical to before modules).  A unit-qualified label carries a
;; ':' (e.g. "mylib:code_N"), illegal unquoted, so it is quoted `@"mylib:code_N"`.
(define (label-has-colon? s)
  (let loop ([i 0] [n (string-length s)])
    (cond [(= i n) #f] [(char=? (string-ref s i) #\:) #t] [else (loop (+ i 1) n)])))
(define (label-operand label)
  (if (label-has-colon? label)
      (string-append "@\"" label "\"")
      (string-append "@" label)))

;; --- expression emission: ev returns an operand; et terminates the block ---
(define (emit-closure-app f args env cp tail? tc?)
  (let* ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)]
         [fop (ev f env cp tc?)]
         [target
           (and unit-fixed-calls
                (match f
                  [(global-ref ,name) (hash-table-ref/default unit-fixed-calls name #f)]
                  [else #f]))])
    (if (and target (= (caddr target) (length aops)))
        (begin
          ;; A library initializer can call this code before the callee's
          ;; definition runs. Only its code-pointer lookup can be skipped.
          (emit! (string-append "call void @rt_check_callable(i64 " fop ")"))
          (emit-direct-app (cadr target) aops tail? tc? fop #f))
        (emit-app fop aops tail? tc?))))

(define (ev e env cp tc?)
  (match e
    [(const ,d) (encode-const d)]
    [(local ,x) (cdr (assq x env))]
    [(free-ref ,i) (load-free cp i)]
    [(global-ref ,s) (let ([t (fresh-temp)])
                       (emit! (string-append t " = load i64, ptr " (global-operand s)))
                       t)]
    [(global-set! ,s ,e) ; store into the slot; value = UNSPECIFIED
      ;; Route the value through rt_root_slot so it survives GC: the JIT'd global slot
      ;; lives in memory libgc does not scan, so a value reachable only through the
      ;; slot would be collected (change: repl-embedded-incremental).  The slot's
      ;; address names the global's own root entry, which the store overwrites, so a
      ;; replaced value can be collected (change: retention-output-and-jit-fixes,
      ;; design D1, issue #291; rt_root rooted every value stored, forever).
      ;; let* (not let): `op` (which emits and allocates temps) MUST evaluate before
      ;; the result temp, so temp numbering is identical under Chez (right-to-left
      ;; let) and the embedded compiler (left-to-right) -- the cross-path unit
      ;; byte-identity guarantee (change: module-artifacts-vertical-slice).
      ;;
      ;; The node's VALUE is the unspecified immediate, not the stored value (change:
      ;; unspecified-value).  This is a mutation, so R7RS leaves its value unspecified --
      ;; and a local `(set! x v)`, which lowers to a set-box! primcall, already yields the
      ;; unspecified value via rt_set_box.  Returning the stored value here made the two
      ;; disagree, and made a top-level `(define f (lambda ...))` echo `#<procedure>` at
      ;; the REPL as though the definition evaluated TO the procedure.  `t` is still bound:
      ;; the rt_root_slot call and the store are unchanged, so temp numbering (and the
      ;; cross-path byte-identity guarantee above) is unaffected -- only the operand a
      ;; consumer sees changes, and in statement position there is no consumer at all.
      (let* ([op (ev e env cp tc?)] [t (fresh-temp)])
        (emit! (string-append t
                              " = call i64 @rt_root_slot(ptr "
                              (global-operand s)
                              ", i64 "
                              op
                              ")"))
        (emit! (string-append "store i64 " t ", ptr " (global-operand s)))
        (encode-const-unspec))]
    [(if ,a ,b ,c) (ev-if a b c env cp tc?)]
    [(seq ,a ,b) (ev a env cp tc?) (ev b env cp tc?)]
    [(let ,binds ,body)
      (let* ([ops (map-lr (lambda (b) (ev (cadr b) env cp tc?)) binds)]
             [env2 (append (map (lambda (b op) (cons (car b) op)) binds ops) env)])
        (ev body env2 cp tc?))]
    ;; The running-form marker (change: add-static-error-context, design D3): its two
    ;; operands are literals the driver wrote, so the file becomes a static string and
    ;; the line an immediate -- no allocation, one call per top-level form.
    ;; The variadic eta's two-argument marker (design D6).  Its only effect is on the
    ;; general entry of the body it begins (emit-code-entry); anywhere else, including
    ;; a body that known-call inlining moved it into, it emits nothing.
    [(primcall %binary-entry . ,args) (encode-const-unspec)]
    [(primcall %form-location (const ,file) (const ,line))
      (emit! (string-append "call void @rt_set_form(ptr "
                            (location-file-global file)
                            ", i64 "
                            (number->string line)
                            ")"))
      (encode-const-unspec)]
    [(primcall ,op . ,args)
      ;; A flonum-evident numeric region is unboxed in native f64 (change:
      ;; flonum-unboxing); otherwise the existing per-op lowering, byte-identical.
      (if (flonum-region-root? op args *fset*)
          (emit-flonum-region e env cp tc?)
          (emit-primcall op (map-lr (lambda (a) (ev a env cp tc?)) args)))]
    [(make-closure ,label ,caps)
      (if (null? caps)
          (emit-static-closure-ref (static-closure-global label '()))
          (emit-make-closure label (map-lr (lambda (c) (ev c env cp tc?)) caps)))]
    [(closure-block ,entries ,body)
      (ev body (emit-closure-block entries env cp tc?) cp tc?)]
    [(apply-app ,f ,args)
      ;; sequence operands then callee explicitly (fix-emit-eval-order): don't
      ;; rely on host argument-evaluation order, so schemec and the Chez-hosted
      ;; compiler emit temps in the same order.  Operands-first matches Chez.
      (let* ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)]
             [fop (ev f env cp tc?)])
        (emit-apply fop aops #f tc?))]
    [(app ,f ,args) (emit-closure-app f args env cp #f tc?)]
    [(self-app ,label ,args) ; direct self-call (B-self)
      (let ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)])
        (emit-self-app label aops #f tc? cp))]
    [(known-app ,label ,f ,args) ; direct call, known callee (B-general)
      (let* ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)]
             [fop (ev f env cp tc?)])
        (emit-direct-app label aops #f tc? fop (fixed-import-call? label f aops)))]))

(define (et e env cp tc?)
  (match e
    [(if ,a ,b ,c) (et-if a b c env cp tc?)]
    [(seq ,a ,b) (ev a env cp tc?) (et b env cp tc?)]
    [(let ,binds ,body)
      (let* ([ops (map-lr (lambda (b) (ev (cadr b) env cp tc?)) binds)]
             [env2 (append (map (lambda (b op) (cons (car b) op)) binds ops) env)])
        (et body env2 cp tc?))]
    [(closure-block ,entries ,body)
      (et body (emit-closure-block entries env cp tc?) cp tc?)]
    [(apply-app ,f ,args) ; operands-first (fix-emit-eval-order)
      (let* ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)]
             [fop (ev f env cp tc?)])
        (emit-apply fop aops #t tc?))]
    [(app ,f ,args) (emit-closure-app f args env cp #t tc?)]
    [(self-app ,label ,args) ; direct self-call in tail position
      (let ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)])
        (emit-self-app label aops #t tc? cp))]
    [(known-app ,label ,f ,args) ; known callee in tail position
      (let* ([aops (map-lr (lambda (a) (ev a env cp tc?)) args)]
             [fop (ev f env cp tc?)])
        (emit-direct-app label aops #t tc? fop #f))]
    [else (emit! (string-append "ret i64 " (ev e env cp tc?)))]))

(define (ev-if a b c env cp tc?)
  ;; let* (not let): emit the test, then allocate labels/cmp, in a fixed order --
  ;; a parallel `let` would evaluate these side-effecting inits in host order
  ;; (Chez right-to-left vs Emit left-to-right), diverging temp/label
  ;; numbering (fix-emit-eval-order, ev-if/et-if sites).
  (let* ([tv (ev a env cp tc?)]
         [tl (fresh-bb "then")]
         [el (fresh-bb "else")]
         [ml (fresh-bb "merge")]
         [cmp (fresh-temp)])
    (emit! (string-append cmp " = icmp ne i64 " tv ", 1")) ; != FALSE_V
    (emit! (string-append "br i1 " cmp ", label %" tl ", label %" el))
    (start-bb tl)
    ;; let* (not let): the arm must be emitted BEFORE reading current-bb, or
    ;; the phi records the arm-entry block instead of the block the arm ends in
    ;; (a nested if moves current-bb to its own merge block).  Chez evaluates
    ;; parallel let inits right-to-left, which would capture the stale block.
    (let* ([bv (ev b env cp tc?)] [bbb current-bb])
      (emit! (string-append "br label %" ml))
      (start-bb el)
      (let* ([cv (ev c env cp tc?)] [bbc current-bb])
        (emit! (string-append "br label %" ml))
        (start-bb ml)
        (let ([r (fresh-temp)])
          (emit!
            (string-append r " = phi i64 [ " bv ", %" bbb " ], [ " cv ", %" bbc " ]"))
          r)))))

(define (et-if a b c env cp tc?) (emit-tail-if a b c env cp tc? et))

(define (emit-tail-if a b c env cp tc? tail)
  (let* ([tv (ev a env cp tc?)] ; operands-order fixed (see ev-if)
         [tl (fresh-bb "then")]
         [el (fresh-bb "else")]
         [cmp (fresh-temp)])
    (emit! (string-append cmp " = icmp ne i64 " tv ", 1"))
    (emit! (string-append "br i1 " cmp ", label %" tl ", label %" el))
    (start-bb tl)
    (tail b env cp tc?)
    (start-bb el)
    (tail c env cp tc?)))

(define (load-free cp i)
  (let* ([b (fresh-temp)] [p (fresh-temp)] [g (fresh-temp)] [v (fresh-temp)])
    (emit! (string-append b " = and i64 " cp ", -8"))
    (emit! (string-append p " = inttoptr i64 " b " to ptr"))
    (emit! (string-append g
                          " = getelementptr i64, ptr "
                          p
                          ", i64 "
                          (number->string (+ i 1))))
    (emit! (string-append v " = load i64, ptr " g))
    v))

;; --- inline fixnum fast path (change: inline-fixnum-arith-and-self-calls) -----
;; The hot numeric primitives get an inline fast path for the both-operands-fixnum
;; case instead of an out-of-line rt_* call.  Each entry is
;;   (scheme-op  rt-name  kind  llvm-instr)
;; where `kind` picks the fast-path shape.  Fixnums are tag 000 (payload value<<3),
;; so the tagged word IS value<<3 and the ops fall out with no shifts (except *):
;;   add : overflow-checked add/sub on the tagged words   (+ -> sadd, - -> ssub)
;;   mul : untag one operand (ashr 3) then checked mul  ((a>>3)*b = (va*vb)<<3)
;;   cmp : <instr> i64 a, b (i1) then select TRUE_V/FALSE_V   (= -> eq, < -> slt)
;; The runtime primitive remains the single definition of numeric semantics: it is
;; the slow path, so a future flonum/bignum change lands in rt_* and non-fixnum
;; operands are routed there automatically (design: A2 tag-checked seam).  N-ary
;; arithmetic and chained comparisons are already reduced to binary primcalls in
;; expand.ss, so hooking here covers every arity and `> >= <=`.
;;
;; The arithmetic ops ALSO route to rt_* when the result leaves the fixnum range
;; (change: fixnum-overflow-trap) -- completing that same seam, which until now
;; branched on tag but not on overflow, so an overflowing both-fixnum operation
;; never reached the runtime at all and silently wrapped.
(define inline-arith-table
  '((%+ "rt_add" add "sadd") (%- "rt_sub" add "ssub") (%* "rt_mul" mul "smul")
    (%= "rt_num_eq" cmp "icmp eq") (%< "rt_lt" cmp "icmp slt")))

;; Emit the fast-path op; returns (value-operand . overflow-operand), where the
;; overflow operand is an i1 set exactly when the result left the fixnum range, or
;; #f for the comparisons, which cannot overflow.
;;
;; Detection runs on the TAGGED words (design D2), which is what makes it free: a
;; tagged fixnum is value<<3, so the tagged sum is (va+vb)<<3, and an i64 overflow
;; of THAT is exactly the condition va+vb leaves [-2^60, 2^60) -- the fixnum range.
;; The mul arm's (a>>3)*b = (va*vb)<<3 overflows on the same condition.  So the
;; checked intrinsic replaces the bare instruction on the very same operands: no
;; extra shifts, no range comparison, no false positives or negatives.
(define (emit-inline-fast kind instr a b)
  (cond
    [(eq? kind 'add) ; + -> sadd, - -> ssub (tag 000, no shift)
      (let* ([s (fresh-temp)] [f (fresh-temp)] [o (fresh-temp)])
        (emit! (string-append s
                              " = call {i64, i1} @llvm."
                              instr
                              ".with.overflow.i64(i64 "
                              a
                              ", i64 "
                              b
                              ")"))
        (emit! (string-append f " = extractvalue {i64, i1} " s ", 0"))
        (emit! (string-append o " = extractvalue {i64, i1} " s ", 1"))
        (cons f o))]
    [(eq? kind 'mul) ; (a>>3) * b = (va*vb)<<3
      (let* ([sh (fresh-temp)] [s (fresh-temp)] [f (fresh-temp)] [o (fresh-temp)])
        (emit! (string-append sh " = ashr i64 " a ", 3"))
        (emit! (string-append s
                              " = call {i64, i1} @llvm."
                              instr
                              ".with.overflow.i64(i64 "
                              sh
                              ", i64 "
                              b
                              ")"))
        (emit! (string-append f " = extractvalue {i64, i1} " s ", 0"))
        (emit! (string-append o " = extractvalue {i64, i1} " s ", 1"))
        (cons f o))]
    [(eq? kind 'cmp) ; icmp (i1) then select TRUE_V(257)/FALSE_V(1)
      (let* ([c (fresh-temp)] [f (fresh-temp)])
        (emit! (string-append c " = " instr " i64 " a ", " b))
        (emit! (string-append f " = select i1 " c ", i64 257, i64 1"))
        (cons f #f))]
    [else (error 'emit "bad inline arith kind" kind)]))

(define (emit-inline-arith entry a b) ; guard -> fast op | slow rt_* call, joined by phi
  ;; let* throughout so temp/label numbering is fixed regardless of host
  ;; argument-evaluation order (the cross-path byte-identity guarantee; see ev-if).
  (let* ([rt (cadr entry)]
         [kind (caddr entry)]
         [instr (cadddr entry)]
         [g1 (fresh-temp)]
         [g2 (fresh-temp)]
         [g3 (fresh-temp)]
         [fast (fresh-bb "fixfast")]
         [slow (fresh-bb "fixslow")]
         [mrg (fresh-bb "fixmerge")])
    (emit! (string-append g1 " = or i64 " a ", " b))  ; both fixnum iff
    (emit! (string-append g2 " = and i64 " g1 ", 7")) ; (a|b)&7 == 0
    (emit! (string-append g3 " = icmp eq i64 " g2 ", 0"))
    (emit! (string-append "br i1 " g3 ", label %" fast ", label %" slow))
    (start-bb fast)
    (let* ([fo (emit-inline-fast kind instr a b)]
           [fv (car fo)]
           [ovf (cdr fo)]
           [fbb current-bb])
      ;; An overflowing fast op takes the SAME exit as a non-fixnum operand
      ;; (design D3).  The emitter detects; the runtime primitive decides what
      ;; overflow MEANS -- so replacing today's trap with a bignum promotion is a
      ;; change to rt_* alone, with no edit here and no new IR shape.  The `slow`
      ;; block simply gains a second predecessor; it carries no phi, so nothing
      ;; else moves.
      (if ovf
          (emit! (string-append "br i1 " ovf ", label %" slow ", label %" mrg))
          (emit! (string-append "br label %" mrg)))
      (start-bb slow)
      (let ([sv (fresh-temp)])
        (emit! (string-append sv " = call i64 @" rt "(i64 " a ", i64 " b ")"))
        (emit! (string-append "br label %" mrg))
        (start-bb mrg)
        (let ([r (fresh-temp)])
          (emit!
            (string-append r " = phi i64 [ " fv ", %" fbb " ], [ " sv ", %" slow " ]"))
          r)))))

;; --- flonum unboxing: intra-expression f64 regions (change: flonum-unboxing) ---
;; Rung 1 / Option A.  A "flonum region" is a maximal tree of the binary numeric
;; primcalls (%+ %- %* %= %<, already reduced from n-ary/`> >= <=` in expand.ss)
;; whose value is flonum-EVIDENT: some operand traces to a flonum source (an
;; inexact literal, `exact->inexact`, or a flonum-stable variable).  Such a region
;; is emitted as a GUARDED pair of arms joined by a phi:
;;   fast: unbox each non-literal leaf (flo_val = load), compute the whole tree in
;;         native f64 (fadd/fsub/fmul, fcmp+select for compares), immediate doubles
;;         for literal leaves, and box ONCE at the arith root (rt_make_flonum) --
;;         so the 7-of-9 intra-expression boxes vanish on the hot path.  (Literals
;;         used to be rebuilt by rt_flonum_lit at every evaluation; they are constant
;;         objects now, design D5 of remove-hot-path-overheads.)
;;   slow: the EXISTING boxed lowering (emit-inline-arith per node), reached when
;;         any guarded leaf is not actually a flonum at run time.
;; The runtime rt_* primitives stay the single definition of numeric semantics: the
;; slow arm is exactly today's code, so results are identical for every input.  The
;; region never fires for flonum-free expressions. Ordinary calls still
;; receive boxed arguments. A checked flonum loop has its own local back edge.

;; *fset*: local names proven/assumed flonum in the current scope (the fixpoint's
;; flonum-stable params of the enclosing code block).  Empty for flonum-free code,
;; so it never perturbs existing emission.
(define *fset* '())

(define (flonum-value? d) (and (real? d) (not (exact? d)))) ; an inexact real literal
(define (flonum-const? e) (match e [(const ,d) (flonum-value? d)] [,_ #f]))

;; flonum-source?: is expr e statically flonum-EVIDENT under flonum-var set fs?
;; Contagion: an arith op is flonum whenever EITHER operand is (the other, in a
;; well-typed program, is a number, so numeric contagion yields a flonum).  This is
;; only EVIDENCE (it decides whether to specialize); the runtime guard makes the
;; fast arm sound regardless.
(define (flo-src? e fs)
  (match e
    [(const ,d) (flonum-value? d)]
    [(local ,x) (and (memq x fs) #t)]
    [(primcall ,op . ,args)
      (cond
        [(eq? op '%exact->inexact) #t]
        [(and (memq op '(%+ %- %*)) (pair? args) (pair? (cdr args)) (null? (cddr args)))
          (or (flo-src? (car args) fs) (flo-src? (cadr args) fs))]
        [else #f])]
    [,_ #f]))

;; A binary numeric primcall is a flonum REGION ROOT when an operand is flonum-src.
(define (flonum-region-root? op args fs)
  (and (assq op inline-arith-table)
       (pair? args)
       (pair? (cdr args))
       (null? (cddr args))
       (or (flo-src? (car args) fs) (flo-src? (cadr args) fs))))

;; A region-INTERNAL node: a binary arith primcall (%+ %- %*) that is itself
;; flonum-src (so it belongs to the region and is recursed into, not a leaf).
(define (region-internal? e)
  (match e
    [(primcall ,op . ,args) (and (memq op '(%+ %- %*))
                                 (pair? args)
                                 (pair? (cdr args))
                                 (null? (cddr args))
                                 (flo-src? e *fset*))]
    [,_ #f]))

;; Distinct non-literal leaves of a region, in left-to-right source order (each
;; guarded + evaluated once).  Literal-flonum operands are NOT leaves (immediate
;; doubles in the fast arm; ev'd in the slow arm only).
(define (region-leaf-list root)
  (let ([acc '()])
    (define (add! lf)
      (unless (or (flonum-const? lf) (member lf acc)) (set! acc (cons lf acc))))
    (define (walk node)
      (match node
        [(primcall ,op ,a ,b) (if (region-internal? a) (walk a) (add! a))
                              (if (region-internal? b) (walk b) (add! b))]))
    (walk root)
    (reverse acc)))

;; Emit an unbox: i64 flonum -> native double (inline flo_val; safe post-guard).
(define (unbox-flonum v)
  (let* ([b (fresh-temp)] [p (fresh-temp)] [g (fresh-temp)] [d (fresh-temp)])
    (emit! (string-append b " = and i64 " v ", -8"))
    (emit! (string-append p " = inttoptr i64 " b " to ptr"))
    (emit! (string-append g " = getelementptr i64, ptr " p ", i64 1"))
    (emit! (string-append d " = load double, ptr " g))
    d))

;; Emit the region tree in native f64; return a `double` operand.  A region-internal
;; node lowers to fadd/fsub/fmul; a literal leaf to an immediate double; a
;; non-literal leaf to its (pre-evaluated) i64 unboxed.
(define (region->f64 node leaf-map)
  (cond
    [(region-internal? node)
      (match node
        [(primcall ,op ,a ,b)
          (let* ([da (region->f64 a leaf-map)]
                 [db (region->f64 b leaf-map)]
                 [instr
                   (cond [(eq? op '%+) "fadd"] [(eq? op '%-) "fsub"] [else "fmul"])]
                 [t (fresh-temp)])
            (emit! (string-append t " = " instr " double " da ", " db))
            t)])]
    ;; An immediate double operand: canonical text, never the host printer's
    ;; (change: numeric-conformance, design D1 -- this is the site GitHub issue #24
    ;; reported, where `1e+02` was rejected as an integer constant).
    [(flonum-const? node) (match node [(const ,d) (ir-double d)])]
    [else (unbox-flonum (cdr (assoc node leaf-map)))]))

;; Emit the region tree in the EXISTING boxed lowering; return an i64 operand.
;; Literal leaves are ev'd here, as constant flonum objects (encode-const).
(define (region->i64-slow node leaf-map env cp tc?)
  (cond
    [(region-internal? node)
      (match node
        [(primcall ,op ,a ,b)
          (let* ([oa (region->i64-slow a leaf-map env cp tc?)]
                 [ob (region->i64-slow b leaf-map env cp tc?)])
            (emit-inline-arith (assq op inline-arith-table) oa ob))])]
    [(flonum-const? node) (ev node env cp tc?)]
    [else (cdr (assoc node leaf-map))]))

;; Emit a whole flonum region rooted at `root` (a binary numeric primcall).
(define (emit-flonum-region root env cp tc?)
  (let* ([op (cadr root)]
         [cmp? (and (memq op '(%= %<)) #t)]
         [leaves (region-leaf-list root)]
         ;; pre-evaluate each distinct non-literal leaf ONCE, in source order
         [leaf-ops (map-lr (lambda (lf) (ev lf env cp tc?)) leaves)]
         [leaf-map (map cons leaves leaf-ops)])
    ;; fast-arm value: whole tree in f64; arith root boxes, compare root selects
    (define (emit-fast)
      (if cmp?
          (match root
            [(primcall ,op2 ,a ,b)
              (let* ([da (region->f64 a leaf-map)]
                     [db (region->f64 b leaf-map)]
                     [pred (if (eq? op2 '%=) "oeq" "olt")]
                     [c (fresh-temp)]
                     [r (fresh-temp)])
                (emit! (string-append c " = fcmp " pred " double " da ", " db))
                (emit! (string-append r " = select i1 " c ", i64 257, i64 1"))
                r)])
          (let* ([d (region->f64 root leaf-map)] [r (fresh-temp)])
            (emit! (string-append r " = call i64 @rt_make_flonum(double " d ")"))
            r)))
    (if (null? leaves)
        (emit-fast) ; all-literal: always flonum, no guard
        (let* ([conds
                 (map-lr
                   (lambda (lo)
                     (let* ([p (fresh-temp)] [c (fresh-temp)])
                       (emit! (string-append p " = call i64 @rt_flonum_p(i64 " lo ")"))
                       (emit! (string-append c " = icmp ne i64 " p ", 1"))
                       c))
                   leaf-ops)]
               [allc (let loop ([acc (car conds)] [rest (cdr conds)])
                       (if (null? rest)
                           acc
                           (let ([t (fresh-temp)])
                             (emit! (string-append t " = and i1 " acc ", " (car rest)))
                             (loop t (cdr rest)))))]
               [ff (fresh-bb "flofast")]
               [fs (fresh-bb "floslow")]
               [fm (fresh-bb "flomerge")])
          (emit! (string-append "br i1 " allc ", label %" ff ", label %" fs))
          (start-bb ff)
          (let* ([fv (emit-fast)] [fbb current-bb])
            (emit! (string-append "br label %" fm))
            (start-bb fs)
            (let* ([sv (region->i64-slow root leaf-map env cp tc?)] [sbb current-bb])
              (emit! (string-append "br label %" fm))
              (start-bb fm)
              (let ([r (fresh-temp)])
                (emit! (string-append r
                                      " = phi i64 [ "
                                      fv
                                      ", %"
                                      fbb
                                      " ], [ "
                                      sv
                                      ", %"
                                      sbb
                                      " ]"))
                r)))))))

;; Least-fixpoint over a code block's self-calls: which fixed params are
;; flonum-stable?  Seeded by flonum literals in the back-edge argument expressions
;; and grown by contagion; the iteration counter (updated by (+ i 1), no flonum
;; source) is correctly excluded, so its arithmetic keeps the fixnum fast path.
(define (collect-self-app-args body label)
  (let ([acc '()])
    (define (S e)
      (match e
        [(const ,d) (void)]
        [(local ,x) (void)]
        [(free-ref ,i) (void)]
        [(global-ref ,s) (void)]
        [(global-set! ,s ,e2) (S e2)]
        [(if ,a ,b ,c) (S a) (S b) (S c)]
        [(seq ,a ,b) (S a) (S b)]
        [(let ,binds ,body2) (for-each (lambda (b) (S (cadr b))) binds) (S body2)]
        [(primcall ,op . ,args) (for-each S args)]
        [(make-closure ,l ,caps) (for-each S caps)]
        [(closure-block ,entries ,body2)
          (for-each (lambda (en) (for-each S (caddr en))) entries)
          (S body2)]
        [(app ,f ,args) (S f) (for-each S args)]
        [(apply-app ,f ,args) (S f) (for-each S args)]
        [(self-app ,l ,args)
          (when (or (equal? l label) (equal? l (minimum-entry-label label)))
            (set! acc (cons args acc)))
          (for-each S args)]
        [(known-app ,l ,f ,args) (S f) (for-each S args)])) ; not a back-edge
    (S body)
    acc))

(define (compute-flonum-params fixed selfargs)
  (let ([arity (length fixed)])
    (if
      (or (null? selfargs)
          (not (andmap (lambda (args) (= (length args) arity)) selfargs)))
      '()
      (letrec ([all-flo-at?
                 (lambda (sas i f)
                   (cond
                     [(null? sas) #t]
                     [(flo-src? (list-ref (car sas) i) f) (all-flo-at? (cdr sas) i f)]
                     [else #f]))])
        (let loop ([f '()])
          (let ([f2 (let pos ([ps fixed] [i 0] [acc '()])
                      (if (null? ps)
                          (reverse acc)
                          (pos
                            (cdr ps)
                            (+ i 1)
                            (if (all-flo-at? selfargs i f) (cons (car ps) acc) acc))))])
            (if (= (length f2) (length f)) f2 (loop f2))))))))

;; Lowered locals have unique identities. Skip quoted data while checking
;; whether the live accumulator would need its boxed representation.
(define (loop-mentions? e name)
  (match e
    [(const ,d) #f]
    [(local ,x) (eq? x name)]
    [else (and (pair? e)
               (or (loop-mentions? (car e) name) (loop-mentions? (cdr e) name)))]))

(define (loop-captures? e name)
  (match e
    [(const ,d) #f]
    [(make-closure ,label ,caps) (loop-mentions? caps name)]
    [(closure-block ,entries ,body) (or (loop-mentions? (map caddr entries) name)
                                        (loop-captures? body name))]
    [else (and (pair? e)
               (or (loop-captures? (car e) name) (loop-captures? (cdr e) name)))]))

;; Return the number of safe tail edges, or #f if the accumulator escapes on
;; the way to an edge. The count must equal the number of self-apps anywhere
;; in the body, so an ordinary (including non-tail) self-call cannot slip in.
(define (loop-tail-edges e name label index)
  (define (edges t) (loop-tail-edges t name label index))
  (match e
    [(if ,a ,b ,c) (and (not (loop-mentions? a name))
                        (let ([left (edges b)] [right (edges c)])
                          (and left right (+ left right))))]
    [(seq ,a ,b) (and (not (loop-mentions? a name)) (edges b))]
    [(let ,binds ,body) (and (not (loop-mentions? (map cadr binds) name)) (edges body))]
    [(self-app ,l ,args)
      (and (string=? l label)
           (let check ([xs args] [i 0])
             (or (null? xs)
                 (and (or (= i index) (not (loop-mentions? (car xs) name)))
                      (check (cdr xs) (+ i 1)))))
           1)]
    [else 0]))

;; The double expression can contain opaque boxed operands, but those
;; operands cannot themselves use the unboxed parameter.
(define (loop-f64-expr? e name)
  (define (safe? x)
    (if (flo-src? x (list name)) (loop-f64-expr? x name) (not (loop-mentions? x name))))
  (and (flo-src? e (list name))
       (match e
         [(const ,d) #t]
         [(local ,x) #t]
         [(primcall %exact->inexact ,a) (safe? a)]
         [(primcall ,op ,a ,b) (and (safe? a) (safe? b))]
         [else #f])))

;; Choose an accumulator with a numeric recurrence and a flonum result on
;; every edge, assuming the (checked) incoming accumulator is a flonum.
(define (flonum-loop-index fixed body label selfargs)
  (let ([arity (length fixed)] [n (length selfargs)])
    (and (> n 0)
         (andmap (lambda (args) (= (length args) arity)) selfargs)
         (let loop ([xs fixed] [i 0])
           (and (pair? xs)
                (let* ([name (car xs)]
                       [updates (map (lambda (args) (list-ref args i)) selfargs)])
                  (if (and (andmap (lambda (e) (loop-f64-expr? e name)) updates)
                           (memp (lambda (e)
                                   (and (loop-mentions? e name)
                                        (not (equal? e (list 'local name)))))
                                 updates)
                           (not (loop-captures? body name))
                           (equal? n (loop-tail-edges body name label i)))
                      i
                      (loop (cdr xs) (+ i 1)))))))))

;; A double carries its original boxed operand when one exists. Keep that
;; operand across unchanged iterations and on zero-trip exits.
(define (box-loop-flonum value)
  (let ([d (car value)] [original (cdr value)])
    (define (box)
      (let ([v (fresh-temp)])
        (emit! (string-append v " = call i64 @rt_make_flonum(double " d ")"))
        v))
    (if (string=? original "0")
        (box)
        (let* ([test (fresh-temp)]
               [alloc (fresh-bb "loopbox")]
               [merge (fresh-bb "loopboxed")]
               [incoming current-bb])
          (emit! (string-append test " = icmp eq i64 " original ", 0"))
          (emit! (string-append "br i1 " test ", label %" alloc ", label %" merge))
          (start-bb alloc)
          (let* ([v (box)] [result (fresh-temp)])
            (emit! (string-append "br label %" merge))
            (start-bb merge)
            (emit! (string-append result
                                  " = phi i64 [ "
                                  original
                                  ", %"
                                  incoming
                                  " ], [ "
                                  v
                                  ", %"
                                  alloc
                                  " ]"))
            result)))))

(define (emit-flonum-test v)
  (let* ([p (fresh-temp)] [c (fresh-temp)])
    (emit! (string-append p " = call i64 @rt_flonum_p(i64 " v ")"))
    (emit! (string-append c " = icmp ne i64 " p ", 1"))
    c))

(define (emit-f64-arith op a b)
  (let ([t (fresh-temp)] [instr (case op [(%+) "fadd"] [(%-) "fsub"] [(%*) "fmul"])])
    (emit! (string-append t " = " instr " double " a ", " b))
    t))

;; Evaluate the unknown operand before entering this diamond. A mixed
;; arithmetic result is inexact, so fixnum conversion matches to_double in
;; the runtime. On other tags the same primitive receives the already
;; evaluated operands. If it returns, inexact contagion guarantees a flonum.
(define (emit-loop-mixed-arith op flo boxed first?)
  (let* ([flonum (fresh-bb "loopoperandflo")]
         [test-fix (fresh-bb "loopoperandtag")]
         [fixnum (fresh-bb "loopoperandfix")]
         [fallback (fresh-bb "loopoperandslow")]
         [native (fresh-bb "looparith")]
         [merge (fresh-bb "looparithdone")]
         [guard (emit-flonum-test boxed)])
    (emit! (string-append "br i1 " guard ", label %" flonum ", label %" test-fix))
    (start-bb flonum)
    (let ([as-flo (unbox-flonum boxed)])
      (emit! (string-append "br label %" native))
      (start-bb test-fix)
      (let* ([tag (fresh-temp)] [isfix (fresh-temp)])
        (emit! (string-append tag " = and i64 " boxed ", 7"))
        (emit! (string-append isfix " = icmp eq i64 " tag ", 0"))
        (emit! (string-append "br i1 " isfix ", label %" fixnum ", label %" fallback)))
      (start-bb fixnum)
      (let* ([unfix (fresh-temp)] [as-fix (fresh-temp)])
        (emit! (string-append unfix " = ashr i64 " boxed ", 3"))
        (emit! (string-append as-fix " = sitofp i64 " unfix " to double"))
        (emit! (string-append "br label %" native))
        (start-bb native)
        (let ([operand (fresh-temp)])
          (emit! (string-append operand
                                " = phi double [ "
                                as-flo
                                ", %"
                                flonum
                                " ], [ "
                                as-fix
                                ", %"
                                fixnum
                                " ]"))
          (let ([fast (if first?
                          (emit-f64-arith op (car flo) operand)
                          (emit-f64-arith op operand (car flo)))])
            (emit! (string-append "br label %" merge))
            (start-bb fallback)
            (let* ([old (box-loop-flonum flo)]
                   [v (fresh-temp)]
                   [runtime (cadr (assq op inline-arith-table))])
              (emit! (string-append v
                                    " = call i64 @"
                                    runtime
                                    "(i64 "
                                    (if first? old boxed)
                                    ", i64 "
                                    (if first? boxed old)
                                    ")"))
              (let* ([slow (unbox-flonum v)] [slow-bb current-bb] [out (fresh-temp)])
                (emit! (string-append "br label %" merge))
                (start-bb merge)
                (emit! (string-append out
                                      " = phi double [ "
                                      fast
                                      ", %"
                                      native
                                      " ], [ "
                                      slow
                                      ", %"
                                      slow-bb
                                      " ]"))
                out))))))))

(define (emit-loop-f64 expr env name)
  (define (float? e) (flo-src? e (list name)))
  (define (value e) (if (float? e) (emit-loop-f64 e env name) (ev e env "%self" #t)))
  (define (node e leaves)
    (let ([saved (and leaves (assoc e leaves))])
      (if saved
          (cdr saved)
          (match e
            [(local ,x) (cdr (assq x env))]
            [(const ,d) (cons (ir-double d) (ev e env "%self" #t))]
            [(primcall %exact->inexact ,a)
              (if (float? a)
                  (emit-loop-f64 a env name)
                  (let* ([v (ev e env "%self" #t)] [d (unbox-flonum v)]) (cons d v)))]
            [(primcall ,op ,a ,b)
              (let* ([x (if leaves (node a leaves) (value a))]
                     [y (if leaves (node b leaves) (value b))])
                (cond
                  [(and (pair? x) (pair? y)) (cons (emit-f64-arith op (car x) (car y))
                                                   "0")]
                  [(pair? x) (cons (emit-loop-mixed-arith op x y #t) "0")]
                  [(pair? y) (cons (emit-loop-mixed-arith op y x #f) "0")]
                  [else (emit-primcall op (list x y))]))]))))
  ;; Match the existing region emitter's evaluation order, even for nested
  ;; arithmetic with operands whose evaluation has effects or raises.
  (match expr
    [(primcall ,op . ,args)
      (if (flonum-region-root? op args *fset*)
          (let* ([leaves (region-leaf-list expr)] [ops (map-lr value leaves)])
            (node expr (map cons leaves ops)))
          (node expr #f))]
    [else (node expr #f)]))

(define (emit-loop-phi name type initial entry updates)
  (define (incoming value block) (string-append "[ " value ", %" block " ]"))
  (emit! (string-append
           name
           " = phi "
           type
           " "
           (comma-join (cons (incoming initial entry)
                             (map (lambda (edge) (incoming (car edge) (cdr edge)))
                                  updates))))))

;; The ordinary entry checks arity before dispatching on the incoming
;; accumulator. The generic body handles other Scheme values. Each local edge
;; computes all next arguments in the old environment before writing any phi
;; incoming value. Other ordinary tail calls still go through et and musttail.
(define (emit-flonum-loop fixed ops body index)
  (let* ([acc (list-ref fixed index)]
         [orig (list-ref ops index)]
         [flo-entry (fresh-bb "loopinit")]
         [header (fresh-bb "floloop")]
         [generic (fresh-bb "loopgeneric")]
         [guard (emit-flonum-test orig)]
         [vars (map-lr (lambda (x)
                         (if (eq? x acc)
                             (let* ([d (fresh-temp)] [v (fresh-temp)]) (cons d v))
                             (fresh-temp)))
                       fixed)]
         [edges '()])
    (define (tail e env)
      (match e
        [(if ,a ,b ,c)
          (emit-tail-if a b c env "%self" #t (lambda (e env cp tc?) (tail e env)))]
        [(seq ,a ,b) (ev a env "%self" #t) (tail b env)]
        [(let ,binds ,inner)
          (let* ([vals (map-lr (lambda (b) (ev (cadr b) env "%self" #t)) binds)]
                 [env2 (append (map cons (map car binds) vals) env)])
            (tail inner env2))]
        [(self-app ,label ,args) (let ([next (map-lr2 (lambda (x arg)
                                                        (if (eq? x acc)
                                                            (emit-loop-f64 arg env acc)
                                                            (ev arg env "%self" #t)))
                                                      fixed
                                                      args)])
                                   (set! edges (cons (cons current-bb next) edges))
                                   (emit! (string-append "br label %" header)))]
        [else (if (loop-mentions? e acc)
                  (if (loop-f64-expr? e acc)
                      (let* ([v (emit-loop-f64 e env acc)] [out (box-loop-flonum v)])
                        (emit! (string-append "ret i64 " out)))
                      (let ([v (box-loop-flonum (cdr (assq acc env)))])
                        (et e (cons (cons acc v) env) "%self" #t)))
                  (et e env "%self" #t))]))
    (emit! (string-append "br i1 " guard ", label %" flo-entry ", label %" generic))
    (start-bb flo-entry)
    (let* ([initial (unbox-flonum orig)]
           [entry-lines (begin (emit! (string-append "br label %" header)) emit-lines)])
      ;; Discover all predecessor labels after emitting their argument expressions.
      ;; Insert the phis before the body without changing temporary numbering.
      (set! emit-lines '())
      (set! current-bb header)
      (tail body (map cons fixed vars))
      (let ([body-lines emit-lines] [ordered (reverse edges)])
        (set! emit-lines entry-lines)
        (start-bb header)
        (for-each
          (lambda (i)
            (let ([var (list-ref vars i)]
                  [incoming
                    (map (lambda (edge) (cons (list-ref (cdr edge) i) (car edge)))
                         ordered)])
              (if (= i index)
                  (begin
                    (emit-loop-phi (car var)
                                   "double"
                                   initial
                                   flo-entry
                                   (map (lambda (p) (cons (caar p) (cdr p))) incoming))
                    (emit-loop-phi (cdr var)
                                   "i64"
                                   orig
                                   flo-entry
                                   (map (lambda (p) (cons (cdar p) (cdr p))) incoming)))
                  (emit-loop-phi var "i64" (list-ref ops i) flo-entry incoming))))
          (iota (length fixed)))
        (set! emit-lines (append body-lines emit-lines))))
    (start-bb generic)
    (et body (map cons fixed ops) "%self" #t)))

;; Callback registration carries this unit's bridge, since closure calls use
;; fastcc and the unit's positional register budget.
(define (emit-primcall op ops)
  (cond
    [(eq? op '%unspec) (encode-const-unspec)]
    [(memq op '(%run-guarded %set-trap-raiser! %set-record-type-writer!))
      (let* ([writer? (eq? op '%set-record-type-writer!)]
             [target (cond
                       [writer? "rt_set_record_type_writer"]
                       [(eq? op '%run-guarded) "rt_run_guarded"]
                       [else "rt_set_trap_raiser"])]
             [bridge (if writer? "__apply_writer" "__apply0")]
             [t (fresh-temp)])
        (emit!
          (string-append t " = call i64 @" target "(ptr @" bridge ", " (i64s ops) ")"))
        t)]
    [else
      (let ([inl (assq op inline-arith-table)])
        (if (and inl (pair? ops) (pair? (cdr ops)) (null? (cddr ops)))
            (emit-inline-arith inl (car ops) (cadr ops))
            (let ([entry (assq op prim-table)] [t (fresh-temp)])
              (unless entry (error 'emit "unknown prim" op))
              (emit! (string-append t " = call i64 @" (cadr entry) "(" (i64s ops) ")"))
              t)))]))

;; C calls this bridge with four writer adapter arguments. Keep overflow on this
;; bridge's stack for the synchronous closure call, including units with K < 4.
(define (emit-writer-trampoline k)
  (let* ([args '("%object" "%port" "%mode" "%context")]
         [slots
           (if (< k 4) (list-head args k) (append args (make-list (- k 4) "undef")))]
         [extra (if (< k 4) (list-tail args k) '())]
         [stores
           (apply string-append
                  (map (lambda (i)
                         (string-append "  %slot"
                                        (number->string i)
                                        " = getelementptr i64, ptr %overflow, i64 "
                                        (number->string i)
                                        "\n"
                                        "  store i64 "
                                        (list-ref extra i)
                                        ", ptr %slot"
                                        (number->string i)
                                        "\n"))
                       (iota (length extra))))])
    (string-append
      "define internal i64 @__apply_writer(i64 %clos, i64 %object, i64 %port, i64 %mode, i64 %context) {\nentry:\n"
      "  %b = and i64 %clos, -8\n  %bp = inttoptr i64 %b to ptr\n"
      "  %code = load i64, ptr %bp\n  %fp = inttoptr i64 %code to ptr\n"
      (if (null? extra)
          ""
          (string-append "  %overflow = alloca i64, i64 "
                         (number->string (length extra))
                         "\n"))
      stores
      "  %r = call fastcc i64 %fp(i64 %clos, i64 4"
      (apply string-append (map (lambda (arg) (string-append ", i64 " arg)) slots))
      ", ptr "
      (if (null? extra) "null" "%overflow")
      ")\n"
      "  ret i64 %r\n}\n\n")))

;; The ccc trampoline @__apply0(closure): load the closure's code pointer and do
;; the fastcc 0-arg call (self=closure, argc=0, K positional pads = undef,
;; overflow = null), matching the uniform prototype.  `internal` linkage so each
;; module (incl. per-form REPL modules in one JITDylib) has its own with no
;; collision.  rt_run_guarded (C) calls this by pointer inside its setjmp frame.
(define (emit-apply0-trampoline k)
  (let loop ([i 0] [pads ""])
    (if (< i k)
        (loop (+ i 1) (string-append pads ", i64 undef"))
        (string-append "define internal i64 @__apply0(i64 %clos) {\nentry:\n"
                       "  %b = and i64 %clos, -8\n"
                       "  %bp = inttoptr i64 %b to ptr\n"
                       "  %code = load i64, ptr %bp\n"
                       "  %fp = inttoptr i64 %code to ptr\n"
                       "  %r = call fastcc i64 %fp(i64 %clos, i64 0"
                       pads
                       ", ptr null)\n"
                       "  ret i64 %r\n}\n\n"
                       (emit-writer-trampoline k)))))

;; allocate {code_ptr, cap...}, tag TAG_CLOSURE (4)
;;
;; The allocator is declared to return an `align 8` POINTER (P6-B), which is the
;; whole reason this takes the result as a ptr and converts DOWN to the integer
;; rather than the other way round.  Tagging needs the low three bits zero; with
;; that fact in the declaration LLVM can prove `and (or base, 4), -8` is `base`,
;; forward the code-pointer store below to the load at a call site, devirtualize
;; the call and inline the callee.  Stated the old way -- an i64 result widened to
;; a pointer -- the alignment was invisible and every call through a
;; just-allocated closure stayed indirect.  Instruction count is unchanged.
(define (emit-alloc-closure label caps-count)
  (let* ([p (fresh-temp)] [raw (fresh-temp)])
    (emit! (string-append p
                          " = call ptr @rt_alloc_words(i64 "
                          (number->string (+ caps-count 1))
                          ")"))
    (emit! (string-append raw " = ptrtoint ptr " p " to i64"))
    (emit! (string-append "store i64 ptrtoint (ptr "
                          (label-operand label)
                          " to i64), ptr "
                          p))
    (list raw p)))

(define (store-cap p i op)
  (let ([g (fresh-temp)])
    (emit! (string-append g " = getelementptr i64, ptr " p ", i64 " (number->string i)))
    (emit! (string-append "store i64 " op ", ptr " g))))

;; --- static closures (change: remove-hot-path-overheads, design D4) -----------
;; A closure that captures no run-time value is the same object every time its lambda is
;; evaluated, so it is a constant global rather than an rt_alloc_words call: the code
;; pointer, then each captured value, which can only be another static closure of the same
;; closure-block.  Nothing ever writes it (captured mutable variables are boxes, and only
;; allocated closure-block members are patched), so it is `constant`.  It holds no heap
;; pointer, so it needs no GC root, and libgc ignores pointers outside its heap.  It is
;; 8-byte aligned so the closure tag fits, and NOT unnamed_addr, so closures of different
;; lambdas never merge.  R7RS leaves the eqv? of procedures unspecified, so two
;; evaluations of one capture-free lambda may now be eq?.  One global per label per unit.
(define (static-closure-name label)
  (if (label-has-colon? label)
      (string-append "@\"clo." label "\"")
      (string-append "@clo." label)))

;; The tagged closure value of static closure global G, as a constant expression: G + 4
;; is G | 4 because G is 8-aligned.  Used only inside another static closure's initializer.
(define (static-closure-const g)
  (string-append "ptrtoint (ptr getelementptr (i8, ptr " g ", i64 4) to i64)"))

;; Define LABEL's static closure, whose captured slots hold the constant expressions
;; SLOTS, once per unit; return its global operand.
(define (static-closure-global label slots)
  (cond
    [(assoc label clo-table) => cdr]
    [else (let* ([g (static-closure-name label)]
                 [words (cons (string-append "i64 ptrtoint (ptr "
                                             (label-operand label)
                                             " to i64)")
                              (map (lambda (c) (string-append "i64 " c)) slots))]
                 [def (string-append g
                                     " = private constant ["
                                     (number->string (length words))
                                     " x i64] ["
                                     (comma-join words)
                                     "], align 8\n")])
            (set! sym-globals (cons def sym-globals))
            (set! clo-table (cons (cons label g) clo-table))
            g)]))

;; The tagged closure value of static closure global G, at a use site.
(define (emit-static-closure-ref g)
  (let* ([raw (fresh-temp)] [c (fresh-temp)])
    (emit! (string-append raw " = ptrtoint ptr " g " to i64"))
    (emit! (string-append c " = or i64 " raw ", 4"))
    c))

;; The names of a closure-block's static members: the greatest set in which every member
;; captures only members of the set.  Start from the members that capture only group
;; names, then drop any member that captures a dropped one, until nothing changes.
(define (static-block-members entries)
  (let ([captures-only-in?
          (lambda (names)
            (lambda (ent)
              (andmap
                (lambda (c) (match c [(local ,x) (if (memq x names) #t #f)] [else #f]))
                (caddr ent))))])
    (let loop ([names (map car entries)])
      (let ([kept (map car
                       (filter (captures-only-in? names)
                               (filter (lambda (ent) (memq (car ent) names))
                                       entries)))])
        (if (= (length kept) (length names)) names (loop kept))))))

(define (emit-make-closure label capops)
  (let* ([raw+p (emit-alloc-closure label (length capops))]
         [raw (car raw+p)]
         [p (cadr raw+p)])
    (let loop ([i 1] [cs capops])
      (unless (null? cs) (store-cap p i (car cs)) (loop (+ i 1) (cdr cs))))
    (let ([c (fresh-temp)]) (emit! (string-append c " = or i64 " raw ", 4")) c)))

;; two-phase: allocate + tag all, bind names, then fill env slots (may ref siblings).
;; Static members (design D4) are constant globals instead: no allocation and no patching,
;; and an allocated member may capture one as an ordinary value.
(define (emit-closure-block entries env cp tc?)
  (let* ([static (static-block-members entries)]
         [label-of (lambda (name) (cadr (assq name entries)))]
         [allocs
           (map-lr
             (lambda (ent)
               (if (memq (car ent) static)
                   (let* ([g (static-closure-global
                               (cadr ent)
                               (map (lambda (c)
                                      (static-closure-const
                                        (static-closure-name (label-of (cadr c)))))
                                    (caddr ent)))]
                          [c (emit-static-closure-ref g)])
                     (list (car ent) #f '() c)) ; static: nothing to patch
                   (let* ([raw+p (emit-alloc-closure (cadr ent) (length (caddr ent)))]
                          [raw (car raw+p)]
                          [p (cadr raw+p)]
                          [c (fresh-temp)])
                     (emit! (string-append c " = or i64 " raw ", 4"))
                     (list (car ent) p (caddr ent) c)))) ; name, base-ptr, caps, tagged
             entries)]
         [env2 (append (map (lambda (a) (cons (car a) (cadddr a))) allocs) env)])
    (for-each (lambda (a)
                (let loop ([i 1] [cs (caddr a)])
                  (unless (null? cs)
                    (store-cap (cadr a) i (ev (car cs) env2 cp tc?))
                    (loop (+ i 1) (cdr cs)))))
              allocs)
    env2))

;; load the code pointer out of a (tagged) closure value; returns the fn operand
;; The operator must BE a procedure before its code pointer is loaded (change:
;; checked-primitive-arguments, design D6).  Without this, `((quote not-a-proc) 1)`
;; masked a symbol, read its name pointer as a code address, and jumped there --
;; SIGBUS (GitHub issue #84).  Emitted as a call rather than an inline
;; compare-and-branch: one line of IR per indirect call instead of two blocks and a
;; trap call, which matters because binary size is a design goal here, and `-flto`
;; inlines the test back into the caller so the runtime cost is the same either way.
;; Only this function's two callers -- emit-app and emit-apply, the INDIRECT paths --
;; pay it; self-app and known-app call a statically-known closure and do not.
(define (emit-load-code fop)
  (let* ([b (fresh-temp)] [bp (fresh-temp)] [code (fresh-temp)] [fp (fresh-temp)])
    (emit! (string-append "call void @rt_check_callable(i64 " fop ")"))
    (emit! (string-append b " = and i64 " fop ", -8"))
    (emit! (string-append bp " = inttoptr i64 " b " to ptr"))
    (emit! (string-append code " = load i64, ptr " bp))
    (emit! (string-append fp " = inttoptr i64 " code " to ptr"))
    fp))

;; emit the call itself; tail? => terminate with (musttail if tc?) call + ret
(define (finish-call fp callargs tail? tc?)
  (let ([r (fresh-temp)])
    (if tail?
        (begin
          (emit! (string-append r
                                " = "
                                (if tc? "musttail " "")
                                "call fastcc i64 "
                                fp
                                "("
                                callargs
                                ")"))
          (emit! (string-append "ret i64 " r))
          #f)
        (begin (emit! (string-append r " = call fastcc i64" fp "(" callargs ")")) r))))

(define (emit-spill-stores p ops)
  (let loop ([i 0] [os ops])
    (unless (null? os)
      (let ([g (fresh-temp)])
        (emit!
          (string-append g " = getelementptr i64, ptr " p ", i64 " (number->string i)))
        (emit! (string-append "store i64 " (car os) ", ptr " g)))
      (loop (+ i 1) (cdr os)))))

;; Spill i64 operands into a fresh GC-allocated array.
(define (emit-spill ops)
  (let ([p (fresh-temp)])
    (emit! (string-append p
                          " = call ptr @rt_alloc_words(i64 "
                          (number->string (length ops))
                          ")"))
    (emit-spill-stores p ops)
    p))

;; The fixed import entry loads all excess words before running user code.
;; Its pointer never leaves the prologue. All argument evaluation finishes
;; before filling the caller slot, so nested calls can reuse the same slot.
;; The Boehm collector scans the live caller frame. Clear used words with
;; volatile stores after the call so they cannot retain dead roots. Tail
;; calls and callees without the fixed import proof use the heap instead.
(define (fixed-import-call? label f ops)
  (let ([n (length ops)])
    (and (> n *arity*)
         (<= (- n *arity*) 8)
         (match f
           [(global-ref ,sym)
             (let ([p (assq sym *import-calls*)])
               (and p (not (cadddr p)) (= n (caddr p)) (string=? label (cadr p))))]
           [else #f]))))

;; indirect closure call with argc+overflow CC: self, argc (actual count),
;; a0..a{K-1} (padded), overflow (excess args beyond K, else null).
(define (emit-app fop aops tail? tc?)
  (let* ([fp (emit-load-code fop)]
         [n (length aops)]
         [k *arity*]
         [slots (if (>= n k)
                    (list-head aops k) ; excess -> overflow
                    (append aops (make-list (- k n) "0")))] ; pad short calls
         [overflow (if (> n k) (emit-spill (list-tail aops k)) "null")]
         [callargs (comma-join (append (list (string-append "i64 " fop)
                                             (string-append "i64 " (number->string n)))
                                       (map (lambda (o) (string-append "i64 " o)) slots)
                                       (list (string-append "ptr " overflow))))])
    (finish-call fp callargs tail? tc?)))

;; Direct call to a known code label, passing `selfop` as the callee's self.  Two
;; call shapes share this:
;;
;;   self-app  (change: inline-fixnum-arith-and-self-calls) -- the callee IS the
;;     enclosing function, so `%self` is already a closure for it and is reused
;;     directly; nothing is loaded at all.
;;   known-app (P5-B-general) -- the callee is some other statically-known
;;     closure-block binding, so its closure value is evaluated (a local or a
;;     free-ref) and passed as self, but its code pointer is NOT loaded out of it.
;;
;; Either way the code-pointer load chain -- mask, inttoptr, load, inttoptr --
;; disappears, and the constant argc lets LLVM fold the callee's entry arity check
;; and inline it, which is where most of the win comes from.  Same slot/overflow
;; layout as emit-app.  A leading space before the label operand keeps
;; `call fastcc i64 @code_N(...)` well-formed.
(define (emit-direct-app label aops tail? tc? selfop caller-spill?)
  (let* ([n (length aops)]
         [k *arity*]
         [slots (if (>= n k) (list-head aops k) (append aops (make-list (- k n) "0")))]
         [overflow
           (cond
             [caller-spill? (set! call-spill-words (max call-spill-words (- n k)))
                            (emit-spill-stores "%callspill" (list-tail aops k))
                            "%callspill"]
             [(> n k) (emit-spill (list-tail aops k))]
             [else "null"])]
         [callargs (comma-join (append (list (string-append "i64 " selfop)
                                             (string-append "i64 " (number->string n)))
                                       (map (lambda (o) (string-append "i64 " o)) slots)
                                       (list (string-append "ptr " overflow))))]
         [r (fresh-temp)])
    (if tail?
        (begin
          (emit! (string-append r
                                " = "
                                (if tc? "musttail " "")
                                "call fastcc i64 "
                                (label-operand label)
                                "("
                                callargs
                                ")"))
          (emit! (string-append "ret i64 " r))
          #f)
        (begin
          (emit! (string-append r
                                " = call fastcc i64 "
                                (label-operand label)
                                "("
                                callargs
                                ")"))
          (when caller-spill?
            (let loop ([i 0])
              (when (< i (- n k))
                (let ([g (fresh-temp)])
                  (emit! (string-append g
                                        " = getelementptr i64, ptr %callspill, i64 "
                                        (number->string i)))
                  (emit! (string-append "store volatile i64 0, ptr " g)))
                (loop (+ i 1)))))
          r))))

(define (emit-self-app label aops tail? tc? cp)
  (emit-direct-app label aops tail? tc? cp #f))

;; (apply f a1 .. aN lst): flatten the N leading args and the elements of lst
;; into a runtime argv, load the K positional slots, and point overflow past K.
(define (emit-apply fop aops tail? tc?)
  (let* ([fp (emit-load-code fop)]
         [k *arity*]
         [n (- (length aops) 1)] ; leading (non-list) args
         [pre (list-head aops n)]
         [lst (list-ref aops n)] ; the list to spread
         [preptr (if (zero? n) "null" (emit-spill pre))]
         [m (fresh-temp)]
         [argc (fresh-temp)]
         [argv (fresh-temp)]
         [ovcmp (fresh-temp)]
         [ovg (fresh-temp)]
         [ov (fresh-temp)]
         [slots (map-lr (lambda (i) (fresh-temp)) (iota k))])
    (emit! (string-append m " = call i64 @rt_list_length(i64 " lst ")"))
    (emit! (string-append argc " = add i64 " (number->string n) ", " m))
    (emit! (string-append argv
                          " = call ptr @rt_apply_argv(i64 "
                          (number->string n)
                          ", ptr "
                          preptr
                          ", i64 "
                          lst
                          ", i64 "
                          (number->string k)
                          ")"))
    (for-each (lambda (s i)
                (let ([g (fresh-temp)])
                  (emit! (string-append g
                                        " = getelementptr i64, ptr "
                                        argv
                                        ", i64 "
                                        (number->string i)))
                  (emit! (string-append s " = load i64, ptr " g))))
              slots
              (iota k))
    (emit! (string-append ovcmp " = icmp sgt i64 " argc ", " (number->string k)))
    (emit!
      (string-append ovg " = getelementptr i64, ptr " argv ", i64 " (number->string k)))
    (emit! (string-append ov " = select i1 " ovcmp ", ptr " ovg ", ptr null"))
    (finish-call
      fp
      (comma-join (append (list (string-append "i64 " fop) (string-append "i64 " argc))
                          (map (lambda (s) (string-append "i64 " s)) slots)
                          (list (string-append "ptr " ov))))
      tail?
      tc?)))

;; K = max fixed arity, set per program
(define *arity* 0)

;; --- top-level assembly ---
(define (max-arity defs) ; K = max fixed-param count across all code defs
  (fold-left (lambda (m d)
               (match d [(code ,l ,s ,fixed ,rest ,b . ,info) (max m (length fixed))]))
             0
             defs))

(define (rt-declarations)
  (string-append
    "declare align 8 ptr @rt_alloc_words(i64)\n" ; align: see emit-alloc-closure (P6-B)
    "declare i64 @rt_cons(i64, i64)\n"
    "declare i64 @rt_car(i64)\n"
    "declare i64 @rt_cdr(i64)\n"
    "declare i64 @rt_set_car(i64, i64)\n"
    "declare i64 @rt_set_cdr(i64, i64)\n"
    "declare i64 @rt_box(i64)\n"
    "declare i64 @rt_unbox(i64)\n"
    "declare i64 @rt_set_box(i64, i64)\n"
    "declare i64 @rt_add(i64, i64)\n"
    "declare i64 @rt_sub(i64, i64)\n"
    "declare i64 @rt_mul(i64, i64)\n"
    "declare i64 @rt_div(i64, i64)\n"
    "declare i64 @rt_quotient(i64, i64)\n"
    "declare i64 @rt_remainder(i64, i64)\n"
    "declare i64 @rt_modulo(i64, i64)\n"
    "declare i64 @rt_num_eq(i64, i64)\n"
    "declare i64 @rt_lt(i64, i64)\n"
    "declare i64 @rt_make_flonum(double)\n"
    "declare i64 @rt_string_to_flonum(i64)\n"
    "declare i64 @rt_flonum_to_string(i64)\n"
    "declare i64 @rt_flonum_p(i64)\n"
    "declare i64 @rt_number_p(i64)\n"
    "declare i64 @rt_real_p(i64)\n"
    "declare i64 @rt_inexact_p(i64)\n"
    "declare i64 @rt_exact_to_inexact(i64)\n"
    "declare i64 @rt_inexact_to_exact(i64)\n"
    ;; classification / rounding / libm (change: numeric-conformance)
    "declare i64 @rt_finite_p(i64)\n"
    "declare i64 @rt_nan_p(i64)\n"
    "declare i64 @rt_flo_floor(i64)\n"
    "declare i64 @rt_flo_ceiling(i64)\n"
    "declare i64 @rt_flo_truncate(i64)\n"
    "declare i64 @rt_flo_round(i64)\n"
    "declare i64 @rt_sqrt(i64)\n"
    "declare i64 @rt_exp(i64)\n"
    "declare i64 @rt_log(i64)\n"
    "declare i64 @rt_sin(i64)\n"
    "declare i64 @rt_cos(i64)\n"
    "declare i64 @rt_tan(i64)\n"
    "declare i64 @rt_asin(i64)\n"
    "declare i64 @rt_acos(i64)\n"
    "declare i64 @rt_atan(i64)\n"
    "declare i64 @rt_atan2(i64, i64)\n"
    "declare i64 @rt_pow(i64, i64)\n"
    "declare i64 @rt_write_char(i64)\n"
    "declare i64 @rt_null_p(i64)\n"
    "declare i64 @rt_pair_p(i64)\n"
    "declare i64 @rt_procedure_p(i64)\n"
    "declare i64 @rt_make_string_1(i64)\n"
    "declare i64 @rt_make_vector_1(i64)\n"
    "declare i64 @rt_make_bytevector_1(i64)\n"
    "declare i64 @rt_port_write_string_from(i64, i64, i64)\n"
    "declare i64 @rt_port_write_string_range(i64, i64, i64, i64)\n"
    "declare i64 @rt_port_write_u8(i64, i64)\n"
    "declare i64 @rt_port_write_bytes(i64, i64, i64, i64)\n"
    "declare i64 @rt_string_copy_from(i64, i64)\n"
    "declare i64 @rt_eq_p(i64, i64)\n"
    "declare i64 @rt_eqv_p(i64, i64)\n"
    "declare i64 @rt_equal(i64, i64)\n"
    "declare i64 @rt_not(i64)\n"
    "declare i64 @rt_intern(ptr)\n"
    "declare i64 @rt_make_string(ptr, i64)\n"
    "declare i64 @rt_char_to_integer(i64)\n"
    "declare i64 @rt_integer_to_char(i64)\n"
    "declare i64 @rt_string_length(i64)\n"
    "declare i64 @rt_string_ref(i64, i64)\n"
    "declare i64 @rt_substring(i64, i64, i64)\n"
    "declare i64 @rt_string_to_symbol(i64)\n"
    "declare i64 @rt_string_eq(i64, i64)\n"
    "declare i64 @rt_string_append(i64, i64)\n"
    "declare i64 @rt_string_append_list(i64)\n"
    "declare i64 @rt_mutable_p(i64)\n"
    "declare i64 @rt_freeze(i64)\n"
    "declare i64 @rt_symbol_to_string(i64)\n"
    "declare i64 @rt_list_to_string(i64)\n"
    "declare i64 @rt_make_string_fill(i64, i64)\n"
    "declare i64 @rt_string_set(i64, i64, i64)\n"
    "declare i64 @rt_string_copy(i64)\n"
    "declare i64 @rt_make_vector(i64, i64)\n"
    "declare i64 @rt_vector_ref(i64, i64)\n"
    "declare i64 @rt_vector_set(i64, i64, i64)\n"
    "declare i64 @rt_vector_length(i64)\n"
    "declare i64 @rt_vector_p(i64)\n"
    "declare i64 @rt_make_bytevector(i64, i64)\n"
    "declare i64 @rt_bytevector_u8_ref(i64, i64)\n"
    "declare i64 @rt_bytevector_u8_set(i64, i64, i64)\n"
    "declare i64 @rt_bytevector_length(i64)\n"
    "declare i64 @rt_bytevector_p(i64)\n"
    "declare i64 @rt_hash(i64)\n"
    "declare i64 @rt_eq_hash(i64)\n"
    "declare i64 @rt_make_hash_table(i64)\n"
    "declare i64 @rt_hash_table_p(i64)\n"
    "declare i64 @rt_hash_table_spine(i64)\n"
    "declare i64 @rt_make_record_type(i64)\n"
    "declare i64 @rt_set_record_type_writer(ptr, i64, i64, i64)\n"
    "declare i64 @rt_custom_write_recur(i64, i64)\n"
    "declare i64 @rt_make_record(i64, i64)\n"
    "declare i64 @rt_record_ref(i64, i64)\n"
    "declare i64 @rt_record_set(i64, i64, i64)\n"
    "declare i64 @rt_record_of_type_p(i64, i64)\n"
    "declare i64 @rt_record_p(i64)\n"
    "declare i64 @rt_list_to_mv(i64)\n"
    "declare i64 @rt_mv_p(i64)\n"
    "declare i64 @rt_mv_to_list(i64)\n"
    "declare i64 @rt_symbol_p(i64)\n"
    "declare i64 @rt_string_p(i64)\n"
    "declare i64 @rt_char_p(i64)\n"
    "declare i64 @rt_boolean_p(i64)\n"
    "declare i64 @rt_integer_p(i64)\n"
    "declare i64 @rt_exact_p(i64)\n"
    "declare i64 @rt_read_all_stdin()\n"
    "declare i64 @rt_stdin_refill(i64)\n"
    "declare i64 @rt_stdin_drop(i64)\n"
    "declare i64 @rt_stdin_ready()\n"
    "declare i64 @rt_file_source_open(i64, i64)\n"
    "declare i64 @rt_input_refill(i64)\n"
    "declare i64 @rt_input_drop(i64, i64)\n"
    "declare i64 @rt_input_ready(i64)\n"
    "declare i64 @rt_input_close(i64)\n"
    "declare i64 @rt_no_prelude_p()\n"
    "declare i64 @rt_dump_level()\n"
    "declare i64 @rt_stderr_write(i64, i64)\n"
    "declare void @rt_set_form(ptr, i64)\n"
    "declare i64 @rt_load_request(i64, i64, i64)\n"
    "declare i64 @rt_load_invoke(i64)\n"
    "declare i64 @rt_repl_mode()\n"
    "declare i64 @rt_repl_input()\n"
    "declare i64 @rt_repl_state_ref()\n"
    "declare i64 @rt_repl_state_set(i64)\n"
    "declare i64 @rt_root_slot(ptr, i64)\n"
    "declare i64 @rt_display(i64)\n"
    "declare i64 @rt_write_val(i64)\n"
    "declare i64 @rt_write_simple_val(i64)\n"
    "declare i64 @rt_write_shared_val(i64)\n"
    "declare i64 @rt_newline()\n"
    "declare i64 @rt_eof_object()\n"
    "declare i64 @rt_eof_object_p(i64)\n"
    "declare i64 @rt_read_file(i64)\n"
    "declare i64 @rt_read_file_bytes(i64)\n"
    "declare i64 @rt_write_file_bytes(i64, i64, i64)\n"
    "declare i64 @rt_string_to_utf8(i64)\n"
    "declare i64 @rt_utf8_to_string(i64)\n"
    "declare i64 @rt_port_open_output_file(i64)\n"
    "declare i64 @rt_port_open_output_string()\n"
    "declare i64 @rt_port_output_storage(i64)\n"
    "declare i64 @rt_port_get_output_string(i64)\n"
    "declare i64 @rt_port_flush(i64)\n"
    "declare i64 @rt_port_close(i64)\n"
    "declare i64 @rt_set_current_output(i64)\n"
    "declare i64 @rt_write_string(i64)\n"
    "declare i64 @rt_port_display(i64, i64)\n"
    "declare i64 @rt_port_write(i64, i64)\n"
    "declare i64 @rt_port_write_simple(i64, i64)\n"
    "declare i64 @rt_port_write_shared(i64, i64)\n"
    "declare i64 @rt_port_newline(i64)\n"
    "declare i64 @rt_port_write_char(i64, i64)\n"
    "declare i64 @rt_port_write_string(i64, i64)\n"
    "declare i64 @rt_command_line()\n"
    "declare i64 @rt_platform_features()\n"
    "declare i64 @rt_get_environment_variable(i64)\n"
    "declare i64 @rt_get_environment_variables()\n"
    "declare i64 @rt_current_jiffy()\n"
    "declare i64 @rt_current_second()\n"
    "declare i64 @rt_process_exit(i64)\n"
    "declare i64 @rt_process_emergency_exit(i64)\n"
    "declare i64 @rt_list_length(i64)\n"
    "declare i64 @rt_build_rest(i64, i64, i64, ptr, ptr)\n"
    "declare ptr @rt_apply_argv(i64, ptr, i64, i64)\n"
    "declare void @rt_arity_error(i64, i64, ptr)\n"
    ;; the operator tag test, called before every INDIRECT call (design D6)
    "declare void @rt_check_callable(i64)\n"
    "declare i64 @rt_error(i64, i64)\n"
    "declare i64 @rt_raise(i64)\n"
    "declare i64 @rt_make_error_object(i64, i64)\n"
    "declare i64 @rt_make_error_object_kind(i64, i64, i64)\n"
    "declare i64 @rt_error_object_kind(i64)\n"
    "declare i64 @rt_set_trap_raiser(ptr, i64)\n"
    "declare i64 @rt_trap_object()\n"
    "declare i64 @rt_file_exists_p(i64)\n"
    "declare i64 @rt_delete_file(i64)\n"
    "declare i64 @rt_filesystem_directory_list(i64)\n"
    "declare i64 @rt_filesystem_directory_status(i64)\n"
    "declare i64 @rt_filesystem_symlink_status(i64)\n"
    "declare i64 @rt_filesystem_replace_file(i64, i64)\n"
    "declare i64 @rt_filesystem_create_directory(i64)\n"
    "declare i64 @rt_filesystem_delete_directory(i64, i64)\n"
    "declare i64 @rt_process_spawn(i64, i64, i64)\n"
    "declare i64 @rt_process_read_all(i64)\n"
    "declare i64 @rt_process_wait(i64)\n"
    "declare i64 @rt_random_entropy(i64)\n"
    "declare i64 @rt_escape_frame()\n"
    "declare i64 @rt_escape_to(i64, i64)\n"
    "declare i64 @rt_escape_live_p(i64)\n"
    "declare i64 @rt_run_guarded(ptr, i64)\n"
    "declare i64 @rt_error_object_p(i64)\n"
    "declare i64 @rt_error_object_message(i64)\n"
    "declare i64 @rt_error_object_irritants(i64)\n"
    ;; LLVM overflow-checked arithmetic, used by the inline fixnum fast path
    ;; (change: fixnum-overflow-trap).  Each returns { i64 result, i1 overflowed }.
    "declare {i64, i1} @llvm.sadd.with.overflow.i64(i64, i64)\n"
    "declare {i64, i1} @llvm.ssub.with.overflow.i64(i64, i64)\n"
    "declare {i64, i1} @llvm.smul.with.overflow.i64(i64, i64)\n\n"))

;; --- procedure descriptors (change: add-static-error-context, design D2) --------
;; A named code block's { name, file, line } as a private constant, so an arity error
;; can say whose arity it was and where that procedure is defined.  Only the error branch
;; references it; the successful path is unchanged.  FILE is NULL for source with no file.
;; The descriptor of the code def being emitted, or #f (anonymous: pass null).
(define *code-descriptor* #f)
(define (procedure-descriptor-global info)
  (let* ([name (car (emit-cstring-global "@.str.proc." (car info)))]
         [file (if (cadr info) (location-file-global (cadr info)) "null")]
         [g (string-append "@.proc." (number->string sym-n))]
         [def (string-append g
                             " = private unnamed_addr constant { ptr, ptr, i64 } { ptr "
                             name
                             ", ptr "
                             file
                             ", i64 "
                             (number->string (caddr info))
                             " }\n")])
    (set! sym-n (+ sym-n 1))
    (set! sym-globals (cons def sym-globals))
    g))

;; entry arity check: fixed callee requires argc == f, variadic requires
;; argc >= f; a mismatch calls rt_arity_error (which aborts).  Leaves emission
;; positioned in a fresh "ok" block.
(define (emit-arity-check f rest?)
  (let* ([ok (fresh-temp)] [errbb (fresh-bb "arityerr")] [okbb (fresh-bb "argok")])
    (emit! (string-append ok
                          " = icmp "
                          (if rest? "sge" "eq")
                          " i64 %argc, "
                          (number->string f)))
    (emit! (string-append "br i1 " ok ", label %" okbb ", label %" errbb))
    (start-bb errbb)
    (emit! (string-append "call void @rt_arity_error(i64 "
                          (number->string f)
                          ", i64 %argc, ptr "
                          (or *code-descriptor* "null")
                          ")"))
    (emit! "unreachable")
    (start-bb okbb)))

;; variadic callee prologue: spill the K positional slots into an array and call
;; rt_build_rest to collect args [f, argc) (positional excess + overflow) into a
;; list.  Returns the operand holding that list.
;;
;; The array is %restspill, a stack slot the entry block allocates (emit-rest-spill),
;; not a heap block (change: remove-hot-path-overheads, design D7; docs/PERFORMANCE.md
;; P36): rt_build_rest reads it once, immediately, and keeps nothing.  The Scheme
;; thread's stack is scanned by the collector, so the staged values stay visible while
;; rt_build_rest allocates the list.  The slot is dead before any tail call and never
;; passed to one, so the body's musttail calls are unaffected. A variadic callee
;; still receives heap overflow storage for excess arguments.
(define (emit-rest-spill k) ; in the entry block, before anything else
  (when (> k 0)
    (emit!
      (string-append "%restspill = alloca [" (number->string k) " x i64], align 8"))))

(define (emit-build-rest f k)
  ;; let* (not let): storing the slots emits instructions and allocates temps, so it
  ;; MUST happen before the result temp -- a parallel `let` evaluates these two
  ;; side-effecting inits in host order (Chez right-to-left vs Emit left-to-right),
  ;; which numbered the spill and the result differently on the two paths and broke
  ;; the cross-path byte-identity of every unit exporting a variadic procedure
  ;; (issue #11; same rule as the global-set!/ev-if/et-if sites, fix-emit-eval-order).
  (let* ([slots
           (if
             (> k 0)
             (begin
               (for-each
                 (lambda (i)
                   (let ([g (fresh-temp)])
                     (emit! (string-append g
                                           " = getelementptr i64, ptr %restspill, i64 "
                                           (number->string i)))
                     (emit!
                       (string-append "store i64 %a" (number->string i) ", ptr " g))))
                 (iota k))
               "%restspill")
             "null")]
         [r (fresh-temp)])
    (emit! (string-append r
                          " = call i64 @rt_build_rest(i64 %argc, i64 "
                          (number->string f)
                          ", i64 "
                          (number->string k)
                          ", ptr "
                          slots
                          ", ptr %overflow)"))
    r))

;; Operand for fixed parameter I under pinned arity K: its positional slot, or a
;; load from the overflow vector for a parameter past K.
(define (emit-fixed-param i k)
  (if (< i k)
      (string-append "%a" (number->string i))
      (let* ([g (fresh-temp)] [v (fresh-temp)])
        (emit! (string-append g
                              " = getelementptr i64, ptr %overflow, i64 "
                              (number->string (- i k))))
        (emit! (string-append v " = load i64, ptr " g))
        v)))

;; The two-argument entry of a variadic primitive's eta (change: remove-hot-path-overheads,
;; design D6).  A rest-only body that begins with the %binary-entry marker gets, ahead of
;; its rest-list prologue, a branch that returns the binary result when argc is 2.  The
;; result is the IL a direct two-argument call lowers to, emitted through `et` with the
;; two positional registers bound, so the inline fixnum path and the error a bad operand
;; raises are the direct call's.  The comparison kinds follow the pairwise rule of
;; cmp-pair-il (src/parse.ss) and cmp-pair (src/passes/expand.ss), which is what makes
;; `(<= +nan.0 1.0)` false here too.  Any other body, and any other argc, is untouched.
(define (binary-entry-il raw kind)
  (let ([x '(local %binary-entry-x)] [y '(local %binary-entry-y)])
    (case kind
      [(sum product str diff quot cmp) `(primcall ,raw ,x ,y)]
      [(cmp-rev) `(primcall ,raw ,y ,x)]
      [(cmp-le) `(if (primcall ,raw ,x ,y) (const #t) (primcall %= ,x ,y))]
      [(cmp-ge) `(if (primcall ,raw ,y ,x) (const #t) (primcall %= ,x ,y))]
      [else #f])))

(define (emit-binary-entry fixed rest body k)
  (match body
    [(seq (primcall %binary-entry (const ,raw) (const ,kind)) ,fold)
      (let ([il (binary-entry-il raw kind)])
        (when (and rest (null? fixed) il (>= k 2)) ; %a1 exists only when K >= 2
          (let* ([two (fresh-temp)]
                 [binbb (fresh-bb "binary")]
                 [foldbb (fresh-bb "fold")])
            (emit! (string-append two " = icmp eq i64 %argc, 2"))
            (emit! (string-append "br i1 " two ", label %" binbb ", label %" foldbb))
            (start-bb binbb)
            (et il '((%binary-entry-x . "%a0") (%binary-entry-y . "%a1")) "%self" #t)
            (start-bb foldbb))))]
    [else (void)]))

;; Emit one callable entry for a lifted body.  MODE is #f for the ordinary entry.  For a
;; variadic procedure, 'minimum selects the exact-minimum entry: the lowering proof
;; supplies the accepted argc, and the rest binding is therefore the empty list without a
;; spill or runtime call.  'optional selects the minimum + 1 entry of a body that only
;; takes its rest list apart (design D7): the extra argument is loaded as fixed parameter
;; f, bound to the rest name, and optional-entry-body rewrites the body's four uses of the
;; list around it, so no list is built.  ANALYSIS-LABEL remains the ordinary label so every
;; entry uses the same self-call facts for flonum-region selection.
(define (emit-code-entry label analysis-label fixed rest body0 k mode)
  (let* ([f (length fixed)]
         [argdecls
           (comma-join
             (append
               (list "i64 %self" "i64 %argc")
               (map (lambda (i) (string-append "i64 %a" (number->string i))) (iota k))
               (list "ptr %overflow")))])
    (start-function)
    (when (and rest (not mode)) (emit-rest-spill k))
    (unless mode (emit-arity-check f rest))
    (unless mode (emit-binary-entry fixed rest body0 k))
    ;; Fixed parameter i < K arrives in slot %a<i>; one at i >= K arrives in the
    ;; caller's overflow vector at index i-K (issue #215).  The arity check above
    ;; (or the minimum entry's static proof) guarantees argc >= f, so the vector is
    ;; non-null and long enough whenever a load runs, and loading here, before any
    ;; call, keeps the values safe from a later tail call reusing the slots.  let*:
    ;; these loads and the rest-list build both emit, so their order is fixed.
    (let* ([ops (map-lr (lambda (i) (emit-fixed-param i k)) (iota f))]
           [env0 (map cons fixed ops)]
           [env (if rest
                    (cons (cons rest
                                (case mode
                                  [(minimum) "2"]
                                  [(optional) (emit-fixed-param f k)]
                                  [else (emit-build-rest f k)]))
                          env0)
                    env0)]
           [body (if (eq? mode 'optional) (optional-entry-body rest body0) body0)]
           [saved-fset *fset*]
           [selfargs (collect-self-app-args body analysis-label)]
           [loop-index (and (not rest)
                            (<= f k)
                            (flonum-loop-index fixed body analysis-label selfargs))])
      ;; flonum-stable params of THIS code block drive f64 region selection in
      ;; its body (change: flonum-unboxing).  Empty for flonum-free code, so
      ;; emission is unchanged there.  Save/restore keeps each def independent.
      (set! *fset* (compute-flonum-params fixed selfargs))
      (if loop-index
          (emit-flonum-loop fixed ops body loop-index)
          (et body env "%self" #t))
      (set! *fset* saved-fset))
    (string-append "define fastcc i64 "
                   (label-operand label)
                   "("
                   argdecls
                   ") {\n"
                   (function-lines)
                   "}\n\n")))

;; The optional entry's body (design D7): with the rest name bound to the one extra
;; argument, `(%car r)` is that argument, `(%cdr r)` the empty list, `(%null? r)` false,
;; and `(%pair? r)` true.  lower admitted the body only if these are its sole uses of r.
(define (optional-entry-body r e)
  (cond
    [(not (pair? e)) e]
    [(eq? (car e) 'const) e]
    [(and (eq? (car e) 'primcall)
          (pair? (cddr e))
          (null? (cdddr e))
          (equal? (caddr e) (list 'local r))
          (memq (cadr e) '(%null? %pair? %car %cdr))) (case (cadr e)
                                                        [(%null?) '(const #f)]
                                                        [(%pair?) '(const #t)]
                                                        [(%car) (caddr e)]
                                                        [else '(const ())])]
    [else (optional-entry-map r e)]))

;; optional-entry-body over every element of the possibly improper list E.
(define (optional-entry-map r e)
  (cond
    [(pair? e) (cons (optional-entry-body r (car e)) (optional-entry-map r (cdr e)))]
    [else e]))

(define (emit-code-def def k)
  (match def
    [(code ,label ,self ,fixed ,rest ,body . ,info)
      (set! *code-descriptor*
        (and (pair? info) (car info) (procedure-descriptor-global (car info))))
      (let* ([ordinary (emit-code-entry label label fixed rest body k #f)]
             [minimum (if rest
                          (emit-code-entry (minimum-entry-label label)
                                           label
                                           fixed
                                           rest
                                           body
                                           k
                                           'minimum)
                          "")]
             [optional-label (code-optional-label def)]
             [optional
               (if optional-label
                   (emit-code-entry optional-label label fixed rest body k 'optional)
                   "")])
        (string-append ordinary minimum optional))]))

(define (emit-entry entry)
  (start-function)
  (et entry '() #f #f) ; ccc, no closure, regular calls
  (string-append "define i64 @scheme_entry() {\n" (function-lines) "}\n"))

(define (emit-program prog)
  (reset-emit!)
  (set! *emit-unit* program-unit) ; a program's own globals are unprefixed
  (match prog
    [(program ,defs ,entry)
      (set! *arity* (max-arity defs))
      (reset-symbols!)
      (set! cache-pair-literals? #t)
      ;; emit bodies first (populating the symbol-global accumulator), then
      ;; assemble with the private string constants prepended to the module.
      (let* ([body (concat-strings (map-lr (lambda (d) (emit-code-def d *arity*))
                                           defs))]
             [ent (emit-entry entry)])
        (string-append (rt-declarations)
                       (symbol-globals)
                       body
                       ent
                       (emit-apply0-trampoline *arity*)))]))

;; --- REPL emission: persistent globals + per-form entry thunks ------------
;; In a persistent session, closures built by one form's module are called from
;; later forms' modules, so the shared closure arity K must be identical across
;; every module (design D6).  REPL emission therefore pins K to a session-wide
;; constant instead of the per-program max.
(define repl-arity 8)

;; The compilation unit whose top-level globals are being emitted (change:
;; module-resolution-scaffold).  The program / REPL unit is the empty prefix, so
;; global names are unchanged; Stage 1 sets it per library so a library's globals
;; carry its "L:" prefix.  Mirrors lower.ss's `*unit*` for code-block labels.
(define *emit-unit* program-unit)
(define *emit-owned-globals* '())

;; LLVM global operand for a (generation-mangled, possibly non-identifier)
;; top-level symbol, named through `mangle` against the current emit unit (the
;; program/REPL unit is the empty prefix, so the operand is byte-identical).
;; Names are quoted so characters like ? ! - > are legal.
;;
;; An IMPORTED reference (change: module-generalize) already carries its exporter's
;; fully unit-qualified symbol (`b:add1`, containing the unit separator `:`), so it
;; must NOT be re-mangled against THIS unit -- else a library `(a)` referencing
;; `(b)`'s export would emit `@"a:b:add1"`.  A `:` is the unit separator (mirrors
;; label-has-colon? for code labels), so a symbol that already contains one is
;; emitted verbatim unless the unit actually defines that slot. Frontend lowering
;; keeps ordinary local targets colon-free; generated backend helpers may still
;; contain a separator, so library emission records ownership explicitly.
(define (global-operand s)
  (let ([str (if (symbol? s) (symbol->string s) s)])
    (if (and (label-has-colon? str) (not (memq s *emit-owned-globals*)))
        (string-append "@\"" str "\"") ; imported: already qualified
        (string-append "@\"" (mangle *emit-unit* s) "\"")))) ; own: qualify to this unit

;; Scan an L-code program for the persistent globals it defines (global-set!
;; targets) and references (global-ref / global-set! targets).
(define (repl-scan-globals prog)
  (let ([defd '()] [refd '()])
    (define (S e)
      (match e
        [(const ,d) (void)]
        [(local ,x) (void)]
        [(free-ref ,i) (void)]
        [(global-ref ,s) (set! refd (union refd (list s)))]
        [(global-set! ,s ,e) (set! defd (union defd (list s)))
                             (set! refd (union refd (list s)))
                             (S e)]
        [(if ,a ,b ,c) (S a) (S b) (S c)]
        [(seq ,a ,b) (S a) (S b)]
        [(primcall ,op . ,args) (for-each S args)]
        [(let ,binds ,body) (for-each (lambda (b) (S (cadr b))) binds) (S body)]
        [(make-closure ,label ,caps) (for-each S caps)]
        [(closure-block ,entries ,body)
          (for-each (lambda (en) (for-each S (caddr en))) entries)
          (S body)]
        [(app ,f ,args) (S f) (for-each S args)]
        [(apply-app ,f ,args) (S f) (for-each S args)]
        [(self-app ,label ,args) (for-each S args)] ; label is static; no callee to walk
        [(known-app ,label ,f ,args) (S f) (for-each S args)]))
    (match prog
      [(program ,cdefs ,entry)
        (for-each
          (lambda (d) (match d [(code ,l ,self ,fixed ,rest ,body . ,info) (S body)]))
          cdefs)
        (S entry)])
    (list defd refd)))

;; --- external code labels (change: cross-unit-direct-calls) ------------------
;; A cross-unit direct call names a code label another unit defines, so the calling
;; module must `declare` it -- the same treatment an imported global gets, and it
;; resolves the same way (at link time for the AOT path, in the JIT's dylib for the
;; development path).  No linkage change is needed on the defining side: a library's code
;; labels are already emitted with default (external) linkage.
;;
;; The set is recovered from the lowered form rather than threaded down, so one
;; scan serves every module shape.  A `known-app` label is external exactly when
;; this module does not define it -- an intra-unit known call (P5-B-general) names
;; a label right here, a cross-unit one does not.  Labels are STRINGS, so
;; membership must compare by string=?: the same label text reaches the scanner as
;; two different objects (one built by lower for the code def, one carried in the
;; import table).
(define (label-mem? l ls)
  (cond [(null? ls) #f] [(string=? l (car ls)) #t] [else (label-mem? l (cdr ls))]))

;; -> the direct-called-but-not-defined labels across a LIST of lowered progs (a
;; library unit and the REPL batch are several progs; a program is one), in first-use
;; order so the emitted declares are deterministic on both hosts.
(define (scan-external-labels progs)
  (let ([used '()] [defined '()])
    (define (U l) (unless (label-mem? l used) (set! used (cons l used))))
    (define (S e)
      (match e
        [(const ,d) (void)]
        [(local ,x) (void)]
        [(free-ref ,i) (void)]
        [(global-ref ,s) (void)]
        [(global-set! ,s ,e) (S e)]
        [(if ,a ,b ,c) (S a) (S b) (S c)]
        [(seq ,a ,b) (S a) (S b)]
        [(primcall ,op . ,args) (for-each S args)]
        [(let ,binds ,body) (for-each (lambda (b) (S (cadr b))) binds) (S body)]
        [(make-closure ,label ,caps) (for-each S caps)]
        [(closure-block ,entries ,body)
          (for-each (lambda (en) (for-each S (caddr en))) entries)
          (S body)]
        [(app ,f ,args) (S f) (for-each S args)]
        [(apply-app ,f ,args) (S f) (for-each S args)]
        [(self-app ,label ,args) (for-each S args)] ; always this module's own
        [(known-app ,label ,f ,args) (U label) (S f) (for-each S args)]))
    (for-each
      (lambda (prog)
        (match prog
          [(program ,cdefs ,entry)
            (for-each (lambda (d)
                        (match d
                          [(code ,l ,self ,fixed ,rest ,body . ,info)
                            (set! defined
                              (if rest
                                  (cons (minimum-entry-label l) (cons l defined))
                                  (cons l defined)))
                            (let ([o (code-optional-label d)])
                              (when o (set! defined (cons o defined))))
                            (S body)]))
                      cdefs)
            (S entry)]))
      progs)
    (filter (lambda (l) (not (label-mem? l defined))) (reverse used))))

;; `declare fastcc i64 @"L:code:f"(i64, i64, i64 x K, ptr)` -- the parameter list of
;; emit-code-def, unnamed.  K must be the module's closure arity, or the declared
;; type would not match the definition's.
(define (external-label-decls labels k)
  (concat-strings
    (map (lambda (l)
           (string-append "declare fastcc i64 "
                          (label-operand l)
                          "("
                          (comma-join (append (list "i64" "i64")
                                              (map (lambda (i) "i64") (iota k))
                                              (list "ptr")))
                          ")\n"))
         labels)))

(define (emit-named-entry entry name) ; ccc thunk @name returning the value
  (start-function)
  (et entry '() #f #f)
  (string-append "define i64 @" name "() {\n" (function-lines) "}\n\n"))

;; Emit ONE module holding a whole session's worth of forms: every form's code
;; defs, one @__repl_N thunk per form, a single definition of each persistent
;; global slot, and a @scheme_entry that runs the thunks in order and returns
;; the last form's value.  This drives the batch-JIT validation of the
;; persistent-globals model (design D5 stage 1) with no separate-module linking.
;; The batch entry is @scheme_entry by default (the AOT/batch-JIT validators link
;; it against the runtime's main, which calls scheme_entry).  The interactive REPL
;; host, however, ALSO links the embedded compiler's own ccc @scheme_entry, so its
;; prelude batch needs a DISTINCT entry name or JIT->lookup would resolve to the
;; linked compiler instead of this module (change: repl-embedded-incremental).
;; emit-repl-batch-named takes that name; emit-repl-batch keeps the old default.
(define (emit-repl-batch progs) (emit-repl-batch-named progs "scheme_entry"))
(define (emit-repl-batch-named progs entry-name)
  (reset-emit!)
  (reset-symbols!)
  (set! *arity* repl-arity)
  (let loop ([ps progs]
             [n 1]
             [bodies '()]
             [thunks '()]
             [defd '()]
             [calls '()]
             [last #f])
    (if (null? ps)
        (let* ([slots (apply
                        string-append
                        (map (lambda (s)
                               (string-append (global-operand s) " = global i64 0\n"))
                             defd))]
               ;; imported code labels the batch direct-calls (cross-unit-direct-calls)
               [ldecls (external-label-decls (scan-external-labels progs) repl-arity)]
               [entry (string-append "define i64 @"
                                     entry-name
                                     "() {\nentry:\n"
                                     (concat-strings (reverse calls))
                                     "  ret i64 "
                                     (or last "2")
                                     "\n}\n")])
          (string-append (rt-declarations)
                         (symbol-globals)
                         ldecls
                         slots
                         (concat-strings (reverse bodies))
                         (concat-strings (reverse thunks))
                         entry
                         (emit-apply0-trampoline repl-arity)))
        (let* ([prog (car ps)]
               [fd+rd (repl-scan-globals prog)]
               [fd (car fd+rd)]
               [rd (cadr fd+rd)])
          (match prog
            [(program ,cdefs ,e)
              (let* ([body (concat-strings
                             (map-lr (lambda (d) (emit-code-def d repl-arity)) cdefs))]
                     [name (string-append "__repl_" (number->string n))]
                     [thunk (emit-named-entry e name)]
                     [r (string-append "%r" (number->string n))]
                     [call (string-append "  " r " = call i64 @" name "()\n")])
                (loop (cdr ps)
                      (+ n 1)
                      (cons body bodies)
                      (cons thunk thunks)
                      (union defd fd)
                      (cons call calls)
                      r))])))))

;; Emit ONE form as its own module for the persistent ORC/LLJIT host: globals it
;; defines get a slot definition, globals it only references (defined by earlier
;; forms) are declared `external` and resolve in the JIT to the module that
;; defined them.  The single entry thunk @__repl_N returns the form's value.
;; Returns (list module-text entry-name defined-globals).
;;
;; This referenced-but-not-defined -> `external global i64` path is exactly the
;; hook an `imported` binding reuses (change: module-resolution-scaffold): the
;; resolver names an imported reference as a (global-ref sym) into another unit's
;; slot, which is referenced-not-defined here and so lands in `external` below.
;; No imported bindings are produced in this change, so this stays unexercised
;; until Stage 1 populates imports.
;; `prior` (optional) lists the global slots the SESSION has already emitted, so a
;; form that merely ASSIGNS an existing global does not re-define its slot (issue
;; #5).  Both a define and a `set!` lower to `global-set!`, so the L-code alone
;; cannot tell "introduces this slot" from "stores into that one" -- before `set!`
;; on a global was allowed, every `global-set!` came from a define and so always
;; introduced a fresh generation, and scanning the form was enough.  Now it is not:
;; without `prior`, `(set! n 7)` would emit a second `@"n.g0" = global i64 0` and the
;; JIT would reject the module with a duplicate-definition error.  Defaults to '()
;; (every scanned global is new), which is the old behaviour exactly.  It may also be a
;; procedure answering whether a slot is prior, which is how a REPL session passes its
;; environment's slots without listing them (issue #270; change:
;; repl-incremental-session-index, design D6).
(define (emit-repl-module prog n . opt)
  (reset-emit!)
  (reset-symbols!)
  (set! *arity* repl-arity)
  (let* ([prior (if (pair? opt) (car opt) '())]
         [defd+refd (repl-scan-globals prog)]
         ;; slots THIS form introduces
         [defd (if (procedure? prior)
                   (filter (lambda (s) (not (prior s))) (car defd+refd))
                   (diff (car defd+refd) prior))]
         [refd (cadr defd+refd)])
    (let ([external (diff refd defd)]
          [name (string-append "__repl_" (number->string n))])
      (match prog
        [(program ,cdefs ,entry)
          ;; emit bodies first so symbol-globals is populated before it is read
          (let* ([body (concat-strings (map-lr (lambda (d) (emit-code-def d repl-arity))
                                               cdefs))]
                 [thunk (emit-named-entry entry name)]
                 [exts (concat-strings
                         (map (lambda (s)
                                (string-append (global-operand s)
                                               " = external global i64\n"))
                              external))]
                 ;; imported code labels this form direct-calls (change:
                 ;; cross-unit-direct-calls) -- the JIT resolves them in the
                 ;; already-loaded unit's dylib, as it does the externals above.
                 [ldecls (external-label-decls (scan-external-labels (list prog))
                                               repl-arity)]
                 [slots (apply
                          string-append
                          (map (lambda (s)
                                 (string-append (global-operand s) " = global i64 0\n"))
                               defd))])
            (list (string-append (rt-declarations)
                                 exts
                                 ldecls
                                 slots
                                 (symbol-globals)
                                 body
                                 thunk
                                 (emit-apply0-trampoline repl-arity))
                  name
                  defd))]))))

;; ============================================================================
;; Module artifacts (change: module-artifacts-vertical-slice)
;; ============================================================================

;; @scheme_entry for a program that imports libraries: call each library's
;; one-shot @"L:__init" (declared external) before the program body, so every
;; imported global is populated before first use (generalizes emit-entry).
;; `init-libs` is the WHOLE transitive import closure in dependency (topological)
;; order (change: module-generalize) -- not just the direct imports -- so a
;; transitively-imported library is initialized before the dependent that uses it.
;; The one-shot @"L:__inited" guard makes a diamond's shared unit run once.
(define (emit-entry/inits entry init-libs)
  (start-function)
  (for-each
    (lambda (lib) (emit! (string-append "call i64 @\"" (mangle lib "__init") "\"()")))
    init-libs)
  (et entry '() #f #f)
  (string-append "define i64 @scheme_entry() {\n" (function-lines) "}\n"))

;; A program module that imports libraries.  Like emit-program, but pins the
;; closure arity K to repl-arity (the shared cross-module closure ABI, matching
;; the libraries' own K), declares each imported global `external`, declares each
;; closure library's __init, and runs those inits first in @scheme_entry.
;;   init-libs     : the transitive import closure in topological order (each a
;;                   list of symbol parts) -- every unit whose __init to call/declare
;;   imported-syms : mangled symbols the program references as externals (its DIRECT
;;                   imports' exports; transitive exports are not visible to it)
(define (emit-program-with-imports prog init-libs imported-syms)
  (reset-emit!)
  (set! *emit-unit* program-unit) ; the program's own globals are unprefixed
  (match prog
    [(program ,defs ,entry)
      (set! *arity* repl-arity)
      (reset-symbols!)
      (set! cache-pair-literals? #t)
      (let* ([body (concat-strings (map-lr (lambda (d) (emit-code-def d *arity*))
                                           defs))]
             [ent (emit-entry/inits entry init-libs)]
             [gdecls (concat-strings (map (lambda (s)
                                            (string-append (global-operand s)
                                                           " = external global i64\n"))
                                          imported-syms))]
             [idecls (concat-strings (map (lambda (lib)
                                            (string-append "declare i64 @\""
                                                           (mangle lib "__init")
                                                           "\"()\n"))
                                          init-libs))]
             ;; the imported code labels this program direct-calls (change:
             ;; cross-unit-direct-calls); empty when it direct-calls none, so a
             ;; program importing only values is byte-identical to before.
             [ldecls (external-label-decls (scan-external-labels (list prog)) *arity*)])
        (string-append (rt-declarations)
                       gdecls
                       idecls
                       ldecls
                       (symbol-globals)
                       body
                       ent
                       (emit-apply0-trampoline *arity*)))]))

;; Emit a library UNIT module for `library-name` from its lowered form-progs.
;; Mirrors emit-repl-batch-named, but every unit-owned symbol is qualified via
;; *emit-unit* (globals @"L:x", code labels @"L:code_N"); per-form init thunks are
;; qualified @"L:__init_N" (no cross-library collision); the aggregate entry is a
;; one-shot @"L:__init" guarded by @"L:__inited"; and there is NO @scheme_entry.
;; Globals get default (external) linkage so importers resolve them by name.
;; A body's location marker lowers to a prog of its own, which would cost an __init_N
;; thunk and its call per form.  Fold each one into the entry of the prog after it, so the
;; marker runs first in that form's thunk (change: add-static-error-context).  A marker
;; with no form after it, or followed by another marker -- its form was shaken out --
;; locates nothing and is dropped.
(define (location-only-prog? p)
  (match p
    [(program ,cdefs (primcall %form-location (const ,f) (const ,l))) (null? cdefs)]
    [,_ #f]))
(define (fold-location-progs progs)
  (cond
    [(null? progs) (quote ())]
    [(not (location-only-prog? (car progs)))
      (cons (car progs) (fold-location-progs (cdr progs)))]
    [(or (null? (cdr progs)) (location-only-prog? (cadr progs)))
      (fold-location-progs (cdr progs))]
    [else (let ([marker (caddr (car progs))])
            (match (cadr progs)
              [(program ,cdefs ,e)
                (cons (list (quote program) cdefs (list (quote seq) marker e))
                      (fold-location-progs (cddr progs)))]))]))

(define (emit-library-batch progs0 library-name known-procs)
  (define progs (fold-location-progs progs0))
  (reset-emit!)
  (reset-symbols!)
  (set! cache-pair-literals? #t)
  ;; The call interface is complete only after lowering the entire unit,
  ;; including assignments in bodies and commands that follow the call site.
  (set! unit-fixed-calls (make-eq-hash-table))
  (for-each
    (lambda (p) (when (null? (cdddr p)) (hash-table-set! unit-fixed-calls (car p) p)))
    known-procs)
  (set! *emit-unit* library-name)
  ;; Ownership, not spelling, distinguishes local slots from imported targets.
  ;; Hygienic introduced names and source identifiers may contain colons.
  (set! *emit-owned-globals*
    (apply append (map (lambda (p) (car (repl-scan-globals p))) progs)))
  (set! *arity* repl-arity)
  (let ([qop (lambda (nm)
               (string-append "@\"" (mangle library-name nm) "\""))]) ; @-operand
    (let loop ([ps progs]
               [n 1]
               [bodies '()]
               [thunks '()]
               [defd '()]
               [refd '()]
               [calls '()])
      (if
        (null? ps)
        ;; A transitively-imported global (change: module-generalize) is referenced
        ;; but not defined by this unit; declare it `external` so it resolves at
        ;; link/load time to the exporter.  For an import-free library `external`
        ;; is empty, so the emitted bytes are unchanged (Stage 1 byte-identity).
        (let* ([flag (qop "__inited")]
               [flagdef (string-append flag " = global i64 0\n")]
               [external (diff refd defd)]
               [exts (concat-strings (map (lambda (s)
                                            (string-append (global-operand s)
                                                           " = external global i64\n"))
                                          external))]
               ;; a library may direct-call ANOTHER library's export (change:
               ;; cross-unit-direct-calls); declare each such label, exactly as the
               ;; transitively-imported globals above are declared.
               [ldecls (external-label-decls (scan-external-labels progs) repl-arity)]
               [slots (apply
                        string-append
                        (map (lambda (s)
                               (string-append (global-operand s) " = global i64 0\n"))
                             defd))]
               [init (string-append "define i64 "
                                    (qop "__init")
                                    "() {\n"
                                    "entry:\n"
                                    "  %f = load i64, ptr "
                                    flag
                                    "\n"
                                    "  %c = icmp ne i64 %f, 0\n"
                                    "  br i1 %c, label %already, label %run\n"
                                    "already:\n"
                                    "  ret i64 2\n"
                                    "run:\n"
                                    "  store i64 8, ptr "
                                    flag
                                    "\n"
                                    (concat-strings (reverse calls))
                                    "  ret i64 2\n}\n")])
          (string-append (rt-declarations)
                         (symbol-globals)
                         exts
                         ldecls
                         flagdef
                         slots
                         (concat-strings (reverse bodies))
                         (concat-strings (reverse thunks))
                         init
                         (emit-apply0-trampoline repl-arity)))
        (let* ([prog (car ps)]
               [fd+rd (repl-scan-globals prog)]
               [fd (car fd+rd)]
               [rd (cadr fd+rd)])
          (match prog
            [(program ,cdefs ,e)
              (let* ([body (concat-strings
                             (map-lr (lambda (d) (emit-code-def d repl-arity)) cdefs))]
                     [tname (string-append
                              "\""
                              (mangle library-name
                                      (string-append "__init_" (number->string n)))
                              "\"")]
                     [thunk (emit-named-entry e tname)]
                     [call (string-append "  call i64 @" tname "()\n")])
                (loop (cdr ps)
                      (+ n 1)
                      (cons body bodies)
                      (cons thunk thunks)
                      (union defd fd)
                      (union refd rd)
                      (cons call calls)))]))))))
