# Sixteen threads on four cores

`hybrid` is a hybrid code: several tasks (ranks), each running several OpenMP threads.
Each rank reports how many threads it runs and which cores it is allowed to use.

    cd ~/ctf/oversubscribed
    make
    sbatch hybrid.sbatch

The more threads you add, the slower it gets, and the node's load average climbs to 16.
A Pi compute node has **4 cores**.

## Your task

Run `hybrid` on **one node** as **2 ranks × 2 OpenMP threads**, with each rank **bound to
its own 2 cores** (so 4 threads on 4 cores, no core shared by two ranks). Keep the job name
`hybrid` and the output file `hybrid-<jobid>.out`. Then:

    ctf check userside/oversubscribed

A warning: there is a trap between "the batch job asked for the right thing" and "each
`srun` task got it". Read every rank's `cpus=` before you call it done, and see
`man srun` on `--cpus-per-task` and the environment variables srun reads.
