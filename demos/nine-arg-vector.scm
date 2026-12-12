; Cross-module argument regression (fix-riscv64-jit-and-aot, issue #246): the
; nine-argument call of nine-arg-list.scm, through `vector` instead of `list`.
; Expected value: #(0 1 2 3 4 5 6 7 8).
(vector 0 1 2 3 4 5 6 7 8)
