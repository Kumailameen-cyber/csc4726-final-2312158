# Mini Office Server (CSC 4726)

Name: Kumail Ameen  
Reg no: 2312158  
Section: C  
My N: 158

## setup.sh
Run: `sudo ./setup.sh 158`

1. It checks that I typed a number. If not, it shows how to use it and stops.
2. It makes two groups: sales158 and hr158.
3. It makes four users. ali158 and sara158 are sales. omar158 and zara158 are HR.
4. It makes one folder for each team in /srv.
5. Only that team can open its folder.
6. It makes /srv/backups. Only root can use it.
7. If I run it again, nothing breaks.

## backup.sh
Run: `sudo ./backup.sh sales158`

1. It checks that I typed a team name.
2. It checks that the team folder exists.
3. It gets today's date.
4. It packs the folder into one small file.
5. It saves the file in /srv/backups.
6. It tells me where it saved it.

## Cron lines
    30 2 * * * /home/kumail/csc4726-final-2312158/backup.sh sales158
    30 2 * * * /home/kumail/csc4726-final-2312158/backup.sh hr158

1. 30 means minute 30.
2. 2 means 2 am.
3. The three stars mean every day, every month, every weekday.
4. So both teams are backed up every night at 2:30.

## On a real office server
1. My backups are on the same PC. If the disk dies, I lose everything.
2. I would use the 3-2-1 rule.
3. That is 3 copies, on 2 types of storage, with 1 copy outside the office.
4. I would also test that a restore works.
