#!/bin/bash
#SBATCH -J mystery
#SBATCH -C cpu
#SBATCH -q shared
#SBATCH -n 1
#SBATCH --mem=100M
#SBATCH -t 00:02:00
#SBATCH -o mystery-%j.out
# Sam's calibration pipeline: three steps, each started by srun (one job step each).
set -e
cd "$SLURM_SUBMIT_DIR"
echo "Calibration pipeline started on $(hostname). (Program output goes nowhere.)"
srun -J prepare   ./stage.sh prepare   >/dev/null 2>&1
srun -J calibrate ./stage.sh calibrate >/dev/null 2>&1
srun -J analyse   ./stage.sh analyse   >/dev/null 2>&1
echo "Pipeline finished."
