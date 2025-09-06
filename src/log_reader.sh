#!/bin/bash
# Log Reader

while true; do
    if [ ! -f timestamps.log ]; then
        sleep 1
        continue
    fi
    last_line=$(tail -n 1 timestamps.log)
    echo "$last_line"
    sleep 7
done