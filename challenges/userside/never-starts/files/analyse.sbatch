#!/bin/bash
#SBATCH -J ns-analyse
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH -t 00:01:00
#SBATCH -o ns-analyse-%j.out
set -euo pipefail
mean=$(awk -F, '{ s += $2; n++ } END { printf "%.3f", s / n }' clean.csv)
{ cat stage1.txt; echo "analyse=$SLURM_JOB_ID mean=$mean"; } > stage2.txt
