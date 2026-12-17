"""Each task reports what environment it got."""
import os
import sys

e = os.environ.get
print(f"rank={e('SLURM_PROCID')} jobid={e('SLURM_JOB_ID')} tag={e('RUN_TAG', '-')} "
      f"nousersite={e('PYTHONNOUSERSITE', '-')} getuserenv={e('SLURM_GET_USER_ENV', '-')} "
      f"submitshell={e('GROUP_SUBMIT_SHELL', '-')} python={sys.executable}", flush=True)
