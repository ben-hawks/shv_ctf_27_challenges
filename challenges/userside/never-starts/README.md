# Waiting for Godot

Your three-stage pipeline (`prep` → `analyse` → `report`) is submitted by `pipeline.sh`
with job dependencies, so each stage starts when the previous one has succeeded:

    cd ~/ctf/never-starts
    ./pipeline.sh
    sqs                      # or: squeue --me

You went for lunch. When you came back, nothing had moved. The cluster is nearly idle,
so why are your jobs still pending, and will they ever start?

## Your task

1. Find out why each pending job is pending (`squeue --me -o "%.10i %.12j %.8T %r"` shows the
   *reason*), and why the first stage did not do its job.
2. Clean up: jobs that can never start should not sit in the queue.
3. Fix the scripts so that one run of `./pipeline.sh` completes all three stages and
   writes `report.txt`.

Then:

    ctf check userside/never-starts

The check fails while any pipeline job is still pending forever.
