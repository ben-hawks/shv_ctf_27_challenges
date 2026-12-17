# Tracks

Within each track the challenges are numbered in the suggested order: the same numbers
appear in `ctf list` and in the folder names under `challenges/<track>/`. You can play them
in any order unless one is locked. The tables name each challenge's topic only; the hints
(`ctf hint`) say more.

## basics

*Cluster 101.* For students and first-time HPC users: how to use Slurm and an HPC cluster.
A light story runs through it: you have joined the Bramble lab and inherited the account
notes, scripts and pipelines of Sam, a student who just left. A beginner can follow the
challenges in order in about two hours; the last one is a capstone that ties the others
together.

Almost every challenge is checked with `ctf check <id> <jobid>`: the CTF reads Slurm's own
accounting for *your* job (nodes, QOS, constraint, steps, exit codes, timing) and the files
the job wrote, and tells you what is still missing. Nothing needs more than 2 nodes for a
few minutes.

| # | Challenge | Title | Difficulty | Topic |
|---|---|---|---|---|
| 01 | `welcome` | Welcome aboard | 1 | the `ctf` command, `$HOME` vs `$SCRATCH`, hidden files |
| 02 | `lay-of-the-land` | Lay of the land | 1 | `sinfo`, `scontrol show node`, `sacctmgr show qos`, `pihpc-projects` |
| 03 | `first-job` | Hello, Slurm | 1 | batch scripts, `sbatch`, `-C cpu`, output files |
| 04 | `post-mortem` | Post-mortem | 2 | job steps, states and exit codes with `sacct` |
| 05 | `hands-on` | Hands on the node | 2 | `salloc`, `srun`, the `interactive` QOS, giving nodes back |
| 06 | `version-matters` | Version matters | 2 | modules: `module use/avail/load`, versions, modules in jobs |
| 07 | `use-it-or-lose-it` | Use it or lose it | 2 | `$HOME`/`$SCRATCH`/`$CFS` and the scratch purge |
| 08 | `hold-your-horses` | Hold your horses | 2 | holding, releasing and cancelling jobs, pending reasons |
| 09 | `just-enough` | Just enough | 3 | `-n`, `-c`, `--mem`, `-t`, the `shared` QOS |
| 10 | `many-hands` | Many hands | 3 | job arrays, `$SLURM_ARRAY_TASK_ID`, throttling with `%` |
| 11 | `first-things-first` | First things first | 3 | dependencies (`afterok`), `sbatch --parsable` |
| 12 | `two-pis` | Two Pis are better than one | 3 | building and running MPI on 2 nodes with `srun` |
| 13 | `the-survey` | The Bramble survey | 4 | capstone: array, dependency on an array, 2-node parallel job |

Background reading: the PiHPC user guide (sections 5 to 8) and the quick-start card.

## userside

*It's not the cluster, it's you.* For users with some HPC experience. Each challenge hands
you something broken that is **yours**: a dotfile, a job script, an environment, a
directory of files. The cluster is fine; find what you did to yourself, fix it, and learn
the habit that prevents it. Dotfile challenges use a sandbox home in `~/ctf/<slug>/`, so
your real login is never touched.

Checks are `ctf check userside/<slug>`: the CTF reads Slurm's accounting for your jobs
(state, exit code, QOS, time limit, steps, working directory) and the files your fixed job
produced, and explains what is still wrong. Every run uses at most one node for a couple
of minutes, mostly in `-q shared`.

| # | Challenge | Title | Difficulty | Topic |
|---|---|---|---|---|
| 01 | `chatty-bashrc` | Is your shell clean? | 2 | shell start-up files and what non-interactive shells read |
| 02 | `ignored-directives` | Directions not followed | 2 | how `sbatch` reads a job script |
| 03 | `never-starts` | Waiting for Godot | 2 | why a job stays pending |
| 04 | `doppelganger` | Doppelgängers | 3 | which program or module actually runs |
| 05 | `user-site` | Somebody else's numpy | 3 | where Python finds its packages |
| 06 | `out-of-memory` | Killed | 3 | memory limits and what `sacct` says about them |
| 07 | `array-clobber` | Last writer wins | 3 | job arrays and the files their tasks write |
| 08 | `home-litter` | Ten thousand small files | 3 | where a job's I/O belongs |
| 09 | `mpi-mismatch` | Slurm has no PMI support? | 4 | building and launching MPI programs |
| 10 | `oversubscribed` | Sixteen threads on four cores | 4 | matching tasks and threads to cores |
| 11 | `export-none` | Nothing survives srun | 4 | how job steps get their environment |
| 12 | `cfs-umask` | Share and share alike | 4 | file permissions when sharing with a project |
| 13 | `last-words` | Last words | 5 | ending a job cleanly at its time limit |

Background reading: the PiHPC user guide (sections 5 and 6), `module help <name>`, and
`man sbatch` / `man srun`.

## secure-user

*Your secrets, your responsibility.* For HPC users and security-minded attendees. The
security mistakes **users** make on a shared cluster, and how to avoid them: secrets and
data exposed through a user's own carelessness, not cluster vulnerabilities.

Two kinds of challenge, usually in pairs:

* **Find it.** A small cast of fictional users, all named `npc_*` (a grad student, a
  postdoc, a PI, an admin's personal account), left things readable that shouldn't be.
  Find the secret with ordinary user tools (`ls`, `cat`, `squeue`, `scontrol`, `sacct`,
  `git`, `ssh-keygen`) and prove it with `ctf check <id> <secret>`. Your flag is your own.
* **Fix it.** Setup gives you a careless configuration in a sandbox in your own account
  (`~/ctf/<slug>/`); make it right and run `ctf check <id>`.

| # | Challenge | Kind | Difficulty |
|---|---|---|---|
| 01 | `open-house`: Open house | find | 1 |
| 02 | `history-lesson`: History lesson | find | 1 |
| 03 | `deploy-key`: Deploy key | find | 2 |
| 04 | `key-hygiene`: Key hygiene | fix | 2 |
| 05 | `submit-line`: What sbatch remembers | find | 3 |
| 06 | `notebook-leak`: Notebook leak | find | 3 |
| 07 | `project-perms`: Sharing with your project | fix | 3 |
| 08 | `follow-the-workdir`: Follow the WorkDir | find | 4 |
| 09 | `token-in-script`: Token in the script | fix | 3 |
| 10 | `known-names`: Well-known names | find | 4 |
| 11 | `git-archaeology`: Git archaeology | find | 4 |
| 12 | `git-scrub`: Scrub the history | fix | 5 |

**Rules of engagement (strict).** In scope: files and jobs of accounts named `npc_*`, which
were left readable on purpose, and your own account. You only *read* NPC data; you cannot
and need not log in as an NPC, and you must not use anything you find (keys, tokens,
passwords) against any system. Every secret in this track is a fake made for the event. Out of scope: other players and their files, the cluster
itself (Slurm, munge, LDAP/SSSD, NFS, the portal, sshproxy), and the CTF infrastructure.
Finding a weakness there is not part of the game: tell the staff instead.

Background reading: the PiHPC user guide's section *What other users can see (and how
to protect your work)*.
