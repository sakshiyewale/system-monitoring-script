#!/bin/bash

# System Monitoring and Alerting Script

LOG_FILE="monitoring.log"

echo "================================="
echo "       SYSTEM MONITORING"
echo "================================="

# Current Date and Time
echo "Date: $(date)"

# Disk Usage Monitoring
echo ""
echo "----- DISK USAGE -----"

df -h

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: High Disk Usage: ${DISK_USAGE}%"
    echo "$(date): WARNING: Disk usage ${DISK_USAGE}%" >> "$LOG_FILE"
else
    echo "Disk Usage is Normal: ${DISK_USAGE}%"
fi

# Memory Monitoring
echo ""
echo "----- MEMORY USAGE -----"

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

if [ "$MEMORY_USAGE" -ge 80 ]; then
    echo "WARNING: High Memory Usage: ${MEMORY_USAGE}%"
    echo "$(date): WARNING: Memory usage ${MEMORY_USAGE}%" >> "$LOG_FILE"
else
    echo "Memory Usage is Normal: ${MEMORY_USAGE}%"
fi

# Top CPU Consuming Processes
echo ""
echo "----- TOP CPU PROCESSES -----"

ps aux --sort=-%cpu | head -n 6

# Top Memory Consuming Processes
echo ""
echo "----- TOP MEMORY PROCESSES -----"

ps aux --sort=-%mem | head -n 6

echo ""
echo "Monitoring Completed!"
