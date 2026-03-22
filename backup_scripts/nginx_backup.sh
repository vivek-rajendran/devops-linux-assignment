#!/bin/bash

DATE=$(date +%F)
BACKUP_FILE="/backups/nginx_backup_$DATE.tar.gz"
LOG_FILE="/backups/nginx_backup.log"

tar -czf $BACKUP_FILE /etc/nginx /usr/share/nginx/html 2>>$LOG_FILE

echo "===== Nginx Backup: $DATE =====" >> $LOG_FILE
tar -tzf $BACKUP_FILE >> $LOG_FILE 2>&1
echo "================================" >> $LOG_FILE