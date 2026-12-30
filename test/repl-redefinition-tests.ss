;;; REPL redefinition in place (change: repl-redefinition-in-place, issue #306).
;;;
;;; A prompt `define` of a name that is already a session global stores into that global,
;;; so every form -- including one compiled earlier -- sees the new value.  A name that is
;;; not yet a session global (new, imported, primitive, or a macro) gets a fresh
;;; generation, and no form stores into a library's slot.  Values need the native JIT, so
;;; these checks run the shared compile entry under Chez and assert which slot each form
;;; defines, declares, and stores into; the native suites check the values.
;;;
;;; Run: chez --libdirs src --script test/repl-redefinition-tests.ss
(import (chezscheme))
(include "src/chez-host.ss") ; (emit base) hash-table names over Chez (design D5)
(include "src/match.scm") (include "src/util.scm") (include "src/parse.ss")
(include "src/passes/expand.ss") (include "src/passes/recognize-let.ss")
(include "src/passes/convert-assignments.ss") (include "src/passes/simplify.ss")
(include "src/passes/convert-closures.ss") (include "src/passes/lower.ss")
(include "src/emit.ss") (include "src/prelude-surface.scm") (include "src/core.ss")

;; Stand-ins for what repl-core.ss reaches outside the flat core, as
;; test/artifact-cache-core-tests.ss supplies them.
(define (read-all-from-string s)
  (let ([p (open-input-string s)])
    (let loop ([acc '()])
      (let ([d (read p)]) (if (eof-object? d) (reverse acc) (loop (cons d acc)))))))
(define (read-all-from-source s file) (read-all-from-string s))
(define (rd-skip-ws s i) i)
(define (rd-token-end s i) i)
(define (error-object? e) (condition? e))
(define (error-object-message e) (if (message-condition? e) (condition-message e) "error"))
(define (error-object-irritants e) (if (irritants-condition? e) (condition-irritants e) '()))
(define *baked-library-source* "")
(define *includes-read* '())
(define (reset-includes-read!) (set! *includes-read* '()))
(define (includes-read) (reverse *includes-read*))
(define (set-includes-read! ps) (set! *includes-read* (reverse ps)))
(define *source-home* "")
(define (set-source-home! p) (set! *source-home* p))
(define (source-home) *source-home*)
(define saved-session-state #f)
(define (repl-state-set! state) (set! saved-session-state state))
(define (repl-state-ref) saved-session-state)
(include "src/repl-core.ss")
(set! make-dumper (lambda (name) no-dump))

(define (read-source-text path)
  (call-with-input-file path
    (lambda (port)
      (let loop ([chars '()])
        (let ([c (read-char port)])
          (if (eof-object? c) (list->string (reverse chars)) (loop (cons c chars))))))))
(set! *baked-library-source*
  (apply string-append
    (map (lambda (entry) (read-source-text (cadddr entry))) (baked-library-entries))))

(define pass 0)
(define fail 0)
(define (check name got want)
  (if (equal? got want)
      (set! pass (+ pass 1))
      (begin
        (set! fail (+ fail 1))
        (printf "  [FAIL] ~a\n         got:  ~s\n         want: ~s\n" name got want))))

(define (contains? s sub)
  (let ([n (string-length s)] [m (string-length sub)])
    (let loop ([i 0])
      (cond
        [(> (+ i m) n) #f]
        [(string=? (substring s i (+ i m)) sub) #t]
        [else (loop (+ i 1))]))))

;; A fresh session: the baked set registered and (scheme base) imported, as at the prompt.
(define (fresh-session!)
  (init-session *baked-library-source*)
  (unless (eq? (car (run-register-baked-set)) 'ok)
    (error 'repl-redefinition-tests "baked set"))
  (unless (eq? (car (repl-autoimport "")) 'ok)
    (error 'repl-redefinition-tests "base import")))

;; Compile one form; return (status . ir), where ir is "" for a non-`ok` status.
(define (form d)
  (let ([r (compile-one-form d)])
    (cons (car r) (if (eq? (car r) 'ok) (cadr r) ""))))

;; The session global NAME is bound to now.
(define (global-of name)
  (let ([b (assq name (repl-session-bindings))]) (and b (cadddr b))))

;; Whether IR defines, or declares external, the global whose symbol is SYM.
(define (ir-defines? ir sym)
  (contains? ir (string-append (symbol->string sym) "\" = global ")))
(define (ir-declares? ir sym)
  (contains? ir (string-append (symbol->string sym) "\" = external global")))
(define (ir-stores? ir sym)
  (contains? ir (string-append "rt_root_slot(ptr @\"emit.base:" (symbol->string sym) "\"")))
(define (generation-count) (vector-ref *repl-env* 1))

;; The names of the session globals IR defines: each line `@"emit.base:NAME" = global ...`.
(define (defined-globals ir)
  (let ([prefix "@\"emit.base:"] [suffix "\" = global "])
    (let loop ([lines (let split ([i 0] [j 0] [acc '()])
                        (cond
                          [(= j (string-length ir)) (reverse (cons (substring ir i j) acc))]
                          [(char=? (string-ref ir j) #\newline)
                            (split (+ j 1) (+ j 1) (cons (substring ir i j) acc))]
                          [else (split i (+ j 1) acc)]))]
               [acc '()])
      (cond
        [(null? lines) (reverse acc)]
        [(and (> (string-length (car lines)) (string-length prefix))
              (string=? (substring (car lines) 0 (string-length prefix)) prefix)
              (contains? (car lines) suffix))
          (let* ([line (car lines)]
                 [end (let find ([k (string-length prefix)])
                        (if (char=? (string-ref line k) #\") k (find (+ k 1))))])
            (loop (cdr lines) (cons (substring line (string-length prefix) end) acc)))]
        [else (loop (cdr lines) acc)]))))

(printf "REPL redefinition in place\n")

;; --- the #306 program ------------------------------------------------------------------
(fresh-session!)
(form '(define (step) 1))
(define step-global (global-of 'step))
(check "#306: (define (run) (step)) references step's global"
       (ir-declares? (cdr (form '(define (run) (step)))) step-global) #t)
(form '(define saved step))
(check "#306: the macro is accepted"
       (car (form '(define-syntax call-step (syntax-rules () ((_) (step)))))) 'syntax)
(let* ([before (generation-count)] [r (form '(define (step) 2))])
  (check "#306: the redefinition compiles" (car r) 'ok)
  (check "#306: the redefinition declares the existing global" (ir-declares? (cdr r) step-global)
         #t)
  (check "#306: the redefinition stores into the existing global" (ir-stores? (cdr r) step-global)
         #t)
  (check "#306: the redefinition defines no new global" (defined-globals (cdr r)) '())
  (check "#306: no generation is allocated" (generation-count) before)
  (check "#306: step is still bound to its first global" (global-of 'step) step-global))
(check "#306: the macro's expansion reads step's one global"
       (ir-declares? (cdr (form '(call-step))) step-global) #t)

;; --- an imported name: shadowed once, then redefined in place ----------------------------
(fresh-session!)
(let ([f-ir (cdr (form '(define (f x) (abs x))))])
  (check "import: f references the library's abs" (contains? f-ir "scheme.base:abs") #t))
(let* ([r (form '(define (abs x) 0))] [abs-global (global-of 'abs)])
  (check "import: the first abs defines a session global" (ir-defines? (cdr r) abs-global) #t)
  (check "import: the session global is not the library's" (contains? (cdr r) "scheme.base:abs")
         #f)
  (check "import: g references the session abs"
         (ir-declares? (cdr (form '(define (g x) (abs x)))) abs-global) #t)
  (let ([r2 (form '(define (abs x) 1))])
    (check "import: the second abs stores into the session global"
           (ir-stores? (cdr r2) abs-global) #t)
    (check "import: the second abs defines no new global" (defined-globals (cdr r2)) '())
    (check "import: the second abs never touches the library's abs"
           (contains? (cdr r2) "scheme.base:abs") #f)
    (check "import: abs stays bound to the session global" (global-of 'abs) abs-global)))

;; --- value redefinitions -----------------------------------------------------------------
(fresh-session!)
(form '(define x 1))
(define x-global (global-of 'x))
(let ([r (form '(define x (car '())))])
  (check "value: a trapping initializer stores into the existing global"
         (and (eq? (car r) 'ok) (ir-stores? (cdr r) x-global)) #t)
  (check "value: and defines no new global" (defined-globals (cdr r)) '()))
;; Issue #312: the initializer's `x` is the expander's renamed target, which now maps to
;; the existing global instead of an unregistered name.
(let ([r (form '(define x (+ x 1)))])
  (check "#312: (define x (+ x 1)) compiles" (car r) 'ok)
  (check "#312: it reads and stores the existing global" (ir-stores? (cdr r) x-global) #t))
(check "value: x is still bound to its first global" (global-of 'x) x-global)
(check "value: set! after redefinition still assigns" (car (form '(set! x 10))) 'ok)

;; --- a name rebound as a macro starts a new generation when defined again ---------------
(fresh-session!)
(form '(define q 1))
(define q-variable (global-of 'q))
(check "macro: the macro replaces the variable"
       (car (form '(define-syntax q (syntax-rules () ((_) 1))))) 'syntax)
(let ([r (form '(define q 5))])
  (check "macro: defining q again allocates a new global" (and (global-of 'q)
                                                              (not (eq? (global-of 'q) q-variable))
                                                              (ir-defines? (cdr r) (global-of 'q)))
         #t))
(define q-again (global-of 'q))
(let ([r (form '(define q 6))])
  (check "macro: the next definition stores into that global" (ir-stores? (cdr r) q-again) #t)
  (check "macro: q stays bound to it" (global-of 'q) q-again))

;; --- a record type defined twice keeps its globals ---------------------------------------
(fresh-session!)
(form '(define-record-type point (make-point x y) point? (x point-x) (y point-y)))
(define point-globals (map global-of '(point make-point point? point-x point-y)))
(let ([r (form '(define-record-type point (make-point x y) point? (x point-x) (y point-y)))])
  (check "record: the second definition compiles" (car r) 'ok)
  ;; A redefined record type is a new type, so its hidden descriptor (`rtd.N.gM`) is a
  ;; new global; no user-visible name gets one.
  (check "record: the only new global is the hidden descriptor"
         (map (lambda (g) (substring g 0 4)) (defined-globals (cdr r))) '("rtd."))
  (check "record: every name keeps its global"
         (map global-of '(point make-point point? point-x point-y)) point-globals))

;; --- a long run of redefinitions of one name ---------------------------------------------
(fresh-session!)
(form '(define (r) 0))
(define r-global (global-of 'r))
(check "run: a caller compiled before the run references r's global"
       (ir-declares? (cdr (form '(define (call-r) (r)))) r-global) #t)
(define generations-before (generation-count))
(define rows-before (length (vector-ref *repl-env* 0)))
(do ([i 1 (+ i 1)]) ((> i 200))
  (let ([res (form `(define (r) ,i))])
    (unless (and (eq? (car res) 'ok) (ir-stores? (cdr res) r-global))
      (check (format "run: redefinition ~a stores into r's global" i) #f #t))))
(check "run: 200 redefinitions allocate no generation" (generation-count) generations-before)
(check "run: r is still bound to its first global" (global-of 'r) r-global)
;; The expander gives each redefinition a fresh target key (`%binding.N.r`), and each key
;; gets one row mapping it to r's global; before the change each added two.
(check "run: the environment grows by at most one row per redefinition"
       (<= (- (length (vector-ref *repl-env* 0)) rows-before) 200) #t)

;; --- groups (a top-level `begin`) -------------------------------------------------------
;; Where SUB first occurs in S, or #f.
(define (index-of s sub)
  (let ([n (string-length s)] [m (string-length sub)])
    (let loop ([i 0])
      (cond
        [(> (+ i m) n) #f]
        [(string=? (substring s i (+ i m)) sub) i]
        [else (loop (+ i 1))]))))
;; How many times IR stores into SYM's global: every store roots its value through
;; `rt_root_slot` with the slot's address.
(define (store-count ir sym)
  (let ([needle (string-append "rt_root_slot(ptr @\"emit.base:" (symbol->string sym) "\"")])
    (let loop ([s ir] [k 0])
      (let ([i (index-of s needle)])
        (if i (loop (substring s (+ i 1) (string-length s)) (+ k 1)) k)))))
;; Where IR first stores into SYM's global.
(define (first-store ir sym)
  (index-of ir (string-append "rt_root_slot(ptr @\"emit.base:" (symbol->string sym) "\"")))

;; A group's redefinition of a session global reaches forms compiled earlier, and stores into
;; the global once: the carry that would copy the slot into itself is left out.
(fresh-session!)
(form '(define (g) 1))
(define g-global (global-of 'g))
(form '(define (h) (g)))
(let ([r (form '(begin (define (g) 2)))])
  (check "group: the redefinition stores into g's global" (ir-stores? (cdr r) g-global) #t)
  (check "group: and defines no new global" (defined-globals (cdr r)) '())
  (check "group: g's global is stored once, with no self-copy" (store-count (cdr r) g-global) 1))

;; Reading a name before the group redefines it: `saved` is stored before `ev`, in source
;; order, so it takes the previous procedure.
(fresh-session!)
(form '(define (ev) 10))
(define ev-global (global-of 'ev))
(let* ([r (form '(begin (define saved ev) (define (ev) 20)))] [saved-global (global-of 'saved)])
  (check "group: ev is redefined in place" (ir-stores? (cdr r) ev-global) #t)
  (check "group: ev's global is stored once" (store-count (cdr r) ev-global) 1)
  (check "group: saved is stored before ev"
         (< (first-store (cdr r) saved-global) (first-store (cdr r) ev-global)) #t))

;; An imported name's prior value is still carried into the group's new session global.
(fresh-session!)
(let* ([r (form '(begin (define old-abs abs) (define (abs x) 0)))] [abs-global (global-of 'abs)])
  (check "group: the shadowing abs defines a session global" (ir-defines? (cdr r) abs-global) #t)
  (check "group: the carry reads the library's abs" (contains? (cdr r) "scheme.base:abs") #t)
  (check "group: abs's global is stored by the carry and the definition"
         (store-count (cdr r) abs-global) 2))

;; A new procedure is still hoisted ahead of a value definition that calls it.
(fresh-session!)
(let* ([r (form '(begin (define a (f 1)) (define (f x) (+ x 1))))])
  (check "group: the new procedure is stored before the value that calls it"
         (< (first-store (cdr r) (global-of 'f)) (first-store (cdr r) (global-of 'a))) #t))

(printf "  ~a passed, ~a failed\n" pass fail)
(exit (if (= fail 0) 0 1))
