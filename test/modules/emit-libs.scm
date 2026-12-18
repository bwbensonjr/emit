;;; emit-libs.scm -- library manifest for the module suites.
;;; (changes: module-artifacts-vertical-slice, module-generalize).  Maps each
;;; library name to its source file and (optionally) an artifact directory;
;;; artifacts default under build/lib when the entry omits `artifacts`.  Entry
;;; order is irrelevant: the build resolves the transitive closure and orders it
;;; topologically (dependencies before dependents).  Note chain-a is listed BEFORE
;;; its dependency chain-b, and dia-a/dia-b before dia-c, on purpose.
;;;
;;; Paths here are relative to THIS FILE, not to the invocation (change:
;;; manifest-search-path): the sibling .sld files are bare names, and the repo's own
;;; lib/ is reached with ../../.  That rule is what lets an INSTALLED manifest name
;;; lib/scheme/base.sld and find it beside itself; these fixtures exercise it.
((library (emit internal) (source "../../lib/emit/internal.sld"))
 (library (emit list) (source "../../lib/emit/list.sld"))
 (library (scheme base)   (source "../../lib/scheme/base.sld"))
 (library (emit base)   (source "../../lib/emit/base.sld"))
 (library (mylib)      (source "mylib.sld"))
 (library (liba)       (source "liba.sld"))
 (library (libb)       (source "libb.sld"))
 (library (chain-a)    (source "chain-a.sld"))
 (library (chain-b)    (source "chain-b.sld"))
 (library (dia-a)      (source "dia-a.sld"))
 (library (dia-b)      (source "dia-b.sld"))
 (library (dia-c)      (source "dia-c.sld"))
 (library (rename-lib) (source "rename-lib.sld"))
 (library (varlib)     (source "varlib.sld"))
 (library (optlib)     (source "optlib.sld"))
 ;; macro-exporting libraries (change: library-macro-export)
 (library (macrolib)          (source "macrolib.sld"))
 (library (macro-helper-lib)  (source "macro-helper-lib.sld"))
 (library (macro-rename-lib)  (source "macro-rename-lib.sld"))
 (library (macro-dup-a)       (source "macro-dup-a.sld"))
 (library (macro-dup-b)       (source "macro-dup-b.sld"))
 (library (macro-user-lib)    (source "macro-user-lib.sld"))
 (library (macro-rec-lib)     (source "macro-rec-lib.sld"))
 ;; a library body USING derived forms, and a library RE-EXPORTING an imported macro
 ;; (change: library-body-macro-scope, issue #55)
 (library (derived-form-lib)  (source "derived-form-lib.sld"))
 (library (reexport-lib)      (source "reexport-lib.sld"))
 ;; macro-dupname-lib is deliberately invalid and lives in emit-libs-macdup.scm,
 ;; not here: the REPL preloads every manifest library eagerly.
 ;; program (emit build) entries: name -> source + delivered executable
 ;; (change: emit-build-bin-entry).  Ignored by library import resolution.
 (program mylib-app    (source "prog-mylib.scm") (output "../../build/mylib-app"))
 (program greet-app    (source "prog-mylib.scm"))
 ;; a program using an imported MACRO, for the emit build command (change:
 ;; library-macro-export)
 (program macro-app    (source "prog-macro-helper.scm")))
