#!/bin/bash
# Submit the three stages; each waits for the previous one to succeed.
set -euo pipefail
cd "$(dirname "$0")"
prep=$(sbatch --parsable prep.sbatch)
analyse=$(sbatch --parsable --dependency=afterok:"$prep" analyse.sbatch)
report=$(sbatch --parsable --dependency=afterok:"$analyse" report.sbatch)
echo "submitted: prep=$prep analyse=$analyse report=$report"
