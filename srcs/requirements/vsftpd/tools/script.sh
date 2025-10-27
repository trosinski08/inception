#!/bin/sh
set -e

# Ustaw domyślne wartości użytkownika FTP
: "${FTP_USER:=wpuser}"
: "${FTP_PASS:=wppass}"

# Utwórz wymagany katalog chroot
mkdir -p /var/run/vsftpd/empty

# Utwórz użytkownika FTP z domem /var/www/html, jeśli nie istnieje
if ! id -u "$FTP_USER" >/dev/null 2>&1; then
    adduser --disabled-password --gecos "" --home /var/www/html "$FTP_USER"
fi
# Ustaw hasło
echo "$FTP_USER:$FTP_PASS" | chpasswd

# Ustaw właściciela katalogu WordPress
chown -R "$FTP_USER":"$FTP_USER" /var/www/html

# Uruchom vsftpd z właściwą konfiguracją
exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf
