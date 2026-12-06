;; Without the import, force is unbound.
(import (scheme base))
(force (delay 1))
