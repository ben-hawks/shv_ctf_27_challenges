# History lesson

Gabe's home is still open (see *Open house*). Bash keeps a record of every command he typed.

**Task:** Gabe connects to the group's MySQL database from the command line. Find the
**database password** and submit it:

    ctf check secure-user/history-lesson <password>

**Why it matters.** A password given as a command-line argument is visible to other users
while the command runs (on PiHPC's login nodes `/proc` is hidden from other users, but not on
every system or every node), and it stays in `~/.bash_history` afterwards. Let the client
prompt for it, or use a protected option file. Make sure your history file is private
(`ls -l ~/.bash_history`) and know that `HISTCONTROL=ignorespace` keeps commands that start
with a space out of it.

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
