;; features and cond-expand advertise full-unicode and the platform identifiers, and
;; not the numeric features Emit lacks.
(import (scheme base) (scheme write))
(define f (features))
(write (list (and (memq 'full-unicode f) #t)
             (cond-expand (posix 'posix) (else 'other))
             (and (or (memq 'darwin f) (memq 'linux f)) #t)
             (and (or (memq 'x86-64 f) (memq 'aarch64 f)) #t)
             (cond-expand ((or darwin linux) 'os) (else 'none))
             (memq 'ratios f)))
(newline)
