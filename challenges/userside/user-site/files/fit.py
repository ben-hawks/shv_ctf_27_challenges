"""Fit a straight line through data generated from the job id."""
import os

import numpy as np

import labtools

jobid = int(os.environ.get("SLURM_JOB_ID", "0"))
a, b = jobid % 97 + 1, jobid % 13
x = np.arange(50, dtype=float)
y = a * x + b
slope, intercept = labtools.fit_line(x, y)
print(f"jobid={jobid}")
print(f"numpy={np.__version__} {os.path.dirname(np.__file__)}")
print(f"labtools={labtools.__version__} {os.path.dirname(labtools.__file__)}")
print(f"slope={slope:.3f} intercept={intercept:.3f}")
