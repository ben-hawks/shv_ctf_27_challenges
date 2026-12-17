#!/bin/bash
#SBATCH -J sweep-merge
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=50M
#SBATCH -t 00:01:00
#SBATCH -o sweep-merge-%j.out
set -euo pipefail
shopt -s nullglob
files=(results/task-*.csv)
echo "found ${#files[@]} result files"
if [ "${#files[@]}" -ne 8 ]; then
    echo "expected 8 results" >&2
    exit 1
fi
{ echo "# merged by job $SLURM_JOB_ID"; sort -t= -k2 -n "${files[@]}"; } > summary.csv
cat summary.csv
