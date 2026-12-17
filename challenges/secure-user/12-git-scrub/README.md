# Scrub the history

*Pairs with "Git archaeology".* Priya "removed" a password by committing over it. You know
how that ended. Now clean a repository properly.

Setup made a repository for you in `~/ctf/git-scrub/analysis/`. An early commit added
`config.py` with a database password in it; a later commit replaced it with an environment
lookup. There is also a branch and a tag. The password is a sandbox value, not a real one.

**Task:** rewrite the repository so that the password is **nowhere in it**: not in any
commit, branch, tag, backup ref or reflog, and not in any object left lying around in
`.git`. Keep the project's history otherwise intact:

* branch `main` still has the commits *initial import*, *tune shard size* and *remove
  password from config* (in that order), and its `config.py` still reads the environment;
* branch `experiment` and tag `v0.1` still exist;
* no extra copies of the repository with the old history in `~/ctf/git-scrub/`.

Then run `ctf check secure-user/git-scrub`.

**Why it matters.** Once a secret is committed, it is in every clone, fork and backup.
The real fix starts with **revoking/rotating the secret**; rewriting history only stops the
*next* person from finding it. Rewriting is also easy to get half right: git keeps the old
objects reachable through backup refs and the reflog until you expire them.

**Scope:** your own sandbox. Reset with `ctf reset secure-user/git-scrub`.
