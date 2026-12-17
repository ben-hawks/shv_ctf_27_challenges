#!/bin/bash
# One stage of Sam's calibration pipeline. Exits non-zero when something is wrong.
set -u
case "${1:-}" in
    prepare|analyse)
        sleep 2; exit 0 ;;
    calibrate)
        sleep 2
        # Look up today's calibration status in the table. Any value but 0 is a failure.
        table="$(dirname "$0")/calibration.table"
        [ -r "$table" ] || exit 2
        row=$(( ${SLURM_JOB_ID:-0} % $(wc -l < "$table") + 1 ))
        exit "$(sed -n "${row}p" "$table")" ;;
    *)
        exit 64 ;;
esac
