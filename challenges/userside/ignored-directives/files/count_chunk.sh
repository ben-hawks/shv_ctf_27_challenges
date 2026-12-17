#!/bin/bash
# count_chunk.sh FILE OUTDIR: count the words on every NTASKS-th line, starting at line PROCID+1
set -euo pipefail
awk -v n="$SLURM_NTASKS" -v me="$SLURM_PROCID" '(NR - 1) % n == me { w += NF } END { print w + 0 }' "$1" \
    > "$2/part-$SLURM_PROCID"
