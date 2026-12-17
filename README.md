# shv_ctf_27_challenges

The public half of a capture-the-flag competition that runs on a
[PiHPC](https://github.com/ben-hawks/PiHPC) Raspberry Pi cluster, a small cluster built to look
and feel like a production HPC centre. You play as an ordinary cluster user: SSH, Slurm, modules and
the file systems. No hacking of the cluster is needed, or allowed.

## Tracks

| Track | For | What you learn |
|---|---|---|
| `basics`: *Cluster 101* | students and first-time HPC users | how to use Slurm and an HPC cluster |
| `userside`: *It's not the cluster, it's you* | users with some HPC experience | finding and fixing problems caused by your own configuration and jobs |

## What's here

- `challenges/<track>/<slug>/`: each challenge's description (`README.md`), metadata
  (`challenge.yml`) and starter files (`files/`), exactly what players get on the cluster.
- `docs/PLAYERS.md`: how to play: connecting, the `ctf` command, flags and rules.

The parts that would give the answers away (checkers, hints, solutions) and the CTF engine are
kept private until after the event.

Credits: PiHPC is a fork and modernisation of ORNL's [Tiny Titan](https://tinytitan.github.io/).
