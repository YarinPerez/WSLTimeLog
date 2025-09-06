#!/bin/bash
# Timestamp Writer

while true; do
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    echo "$timestamp"
    echo "$timestamp" >> timestamps.log
    sleep 10
done