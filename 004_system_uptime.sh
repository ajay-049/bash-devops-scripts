#!/bin/bash
 
CURRENT_TIME=$(date "+%Y-%m-%d %H:%M:%S")

# Get system uptime data
UPTIME_DATA=$(uptime)

# Print to screen
echo "[$CURRENT_TIME] Current System Status:"
echo "$UPTIME_DATA"
echo "----------------------------------------"
 
echo "[$CURRENT_TIME] $UPTIME_DATA" >> "$LOG_FILE"