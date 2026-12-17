# Many hands

Sam's survey data is split into eight chunks, `~/ctf/many-hands/inputs/chunk_0.txt` to
`chunk_7.txt`. `crunch.sh <N>` processes chunk N and writes its result to
`$SCRATCH/ctf-array/result_<N>.txt`. Sam used to submit eight almost identical jobs by
hand. There's a better way.

**What you learn:** job arrays (one `sbatch`, many tasks), `$SLURM_ARRAY_TASK_ID`, output
file names for arrays, and limiting how many tasks run at once.

## Your task

Write **one** batch script that, submitted **once**, processes all eight chunks:

- a job array with task ids **0 to 7**; each task runs `crunch.sh` on *its own* chunk,
- **at most 4 tasks running at the same time** (be nice to the others on the cluster),
- each task is small: 1 core, 100 MB, a 2-minute limit, in the `shared` QOS,
- one output file per task (so the tasks don't write over each other's output).

When all eight have finished:

```bash
ctf check basics/many-hands <array-jobid>
```

## Commands

`man sbatch` (look for `--array` and the `%A` and `%a` file name patterns), `sqs` (array
tasks show as `1234_5`; waiting ones as `1234_[5-7%4]`), `sacct -j <jobid>`,
`echo $SLURM_ARRAY_TASK_ID` inside a job.
