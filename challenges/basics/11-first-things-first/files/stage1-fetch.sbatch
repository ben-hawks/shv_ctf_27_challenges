#!/bin/bash
#SBATCH -J fetch
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o fetch-%j.out
set -euo pipefail
mkdir -p "$SCRATCH/ctf-deps"
rm -f "$SCRATCH/ctf-deps/raw.txt"
echo "fetching..."; sleep 30
echo "fetch $SLURM_JOB_ID" > "$SCRATCH/ctf-deps/raw.txt"
echo "stage 1 done"
