"""Add up a big array (40 million doubles)."""
import os

import numpy as np

N = 40_000_000
jobid = int(os.environ.get("SLURM_JOB_ID", "0"))
k = jobid % 7 + 1
a = np.full(N, float(k))          # N * 8 bytes
print(f"jobid={jobid} n={N} k={k} sum={int(a.sum())}", flush=True)
