#!/bin/bash
#SBATCH -J longrun
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=50M
#SBATCH -t 00:02:00
#SBATCH -o longrun-%j.out
# Ask Slurm to warn us 60 s before the time limit, so we can save a checkpoint.
#SBATCH --signal=USR1@60

save_checkpoint() {
    echo "jobid=$SLURM_JOB_ID $(cat progress.txt) signal=USR1 saved_at=$(date +%s)" > checkpoint.txt
    echo "checkpoint saved: $(cat checkpoint.txt)"
    exit 0
}
trap save_checkpoint USR1

rm -f progress.txt checkpoint.txt
echo "started at $(date +%s)"
./simulate.sh
