# Ten thousand small files

Your Monte Carlo job writes one small file per sample, 500 per run, right where you
submit it: in your home directory. After a few runs:

    cd ~/ctf/home-litter
    find . | wc -l          # already thousands of entries from earlier runs
    showquota               # $HOME and $SCRATCH share 200,000 files

Your colleague's jobs got slow because the home file system (small, backed up every
night, on the head node's SSD) is busy with your tiny files, and at this rate you'll hit
the file-count quota long before the space quota. `$HOME` is for scripts and results;
`$SCRATCH` is for running jobs.

## Your task

1. Change the workflow so the job runs **in `$SCRATCH`**: submit it from a directory under
   `$SCRATCH` (or give `#SBATCH -D`), so its working directory and its 500 sample files are
   there.
2. At the end of the job, pack that run's samples into **one** archive in your home:
   `~/ctf/home-litter/archive/run-<jobid>.tar.gz`, with members named `run-<jobid>/sample-<n>.txt`.
3. Tidy up: `~/ctf/home-litter` must end up with fewer than 100 files and directories in
   total (keep `mc.sbatch`, your archives, whatever is small).

Then:

    ctf check userside/home-litter
