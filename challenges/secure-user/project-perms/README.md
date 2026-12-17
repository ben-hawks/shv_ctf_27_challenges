# Sharing with your project

*Pairs with "Open house".* Gabe shared with everyone because he didn't know how to share
with just his group. Project directories (`$CFS/<project>`) are how you share with your
team: on PiHPC they are owned by `root:<project>`, mode `drwxrws---` (the `s` is setgid).

Setup made a **sandbox** copy of a small project tree in `~/ctf/project-perms/proj/`, created
the way a hurried user would. The file `~/ctf/project-perms/TEAM_GROUP` names the group to
share with (one of your project groups if you have one; otherwise your own group, which is
fine for practising). Your real `$CFS` is not touched.

**Task:** make `proj/` follow this policy, then run `ctf check secure-user/project-perms`:

1. Everything in `proj/` (including `proj/` itself) belongs to the group in `TEAM_GROUP`.
2. Others (not you, not the group) have **no** access to anything.
3. Every directory has the **setgid** bit, so files created later get the team group too.
4. The team can read `data/`, `scripts/` and `notes.txt`, and run the scripts, but cannot
   change them. `incoming/` is the team's drop box: the team can create files in it.
5. `secrets/` and everything in it: only you.

**Why it matters.** Group permissions are only as good as the group: everything a
project member can read, every project member can copy. Setgid keeps new files in the
project group instead of your private group. Your **umask** decides the starting mode of
every new file: on PiHPC's login nodes it is `0002` (Debian's default for users with a
private group), so new files are group-*writable*, and in a setgid project directory that
group is the whole project. Check yours with `umask`, and see the cluster's user guide
section "What other users can see".

**Scope:** your own sandbox. Reset with `ctf reset secure-user/project-perms`.
