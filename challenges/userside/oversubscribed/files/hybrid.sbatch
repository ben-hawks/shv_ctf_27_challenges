#!/bin/bash
#SBATCH -J hybrid
#SBATCH -C cpu
#SBATCH -q debug
#SBATCH -N 1
#SBATCH -n 4
#SBATCH -t 00:02:00
#SBATCH -o hybrid-%j.out
# Use all the cores!
export OMP_NUM_THREADS=4
srun ./hybrid
