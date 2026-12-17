# Two Pis are better than one

One Raspberry Pi has 4 cores. A supercomputer's power comes from making many nodes work on
one problem together, with MPI. Time to use two Pis at once.

**What you learn:** compiling an MPI program with the module's compiler wrapper, asking for
several nodes and tasks per node, launching MPI ranks with `srun` (never `mpirun` on PiHPC),
and checking where the ranks ran.

## Your task

The cluster's example collection has an MPI "hello world":
`/global/common/software/examples/hello-mpi`.

1. Copy it to your **scratch** directory and build it there on the login node.
2. Run it as **8 MPI ranks on 2 nodes** (4 per node, one per core), in the `debug` QOS, with a
   time limit of **5 minutes or less**. Keep the job name `hello-mpi` and its output file name.
3. Read the output: does every rank say hello, from two different nodes? Does the example's
   `./check.sh` say PASS?
4. Then:

```bash
ctf check basics/two-pis <jobid>
```

When the cluster is busy, a 2-node job can wait a little longer than a 1-node job. Use
`sqs` to see why it waits.

## Commands

`cp -r`, `cd $SCRATCH`, `module list`, `make`, `sbatch`, `sqs`, `sacct -j <jobid>
--format=JobID,JobName,NNodes,NTasks,NodeList,State`, the example's `README.md`, and section 7.1
of the user guide.
