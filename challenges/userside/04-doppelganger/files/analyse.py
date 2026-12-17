"""Sum a range with numpy and check a random subset of it."""
import os
import sys
import tempfile

import numpy as np

from random import pick_subset

jobid = int(os.environ.get("SLURM_JOB_ID", "0"))
n = jobid % 9973 + 1000
data = np.arange(n, dtype=np.int64)

with tempfile.TemporaryDirectory() as tmp:          # scratch space for intermediate files
    np.save(os.path.join(tmp, "data.npy"), data)
    data = np.load(os.path.join(tmp, "data.npy"))

subset = pick_subset(n, 5, jobid)
print(f"jobid={jobid}")
print(f"python={sys.executable}")
print(f"numpy={np.__version__} {os.path.dirname(np.__file__)}")
print(f"value={int(data.sum())}")
print(f"subset={','.join(str(i) for i in subset)} subsetsum={int(data[subset].sum())}")
