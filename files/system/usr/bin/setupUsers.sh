#!/bin/zsh
user=$1

getent passwd $user > /dev/null || useradd -m -G users,cups -s /bin/zsh $user
shift

for arg in "$@"; do
    id -nG $user | grep -qw $arg > /dev/null || gpasswd -a $user $arg
done
