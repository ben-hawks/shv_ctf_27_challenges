#!/bin/bash
#SBATCH -J doppelganger
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=300M
#SBATCH -t 00:02:00
#SBATCH -o doppelganger-%j.out
set -euo pipefail

module load python
source ./myenv.sh

python3 analyse.py | summarise > "result-$SLURM_JOB_ID.txt"
