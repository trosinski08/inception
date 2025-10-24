#!/bin/sh
set -e

: "${FTP_USER:=wpuser}"
: "${FTP_PASS:=wppass}"

adduser -D -h /var/www/html -s /bin/false "$FTP_USER"
echo "$FTP_USER:$FTP_PASS" | chpasswd

exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf
