#!/bin/bash

# DOABLE LINUX SYNC SETUP
# This script installs rclone and sets up the systemd timer for synchronization.

# Check for root
if [ "$EUID" -ne 0 ]; then 
  echo "Please run as root (use sudo)"
  exit 1
fi

PROJECT_DIR=$(realpath ../..)
SERVICE_NAME="doable-sync"

echo "--- INSTALLING RCLONE ---"
if ! command -v rclone &> /dev/null; then
    curl https://rclone.org/install.sh | sudo bash
else
    echo "Rclone already installed."
fi

echo "--- INSTALLING FUSE ---"
if ! command -v fusermount3 &> /dev/null; then
    apt-get update && apt-get install -y fuse3
else
    echo "Fuse3 already installed."
fi

echo "--- CONFIGURING SYSTEMD ---"

# Update paths in service file
sed -i "s|WorkingDirectory=.*|WorkingDirectory=$PROJECT_DIR|g" doable-sync.service

# Copy service file
cp doable-sync.service /etc/systemd/system/

# Reload systemd
systemctl daemon-reload

# Enable and start the service
systemctl enable $SERVICE_NAME.service
systemctl restart $SERVICE_NAME.service

echo "--- SETUP COMPLETE ---"
echo "The mount service is running."
echo "Check status with: systemctl status $SERVICE_NAME.service"
echo "Check logs with: journalctl -u $SERVICE_NAME.service -f"

echo ""
echo "IMPORTANT: Remember to configure your rclone remote if you haven't yet!"
echo "Example: rclone config"
