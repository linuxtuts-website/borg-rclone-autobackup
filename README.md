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
```
Quick Setup
Clone this repository or download the borg-backup.sh script.
Make the script executable:
```bash
chmod +x borg-backup.sh
```
Initialize your Borg repository first:
```bash
borg init -e repokey /var/backups/borg
```
* BORG_PASSPHRASE: The password you used in step 3.
* REPO: Your local backup directory.
* RCLONE_DEST: Your Rclone remote destination (e.g., b2:my-bucket/borg).
Automation (Cronjob)
To run this automatically every night at 2:00 AM, add it to your root crontab (sudo crontab -e):
```bash
0 2 * * * /path/to/borg-backup.sh
```
Security Warning
Never commit your real BORG_PASSPHRASE to a public repository! Keep it secure on your local machine.
For more Linux administration tutorials, system hardening, and firewall configurations, visit LinuxTuts.online.
