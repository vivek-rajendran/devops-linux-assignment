# DevOps Linux Assignment

## Project Overview
This project demonstrates the setup and management of a secure and monitored development environment on an Ubuntu Linux server. It includes system monitoring, user management, and automated backup configurations for web servers.

---

## Scenario
Two developers were onboarded:

- **Sarah** -> Apache Web Server  
- **Mike** -> Nginx Web Server  

The system ensures:
- Performance monitoring  
- Secure access control  
- Automated backups  

---

# Task 1: System Monitoring Setup

## Tools Used
- htop, top
- df, du
- ps aux

## Commands

sudo apt update
sudo apt install htop -y
htop
df -h
du -sh *
top
ps aux --sort=-%mem | head

## Outcome
- Monitored CPU, memory, and processes  
- Identified high resource usage  
- Tracked disk usage  

---

# 🔐 Task 2: User Management and Access Control

## Commands

sudo useradd -m Sarah
sudo useradd -m mike

sudo passwd Sarah
sudo passwd mike

mkdir /home/Sarah/workspace
mkdir /home/mike/workspace

sudo chmod 700 /home/Sarah
sudo chmod 700 /home/mike

sudo chage -M 30 Sarah
sudo chage -M 30 mike

## Security Measures
- Restricted access using permissions  
- Password expiry enforced  
- Password complexity enabled using PAM  

---

# 💾 Task 3: Backup Configuration

## Apache Backup Script

#!/bin/bash

DATE=$(date +%F)
BACKUP_FILE="/backups/apache_backup_$DATE.tar.gz"
LOG_FILE="/backups/apache_backup.log"

tar -czf $BACKUP_FILE /etc/apache2 /var/www/html 2>>$LOG_FILE

echo "===== Apache Backup: $DATE =====" >> $LOG_FILE
tar -tzf $BACKUP_FILE >> $LOG_FILE 2>&1
echo "================================" >> $LOG_FILE

---

## Nginx Backup Script

#!/bin/bash

DATE=$(date +%F)
BACKUP_FILE="/backups/nginx_backup_$DATE.tar.gz"
LOG_FILE="/backups/nginx_backup.log"

tar -czf $BACKUP_FILE /etc/nginx /usr/share/nginx/html 2>>$LOG_FILE

echo "===== Nginx Backup: $DATE =====" >> $LOG_FILE
tar -tzf $BACKUP_FILE >> $LOG_FILE 2>&1
echo "================================" >> $LOG_FILE

---

## Cron Jobs

0 0 * * 2 /home/Sarah/apache_backup.sh
0 0 * * 2 /home/mike/nginx_backup.sh

---

## Backup Location

/backups/

---

# Challenges Faced
- Incorrect Apache path (`/etc/httpd`) fixed to `/etc/apache2`  
- Permission issues resolved using sudo  
- Cron configuration corrected  

---

# Conclusion
All DevOps tasks were successfully implemented ensuring monitoring, security, and automated backup processes.

---

# Author
**Vivek Rajendran**