#!/bin/bash
# The analysis: one copy runs per task. Each copy reports what Slurm gave it.
rank=${SLURM_PROCID:-?}
echo "task $rank of ${SLURM_NTASKS:-?} on $(hostname): ${SLURM_CPUS_PER_TASK:-1} core(s) per task," \
     "job memory ${SLURM_MEM_PER_NODE:-?} MB, nodes ${SLURM_JOB_NUM_NODES:-?}"
sleep 10
if [ "$rank" = 0 ]; then
    [ "${SLURM_NTASKS:-0}" = 2 ] || echo "analysis: expected 2 tasks"
    [ "${SLURM_CPUS_PER_TASK:-1}" = 2 ] || echo "analysis: expected 2 cores per task"
    echo "analysis: done"
fi
