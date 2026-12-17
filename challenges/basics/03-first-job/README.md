# Hello, Slurm

Sam's first lesson for every new student: never run work on the login node. Write a *batch
script*, hand it to Slurm with `sbatch`, and let Slurm run it on a compute node.

**What you learn:** what a batch script looks like, how to submit it, where its output goes,
and the one option every PiHPC job needs.

## Your task

Sam left a half-finished script in `~/ctf/first-job/hello.sbatch`. Make it into a job that:

- is called `hello` (the job name),
- runs on the compute nodes, in the `debug` QOS, with a time limit of **5 minutes or less**,
- writes its output to `hello-<jobid>.out` in the directory you submit from,
- prints the name of the node it ran on (the `hostname` command does that),
- finishes without an error.

**Submit Sam's script once as it is, before you change anything**, and read what Slurm
says. Then fix it, submit it again, wait until it has finished, and look at the output file.

When it has worked:

```bash
ctf check basics/first-job <jobid>
```

## Commands

`cd ~/ctf/first-job`, `cat hello.sbatch`, an editor (`nano hello.sbatch`), `sbatch`, `sqs`
(your queued and running jobs), `cat`. Section 6 of the PiHPC user guide has a batch script
you can compare with.
