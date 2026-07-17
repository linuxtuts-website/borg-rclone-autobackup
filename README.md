# Borg & Rclone Auto-Backup Script

A lightweight, no-bullshit bash script to automate local backups using [BorgBackup](https://borgbackup.readthedocs.io/), apply a retention policy, and sync the encrypted repository offsite using [Rclone](https://rclone.org/).

Built and used in production by [LinuxTuts.online](https://linuxtuts.online).

## Features
* **ZSTD Compression:** High-speed, highly efficient compression (level 10).
* **Smart Exclusions:** Automatically skips caches and directories containing a `.nobackup` file.
* **Automated Pruning:** Keeps your disk clean by retaining only 7 daily, 4 weekly, and 6 monthly archives.
* **Offsite Sync:** Seamlessly mirrors the encrypted repository to Backblaze B2, AWS S3, or any Rclone-supported cloud provider.

## Prerequisites
Ensure you have both tools installed on your Linux machine:
```bash
sudo apt install borgbackup rclone
