# Notebook leak

Priya shares work with external collaborators through a directory in her `$SCRATCH` that
everyone on the cluster can read. One of the files is a Jupyter notebook she used to debug
a login problem.

**Task:** Find the **Hugging Face token** (it starts with `hf_`) and submit it:

    ctf check secure-user/notebook-leak <token>

**Why it matters.** A notebook saves the *output* of every cell, not just the code. A quick
`print(os.environ)` or `!env` while debugging puts every secret in your environment into the
`.ipynb`, and from there into shared directories, git repositories and emails. Clear outputs
before sharing (`jupyter nbconvert --clear-output`, or *Clear All Outputs*), and never print
the environment.

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
