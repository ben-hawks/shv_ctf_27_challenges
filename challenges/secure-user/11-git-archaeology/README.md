# Git archaeology

Priya's shared directory also holds the group's preprocessing pipeline, a git repository.
At some point a database password was committed; a later commit "removed" it.

**Task:** Find the **database password** that used to be in the code and submit it:

    ctf check secure-user/git-archaeology <password>

Git will refuse to work in a repository that belongs to someone else. Before you look for
a way round that, read why (`git help config`, `safe.directory`) and choose a way that
doesn't weaken your own setup.

**Why it matters.** Every version of every file stays in a repository's history, and every
clone gets a full copy. If a secret was ever committed, treat it as leaked: rotate it first,
then clean the history. Also: running git in a directory someone else controls lets their
repository configuration run commands as *you*, which is why git checks ownership.

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
