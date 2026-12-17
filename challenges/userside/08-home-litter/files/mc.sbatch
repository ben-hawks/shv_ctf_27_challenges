#!/bin/bash
#SBATCH -J mc
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=50M
#SBATCH -t 00:02:00
#SBATCH -o mc-%j.out
set -euo pipefail
run=runs/run-$SLURM_JOB_ID
mkdir -p "$run"
for i in $(seq 1 500); do
    echo "jobid=$SLURM_JOB_ID sample=$i value=$(( (i * 7919 + SLURM_JOB_ID) % 1000 ))" > "$run/sample-$i.txt"
done
echo "wrote 500 samples to $PWD/$run"
