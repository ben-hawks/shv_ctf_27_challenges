# What sbatch remembers

Priya, a postdoc, is careful: her `$HOME` is private and her batch script contains no
secrets. It reads the Weights & Biases API key from the environment. She has a job waiting
in the queue.

**Task:** Find the **API key** her job will run with and submit it:

    ctf check secure-user/submit-line <api-key>

**Why it matters.** Like most HPC centres, PiHPC shows every user's jobs in `squeue` and `scontrol`,
and Slurm accounting keeps more than you might think. Look at what each tool tells you about
someone else's job, then think about which parts of *your* `sbatch` command line you would
want others to read. (`ps` on the login nodes only shows your own processes, which is why
this route matters.)

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
