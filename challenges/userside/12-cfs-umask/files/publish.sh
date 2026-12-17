#!/bin/bash
# publish.sh PROJECT: copy my results to the project's shared space on CFS.
set -euo pipefail
umask 077            # the security course said: keep my files private!
project=${1:?usage: ./publish.sh <project>}
dest=$CFS/$project/ctf-$USER
mkdir -p "$dest"
cp -rp results/. "$dest/"      # -p: keep timestamps
echo "published to $dest"
