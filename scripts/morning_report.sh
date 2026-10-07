#!/bin/bash

REPORT_FILE="logs/report_$(date +%F).txt"

mkdir ../logs && touch ../$REPORT_FILE

echo "== Bolaji's Infra ==" >> ../$REPORT_FILE
echo "Date: $(date)" >> ../$REPORT_FILE
echo "Disk Usage:" >> ../$REPORT_FILE
df -h >> ../$REPORT_FILE
echo "Memory:" >> ../$REPORT_FILE
free -h >> ../$REPORT_FILE

echo "Saved to $REPORT_FILE!"
