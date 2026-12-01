;;; time.sld -- ordinary R7RS-small time library (change: fix-arity-stack-and-scheme-time).
;;; Reached only by an explicit (import (scheme time)).  A jiffy is one nanosecond of
;;; the monotonic clock, so elapsed jiffies never go negative when the wall clock is
;;; set.  current-second is POSIX (UTC-based) seconds since the epoch as a flonum;
;;; R7RS specifies TAI, and POSIX time is the common approximation.
(define-library (scheme time)
  (import (scheme base))
  (export current-jiffy current-second jiffies-per-second)
  (begin
    (define (current-jiffy) (%current-jiffy))
    (define (current-second) (%current-second))
    (define (jiffies-per-second) 1000000000)))
