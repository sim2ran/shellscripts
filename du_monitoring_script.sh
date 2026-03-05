#!/bin/bash

set -e
set -o pipefail

THRESHOLD=80
LOG_FILE="/var/log/disk_monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "=====================================================" >> $LOG_FILE
echo "[$DATE] Disk usage check started" >> $LOG_FILE

ALERT_FLAG=0
df -h | grep -vE '^Fileystem|tmpfs|cdrm' | awk '{print $5 " " $1}' | while read output
do
	usage=$(echo $output | awk '{print $1}' | cut -d'%' -f1)
	partition=$(echo $output | awk '{print $2}')
	echo "$usage"
	if [ $usage >= $THRESHOLD ]; then
		echo "[$date] ALERT: $partition usage is ${usage}%" >> $LOG_FILE
		ALERT_FLAG=1
	fi
done

if [ "$ALERT_FLAG" -eq 1 ]; then
	echo "disk usage exceeded threshold on $(hostname)"
fi

echo "[$DATE] disk usage check completed" >> $LOG_FILE
echo "====================================================" >> $LOG_FILE
