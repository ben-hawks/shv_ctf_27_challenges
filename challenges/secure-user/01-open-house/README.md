# Open house

Gabe, a grad student in the (fictional) lattice group, wanted his advisor to see his plots.
Rather than copy them somewhere shared, he made his whole home directory readable by everyone.

**Task:** Gabe also uses the cloud for storage. Find his **AWS secret access key** and submit it:

    ctf check secure-user/open-house <secret-access-key>

**Why it matters.** On PiHPC, as at most centres, a new `$HOME` is private (`drwx------`).
One recursive `chmod` to share a few files makes *everything* below readable to every
account on the system: SSH keys, cloud credentials, shell history, mail. Cloud keys found
this way get used within minutes on the public internet. Share files by copying them to a
project directory (`$CFS`) or a dedicated directory instead, and check with `ls -ld ~`.

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
