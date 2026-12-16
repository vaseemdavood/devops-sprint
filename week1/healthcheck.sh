#!/bin/bash

SERVICE="nginx"
URL="http://localhost"

echo "=== Server Health Check ($(date)) ==="

# 1. Check if Nginx service is active
if systemctl is-active --quiet $SERVICE; then
    echo "[OK] $SERVICE is running."
else
    echo "[ALERT] $SERVICE is down! Attempting restart..."
    sudo systemctl start $SERVICE
fi

# 2. Check HTTP status code using curl
STATUS=$(curl -s -o /dev/null -w "%{http_code}" $URL)
echo "[INFO] HTTP response from $URL: $STATUS"

# 3. Check available disk space on /
DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')
echo "[INFO] Available root disk space: $DISK_FREE"
