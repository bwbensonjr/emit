#!/usr/bin/env bash
# r7rs-surface-probe.sh -- probe every R7RS-small section 7.3 name through emit run.
# See tools/r7rs-surface-probe.py for the method and the deviation-file contract.
set -euo pipefail
cd "$(dirname "$0")/.."
exec python3 -I tools/r7rs-surface-probe.py "$@"
