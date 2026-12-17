#!/bin/bash
#SBATCH -J survey
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o survey-%j.out
# Process the lab survey with Sam's labtool.
cd "$SLURM_SUBMIT_DIR" || exit 1
echo "Modules loaded in this job:"
module list 2>&1
srun labtool survey.dat
