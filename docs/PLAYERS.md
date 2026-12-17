# Playing the PiHPC CTF

You play as an ordinary user of a small Raspberry Pi cluster that works like a production
HPC system: SSH, Slurm, modules and the usual file systems. Every challenge is solved with the
access you already have. Nothing needs (or rewards) attacking the cluster.

## Connecting

Staff give you an account slip with a username (like `ws07`), a starting password and how to
set up your one-time codes. Then:

1. Plug your laptop into a table switch. It gets an address automatically; your Wi-Fi keeps
   working for the internet.
2. Open `https://portal/` (or the address on the slip), check the certificate fingerprint against
   the sign at the booth, set your own password and enrol your one-time-password app.
3. `ssh ws07@login` with your password and a one-time code (or use the portal's `sshproxy`
   certificate). You land on a login node.

Your challenge files are in `~/ctf/<challenge>/`. Your home is `$HOME`, your scratch space is
`$SCRATCH`; please keep each challenge small (well under 50 MB in total).

## The `ctf` command

| Command | What it does |
|---|---|
| `ctf list` | all challenges in suggested order (the `#` column), with points, difficulty, and what you have solved or is still locked |
| `ctf show <id>` | the challenge description (you can use just the last part of the id, e.g. `first-job`) |
| `ctf hint <id>` | list the hints; `ctf hint <id> 2` reveals hint 2. Some hints cost points; you are asked first |
| `ctf submit '<flag>'` | submit a flag (quote it: flags contain braces) |
| `ctf check <id> [args]` | for **verified** challenges: the server checks what you did (a job, a file...) and scores it |
| `ctf reset <id>` | restore a challenge's starting files in `~/ctf/<slug>/` (your score is kept; your other changes there are lost) |
| `ctf score` | your score and rank |
| `ctf scoreboard` | everyone's scores, if this event has a public scoreboard |
| `ctf join` | register yourself, if this event allows it (otherwise staff do it) |
| `ctf rules` | the rules below, on the cluster (works before you register) |

The scoreboard is also on the web at `https://portal/ctf/`.

## Flags

A flag looks like `pihpc{first-job-1a2b3c4d5e}`. Challenges come in two kinds:

- **planted**: the flag is somewhere solving the challenge leads you (a file, job output, an
  environment variable...). Submit it with `ctf submit`.
- **verified**: nothing to find. Do what the challenge asks, then run `ctf check <id>` (with any
  arguments the description mentions, such as a job id). If you solved it you are scored at once
  and shown your flag, for your records only: a verified flag is never submitted, so
  `ctf submit` refuses it.

Every player's flags are different. A flag copied from someone else is simply wrong for you, and
staff can tell. Some challenges unlock only after others (`ctf list` shows them as locked).

`ctf submit` and `ctf check` are rate limited; if you are told to slow down, wait a minute.

## Rules

(`ctf rules` prints these on any login node.)

1. **Stay in your lane.** Act only as your own user, on your own files and jobs. Some
   challenges involve other (fictional) accounts on purpose; the description says so.
2. **Out of scope:** the CTF infrastructure (the `ctf` server, the scoreboard, the portal, the
   head node), the cluster's configuration and services, and **other players** and their files,
   jobs and accounts. Attacking, probing or overloading them is not part of the game and will
   get you removed. If you find a real problem, tell staff — we will thank you.
3. **Share the cluster.** A correct solution needs at most 2 compute nodes for at most 5 minutes,
   usually much less. Use `-q debug` or `-q shared` and a short `-t`. Cancel jobs you do not need
   (`scancel`). Do not run heavy work on the login node.
4. **Help, don't hand over.** Explaining ideas to other players is great; handing them flags or
   finished solutions is not (and does not work: flags are personal).
5. **Have fun, ask staff.** Stuck on something that looks broken rather than hard? Ask at the
   booth; `ctf reset <id>` fixes most broken starting states.
