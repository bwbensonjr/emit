;;; internal.sld -- GENERATED from src/prelude.scm by tools/gen-scheme-base.ss
;;; -- DO NOT EDIT BY HAND.  Edit src/prelude.scm (or the partition in
;;; src/prelude-surface.scm) and regenerate; guarded by
;;; test/scheme-base-gen-check.sh.
;;;
;;; One member of the prelude's partition: the definitions the declaration
;;; homes here, exporting the declared public ones.  Private helpers and the
;;; derived-form macros stay in the body, where the exported procedures still
;;; call them.  One export per line, so a surface change is a reviewable
;;; one-line diff.
(define-library (emit internal)
  (export
    and
    or
    when
    unless
    let*
    cond
    caaar
    caadr
    cadar
    caddr
    cdaar
    cdadr
    cddar
    cdddr
    filter
    fold-right
    cadddr
    iota
    void
    %digit-in-radix
    %radix-digits
    %string->int
    *winds*
    %unwind-to
    unwind-all!
    dynamic-wind
    list->bytevector
    rd-ws?
    rd-digit?
    rd-delim?
    rd-fail-code
    rd-fail?
    rd-fail-pos
    rd-fail
    rd-more
    rd-set-more!
    rd-refill
    rd-view-past
    rd-latest
    rd-state
    rd-state-from-cell
    rd-state-child
    rd-fold?
    rd-set-fold!
    rd-match-at?
    rd-directive-end
    rd-skip-line
    rd-block-open?
    rd-skip-block
    rd-skip-ws
    rd-token-end
    rd-all-digits?
    rd-numeric?
    rd-digits
    rd-digits-neg
    rd-parse-int
    rd-dotchar?
    rd-exp-char?
    rd-sign-char?
    rd-scan-digits
    rd-flonum?
    rd-ci=?
    rd-nonfinite
    rd-radix-letter
    rd-exactness-letter
    rd-scan-prefixes
    rd-radix-scan
    rd-rational-body?
    rd-exactness-apply
    rd-body-number
    rd-number
    rd-number-start?
    rd-number-reason?
    rd-fold-char
    rd-fold-token
    rd-atom
    rd-token-at
    rd-hex-digit
    rd-hex-digit?
    rd-hex
    rd-str-esc
    rd-intraline
    rd-line-continuation
    rd-string
    rd-label-find
    rd-label-add!
    rd-placeholder
    rd-placeholder?
    rd-placeholder-entry
    rd-seen?
    rd-label-scan
    rd-resolve
    rd-finish
    rd-label
    rd-hash
    rd-char-name
    rd-char-hex
    rd-char
    rd-bar
    rd-quote
    rd-quasi
    rd-unquote
    rd-dot?
    rd-append-reverse
    rd-datum-comment?
    rd-list
    rd-list-close
    rd-datum
    %port-rtd-cell
    %port-rtd
    %make-port
    %make-binary-port
    %port-buf
    %port-more
    %file-source
    %port-compact!
    )
  (begin
    (define-syntax and (syntax-rules () ((_) #t) ((_ e) e) ((_ e1 e2 ...) (if e1 (and e2 ...) #f))))
    (define-syntax or (syntax-rules () ((_) #f) ((_ e) e) ((_ e1 e2 ...) (let ((t e1)) (if t t (or e2 ...))))))
    (define-syntax when (syntax-rules () ((_ test e ...) (if test (begin e ...)))))
    (define-syntax unless (syntax-rules () ((_ test e ...) (if test (if #f #f) (begin e ...)))))
    (define-syntax let* (syntax-rules () ((_ () body ...) (begin body ...)) ((_ ((x v) rest ...) body ...) (let ((x v)) (let* (rest ...) body ...)))))
    (define-syntax cond (syntax-rules (else =>) ((_) (if #f #f)) ((_ (else e ...)) (begin e ...)) ((_ (test => proc) rest ...) (let ((t test)) (if t (proc t) (cond rest ...)))) ((_ (test) rest ...) (let ((t test)) (if t t (cond rest ...)))) ((_ (test e ...) rest ...) (if test (begin e ...) (cond rest ...)))))
    (define (list . xs) xs)
    (define (caar x) (car (car x)))
    (define (cadr x) (car (cdr x)))
    (define (cdar x) (cdr (car x)))
    (define (cddr x) (cdr (cdr x)))
    (define (caaar x) (car (caar x)))
    (define (caadr x) (car (cadr x)))
    (define (cadar x) (car (cdar x)))
    (define (caddr x) (car (cddr x)))
    (define (cdaar x) (cdr (caar x)))
    (define (cdadr x) (cdr (cadr x)))
    (define (cddar x) (cdr (cdar x)))
    (define (cdddr x) (cdr (cddr x)))
    (define (length xs) (let loop ((xs xs) (n 0)) (if (null? xs) n (loop (cdr xs) (+ n 1)))))
    (define (reverse xs) (let loop ((xs xs) (acc (quote ()))) (if (null? xs) acc (loop (cdr xs) (cons (car xs) acc)))))
    (define (filter p xs) (if (null? xs) (quote ()) (if (p (car xs)) (cons (car xs) (filter p (cdr xs))) (filter p (cdr xs)))))
    (define (fold-right f acc xs) (if (null? xs) acc (f (car xs) (fold-right f acc (cdr xs)))))
    (define (cadddr x) (car (cdddr x)))
    (define (iota n) (let loop ((i 0) (acc (quote ()))) (if (= i n) (reverse acc) (loop (+ i 1) (cons i acc)))))
    (define (void) (if #f #f))
    (define (%digit-in-radix c r) (let ((v (let ((k (char->integer c))) (cond ((and (< 47 k) (< k 58)) (- k 48)) ((and (< 96 k) (< k 123)) (- k 87)) ((and (< 64 k) (< k 91)) (- k 55)) (else 99))))) (if (< v r) v #f)))
    (define (%radix-digits s i m r acc) (if (< i m) (let ((d (%digit-in-radix (string-ref s i) r))) (if d (%radix-digits s (+ i 1) m r (- (* acc r) d)) #f)) acc))
    (define (%string->int s r) (let ((m (string-length s))) (if (= m 0) #f (let ((c0 (char->integer (string-ref s 0)))) (if (= c0 45) (if (< 1 m) (%radix-digits s 1 m r 0) #f) (let ((start (if (= c0 43) 1 0))) (if (< start m) (let ((neg (%radix-digits s start m r 0))) (if neg (- 0 neg) #f)) #f)))))))
    (define *winds* (quote ()))
    (define (%unwind-to target) (if (eq? *winds* target) #t (if (null? *winds*) #t (let ((entry (car *winds*))) (set! *winds* (cdr *winds*)) ((cdr entry)) (%unwind-to target)))))
    (define (unwind-all!) (%unwind-to (quote ())))
    (define (dynamic-wind before thunk after) (before) (set! *winds* (cons (cons before after) *winds*)) (call-with-values thunk (lambda results (set! *winds* (cdr *winds*)) (after) (apply values results))))
    (define (list->vector xs) (let ((v (make-vector (length xs) 0))) (let loop ((xs xs) (i 0)) (if (null? xs) v (begin (vector-set! v i (car xs)) (loop (cdr xs) (+ i 1)))))))
    (define (list->bytevector bs) (let ((bv (make-bytevector (length bs) 0))) (let loop ((bs bs) (i 0)) (if (null? bs) bv (begin (bytevector-u8-set! bv i (car bs)) (loop (cdr bs) (+ i 1)))))))
    (define (values . vs) (if (and (pair? vs) (null? (cdr vs))) (car vs) (%list->mv vs)))
    (define (call-with-values producer consumer) (let ((r (producer))) (if (%mv? r) (apply consumer (%mv->list r)) (consumer r))))
    (define (rd-ws? c) (let ((k (char->integer c))) (or (= k 32) (or (= k 9) (or (= k 10) (or (= k 13) (or (= k 12) (= k 11))))))))
    (define (rd-digit? c) (let ((k (char->integer c))) (and (< 47 k) (< k 58))))
    (define (rd-delim? c) (let ((k (char->integer c))) (or (rd-ws? c) (or (= k 40) (or (= k 41) (or (= k 91) (or (= k 93) (or (= k 34) (= k 59)))))))))
    (define (rd-fail-code p) (- -3 p))
    (define (rd-fail? i) (< i 0))
    (define (rd-fail-pos i) (- (- 0 i) 3))
    (define (rd-fail why p) (cons why (rd-fail-code p)))
    (define rd-more #f)
    (define (rd-set-more! source) (set! rd-more source))
    (define (rd-refill n) (if rd-more (rd-more n) #f))
    (define (rd-view-past s n j) (if (< j n) s (let ((v (rd-refill n))) (if v (rd-view-past v (string-length v) j) #f))))
    (define (rd-latest s j) (if (<= j (string-length s)) s (rd-refill (string-length s))))
    (define (rd-state ci) (list->vector (list (list->vector (list ci)) (quote ()) (list->vector (list #f)))))
    (define (rd-state-from-cell cell) (list->vector (list cell (quote ()) (list->vector (list #f)))))
    (define (rd-state-child st) (rd-state-from-cell (vector-ref st 0)))
    (define (rd-fold? st) (vector-ref (vector-ref st 0) 0))
    (define (rd-set-fold! st v) (vector-set! (vector-ref st 0) 0 v))
    (define (rd-match-at? s n i text) (let ((m (string-length text))) (let loop ((s s) (n n) (k 0)) (cond ((= k m) #t) ((< (+ i k) n) (and (= (char->integer (string-ref s (+ i k))) (char->integer (string-ref text k))) (loop s n (+ k 1)))) (else (let ((v (rd-refill n))) (and v (loop v (string-length v) k))))))))
    (define (rd-directive-end s n i text) (let ((j (+ i (string-length text)))) (and (rd-match-at? s n i text) (let ((v (rd-view-past s n j))) (or (not v) (rd-delim? (string-ref v j)))) j)))
    (define (rd-skip-line s n i) (if (< i n) (if (= (char->integer (string-ref s i)) 10) (+ i 1) (rd-skip-line s n (+ i 1))) (let ((v (rd-refill n))) (if v (rd-skip-line v (string-length v) i) i))))
    (define (rd-block-open? s n i) (and (= (char->integer (string-ref s i)) 35) (let ((v (rd-view-past s n (+ i 1)))) (and v (= (char->integer (string-ref v (+ i 1))) 124)))))
    (define (rd-skip-block s n i d p) (if (< (+ i 1) n) (let ((a (char->integer (string-ref s i))) (b (char->integer (string-ref s (+ i 1))))) (cond ((and (= a 124) (= b 35)) (if (= d 1) (+ i 2) (rd-skip-block s n (+ i 2) (- d 1) p))) ((and (= a 35) (= b 124)) (rd-skip-block s n (+ i 2) (+ d 1) p)) (else (rd-skip-block s n (+ i 1) d p)))) (let ((v (rd-refill n))) (if v (rd-skip-block v (string-length v) i d p) (rd-fail-code p)))))
    (define (rd-skip-ws s n i st) (if (and (<= 0 i) (< i n)) (let ((c (string-ref s i))) (cond ((rd-ws? c) (rd-skip-ws s n (+ i 1) st)) ((= (char->integer c) 59) (rd-skip-ws s n (rd-skip-line s n (+ i 1)) st)) ((rd-block-open? s n i) (let ((j (rd-skip-block s n (+ i 2) 1 i))) (if (rd-fail? j) j (rd-skip-ws s n j st)))) ((rd-directive-end s n i "#!fold-case") => (lambda (j) (rd-set-fold! st #t) (rd-skip-ws s n j st))) ((rd-directive-end s n i "#!no-fold-case") => (lambda (j) (rd-set-fold! st #f) (rd-skip-ws s n j st))) (else i))) (if (< i 0) i (let ((v (rd-refill n))) (if v (rd-skip-ws v (string-length v) i st) i)))))
    (define (rd-token-end s n i) (if (< i n) (if (rd-delim? (string-ref s i)) i (rd-token-end s n (+ i 1))) (let ((v (rd-refill n))) (if v (rd-token-end v (string-length v) i) i))))
    (define (rd-all-digits? tok a m) (if (< a m) (if (rd-digit? (string-ref tok a)) (rd-all-digits? tok (+ a 1) m) #f) #t))
    (define (rd-numeric? tok) (let ((m (string-length tok))) (and (< 0 m) (let ((c0 (char->integer (string-ref tok 0)))) (cond ((rd-digit? (string-ref tok 0)) (rd-all-digits? tok 0 m)) ((or (= c0 45) (= c0 43)) (and (< 1 m) (rd-all-digits? tok 1 m))) (else #f))))))
    (define (rd-digits tok a m acc) (if (< a m) (rd-digits tok (+ a 1) m (+ (* acc 10) (- (char->integer (string-ref tok a)) 48))) acc))
    (define (rd-digits-neg tok a m acc) (if (< a m) (rd-digits-neg tok (+ a 1) m (- (* acc 10) (- (char->integer (string-ref tok a)) 48))) acc))
    (define (rd-parse-int tok) (let ((m (string-length tok)) (c0 (char->integer (string-ref tok 0)))) (cond ((= c0 45) (rd-digits-neg tok 1 m 0)) ((= c0 43) (rd-digits tok 1 m 0)) (else (rd-digits tok 0 m 0)))))
    (define (rd-dotchar? c) (= (char->integer c) 46))
    (define (rd-exp-char? c) (let ((k (char->integer c))) (or (= k 101) (= k 69))))
    (define (rd-sign-char? c) (let ((k (char->integer c))) (or (= k 43) (= k 45))))
    (define (rd-scan-digits tok a m) (if (and (< a m) (rd-digit? (string-ref tok a))) (rd-scan-digits tok (+ a 1) m) a))
    (define (rd-flonum? tok) (let ((m (string-length tok))) (and (< 0 m) (let ((i0 (if (rd-sign-char? (string-ref tok 0)) 1 0))) (let ((i1 (rd-scan-digits tok i0 m))) (let ((i2 (if (and (< i1 m) (rd-dotchar? (string-ref tok i1))) (+ i1 1) i1))) (let ((had-dot (< i1 i2))) (let ((i3 (rd-scan-digits tok i2 m))) (and (or (< i0 i1) (< i2 i3)) (let ((i4 (if (and (< i3 m) (rd-exp-char? (string-ref tok i3))) (let ((i5 (if (and (< (+ i3 1) m) (rd-sign-char? (string-ref tok (+ i3 1)))) (+ i3 2) (+ i3 1)))) (let ((i6 (rd-scan-digits tok i5 m))) (if (< i5 i6) i6 -1))) i3))) (and (< -1 i4) (= i4 m) (or had-dot (< i3 i4)))))))))))))
    (define (rd-ci=? tok lower) (let ((len (string-length tok))) (if (= len (string-length lower)) (let loop ((i 0)) (if (< i len) (if (= (char->integer (rd-fold-char (string-ref tok i))) (char->integer (string-ref lower i))) (loop (+ i 1)) #f) #t)) #f)))
    (define (rd-nonfinite tok) (cond ((rd-ci=? tok "+inf.0") (%string->flonum "inf")) ((rd-ci=? tok "-inf.0") (%string->flonum "-inf")) ((rd-ci=? tok "+nan.0") (%string->flonum "nan")) (else #f)))
    (define (rd-radix-letter c) (let ((k (char->integer c))) (cond ((or (= k 98) (= k 66)) 2) ((or (= k 111) (= k 79)) 8) ((or (= k 100) (= k 68)) 10) ((or (= k 120) (= k 88)) 16) (else #f))))
    (define (rd-exactness-letter c) (let ((k (char->integer c))) (cond ((or (= k 101) (= k 69)) 1) ((or (= k 105) (= k 73)) 2) (else #f))))
    (define (rd-scan-prefixes t m i r x) (if (and (< i m) (= (char->integer (string-ref t i)) 35)) (if (< (+ i 1) m) (let ((nr (rd-radix-letter (string-ref t (+ i 1))))) (if nr (if r #f (rd-scan-prefixes t m (+ i 2) nr x)) (let ((nx (rd-exactness-letter (string-ref t (+ i 1))))) (if nx (if x #f (rd-scan-prefixes t m (+ i 2) r nx)) #f)))) #f) (cons r (cons x i))))
    (define (rd-radix-scan t m i r) (if (and (< i m) (%digit-in-radix (string-ref t i) r)) (rd-radix-scan t m (+ i 1) r) i))
    (define (rd-rational-body? t m i r) (let ((i0 (if (and (< i m) (rd-sign-char? (string-ref t i))) (+ i 1) i))) (let ((i1 (rd-radix-scan t m i0 r))) (and (< i0 i1) (< i1 m) (= (char->integer (string-ref t i1)) 47) (let ((i2 (rd-radix-scan t m (+ i1 1) r))) (and (< (+ i1 1) i2) (= i2 m)))))))
    (define (rd-exactness-apply v x) (cond ((not x) v) ((= x 2) (exact->inexact v)) ((exact? v) v) ((= v (%flo-truncate v)) (inexact->exact v)) (else (quote rd-rational))))
    (define (rd-body-number body r x) (if (= r 10) (cond ((rd-numeric? body) (rd-exactness-apply (rd-parse-int body) x)) ((rd-flonum? body) (rd-exactness-apply (%string->flonum body) x)) (else (let ((nf (rd-nonfinite body))) (cond ((not nf) (quote rd-not-a-number)) ((and x (= x 1)) (quote rd-bad-number)) (else (rd-exactness-apply nf x)))))) (let ((v (%string->int body r))) (if v (rd-exactness-apply v x) (quote rd-not-a-number)))))
    (define (rd-number t r0) (let ((m (string-length t))) (if (and (< 0 m) (= (char->integer (string-ref t 0)) 35)) (let ((p (rd-scan-prefixes t m 0 #f #f))) (if (not p) (quote rd-bad-number) (let ((r (if (car p) (car p) r0)) (x (cadr p)) (b (cddr p))) (let ((v (rd-body-number (substring t b m) r x))) (if (eq? v (quote rd-not-a-number)) (if (rd-rational-body? t m b r) (quote rd-rational) (quote rd-bad-number)) v))))) (if (and (= r0 10) (< 0 m) (not (rd-number-start? (string-ref t 0)))) (quote rd-not-a-number) (let ((v (rd-body-number t r0 #f))) (if (eq? v (quote rd-not-a-number)) (if (rd-rational-body? t m 0 r0) (quote rd-rational) v) v))))))
    (define (rd-number-start? c) (or (rd-digit? c) (let ((k (char->integer c))) (or (= k 43) (= k 45) (= k 46)))))
    (define (rd-number-reason? v) (or (eq? v (quote rd-rational)) (eq? v (quote rd-bad-number))))
    (define (rd-fold-char c) (let ((k (char->integer c))) (if (and (< 64 k) (< k 91)) (integer->char (+ k 32)) c)))
    (define (rd-fold-token tok) (let ((m (string-length tok))) (let loop ((i 0) (acc (quote ()))) (if (= i m) (list->string (reverse acc)) (loop (+ i 1) (cons (rd-fold-char (string-ref tok i)) acc))))))
    (define (rd-atom s n i st) (let ((j (rd-token-end s n i))) (if (= i j) (rd-fail (quote rd-unexpected) i) (let ((tok (substring (rd-latest s j) i j))) (let ((v (rd-number tok 10))) (cond ((eq? v (quote rd-not-a-number)) (cons (string->symbol (if (rd-fold? st) (rd-fold-token tok) tok)) j)) ((rd-number-reason? v) (rd-fail v i)) (else (cons v j))))))))
    (define (rd-token-at s n p) (if (and (<= 0 p) (< p n)) (let ((j (rd-token-end s n (+ p 1)))) (substring (rd-latest s j) p j)) ""))
    (define (rd-hex-digit c) (let ((k (char->integer c))) (cond ((and (< 47 k) (< k 58)) (- k 48)) ((and (< 96 k) (< k 103)) (- k 87)) ((and (< 64 k) (< k 71)) (- k 55)) (else 0))))
    (define (rd-hex-digit? c) (let ((k (char->integer c))) (cond ((and (< 47 k) (< k 58)) #t) ((and (< 96 k) (< k 103)) #t) ((and (< 64 k) (< k 71)) #t) (else #f))))
    (define (rd-hex s n i acc) (if (< i n) (if (= (char->integer (string-ref s i)) 59) (cons acc (+ i 1)) (rd-hex s n (+ i 1) (+ (* acc 16) (rd-hex-digit (string-ref s i))))) (let ((v (rd-refill n))) (if v (rd-hex v (string-length v) i acc) (cons acc i)))))
    (define (rd-str-esc c) (let ((k (char->integer c))) (cond ((= k 97) (integer->char 7)) ((= k 98) (integer->char 8)) ((= k 110) (integer->char 10)) ((= k 116) (integer->char 9)) ((= k 114) (integer->char 13)) (else c))))
    (define (rd-intraline s n i) (if (< i n) (let ((k (char->integer (string-ref s i)))) (if (if (= k 32) #t (= k 9)) (rd-intraline s n (+ i 1)) i)) (let ((v (rd-refill n))) (if v (rd-intraline v (string-length v) i) i))))
    (define (rd-line-continuation s n j) (let* ((w (rd-intraline s n j)) (v (rd-view-past s n w))) (if v (let ((k (char->integer (string-ref v w))) (m (string-length v))) (cond ((= k 10) (rd-intraline v m (+ w 1))) ((= k 13) (let ((u (rd-view-past v m (+ w 1)))) (if (and u (= (char->integer (string-ref u (+ w 1))) 10)) (rd-intraline u (string-length u) (+ w 2)) (rd-intraline v m (+ w 1))))) (else #f))) #f)))
    (define (rd-string s n i open) (let loop ((s s) (n n) (i i) (acc (quote ()))) (if (< i n) (let* ((c (string-ref s i)) (k (char->integer c))) (cond ((= k 34) (cons (list->string (reverse acc)) (+ i 1))) ((= k 92) (let ((v (rd-view-past s n (+ i 1)))) (if (not v) (rd-fail (quote rd-unterminated-string) open) (let* ((m (string-length v)) (e (string-ref v (+ i 1))) (cont (rd-line-continuation v m (+ i 1)))) (cond (cont (loop v m cont acc)) ((= (char->integer e) 120) (let ((hx (rd-hex v m (+ i 2) 0))) (loop v m (cdr hx) (cons (integer->char (car hx)) acc)))) (else (loop v m (+ i 2) (cons (rd-str-esc e) acc)))))))) (else (loop s n (+ i 1) (cons c acc))))) (let ((v (rd-refill n))) (if v (loop v (string-length v) i acc) (rd-fail (quote rd-unterminated-string) open))))))
    (define (rd-label-find st label) (let loop ((xs (vector-ref st 1))) (if (null? xs) #f (if (= label (car (car xs))) (car xs) (loop (cdr xs))))))
    (define (rd-label-add! st label) (let ((entry (cons label (list->vector (list (quote pending) #f))))) (vector-set! st 1 (cons entry (vector-ref st 1))) entry))
    (define (rd-placeholder st entry) (list->vector (list (vector-ref st 2) entry)))
    (define (rd-placeholder? st x) (and (vector? x) (= (vector-length x) 2) (eq? (vector-ref x 0) (vector-ref st 2))))
    (define (rd-placeholder-entry x) (vector-ref x 1))
    (define (rd-seen? x seen) (if (null? seen) #f (if (eq? x (car seen)) #t (rd-seen? x (cdr seen)))))
    (define (rd-label-scan s n i) (if (< i n) (if (rd-digit? (string-ref s i)) (rd-label-scan s n (+ i 1)) i) (let ((v (rd-refill n))) (if v (rd-label-scan v (string-length v) i) i))))
    (define (rd-resolve st x seen) (cond ((rd-placeholder? st x) (let ((cell (cdr (rd-placeholder-entry x)))) (rd-resolve st (vector-ref cell 1) seen))) ((pair? x) (if (rd-seen? x seen) x (let ((next (cons x seen))) (set-car! x (rd-resolve st (car x) next)) (set-cdr! x (rd-resolve st (cdr x) next)) x))) ((vector? x) (if (rd-seen? x seen) x (let ((next (cons x seen)) (m (vector-length x))) (let loop ((i 0)) (if (< i m) (begin (vector-set! x i (rd-resolve st (vector-ref x i) next)) (loop (+ i 1))) x))))) (else x)))
    (define (rd-finish st r) (if (or (rd-fail? (cdr r)) (null? (vector-ref st 1))) r (cons (rd-resolve st (car r) (quote ())) (cdr r))))
    (define (rd-label s0 n0 i st) (let* ((j (rd-label-scan s0 n0 i)) (s (rd-view-past s0 n0 j))) (if (not s) (rd-fail (quote rd-label) (- i 1)) (let* ((n (string-length s)) (label (rd-digits s i j 0)) (kind (char->integer (string-ref s j))) (old (rd-label-find st label))) (cond ((= kind 61) (if old (rd-fail (quote rd-label-duplicate) (- i 1)) (let* ((entry (rd-label-add! st label)) (k (rd-skip-ws s n (+ j 1) st)) (r (rd-datum s n k st))) (if (rd-fail? (cdr r)) r (let ((v (car r)) (cell (cdr entry))) (if (and (rd-placeholder? st v) (eq? (rd-placeholder-entry v) entry)) (rd-fail (quote rd-label-self) (- i 1)) (begin (vector-set! cell 0 (quote done)) (vector-set! cell 1 v) r))))))) ((= kind 35) (if (let ((v (rd-view-past s n (+ j 1)))) (and v (not (rd-delim? (string-ref v (+ j 1)))))) (rd-fail (quote rd-label) (- i 1)) (if old (let ((cell (cdr old))) (if (eq? (vector-ref cell 0) (quote pending)) (cons (rd-placeholder st old) (+ j 1)) (cons (vector-ref cell 1) (+ j 1)))) (rd-fail (quote rd-label-unresolved) (- i 1))))) (else (rd-fail (quote rd-label) (- i 1))))))))
    (define (rd-hash s n i st) (if (<= n i) (let ((v (rd-refill n))) (if v (rd-hash v (string-length v) i st) (rd-fail (quote rd-eof) (- i 1)))) (let ((k (char->integer (string-ref s i)))) (cond ((if (= k 116) #t (= k 102)) (let ((tok (let ((j (rd-token-end s n i))) (substring (rd-latest s j) i j)))) (cond ((string=? tok "t") (cons #t (+ i 1))) ((string=? tok "true") (cons #t (+ i 4))) ((string=? tok "f") (cons #f (+ i 1))) ((string=? tok "false") (cons #f (+ i 5))) (else (rd-fail (quote rd-hash-token) (- i 1)))))) ((rd-digit? (string-ref s i)) (rd-label s n i st)) ((= k 92) (rd-char s n i st)) ((= k 40) (let ((r (rd-list s n (+ i 1) (quote ()) st (- i 1)))) (if (rd-fail? (cdr r)) r (cons (list->vector (car r)) (cdr r))))) ((= k 59) (let* ((child (rd-state-child st)) (r (rd-finish child (rd-datum s n (rd-skip-ws s n (+ i 1) child) child)))) (if (rd-fail? (cdr r)) r (rd-datum s n (rd-skip-ws s n (cdr r) st) st)))) ((and (= k 117) (let ((v (rd-view-past s n (+ i 2)))) (and v (= (char->integer (string-ref v (+ i 1))) 56) (= (char->integer (string-ref v (+ i 2))) 40)))) (let ((r (rd-list s n (+ i 3) (quote ()) st (- i 1)))) (if (rd-fail? (cdr r)) r (cons (list->bytevector (car r)) (cdr r))))) (else (let ((j (rd-token-end s n i))) (let ((v (rd-number (substring (rd-latest s j) (- i 1) j) 10))) (if (rd-number-reason? v) (rd-fail v (- i 1)) (cons v j)))))))))
    (define (rd-char-name tok) (cond ((string=? tok "alarm") (integer->char 7)) ((string=? tok "backspace") (integer->char 8)) ((string=? tok "delete") (integer->char 127)) ((string=? tok "escape") (integer->char 27)) ((string=? tok "newline") (integer->char 10)) ((string=? tok "null") (integer->char 0)) ((string=? tok "return") (integer->char 13)) ((string=? tok "space") (integer->char 32)) ((string=? tok "tab") (integer->char 9)) ((string=? tok "nul") (integer->char 0)) ((string=? tok "altmode") (integer->char 27)) ((string=? tok "esc") (integer->char 27)) ((string=? tok "page") (integer->char 12)) (else #f)))
    (define (rd-char-hex tok) (if (= (char->integer (string-ref tok 0)) 120) (let ((len (string-length tok))) (let loop ((i 1) (acc 0)) (if (< i len) (let ((c (string-ref tok i))) (if (rd-hex-digit? c) (loop (+ i 1) (+ (* acc 16) (rd-hex-digit c))) #f)) acc))) #f))
    (define (rd-char s0 n0 i st) (let ((s (rd-view-past s0 n0 (+ i 1)))) (if (not s) (rd-fail (quote rd-eof) (- i 1)) (let* ((n (string-length s)) (cs (+ i 1)) (end (rd-token-end s n (+ cs 1))) (tok (substring (rd-latest s end) cs end))) (if (= (string-length tok) 1) (cons (string-ref s cs) end) (let* ((name (if (rd-fold? st) (rd-fold-token tok) tok)) (hx (rd-char-hex name))) (if hx (cons (integer->char hx) end) (let ((c (rd-char-name name))) (if c (cons c end) (rd-fail (quote rd-char-name) (- i 1)))))))))))
    (define (rd-bar s n i p) (let loop ((s s) (n n) (i i) (acc (quote ()))) (if (< i n) (let ((c (string-ref s i))) (let ((k (char->integer c))) (cond ((= k 124) (cons (string->symbol (list->string (reverse acc))) (+ i 1))) ((= k 92) (let ((v (rd-view-past s n (+ i 1)))) (if (not v) (loop s n (+ i 1) (cons c acc)) (let ((e (string-ref v (+ i 1))) (m (string-length v))) (if (= (char->integer e) 120) (let ((hx (rd-hex v m (+ i 2) 0))) (loop v m (cdr hx) (cons (integer->char (car hx)) acc))) (loop v m (+ i 2) (cons (rd-str-esc e) acc))))))) (else (loop s n (+ i 1) (cons c acc)))))) (let ((v (rd-refill n))) (if v (loop v (string-length v) i acc) (rd-fail (quote rd-bar) p))))))
    (define (rd-quote s n i st) (let ((r (rd-datum s n (rd-skip-ws s n i st) st))) (if (rd-fail? (cdr r)) r (cons (list (quote quote) (car r)) (cdr r)))))
    (define (rd-quasi s n i st) (let ((r (rd-datum s n (rd-skip-ws s n i st) st))) (if (rd-fail? (cdr r)) r (cons (list (quote quasiquote) (car r)) (cdr r)))))
    (define (rd-unquote s n i st) (if (let ((v (rd-view-past s n i))) (and v (= (char->integer (string-ref v i)) 64))) (let ((r (rd-datum s n (rd-skip-ws s n (+ i 1) st) st))) (if (rd-fail? (cdr r)) r (cons (list (quote unquote-splicing) (car r)) (cdr r)))) (let ((r (rd-datum s n (rd-skip-ws s n i st) st))) (if (rd-fail? (cdr r)) r (cons (list (quote unquote) (car r)) (cdr r))))))
    (define (rd-dot? s n j) (and (= (char->integer (string-ref s j)) 46) (= (rd-token-end s n (+ j 1)) (+ j 1))))
    (define (rd-append-reverse acc tail) (if (null? acc) tail (rd-append-reverse (cdr acc) (cons (car acc) tail))))
    (define (rd-datum-comment? s n i) (and (= (char->integer (string-ref s i)) 35) (let ((v (rd-view-past s n (+ i 1)))) (and v (= (char->integer (string-ref v (+ i 1))) 59)))))
    (define (rd-list s n i acc st open) (let ((j (rd-skip-ws s n i st))) (cond ((rd-fail? j) (cons (quote rd-block-comment) j)) ((< j n) (cond ((let ((c (char->integer (string-ref s j)))) (or (= c 41) (= c 93))) (cons (reverse acc) (+ j 1))) ((rd-datum-comment? s n j) (let* ((child (rd-state-child st)) (r (rd-finish child (rd-datum s n (rd-skip-ws s n (+ j 2) child) child)))) (if (rd-fail? (cdr r)) r (rd-list s n (cdr r) acc st open)))) ((rd-dot? s n j) (if (null? acc) (rd-fail (quote rd-unexpected) j) (let ((r (rd-datum s n (rd-skip-ws s n (+ j 1) st) st))) (if (rd-fail? (cdr r)) r (rd-list-close s n (cdr r) st open (rd-append-reverse acc (car r))))))) (else (let ((r (rd-datum s n j st))) (if (rd-fail? (cdr r)) r (rd-list s n (cdr r) (cons (car r) acc) st open)))))) (else (let ((v (rd-refill n))) (if v (rd-list v (string-length v) j acc st open) (rd-fail (quote rd-unterminated-list) open)))))))
    (define (rd-list-close s n i st open result) (let ((j (rd-skip-ws s n i st))) (cond ((rd-fail? j) (cons (quote rd-block-comment) j)) ((<= n j) (let ((v (rd-refill n))) (if v (rd-list-close v (string-length v) j st open result) (rd-fail (quote rd-unterminated-list) open)))) ((let ((c (char->integer (string-ref s j)))) (or (= c 41) (= c 93))) (cons result (+ j 1))) ((rd-datum-comment? s n j) (let* ((child (rd-state-child st)) (r (rd-finish child (rd-datum s n (rd-skip-ws s n (+ j 2) child) child)))) (if (rd-fail? (cdr r)) r (rd-list-close s n (cdr r) st open result)))) (else (rd-fail (quote rd-unexpected) j)))))
    (define (rd-datum s n i st) (if (and (<= 0 i) (< i n)) (let ((k (char->integer (string-ref s i)))) (cond ((= k 40) (rd-list s n (+ i 1) (quote ()) st i)) ((= k 91) (rd-list s n (+ i 1) (quote ()) st i)) ((= k 39) (rd-quote s n (+ i 1) st)) ((= k 96) (rd-quasi s n (+ i 1) st)) ((= k 44) (rd-unquote s n (+ i 1) st)) ((= k 34) (rd-string s n (+ i 1) i)) ((= k 35) (rd-hash s n (+ i 1) st)) ((= k 124) (rd-bar s n (+ i 1) i)) ((or (= k 41) (= k 93)) (rd-fail (quote rd-unexpected) i)) ((rd-dot? s n i) (rd-fail (quote rd-unexpected) i)) (else (rd-atom s n i st)))) (cond ((< i 0) (cons (quote rd-block-comment) i)) ((rd-refill n) => (lambda (v) (rd-datum v (string-length v) i st))) (else (rd-fail (quote rd-eof) i)))))
    (define %port-rtd-cell #f)
    (define (%port-rtd) (if %port-rtd-cell %port-rtd-cell (begin (set! %port-rtd-cell (%make-record-type "port")) %port-rtd-cell)))
    (define (%make-port handle input? buf pos string? closed?) (%make-record (%port-rtd) (list handle input? buf pos string? closed? (list->vector (list #f)) #f)))
    (define (%make-binary-port input? buf pos where) (%make-record (%port-rtd) (list #f input? buf pos where #f #f #t)))
    (define (%port-buf p) (%record-ref p 2))
    (define (%port-more p) (let ((m (%record-ref p 4))) (if (pair? m) (car m) #f)))
    (define (%file-source p ref) (lambda (n) (let loop () (let* ((v (%record-ref p 2)) (len (if (%record-ref p 7) (bytevector-length v) (string-length v)))) (if (< n len) v (let ((w (%input-refill ref))) (if w (begin (%record-set! p 2 w) (loop)) #f)))))))
    (define (%port-compact! p) (let ((i (%record-ref p 3)) (m (%record-ref p 4))) (if (and (pair? m) (<= 4096 i)) (let ((n (string-length (%record-ref p 2)))) (if (<= (* 8 (- n i)) n) (begin (%record-set! p 2 (%input-drop (cdr m) i)) (%record-set! p 3 0)))))))
    ))
