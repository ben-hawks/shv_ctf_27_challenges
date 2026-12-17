# Key hygiene

*Pairs with "Deploy key".* You found Gabe's key because his `~/.ssh` was open. Now make sure
yours wouldn't be.

Setup made a **sandbox** SSH directory for you in `~/ctf/key-hygiene/ssh/`, with a freshly
generated key pair that is used nowhere. It has the permission mistakes people typically
make after copying keys around. (Your real `~/.ssh` is not touched, and this key is not
authorised anywhere.)

**Task:** fix the sandbox so that OpenSSH would accept it and nobody else could misuse it:

1. The `ssh/` directory: no access at all for group or others.
2. The private key `id_ed25519`: readable only by you.
3. `id_ed25519.pub`, `config` and `authorized_keys`: nobody but you can modify them.
4. The private key is protected with a **passphrase** (any non-empty one; you don't submit it).
5. Keep the same key pair: don't generate a new key.

Then run:

    ctf check secure-user/key-hygiene

**Why it matters.** OpenSSH refuses a private key that others can read ("UNPROTECTED
PRIVATE KEY FILE") and, by default (`StrictModes`), `authorized_keys` files and directories
that others can write. A passphrase means a copied key file is useless on its own; `ssh-agent`
saves you typing it. On PiHPC your login uses a 24-hour sshproxy certificate, but keys for
GitHub and other systems still live in `~/.ssh`.

**Scope:** only your own sandbox. Reset with `ctf reset secure-user/key-hygiene`.
