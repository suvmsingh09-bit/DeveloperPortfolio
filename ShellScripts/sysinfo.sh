#!/bin/bash
# Author: YOUR_NAME
# Description: System Information Report

echo "=========================================="
echo "Name: YOUR_NAME | Roll No: YOUR_ROLL_NUMBER"
echo "Date: $(date)"
echo "=========================================="
echo "CPU Model & Cores:"
lscpu | grep -E "Model name|CPU\(s\):"
echo "------------------------------------------"
echo "Memory Usage (Total & Used):"
free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}'
echo "------------------------------------------"
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "=========================================="
echo "Report generated successfully."

