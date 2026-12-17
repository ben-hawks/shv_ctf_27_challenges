#!/bin/bash
#SBATCH -J report
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o report-%j.out
set -euo pipefail
clean="$SCRATCH/ctf-deps/clean.txt"
[ -s "$clean" ] || { echo "stage 3: no clean data yet ($clean). Did stage 2 finish?" >&2; exit 1; }
echo "$(cat "$clean") report $SLURM_JOB_ID" > "$SCRATCH/ctf-deps/report.txt"
echo "stage 3 done"
