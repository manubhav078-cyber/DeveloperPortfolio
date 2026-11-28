#!/bin/bash

# Author: Anubhav Kumar Mishra
# Roll No: 2601730041
# Purpose: System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "Name: Anubhav Kumar Mishra"
echo "Roll No: 2601730041"
echo "Date: $(date)"
echo "======================================"

echo ""
echo "CPU INFORMATION:"
lscpu | grep -E 'Model name|Core(s) per socket'

echo ""
echo "MEMORY INFORMATION:"
free -h | awk 'NR==2 {print "Total Memory: "$2 "\nUsed Memory: "$3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
