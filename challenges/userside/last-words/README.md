# Last words

Your simulation (`simulate.sh`) runs far longer than any time limit, so your job script
is meant to save a checkpoint when the time is nearly up: it asks Slurm for a warning
signal 60 seconds before the limit and traps it to write `checkpoint.txt`.

    cd ~/ctf/last-words
    sbatch longrun.sbatch          # 2-minute limit; check back in ~2.5 minutes
    sacct -j <id> -o JobID,State,Elapsed,Timelimit

Every run ends in `TIMEOUT` (or `CANCELLED`) and there is never a checkpoint. "Slurm doesn't
send the signal", says the group chat. It does: it sends exactly what you asked for, to
exactly whom you asked. And even then, someone has to be listening.

## Your task

Make `longrun.sbatch` (2-minute limit, `-q shared`, one core) write `checkpoint.txt` **from
the trap, while the simulation is still running**, and then end the job **cleanly** before
the limit (State `COMPLETED`). The checkpoint line must keep the format the script uses:

    jobid=<id> step=<n> signal=USR1 saved_at=<unix time>

Then:

    ctf check userside/last-words

Each attempt takes about 2 minutes, so think before you submit: `man sbatch` (`--signal`),
`man bash` (SIGNALS: when does bash run a trap while it waits for a command?), and
`help wait`. You can test the bash side on the login node without Slurm:
run the script with `bash longrun.sbatch &`, then `kill -USR1 %1` (it ignores `#SBATCH` lines).
