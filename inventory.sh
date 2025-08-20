#!/bin/bash

# Define the output file name
OUTPUT_FILE="server_inventory_$(date +%Y%m%d_%H%M%S).txt"

# Redirect all subsequent output to the log file
exec > >(tee -a "$OUTPUT_FILE")
exec 2>&1

echo "=========================================="
echo "         SERVER INVENTORY REPORT          "
echo "=========================================="
echo "Report Date: $(date)"
echo "------------------------------------------"

echo "### SYSTEM INFORMATION ###"
echo "Hostname: $(hostname)"
echo "Operating System: $(uname -o)"
echo "Kernel Version: $(uname -r)"
echo "------------------------------------------"

echo "### NETWORK INFORMATION ###"
echo "IP Address(es):"
# This command gets the IP addresses, excluding localhost
hostname -I
echo "------------------------------------------"

echo "### RESOURCE USAGE ###"
echo "--- CPU ---"
# This command gives a one-line summary of CPU usage
top -bn1 | grep "Cpu(s)"
echo "--- Memory ---"
# This command shows memory usage in a human-readable format
free -h
echo "--- Disk Space ---"
# This command shows disk usage for all mounted file systems in a human-readable format
df -hT --exclude-type=tmpfs --exclude-type=devtmpfs

echo "=========================================="
echo "          END OF REPORT          "
echo "=========================================="
