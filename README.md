# CSC 4726 Final Project: Mini Office Server

Name: Kumail Ameen  
Registration number: 2312158  
Section: C  
N: 158

## setup.sh
This script sets up the office. It creates the groups sales158 and hr158, the
users ali158, sara158, omar158 and zara158, the two team folders in /srv and the
backup folder. Only a team can open its own folder, and only root can use the
backup folder. It is safe to run again.

Run it with: `sudo ./setup.sh 158`

## backup.sh
This script makes a compressed backup of one team folder and saves it in
/srv/backups with today's date in the name. It shows an error if no team is
given or the folder does not exist.

Run it with: `sudo ./backup.sh sales158`

## Cron lines
    30 2 * * * /home/kumail/csc4726-final-2312158/backup.sh sales158
    30 2 * * * /home/kumail/csc4726-final-2312158/backup.sh hr158

Both teams are backed up every day at 2:30 in the night. They are in root's
crontab because a normal user cannot open the team folders.

## What I would do differently on a real office server
I would follow the 3-2-1 rule: keep three copies of the data, on two different
kinds of storage, with one copy outside the office. Right now the backups are on
the same machine, so if its disk fails, both are lost. I would also check now
and then that a backup can be restored, and delete very old backups.
