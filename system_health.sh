#!/usr/bin/env bash

# ==========================
# System Health Check Script
# ==========================

THRESHOLD_DISK=80
DATE=$(date "+%Y-%m-%d %H:%M:%S")
HOSTNAME=$(hostname)

echo "=============================="
echo " System Health Report"
echo " Host: $HOSTNAME"
echo " Date: $DATE"
echo "=============================="
echo

# CPU Load
echo "[+] CPU Load:"
uptime | awk -F'load average:' '{ print $2 }'
echo

# Memory usage
echo "[+] Memory Usage:"
free -h
echo

# Disk usage
echo "[+] Disk Usage:"
df -h | awk 'NR==1 || /^\/dev/' 
echo

# Disk alert
echo "[+] Disk Usage Alerts:"
df -h | awk 'NR>1 && /^\/dev/ { gsub("%","",$5); if ($5 > '"$THRESHOLD_DISK"') print "WARNING: "$1" is "$5"% full" }'
echo

# Uptime
echo "[+] System Uptime:"
uptime -p
echo

# Top CPU-consuming processes
echo "[+] Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
echo

echo "=============================="
echo " End of Report"
echo "=============================="
