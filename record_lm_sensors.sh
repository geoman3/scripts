#!/bin/bash
LOG_FILE="$HOME/.sensors/logs/lm_sensors_$(date +%Y-%m-%d).jsonl"
trap 'echo "data written to $LOG_FILE"; exit 1' SIGINT
INTERVAL=5
mkdir -p "$HOME/.sensors/logs"
touch $LOG_FILE
while true; do
  TS="$(date +%s)"; sensors -j | jq -c --arg TS "$TS" '.timestamp.seconds_since_epoch = $TS' >> $LOG_FILE
  sleep $INTERVAL
done