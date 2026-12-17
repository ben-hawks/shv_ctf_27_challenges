# Use it or lose it

PiHPC has three places for your files:

| | Path | Backed up | Purged |
|---|---|---|---|
| `$HOME` | `/global/homes/<letter>/<you>` | yes, nightly | no |
| `$SCRATCH` | `/pscratch/sd/<letter>/<you>` | **no** | **yes** |
| `$CFS/<project>` | `/global/cfs/cdirs/<project>` | no | no; shared with your project |

Scratch is cleaned every night: a file in `$SCRATCH` that has been neither **read** nor
**modified** for more than **14 days** is deleted. Nobody asks first, and there is no backup.

Sam kept ten result files in `$SCRATCH/ctf-purge`. Some of them are about to disappear.

**What you learn:** the difference between the file systems, and how to see a file's
*modification* time and *access* time.

## Your task

Work out which files in `$SCRATCH/ctf-purge` the purge **will delete within the next 7 days**
if nobody touches them, and name exactly those files:

```bash
ctf check basics/use-it-or-lose-it <file> <file> ...
```

Look before you leap: try to answer by looking at the files' times, not by opening them.
If you get lost, `ctf reset basics/use-it-or-lose-it` puts the files back as they were.

## Commands

`ls -l` (shows the modification time), `ls -lu` (the access time), `stat <file>`,
`find . -mtime +N -atime +N` (see `man find`), `showquota`, `echo $CFS`.
