# shv_ctf_27_challenges

The public half of a capture-the-flag competition that runs on a
[PiHPC](https://github.com/ben-hawks/PiHPC) Raspberry Pi cluster, a small cluster built to look
and feel like a production HPC centre. You play as an ordinary cluster user, with SSH, Slurm,
modules and the shared file systems. No hacking of the cluster is needed, or allowed.

## Tracks

38 challenges in three tracks. Each is worth 100 points per difficulty star (1 to 5). An event
may run one track or all three.

| Track | For | What you learn | Challenges |
|---|---|---|---|
| `basics`: *Cluster 101* | students and first-time HPC users | how to use Slurm and an HPC cluster, from your first batch job to arrays, dependencies and MPI | 13 |
| `userside`: *It's not the cluster, it's you* | users with some HPC experience | finding and fixing problems caused by your own configuration and jobs | 13 |
| `secure-user`: *Your secrets, your responsibility* | HPC users and security-minded attendees | what other users can see on a shared cluster, and how to keep your secrets and data safe | 12 |

[docs/TRACKS.md](docs/TRACKS.md) lists every challenge with its difficulty. It also has the
secure-user rules of engagement: only accounts named `npc_*` are in scope, and only for
reading.

## How to play

1. Get an account from the event staff and log in to the cluster (`ssh <you>@login`).
2. Run `ctf list` to see the challenges, and `ctf show <id>` to read one. Your starting files
   are in `~/ctf/<slug>`.
3. Solve it on the cluster, then run `ctf submit '<flag>'` for a flag you found (quote it: flags
   contain braces), or `ctf check <id>` for a challenge the cluster checks for you.
4. Stuck? `ctf hint <id>` lists the hints. Some events charge points for them, and the
   command asks you first.

[docs/PLAYERS.md](docs/PLAYERS.md) covers connecting, every `ctf` command, flags, scoring and
the rules.

## What's here

- `challenges/<track>/<NN>-<slug>/`: each challenge's description (`README.md`), metadata
  (`challenge.yml`) and starter files (`files/`). This is exactly what players get on the
  cluster. `NN` is the suggested order within the track; the challenge's id leaves it out
  (`challenges/basics/01-welcome` is `basics/welcome`).
- `docs/PLAYERS.md`: how to play.
- `docs/TRACKS.md`: the tracks and their challenges.

Everything that would give answers away is private until after the event: setup scripts,
checkers, hints, solutions, and the CTF engine itself. Flags are different for every player,
so sharing one doesn't help anyone.

## Using the challenges yourself

The challenges assume a PiHPC cluster: its Slurm QOS names (`-q debug`, `-q shared`), node types
(`-C cpu`), file systems (`$HOME`, `$SCRATCH`, `$CFS`) and modules. Most of them teach general
Slurm and Linux skills that work anywhere, so the READMEs are also useful reading on their own.

Credits: PiHPC is a fork and modernisation of ORNL's [Tiny Titan](https://tinytitan.github.io/).
