# Somebody else's numpy

Years ago you `pip install --user`ed a few things, including your group's small `labtools`
package. On PiHPC the `python` module ignores `~/.local` on purpose (`module help python`
says why), so your job script puts your packages back on the path itself. Here, to keep
your real `~/.local` out of it, that user-site directory lives in
`~/ctf/user-site/pyuser/`.

    cd ~/ctf/user-site
    sbatch fit.sbatch

The job dies importing numpy with a long message about C-extensions. "The python module's
numpy is broken!", you tell the helpdesk. Is it?

## Your task

Make `fit.sbatch` complete so that `fit.py`:

- imports the **cluster's** numpy (from the `python` module), and
- still imports **your** `labtools` (version 2.0, from your files, not reinstalled elsewhere
  from scratch: it's your group's code, keep using it).

It writes `fit-<jobid>.txt`. Then:

    ctf check userside/user-site

A virtual environment (`python3 -m venv --system-site-packages`) is a fine answer, as long as
the job ends up with the cluster's numpy. Keep anything you create under `~/ctf/user-site/`.
