#!/bin/bash

# DOABLE RCLONE MOUNT SCRIPT (REALTIME)
# This script mounts your remote WebDAV server to the local 'sync' directory.
# This makes the sync realtime: writes to ./sync go to Nextcloud, and vice versa.
# Documentation: https://rclone.org/commands/rclone_mount/

# --- CONFIGURATION ---
REMOTE_NAME="doable-nextcloud"
REMOTE_URL="https://your-nextcloud-url.com/remote.php/dav/files/user/Doable"
REMOTE_USER="your_username"
REMOTE_PASS="your_app_password"
LOCAL_PATH="./sync"
REMOTE_PATH="doable-nextcloud:"

# Ensure mountpoint directory exists
mkdir -p "$LOCAL_PATH"

# Check for fuse (required for mount)
if ! command -v fusermount &> /dev/null && ! command -v fusermount3 &> /dev/null; then
    echo "Error: fuse not found. Please install it (e.g. apt install fuse3)"
    exit 1
fi

echo "--- DOABLE MOUNT START ---"

# Start rclone mount
# --vfs-cache-mode full: Essential for compatibility. Caches files locally for safe r/w.
# --no-modtime: Optional, can speed up WebDAV interactions.
# --allow-other: Allow other users (like the web app user) to access the mount. Requires 'user_allow_other' in /etc/fuse.conf
# We omit --allow-other by default to avoid config issues, but you might need it.

rclone mount "$REMOTE_PATH" "$LOCAL_PATH" \
    --vfs-cache-mode full \
    --dir-cache-time 10s \
    --verbose

# Note: The script will block here while mounted.
