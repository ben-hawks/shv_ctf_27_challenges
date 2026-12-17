#!/bin/bash
# Sam's first batch script. Lines starting with #SBATCH are options for Slurm;
# Slurm reads them, bash ignores them (to bash they are just comments).
#SBATCH -J hello
#SBATCH -q debug
#SBATCH -t 00:02:00
#SBATCH -o hello-%j.out

echo "Hello from $(hostname)"
date
