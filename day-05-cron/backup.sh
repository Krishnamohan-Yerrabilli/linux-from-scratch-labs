#!/bin/bash

if [ -z "$1" ]; then
	echo "Please input Second Argument it acts as an destination folder to copy the files, thankyou."
	exit 1
fi

DEST_FOLDER="/home/krishnamohan/linux-from-scratch-labs/day-05-cron/$1_$(date +%F)/"

SOURCE_DIR="/home/krishnamohan/linux-from-scratch-labs/day-04-bash-backup/server_backup/active_configs"

echo "Backup begins...."

mkdir -p "$DEST_FOLDER"

cp -r "$SOURCE_DIR"/* "$DEST_FOLDER"

echo "Backup Completed"

echo "Backup has been done on $(date +%s)" >> backup.log
