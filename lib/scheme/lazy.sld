;;; lazy.sld -- R7RS-small (scheme lazy) (change: r7rs-small-alignment, design D8).
;;;
;;; The reference implementation of R7RS 7.3, over a record instead of a list.  A promise
;;; holds a BOX, a mutable pair (done? . value-or-thunk).  `force` is a loop rather than a
;;; recursion through the thunk: when a delay-force's thunk yields another promise, the
;;; outer promise adopts that promise's box and the loop forces again, so an iterative
;;; lazy computation -- a chain of a million delay-forces -- runs in bounded space.
;;; Sharing the box, not copying its contents, is what lets every promise in the chain
;;; see the value once any of them is forced.
(define-library (scheme lazy)
  (export delay delay-force force make-promise promise?)
  (import (scheme base))
  (begin
    (define-record-type promise (%promise box) promise?
      (box %promise-box %set-promise-box!))
    (define (%lazy done? value) (%promise (cons done? value)))

    (define-syntax delay-force
      (syntax-rules () ((_ expression) (%lazy #f (lambda () expression)))))
    (define-syntax delay
      (syntax-rules () ((_ expression) (%lazy #f (lambda () (%lazy #t expression))))))

    ;; A promise is returned as is; anything else becomes a forced promise of itself.
    (define (make-promise obj) (if (promise? obj) obj (%lazy #t obj)))

    ;; R7RS leaves `force` of a non-promise to the implementation; it is the value.
    (define (force p)
      (if (not (promise? p))
          p
          (let ((box (%promise-box p)))
            (if (car box)
                (cdr box)
                (let ((next ((cdr box))))
                  ;; Re-read: forcing the thunk may itself have forced P (R7RS's
                  ;; reentrancy example), and then its first answer stands.
                  (let ((box (%promise-box p)))
                    (if (not (car box))
                        (let* ((np (make-promise next)) (next-box (%promise-box np)))
                          (set-car! box (car next-box))
                          (set-cdr! box (cdr next-box))
                          (%set-promise-box! np box))))
                  (force p))))))))
