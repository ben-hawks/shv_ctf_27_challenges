# Share and share alike

Your project's shared space is `$CFS/<project>` (for example `$CFS/m0001`; `id` and
`pihpc-projects` show your projects). Everyone in the project can use it, and nobody else can
even look inside.

You publish your results there with your script:

    cd ~/ctf/cfs-umask
    ./publish.sh <project>          # e.g. ./publish.sh m0001

Your collaborators say they get `Permission denied` on everything you publish. You checked:
the files are there, you can read them all. "CFS is broken", says the group chat. It isn't.

## Your task

Publish the contents of `results/` to **`$CFS/<project>/ctf-<your username>/`** so that
**every member of the project** can read every file and enter every directory, while:

- nothing in it is writable by people outside the project ("others"),
- every file and directory belongs to the **project group**, and directories keep the
  project's **setgid** bit (so files added later get the project group too),
- the contents are identical to `results/`.

Fix `publish.sh` (and the published copy) so the next publish is right too. Then:

    ctf check userside/cfs-umask

Your project's directory has no sticky bit, as on most clusters: every member can create,
rename and delete names in it, yours included. If `ctf-<you>` turns out to belong to someone
else, `ctf reset userside/cfs-umask` clears it.

You can't log in as a collaborator, so reason it through: `ls -l`, `ls -ld`, `stat`, `id`,
`umask`, and `man cp` (look at `-p`).
