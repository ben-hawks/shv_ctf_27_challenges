# First things first

Sam's pipeline has three stages, each its own batch job, in `~/ctf/first-things-first`:

1. `stage1-fetch.sbatch` collects the raw data (it takes about half a minute),
2. `stage2-clean.sbatch` cleans what stage 1 produced,
3. `stage3-report.sbatch` writes the report from what stage 2 produced.

Each stage needs the previous one to have **finished successfully**. Sam used to submit
stage 1, watch the queue, submit stage 2 when stage 1 was done, and so on. Slurm can do the
waiting for you.

**What you learn:** job dependencies (`--dependency=afterok:<jobid>`), capturing a job id in
a shell variable, and what a waiting dependent job looks like in the queue.

## Your task

Submit **all three stages straight away, one after the other, without waiting for any of
them to finish**, so that Slurm starts each stage only after the previous one has completed
successfully. Watch the queue while it runs: what reason does Slurm give for the waiting
stages? When the report exists (`$SCRATCH/ctf-deps/report.txt`):

```bash
ctf check basics/first-things-first <stage1-jobid> <stage2-jobid> <stage3-jobid>
```

## Commands

`man sbatch` (look for `--dependency` and `--parsable`), `sqs`, `squeue --me`,
`sacct --format=JobID,JobName,State,Submit,Start,End`.
Shell: `id=$(some command)` stores a command's output in the variable `id`.
