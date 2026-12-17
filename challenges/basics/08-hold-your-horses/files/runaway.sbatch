#!/bin/bash
#SBATCH -J runaway
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:10:00
#SBATCH -o runaway-%j.out
echo "Waiting for an input file that will never arrive..."
while [ ! -e "$HOME/ctf/hold-your-horses/never-arrives" ]; do
    sleep 5
done
