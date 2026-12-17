#!/bin/bash
#SBATCH -J wordcount
#SBATCH -C cpu
#SBATCH -q shared

# Stop on the first error
set -euo pipefail

# Settings shared with my other scripts
source ./params.env

#SBATCH -n 2
#SBATCH -t 00:02:00
#SBATCH --mem-per-cpu=100M
# SBATCH -o wordcount-%j.out

mkdir -p "$OUTDIR"
srun -n "$NCHUNKS" ./count_chunk.sh corpus.txt "$OUTDIR"

total=0
for f in "$OUTDIR"/part-*; do
    total=$(( total + $(cat "$f") ))
done
echo "jobid=$SLURM_JOB_ID chunks=$NCHUNKS words=$total" | tee "$OUTDIR/summary.txt"
