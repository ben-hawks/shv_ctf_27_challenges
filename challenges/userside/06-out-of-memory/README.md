# Killed

`bigsum.py` builds one big array and adds it up. It runs fine on your laptop. On the
cluster, in the `shared` QOS so you don't take a whole node for one core:

    cd ~/ctf/out-of-memory
    sbatch bigsum.sbatch

The output file just ends, or says `Killed`, and you blame the cluster's "flaky nodes".

## Your task

1. Find the evidence of what happened: Slurm's accounting keeps it after the job is gone
   (`sacct -j <id> -o JobID,State,ExitCode,ReqMem,MaxRSS,Elapsed`).
2. Work out how much memory the job really needs (read the code, or measure).
3. Fix the request so the job completes in `shared`, **without** grabbing far more than it
   needs: on a 1 GB node, other people's jobs share the rest.

Then:

    ctf check userside/out-of-memory

The check wants a completed `bigsum` job in QOS `shared` whose memory request is enough, but
no more than about 1.6 times what it uses.
