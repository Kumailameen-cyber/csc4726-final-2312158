#!/bin/bash
# backup.sh - makes a dated, compressed backup of one team folder
# Run as: sudo ./backup.sh team     (for example: sudo ./backup.sh sales158)

# 1. Stop with a usage message if no team was given
if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

team=$1

# 2. Stop if the team folder is missing
if [ ! -d /srv/$team ]; then
    echo "/srv/$team does not exist"
    exit 1
fi

# 3. Make the backup: name = team + today's date (year-month-day)
today=$(date +%Y-%m-%d)
file=/srv/backups/${team}_$today.tar.gz
tar -czf $file /srv/$team

echo "Backup saved to $file"
