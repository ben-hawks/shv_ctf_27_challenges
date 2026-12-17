# Just enough

Sam's analysis job, `~/ctf/just-enough/greedy.sbatch`, asks for **4 whole nodes for 4
hours**. The analysis itself is small. A job that asks for too much waits longer in the
queue, and while it runs, the nodes it doesn't use are idle but blocked for everyone else.

**What you learn:** how to describe what a job needs: tasks (`-n`), cores per task
(`-c`), memory (`--mem`), time (`-t`), and which QOS fits a small job.

## What the analysis needs

Sam's notes say:

> The analysis runs as **2 tasks**. Each task uses **2 cores**. Together they need about
> **300 MB** of memory. It finishes in well under a minute, so **3 minutes** is a safe limit.
> Everything fits on one node, and the other half of that node can go to someone else.

## Your task

Change `greedy.sbatch` so it asks for exactly that: 2 tasks, 2 cores per task, 300 MB of
memory for the job, a 3-minute limit, and the QOS meant for small jobs that share a node
with others. Keep the job name and the `srun ./analyse.sh` line. Run it, read its output,
then:

```bash
ctf check basics/just-enough <jobid>
```

`analyse.sh` prints what it was given, so you can check your request before you ask the CTF.

## Commands

`man sbatch` (look for `--ntasks`, `--cpus-per-task`, `--mem`, `--time`), the QOS table in
section 6.2 of the user guide, `sacct -j <jobid> --format=JobID,NTasks,ReqCPUS,ReqTRES%40,Timelimit`.
