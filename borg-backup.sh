#!/bin/bash

# ==============================================================================
# Script: borg-backup.sh
# Description: Automated local Borg backup with retention policy and rclone offsite sync.
# Author: linuxtuts.online (Your GitHub Name)
# ==============================================================================

# CHANGE THESE VARIABLES BEFORE RUNNING!
export BORG_PASSPHRASE="YOUR_SUPER_SECRET_PASSPHRASE_HERE"
REPO="/var/backups/borg"
LOG="/var/log/borg-backup.log"
RCLONE_DEST="b2:your-bucket-name/borg-repo/"

echo "=== Backup started at $(date) ===" >> $LOG

# 1. Create Local Backup
borg create --stats --progress \
    --compression zstd,10 \
    $REPO::"{hostname}-{now:%Y-%m-%d_%H-%M}" \
    /home /var/www /etc \
    --exclude-if-present .nobackup \
    --exclude-caches >> $LOG 2>&1

# 2. Prune Old Backups (Retention Policy)
# Keeps 7 daily, 4 weekly, and 6 monthly backups.
borg prune --keep-daily=7 --keep-weekly=4 --keep-monthly=6 $REPO >> $LOG 2>&1

# 3. Offsite Sync via Rclone
echo "Syncing to offsite storage..." >> $LOG
rclone sync -P --transfers=16 $REPO $RCLONE_DEST >> $LOG 2>&1

echo "=== Backup finished at $(date) ===" >> $LOG
