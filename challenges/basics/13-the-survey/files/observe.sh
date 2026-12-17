#!/bin/bash
# observe.sh N : reduce sky sector N to $SCRATCH/ctf-survey/part_N.txt
set -euo pipefail
n=${1:?usage: observe.sh SECTOR}
in="$HOME/ctf/the-survey/sky/sector_$n.dat"
[ -r "$in" ] || { echo "observe: no sector $in" >&2; exit 2; }
mkdir -p "$SCRATCH/ctf-survey"
sleep 5
v=$(awk '{ s += $2 } END { print s + 0 }' "$in")
echo "sector $n value $v task ${SLURM_ARRAY_JOB_ID:-none}_${SLURM_ARRAY_TASK_ID:-none}" \
    > "$SCRATCH/ctf-survey/part_$n.txt"
