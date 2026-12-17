#!/bin/bash
#SBATCH -J clean
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o clean-%j.out
set -euo pipefail
raw="$SCRATCH/ctf-deps/raw.txt"
[ -s "$raw" ] || { echo "stage 2: no raw data yet ($raw). Did stage 1 finish?" >&2; exit 1; }
echo "$(cat "$raw") clean $SLURM_JOB_ID" > "$SCRATCH/ctf-deps/clean.txt"
echo "stage 2 done"
