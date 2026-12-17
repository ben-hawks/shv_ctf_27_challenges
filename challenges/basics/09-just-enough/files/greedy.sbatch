#!/bin/bash
#SBATCH -J analysis
#SBATCH -C cpu
#SBATCH -q regular
#SBATCH -N 4
#SBATCH -t 04:00:00
#SBATCH -o analysis-%j.out
# Sam: "better safe than sorry"... or not?
cd "$SLURM_SUBMIT_DIR" || exit 1
srun ./analyse.sh
