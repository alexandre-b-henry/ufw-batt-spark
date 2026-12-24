#!/usr/bin/env sh
set -eu
gzip -dc "$1" | awk '
  /UFW|BAT/ {
    n = int($2 / 10)
    printf "%-10s ", $1
    for (i = 0; i < n; i++) printf "#"
    printf " (%s)\n", $2
  }'