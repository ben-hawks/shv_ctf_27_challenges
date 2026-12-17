#!/bin/bash
#SBATCH -J bigsum
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=200M
#SBATCH -t 00:02:00
#SBATCH -o bigsum-%j.out
module load python
python3 bigsum.py > "bigsum-result-$SLURM_JOB_ID.txt"
