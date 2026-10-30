#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_DIR="$BASE_DIR/logs"
SCRIPT_DIR="$BASE_DIR/scripts"
REPORT_FILE="$LOG_DIR/report_$(date +%F).txt"
SYSLOG="/var/log/syslog"
LOG_READER="log_reader.py"

mkdir -p "$LOG_DIR"

echo "== Bolaji's Infra ==" >> $REPORT_FILE
echo "Date: $(date)" >> $REPORT_FILE
df -h / | tail -n 1 | awk '{print "Disk Usage: " $5}' >> $REPORT_FILE
echo "Memory:" >> $REPORT_FILE
free -h >> $REPORT_FILE
echo "Systems Alert:" >> $REPORT_FILE
grep -m 5 -i "error" $SYSLOG >> $REPORT_FILE || echo "No errors found!" >> $REPORT_FILE

echo "Saved to $REPORT_FILE"

echo "You currently have "$(ls "$LOG_DIR" | wc -l)" total number of reports."

python3 "$SCRIPT_DIR/$LOG_READER"



