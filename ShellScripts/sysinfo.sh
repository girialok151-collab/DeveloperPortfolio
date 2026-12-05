#!/bin/bash
# Author: Aalok Giri

echo "=================================="
echo "System Information Report"
echo "Author: Your Name"
echo "Date: $(date)"
echo "=================================="

cpu_model=$(lscpu | awk -F: '/Model name:/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')
cpu_count=$(nproc)
memory=$(free -h | awk '/^Mem:/ {print $3 " used out of " $2}')

echo "CPU model: $cpu_model"
echo "CPU count: $cpu_count"
echo "Memory: $memory"
echo
echo "Top 3 processes by CPU usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo
echo "Report generated successfully."
