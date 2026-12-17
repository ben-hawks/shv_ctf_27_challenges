#!/bin/bash
#SBATCH -J user-site
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=300M
#SBATCH -t 00:02:00
#SBATCH -o user-site-%j.out
set -euo pipefail

module load python

# The python module sets PYTHONNOUSERSITE=1, which hides my pip --user packages.
# Put them back by hand (this is my ~/.local, see the README):
export PYTHONUSERBASE=$HOME/ctf/user-site/pyuser
export PYTHONPATH=$PYTHONUSERBASE/lib/python3/site-packages${PYTHONPATH:+:$PYTHONPATH}

python3 fit.py > "fit-$SLURM_JOB_ID.txt"
