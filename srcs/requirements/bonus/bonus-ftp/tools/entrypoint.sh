#!/bin/bash

# Create FTP user
adduser --disabled-password --gecos "" $FTP_USER
echo "$FTP_USER:$FTP_PASSWORD" | chpasswd

# Give access to WordPress volume
chown -R $FTP_USER:$FTP_USER /var/www/html

# Start vsftpd
/usr/sbin/vsftpd /etc/vsftpd.conf
