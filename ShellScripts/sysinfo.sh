#!/bin/bash
# Author: Vivek Jakhar (Roll No: 2601060004)
# sysinfo.sh - prints a small system information report

NAME="Vivek Jakhar"
ROLL="2601060004"

echo "=========================================="
echo " System Report - $NAME ($ROLL)"
echo " Date: $(date)"
echo "=========================================="

echo ""
echo "--- CPU ---"
model=$(lscpu | grep "Model name" | sed 's/Model name:[ \t]*//')
cores=$(grep -c ^processor /proc/cpuinfo)
echo "Model: $model"
echo "Cores: $cores"

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'

echo ""
echo "--- Top 3 processes by CPU ---"
ps aux | sort -nrk 3 | head -3

echo ""
echo "=========================================="
echo " Report generated successfully"
echo "=========================================="
