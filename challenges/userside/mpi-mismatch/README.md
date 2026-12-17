# "Slurm has no PMI support?"

A tiny MPI program passes a token around a ring of ranks. Build it on the login node
and run it:

    cd ~/ctf/mpi-mismatch
    make
    sbatch ring.sbatch

The job script sources `env.sh`, which a colleague gave you: it sets the number of ring
rounds your analysis expects and loads what *their* tools need.

The output says, at length, that the application was launched with `srun` but "OMPI was
not built with SLURM's PMI support", and suggests rebuilding Slurm. Before you file a
ticket telling the admins their Slurm is broken (it isn't: `srun` works for everyone else),
find out what your job actually ran with.

(If you experiment and instead see every rank print `rank 0 of 1`, that is the same disease
with a different symptom.)

## Your task

Make `ring.sbatch` run `ring` as **one** MPI job of **4 ranks** on one node, keeping
`env.sh`'s settings (the number of rounds). It writes the result to `ring-<jobid>.out`.

    ctf check userside/mpi-mismatch

Useful: `module list` inside the job, `module help openmpi`, `module help mpich`,
`ldd ./ring | grep -i mpi`, `echo $SLURM_MPI_TYPE`, `type -a mpicc`.
