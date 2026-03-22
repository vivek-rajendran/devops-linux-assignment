#!/bin/bash

DATE=$(date +%F)
BACKUP_FILE="/backups/apache_backup_$DATE.tar.gz"
LOG_FILE="/backups/apache_backup.log"

# Backup Apache config + website files
tar -czf $BACKUP_FILE /etc/apache2 /var/www/html 2>>$LOG_FILE

# Verify backup
echo "===== Apache Backup: $DATE =====" >> $LOG_FILE
tar -tzf $BACKUP_FILE >> $LOG_FILE 2>&1
echo "================================" >> $LOG_FILE