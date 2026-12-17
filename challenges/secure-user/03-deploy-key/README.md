# Deploy key

Gabe copied the group's GitHub deploy key into his own `~/.ssh` so he could push results
from the cluster. His home is open to everyone (see *Open house*).

**Task:** The key's comment records which deploy key it is. Find its **key id** (the hex
string after `id=`) and submit it:

    ctf check secure-user/deploy-key <key-id>

You don't need to (and must not) use the key against any system. Reading it is enough.

**Why it matters.** A private key without a passphrase is a password anyone can use, from any
machine, for as long as it is authorised. OpenSSH refuses to use *your own* key if others
can read it, but it can't stop someone else from copying it. Keep `~/.ssh` at `700` and keys
at `600`, use a passphrase, and don't copy shared keys around. (PiHPC logins use short-lived
sshproxy certificates; even so, keys for other services end up in `~/.ssh`.)

**Scope.** Only accounts named `npc_*` are part of this track. Their owners are
fictional and left these files readable on purpose. Read only: you cannot (and need not) log
in as an NPC or change their files. Other players, the cluster's services (Slurm, munge, LDAP,
the portal) and the CTF itself are out of scope: don't probe them. Every key and password
here is a fake made for this event; never try anything you find, here or anywhere else,
against any system. See `docs/TRACKS.md`.
