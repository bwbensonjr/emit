; Cross-module argument regression (fix-riscv64-jit-and-aot, issue #246).
; `list` lives in the separately compiled (scheme base) module, so under the JIT
; this call crosses a module boundary through a linker stub.  Nine Scheme
; arguments make eleven machine arguments (self, argc, a0..a7, overflow); on
; riscv64 fastcc the ninth rides in t3, which JITLink's stock stub clobbered.
; Expected value: (0 1 2 3 4 5 6 7 8).
(list 0 1 2 3 4 5 6 7 8)
