#!/bin/bash
#SBATCH -J tagger
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 2
#SBATCH --mem-per-cpu=100M
#SBATCH -t 00:02:00
#SBATCH -o tagger-%j.out
#SBATCH --export=NONE
# Group rule: never inherit the submitting shell. Set everything up here.
module load python
export RUN_TAG="tag-$SLURM_JOB_ID"
srun python3 tagger.py
