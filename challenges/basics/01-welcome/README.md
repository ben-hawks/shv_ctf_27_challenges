# Welcome aboard

You have just joined the **Bramble lab** (a "bramble" is what Pi fans call a cluster of
Raspberry Pis) as a summer student. Your predecessor, Sam, left for a postdoc in a hurry and
handed you their projects on PiHPC. Sam promised to leave you a welcome note.

**What you learn:** how this CTF works, and where your two personal directories are.

## The `ctf` command

| Command | What it does |
|---|---|
| `ctf list` | all challenges and what you have solved |
| `ctf show <id>` | this text, for any challenge |
| `ctf hint <id>` | a hint (it may cost points; `ctf hint` tells you before it shows one) |
| `ctf submit <flag>` | hand in a flag you found |
| `ctf check <id> [answers]` | ask the CTF to check work you did on the cluster |
| `ctf reset <id>` | put a challenge's files back as they were at the start |

Flags look like `pihpc{...}`. Every player's flags are different, so sharing them doesn't
help anyone.

## Your task

You have two personal directories on PiHPC:

- `$HOME`: small and backed up, for scripts and source code. The challenge files are in
  `~/ctf/<challenge>/`.
- `$SCRATCH`: fast and large, for running jobs, but **purged** (files nobody has used for 14
  days are deleted).

Sam's note is in a folder called `ctf-welcome` in your **scratch** directory. Find it, follow
what it says, and submit the flag with `ctf submit`.

Useful commands: `echo $SCRATCH`, `cd`, `ls`, `cat`, `man ls`.
