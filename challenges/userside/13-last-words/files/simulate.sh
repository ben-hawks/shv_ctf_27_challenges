#!/bin/bash
# simulate.sh: a "long" simulation. One step per second; progress.txt always holds the last step done.
for ((step = 1; step <= 3600; step++)); do
    sleep 1
    echo "step=$step" > progress.txt.tmp && mv -f progress.txt.tmp progress.txt
done
echo "simulation finished"
