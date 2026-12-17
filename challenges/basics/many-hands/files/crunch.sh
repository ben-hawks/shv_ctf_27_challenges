#!/bin/bash
# crunch.sh N : process survey chunk N (0-7) and write $SCRATCH/ctf-array/result_N.txt
set -euo pipefail
n=${1:?usage: crunch.sh CHUNK-NUMBER}
in="$HOME/ctf/many-hands/inputs/chunk_$n.txt"
[ -r "$in" ] || { echo "crunch: no input $in" >&2; exit 2; }
mkdir -p "$SCRATCH/ctf-array"
sum=$(awk '{ s += $1 } END { print s + 0 }' "$in")
sleep 15                                  # the "heavy" part
echo "chunk $n sum $sum task ${SLURM_ARRAY_JOB_ID:-none}_${SLURM_ARRAY_TASK_ID:-none} on $(hostname)" \
    > "$SCRATCH/ctf-array/result_$n.txt"
echo "crunch: chunk $n done"
