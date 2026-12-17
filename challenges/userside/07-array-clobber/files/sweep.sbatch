#!/bin/bash
#SBATCH -J sweep
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=50M
#SBATCH -t 00:01:00
#SBATCH --array=0-7
#SBATCH -o sweep.out
set -euo pipefail
x=$SLURM_ARRAY_TASK_ID
echo "task $x of array $SLURM_ARRAY_JOB_ID on $(hostname)"
sleep 5                                              # "the simulation"
result=$(( x * x * 3 + SLURM_ARRAY_JOB_ID % 1000 ))
mkdir -p results
echo "task=$x array=$SLURM_ARRAY_JOB_ID result=$result" > results.csv
echo "done: $result"
