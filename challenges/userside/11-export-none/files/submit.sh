#!/bin/bash
# submit.sh: the group's submission wrapper. It marks the submitting shell so we can
# tell if a job ever inherits it.
set -euo pipefail
GROUP_SUBMIT_SHELL="$(hostname):$$"
export GROUP_SUBMIT_SHELL
cd "$(dirname "$0")"
sbatch "$@"
