#!/bin/bash
#SBATCH -J ns-report
#SBATCH -C cpu
#SBATCH -q debug
#SBATCH -N 1
#SBATCH -t 00:45:00
#SBATCH -o ns-report-%j.out
set -euo pipefail
{ cat stage2.txt; echo "report=$SLURM_JOB_ID"; } > report.txt
cat report.txt
