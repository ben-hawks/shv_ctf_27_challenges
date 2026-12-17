#!/bin/bash
# combine.sh : run as 8 tasks with srun. Task R reads part_R.txt and prints one line.
set -euo pipefail
r=${SLURM_PROCID:?combine.sh must be started by srun}
part="$SCRATCH/ctf-survey/part_$r.txt"
[ -r "$part" ] || { echo "combine: rank $r has no $part (did observe task $r finish?)" >&2; exit 3; }
read -r _ sector _ value _ <<< "$(cat "$part")"
echo "rank $r of ${SLURM_NTASKS:-?} on $(hostname) sector $sector value $value"
