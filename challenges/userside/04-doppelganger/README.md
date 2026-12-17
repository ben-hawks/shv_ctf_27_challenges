# Doppelgängers

`analyse.sbatch` loads the cluster's `python` module, sources your personal `myenv.sh`
(the one you've used on every machine since your PhD) and runs `analyse.py`, piping its
output through your trusty `summarise` tool.

    cd ~/ctf/doppelganger
    sbatch analyse.sbatch

It fails. You *did* load the python module, and `module list` says so. So is the module
broken? (It isn't: other users run it all day.) Something with the right name is standing
in for the real thing, and maybe more than once.

## Your task

Get `analyse.sbatch` to complete with:

- the cluster's Python (from the `python` module, not something in your home),
- your `summarise` tool still on the `PATH` from `myenv.sh`,
- your own sampling helpers still used by `analyse.py`.

It writes `result-<jobid>.txt`. Then:

    ctf check userside/doppelganger

Useful: `type -a`, `which -a`, `python3 -c 'import sys; print(sys.path)'`, and reading tracebacks
from the bottom up *and* the top down.
