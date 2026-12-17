# Last writer wins

A parameter sweep: a job array of 8 tasks, one per parameter value, then a merge job that
collects the 8 results into `summary.csv`.

    cd ~/ctf/array-clobber
    ./run.sh

Every task says it succeeded, yet you only ever find one result, the log shows one task,
and the merge job complains (or merges whatever happens to be there). Eight tasks did
eight pieces of work. Where did seven of them go?

## Your task

Fix `sweep.sbatch`, `run.sh` (and `merge.sbatch` if you like) so that one run of `./run.sh`:

- runs all 8 array tasks (`--array=0-7`), each with **its own** log file
  `sweep-<arrayjobid>_<taskid>.out` and its own result file `results/task-<taskid>.csv`,
- starts the merge job (`sweep-merge`) only **after all 8 tasks have finished successfully**,
- produces `summary.csv` with all 8 results.

Then:

    ctf check userside/array-clobber

`man sbatch`: look for *filename pattern* and `--dependency`.
