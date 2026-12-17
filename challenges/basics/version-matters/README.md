# Version matters

HPC centres install many programs, often in several versions side by side. You choose the
ones you want with **modules**. Sam did the same for the lab's own tools: they live as
modules in `~/ctf/version-matters/modulefiles`.

**What you learn:** `module avail`, `module load`, `module list`, `module help`; picking a
specific version; adding your own module directory with `module use`; and how the modules
you load reach your batch job.

## Your task

Sam's job `~/ctf/version-matters/survey.sbatch` runs the lab's `labtool` program on
`survey.dat`. As it stands it fails. Make it work:

1. Submit it unchanged and read its output file. Why did it fail?
2. Make Sam's modules visible to the `module` command, and find out which versions of
   `labtools` exist and which one is the default.
3. Get the job to run `labtool` successfully. (Not every version can read this survey file.)
   Keep the `srun labtool survey.dat` line: the checker looks for that step.
4. Check:

```bash
ctf check basics/version-matters <jobid>
```

While you're at it, look at the cluster's own software: `module avail`, then
`module help python`. Which module is already loaded when you log in?

## Commands

`module avail`, `module use <dir>`, `module load <name>/<version>`, `module list`,
`module help <name>`, `module show <name>`, `which labtool`. Section 6.1 of the user guide.
