# Nothing survives srun

Last month a job of yours gave different results depending on which terminal you
submitted it from: `sbatch` copies your *current* shell environment into the job by
default, including whatever you had loaded or exported by hand. So your group adopted a
rule: **every job script has `#SBATCH --export=NONE`** and sets up its own environment.
Jobs are submitted through the group's `submit.sh` wrapper.

    cd ~/ctf/export-none
    ./submit.sh tagger.sbatch

Now the job script loads the python module and exports what it needs... and every `srun`
task dies with `execve(): python3: No such file or directory`. `python3` works in the
batch script itself (try `which python3` before the srun).

## Your task

Keep `#SBATCH --export=NONE` (the rule stays: the job must not inherit your interactive
shell), and make the `srun` tasks see the environment **the job script** set up: the
python module and `RUN_TAG`. Submit with `./submit.sh tagger.sbatch`. Then:

    ctf check userside/export-none

Read `man sbatch` (`--export`, and the OUTPUT ENVIRONMENT VARIABLES section) and `man srun`
(`--export`, INPUT ENVIRONMENT VARIABLES).
