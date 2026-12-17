# Post-mortem

Sam's calibration pipeline, `~/ctf/post-mortem/mystery.sbatch`, "sometimes fails". The
script throws away all its programs' output, so the output file won't tell you why. Slurm
keeps its own records, though, and they outlive the job.

**What you learn:** job *steps* (each `srun` in a script is one), job states, exit codes, and
how to read them with `sacct` after a job has ended.

## Your task

1. Run the pipeline: `cd ~/ctf/post-mortem && sbatch mystery.sbatch`.
2. When it has finished, find out from Slurm's accounting **which step failed** and **with
   which exit code**. The output file won't help.
3. Check your answer:

```bash
ctf check basics/post-mortem <jobid> <step> <exit-code>
```

`<step>` is the step's name or its number. The failing exit code is different for every
run, so read it from *your* job.

## Commands

`sacct -j <jobid>` (try `--format=JobID,JobName,State,ExitCode,Elapsed`; `man sacct` lists
every field). In the `ExitCode` column, `a:b` means exit code `a`, killed by signal `b`.
