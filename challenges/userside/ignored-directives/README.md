# Directions not followed

A tiny parallel word count: two tasks each count half of `corpus.txt`, and the batch
script adds the halves up. The settings live in `params.env`, which you edited on your
laptop and copied over.

    cd ~/ctf/ignored-directives
    sbatch wordcount.sbatch

Slurm seems to ignore half of what the script asks for: the time limit is not what you
wrote, the output file has the wrong name, and the job dies straight away. Slurm is doing
exactly what it was told. Find out what it was actually told.

## Your task

Make `wordcount.sbatch` work **as written in its own `#SBATCH` lines** (no options on the
`sbatch` command line):

- `-q shared`, **2 tasks**, a time limit of **at most 5 minutes**, `--mem-per-cpu=100M`,
- output in `wordcount-<jobid>.out` in this directory,
- results in `results/summary.txt` with the correct word count.

Keep using `params.env` (fix it, don't bypass it). When a run has completed:

    ctf check userside/ignored-directives

Useful: `scontrol show job <id>` while it runs, `sacct -j <id> -o JobID,JobName,NTasks,Timelimit,State,ExitCode`,
`cat -A`, `file`, `ls -b`.
