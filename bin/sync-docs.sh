#!/usr/bin/env bash
# configured for ufw-batt-spark (alexandre-b-henry)
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
