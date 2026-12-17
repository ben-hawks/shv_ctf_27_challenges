#!/bin/bash
# Submit the sweep, then the merge.
set -euo pipefail
cd "$(dirname "$0")"
sbatch sweep.sbatch
sbatch merge.sbatch
