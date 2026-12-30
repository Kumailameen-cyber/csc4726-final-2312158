#!/bin/bash
# setup.sh - builds the mini office: groups, users, team folders, backup folder
# Run as: sudo ./setup.sh N     (N = last three digits of registration number)

# 1. Stop with a usage message if no N was given
if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N=$1

# 2. Create the two groups (skip a group that is already there)
for g in sales$N hr$N; do
    if grep -q "^$g:" /etc/group; then
        echo "Group $g already exists"
    else
        groupadd $g
        echo "Group $g created"
    fi
done

# 3. Create the four users with a home folder, in their team's group
# make_user NAME GROUP
make_user() {
    if id $1 > /dev/null 2>&1; then
        echo "User $1 already exists"
    else
        useradd -m -s /bin/bash -G $2 $1
        echo "User $1 created in group $2"
    fi
}

make_user ali$N sales$N
make_user sara$N sales$N
make_user omar$N hr$N
make_user zara$N hr$N

# 4. Create the team folders: owner root, team group, mode 2770
#    (rwx for owner and group, nothing for others, setgid so new files keep the group)
for team in sales$N hr$N; do
    mkdir -p /srv/$team
    chown root:$team /srv/$team
    chmod 2770 /srv/$team
    echo "Folder /srv/$team ready"
done

# 5. Create the backup folder: only root can use it
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
echo "Folder /srv/backups ready"
