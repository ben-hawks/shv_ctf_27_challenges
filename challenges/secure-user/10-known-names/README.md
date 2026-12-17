# Well-known names

Dana is one of the cluster's admins, but this is Dana's *personal* account, with no special
rights. Dana's `$HOME` is `drwx--x--x` so that a small web dashboard in it can be reached.
You can't list it.

**Task:** Dana stores the password for the backup server the way many command-line tools
expect it. Find the **password** and submit it:

    ctf check secure-user/known-names <password>

**Why it matters.** Many programs look for credentials in files with fixed names in `$HOME`.
If your home is traversable (`--x` for others), anyone can try those names. Some tools
refuse to read such a file unless it is private; many don't. Keep credential files at
`600`, and prefer a private home (`chmod 700 ~`).

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
