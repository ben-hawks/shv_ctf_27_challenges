#!/bin/bash
#SBATCH -J patient
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o patient-%j.out
echo "Patient job ran on $(hostname) at $(date)"
