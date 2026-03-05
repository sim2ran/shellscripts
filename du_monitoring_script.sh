#!/bin/bash

set -e
set -o pipefail

THRESHOLD=80
LOG_FILE="/var/log/disk_monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')
header=0


echo "=====================================================" >> $LOG_FILE
echo "[$DATE] Disk usage check started" >> $LOG_FILE


df -h | grep -vE '^Fileystem|tmpfs|cdrm' | awk '{print $5 " " $1}' | while read output
do
	if [ $header == 0 ]; then
		header=1
		continue
	fi
	usage=$(echo $output | awk '{print $1}' | cut -d'%' -f1)
	partition=$(echo $output | awk '{print $2}')
	
	if ! [ $usage -ge $THRESHOLD ]; then
		echo "[$DATE] ALERT: $partition usage is ${usage}%" >> $LOG_FILE
		ALERT_FLAG=1
	fi


        if [ $ALERT_FLAG -eq 1 ]; then
	        echo "disk usage exceeded threshold on $hostname"
        fi
done
echo "[$DATE] disk usage check completed" >> $LOG_FILE
echo "====================================================" >> $LOG_FILE
