#!/bin/bash
#SBATCH -J ns-prep
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH -t 00:01:00
#SBATCH -o ns-prep-%j.out
set -euo pipefail
# Clean the raw samples: drop the header, keep rows with a positive value
tail -n +2 input/samples.csv | awk -F, '$2 > 0' > clean.csv
echo "prep=$SLURM_JOB_ID rows=$(wc -l < clean.csv)" > stage1.txt
