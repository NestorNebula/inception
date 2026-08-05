#!/usr/bin/bash

set -euo pipefail

FTP_USER="$(cat "${FTP_USER_FILE}")"
FTP_PASSWORD="$(cat "${FTP_PASSWORD_FILE}")"


chown -R "$USER_ID":"$GROUP_ID" /home/vsftpd

echo -e "$FTP_USER\n$FTP_PASSWORD" > /etc/vsftpd/vusers.txt
db_load -T -t hash -f /etc/vsftpd/vusers.txt /etc/vsftpd/vusers.db
rm -f /etc/vsftpd/vusers.txt

exec vsftpd /etc/vsftpd/vsftpd.conf
