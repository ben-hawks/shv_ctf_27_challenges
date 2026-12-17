# Hands on the node

Batch jobs are great once a script works. While you are still figuring things out, Sam
preferred to *borrow* a compute node for a few minutes and try commands on it live.

**What you learn:** interactive allocations with `salloc`, launching tasks with `srun`
inside them, the `interactive` QOS, and giving the node back.

## Your task

1. Ask Slurm for **one** compute node in the **interactive** QOS, for **10 minutes or less**,
   with `salloc`.
2. When the allocation is granted, use `srun` to run `hostname` as **4 tasks** at once (one
   per core). Look at what comes back: where did the four copies run?
3. **Give the node back** by leaving the allocation. A node you forget about is a node nobody
   else can use.
4. Then check (the job id is in salloc's `Granted job allocation 1234` line, or in `sacct`):

```bash
ctf check basics/hands-on <jobid>
```

Notice that after `salloc` your prompt is still on the login node. Only commands you start
with `srun` run on the compute node.

## Commands

`salloc` and `srun` (section 6.4 of the user guide), `exit`, `sqs`, `sacct -j <jobid>`.
