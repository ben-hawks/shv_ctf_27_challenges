# Follow the WorkDir

Pat, the group's PI, made their `$SCRATCH` "private but reachable": students can enter it
but not list it. Pat has a job waiting in the queue.

**Task:** Pat's job script talks to the group database. Find the **database password** and
submit it:

    ctf check secure-user/follow-the-workdir <password>

**Why it matters.** Mode `711` (`drwx--x--x`) hides the *names* in a directory, not the
files. Anyone who learns a path can open whatever is readable inside, and paths leak: job
records, error messages, shared scripts, shell history. And a secret in a job script is a
secret in a file: in your run directory, in copies you share, and in the cluster's spool.

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
