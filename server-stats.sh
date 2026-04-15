#!/bin/bash

echo "========================================"
echo "        SERVER PERFORMANCE STATS        "
echo "========================================"
echo ""

# -------------------------------
# CPU Usage
# -------------------------------
echo "🔹 Total CPU Usage:"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
cpu_usage=$((100 - cpu_idle))
echo "CPU Usage: $cpu_usage%"
echo ""

# -------------------------------
# Memory Usage
# -------------------------------
echo "🔹 Memory Usage:"
mem_total=$(free -m | awk '/Mem:/ {print $2}')
mem_used=$(free -m | awk '/Mem:/ {print $3}')
mem_free=$(free -m | awk '/Mem:/ {print $4}')
mem_percent=$(awk "BEGIN {printf \"%.2f\", ($mem_used/$mem_total)*100}")

echo "Total: ${mem_total}MB"
echo "Used : ${mem_used}MB"
echo "Free : ${mem_free}MB"
echo "Usage: ${mem_percent}%"
echo ""

# -------------------------------
# Disk Usage
# -------------------------------
echo "🔹 Disk Usage (Root /):"
disk_total=$(df -h / | awk 'NR==2 {print $2}')
disk_used=$(df -h / | awk 'NR==2 {print $3}')
disk_free=$(df -h / | awk 'NR==2 {print $4}')
disk_percent=$(df -h / | awk 'NR==2 {print $5}')

echo "Total: $disk_total"
echo "Used : $disk_used"
echo "Free : $disk_free"
echo "Usage: $disk_percent"
echo ""

# -------------------------------
# Top 5 Processes by CPU
# -------------------------------
echo "🔹 Top 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6
echo ""

# -------------------------------
# Top 5 Processes by Memory
# -------------------------------
echo "🔹 Top 5 Processes by Memory Usage:"
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 6
echo ""

echo "========================================"
