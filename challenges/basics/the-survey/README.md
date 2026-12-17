# The Tiny Titan survey

Sam's last request before leaving: rerun the lab's sky survey, start to finish, without
babysitting it. This time there's no script to fix: you write the jobs.

**What you learn:** putting it all together: an array, a dependency on a whole array, and
a parallel job across two nodes, with every request sized to what it needs.

## The pipeline

In `~/ctf/the-survey`:

- `sky/sector_0.dat` … `sky/sector_7.dat`: the raw observations.
- `observe.sh <N>` reduces sector N to `$SCRATCH/ctf-survey/part_<N>.txt`. One core, a few
  seconds.
- `combine.sh` is a parallel program: run with 8 tasks, each task reads the part with *its
  own task number* (`$SLURM_PROCID`) and prints one line.
- `total.sh <file>` reads those 8 lines and writes the result, `$SCRATCH/ctf-survey/survey.txt`.

## Requirements

1. **Observe**: one job array, sectors 0 to 7, at most 4 running at once, each task 1 core
   and 100 MB in the `shared` QOS, 2 minutes at most.
2. **Combine**: one job in the `debug` QOS on **2 nodes with 4 tasks each**, 5 minutes at most,
   that runs `combine.sh` as 8 tasks, saves their output to a file and then runs `total.sh`
   on that file.
3. Submit both **right away, one after the other**; the combine job must start only after
   **every** observe task has completed successfully.

When `survey.txt` exists:

```bash
ctf check basics/the-survey <observe-array-jobid> <combine-jobid>
```

`ctf reset basics/the-survey` gives you clean inputs if you need to start over.
