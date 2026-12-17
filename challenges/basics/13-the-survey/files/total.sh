#!/bin/bash
# total.sh FILE : add up combine.sh's 8 lines and write $SCRATCH/ctf-survey/survey.txt
set -euo pipefail
f=${1:?usage: total.sh COMBINE-OUTPUT-FILE}
awk -v job="${SLURM_JOB_ID:-none}" -v out="$SCRATCH/ctf-survey/survey.txt" '
    /^rank / { ranks[$2] = 1; hosts[$6] = 1; total += $10; n++ }
    END {
        nr = 0; for (r in ranks) nr++
        nh = 0; for (h in hosts) nh++
        if (n != 8 || nr != 8) { printf "total: expected 8 rank lines, got %d\n", n > "/dev/stderr"; exit 1 }
        printf "SURVEY TOTAL %d ranks %d hosts %d job %s\n", total, nr, nh, job > out
        printf "SURVEY TOTAL %d ranks %d hosts %d job %s\n", total, nr, nh, job
    }' "$f"
