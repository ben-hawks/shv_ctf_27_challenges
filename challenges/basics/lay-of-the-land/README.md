# Lay of the land

Before running anything, Sam always said, *look around*. A cluster tells you a lot about
itself if you ask the scheduler.

**What you learn:** how to find out what a cluster has and what you may use, without running
a single job.

## Your task

Find these five answers:

1. How many nodes are in the `cpu` partition?
2. What is the name of the node that has the `vis` feature?
3. How many CPU cores does one `cpu` node have?
4. In the `debug` QOS, at most how many nodes may one job use?
5. Which project are your jobs charged to when you don't say (your *default* project)?

Then check them, in this order, separated by spaces:

```bash
ctf check basics/lay-of-the-land <answer1> <answer2> <answer3> <answer4> <answer5>
```

The checker tells you which answers are not right yet.

## Commands to explore

`sinfo` (try `sinfo -N`, and `man sinfo` for `-o`), `scontrol show node <name>`,
`sacctmgr show qos`, `pihpc-projects`, `showquota`. The PiHPC user guide's sections 5 and 6
explain what you see. Everything here is read-only: you can't break anything by looking.
