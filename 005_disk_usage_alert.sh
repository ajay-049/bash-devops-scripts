#!/bin/bash

# Configuration
THRESHOLD=80
ALERT_EMAIL="your_email@example.com"
HOSTNAME=$(hostname)

# Check disk usage of the root filesystem (/)
# Excludes the header row and extracts the percentage integer
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Validate if USAGE is a valid number
if ! [[ "$USAGE" =~ ^[0-9]+$ ]]; then
    echo "Error: Failed to parse disk usage." >&2
    exit 1
fi

# Check against threshold
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    SUBJECT="ALERT: High Disk Usage on ${HOSTNAME} (${USAGE}%)"
    BODY="The root partition usage has reached ${USAGE}%, which exceeds the threshold of ${THRESHOLD}%.\n\nTop 5 largest directories in /var/log:\n$(du -sh /var/log/* 2>/dev/null | sort -rh | head -n 5)"
    
    # Send email (requires mailx, sendmail, or postfix configured)
    echo -e "$BODY" | mail -s "$SUBJECT" "$ALERT_EMAIL"
    
    # Optional: Log to syslog
    logger -p local0.alert "Disk usage alert triggered: ${USAGE}% utilized."
fi
