# DOABLE RCLONE SYNC SCRIPT
# This script synchronizes your local 'sync' directory with a remote WebDAV server (e.g., Nextcloud)
# Documentation: https://rclone.org/webdav/

# --- CONFIGURATION ---
$REMOTE_NAME = "doable-nextcloud"
$REMOTE_URL = "https://your-nextcloud-url.com/remote.php/dav/files/userLarge/Doable"
$REMOTE_USER = "your_username"
$REMOTE_PASS = "your_app_password" # Use App Password for security
$LOCAL_PATH = ".\sync"
$REMOTE_PATH = "doable-nextcloud:"

# Check if rclone is installed
if (!(Get-Command rclone -ErrorAction SilentlyContinue)) {
    Write-Host "Error: rclone not found. Please install it from https://rclone.org/install/" -ForegroundColor Red
    exit
}

# Setup rclone config on the fly if it doesn't exist
# Note: In a real script, you'd usually have a pre-configured remote.
# This script assumes you have run 'rclone config' or provides the command below.

Write-Host "--- DOABLE SYNC START ---" -ForegroundColor Cyan

# Example Command for manual configuration:
# rclone config create $REMOTE_NAME webdav url=$REMOTE_URL vendor=nextcloud user=$REMOTE_USER pass=(rclone obscure $REMOTE_PASS)

# Run Bisync (two-way sync) or just sync (one-way local->remote)
# Using 'bisync' is usually better for mobile sync consistency.
# Note: bisync requires --resync on the first run.
rclone sync $LOCAL_PATH $REMOTE_PATH --progress --verbose

Write-Host "--- DOABLE SYNC DONE ---" -ForegroundColor Green
