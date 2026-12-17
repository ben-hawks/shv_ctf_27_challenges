#!/bin/bash
#SBATCH -J ring
#SBATCH -C cpu
#SBATCH -q debug
#SBATCH -N 1
#SBATCH --ntasks-per-node=4
#SBATCH -t 00:02:00
#SBATCH -o ring-%j.out
source ./env.sh
srun ./ring
