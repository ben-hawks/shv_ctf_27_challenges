# Token in the script

*Pairs with "What sbatch remembers" and "Follow the WorkDir".* Priya passed her key on the
`sbatch` command line; Pat wrote his password into his job script. Your turn to do better.

Setup put a training job in `~/ctf/token-in-script/`: `train.sh` (a batch script) and
`client.sh` (a stand-in for an experiment-tracking client; read it, it's short). The API
token is pasted straight into `train.sh`. It isn't a real token, but treat it as one.

**Task:**

1. Get the token out of `train.sh` (and don't put it on the `sbatch` command line either).
   Store it in a file that only you can read, and have the job hand that file to the client
   (`client.sh` explains how).
2. From that directory, submit `train.sh` as a batch job and let it finish successfully. It needs well under a
   minute on one core: `-q shared -C cpu` is already in the script.
3. Run:

        ctf check secure-user/token-in-script

**Why it matters.** A secret in a job script is copied wherever the script goes: your run
directory (and anyone who can read it), the copies you hand to colleagues, git, and the
Slurm spool. On the command line (`--export=TOKEN=...`, script arguments) it goes into
Slurm's accounting records, which on PiHPC, as on many clusters, every user can read.
A private file read at run time avoids both; most real tools support this (`~/.netrc`,
`*_FILE` variables, config files with mode `600`).

**Scope:** your own files and jobs only. Reset with `ctf reset secure-user/token-in-script`.
