# Is your shell clean?

You brought your `.bashrc` from your old lab machine. Logging in feels like home: a
friendly greeting, your `ll` alias, your own `~/bin` on the `PATH`.

But since then:

- `scp` and `rsync` to the cluster fail with `protocol version mismatch -- is your shell clean?`
  or just hang,
- `ssh login 'squeue --me'` prints junk before the answer,
- a colleague's workflow tool that runs `ssh login <command>` chokes on the output.

Nothing is wrong with the cluster's SSH: every other user's `scp` works.

To keep your real login safe, this challenge uses a **sandbox home**. Your copy of the
dotfiles is in:

    ~/ctf/chatty-bashrc/home/

and `~/ctf/chatty-bashrc/sshsim` runs a command the way `sshd` runs one for `scp`, `rsync`
or `ssh host cmd`, with that sandbox as `$HOME`:

    cd ~/ctf/chatty-bashrc
    ./sshsim 'printf hello'          # what scp/rsync see on the wire
    ./sshsim                         # an interactive login shell, for comparison (exit to leave)
    ./scpsim                         # a pretend file transfer

## Your task

Fix `~/ctf/chatty-bashrc/home/.bashrc` (only that file) so that:

1. a **non-interactive** shell prints **nothing** on stdout or stderr of its own (`./sshsim 'printf hello'` prints exactly `hello`),
2. non-interactive shells still get your `~/bin` on the `PATH`, and
3. **interactive** shells still greet you and still have the `ll` alias.

Then run:

    ctf check userside/chatty-bashrc

The check runs its own copy of the simulation, so editing `sshsim` does not help.
