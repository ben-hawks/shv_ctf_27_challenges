# Hold your horses

Two of Sam's jobs need your attention:

- `patient.sbatch` must not start straight away: Sam wanted to look over the queue first.
- `runaway.sbatch` has a bug and would sit on a core doing nothing until its time limit.

**What you learn:** holding a job so it can't start, releasing it, reading the *reason*
`squeue` gives for a waiting job, and cancelling a running job.

## Your task

In `~/ctf/hold-your-horses`:

1. Submit `patient.sbatch` so that it is **held** from the moment it is submitted. Look at it
   with `sqs` or `squeue --me`: what is its state, and what reason does Slurm give? Wait at
   least **30 seconds**, then **release** it and let it finish.
2. Submit `runaway.sbatch`. Wait until it is **running** (state `R`), then **cancel** it.
3. Check both:

```bash
ctf check basics/hold-your-horses <patient-jobid> <runaway-jobid>
```

## Commands

`man sbatch` (look for "hold"), `scontrol hold <jobid>`, `scontrol release <jobid>`,
`scancel <jobid>`, `squeue --me`, `sqs`, `scontrol show job <jobid>`. The portal's
**My account** page has Hold, Release and Cancel buttons too.
