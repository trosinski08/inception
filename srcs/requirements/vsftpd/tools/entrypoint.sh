#!/bin/sh
	adduser -D -h /var/www/html -s /bin/false "$FTP_USER"
	chown -R "$FTP_USER:$FTP_USER" /var/www/html/wp-content /var/www/html/wp-content/uploads

set -e

: "${FTP_USER:=wpuser}"
: "${FTP_PASS:=wppass}"

# Create required chroot dir for vsftpd
mkdir -p /var/run/vsftpd/empty

# Create the ftp user only if it does not already exist (idempotent)
if ! id -u "$FTP_USER" >/dev/null 2>&1; then
    adduser -D -h /var/www/html -s /bin/false "$FTP_USER"
fi
# Always update the password in case it changed
echo "$FTP_USER:$FTP_PASS" | chpasswd

if [ -n "$FTP_USER" ]; then
    chown -R "$FTP_USER:$FTP_USER" /var/www/html/wp-content /var/www/html/wp-content/uploads
fi

exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf
