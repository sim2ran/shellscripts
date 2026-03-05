#!/bin/bash
#Clean unused Docker resources in Jenkins agents or servers

LOG_FILE="/var/log/docker_cleanup.log"
DATE=$(date '+%Y-%M-%D %H:%M:%S')

echo "[$DATE] disk usage before cleanup;" >> $LOG_FILE
docker system df >> $LOG_FILE 2>&1
echo "[$DATE] Starting docker cleanup..." >> $LOG_FILE

echo "remove stopped containers"
docker container prune -f >> $LOG_FILE 2>&1

echo "remove dangling images"
docker image prune -f >> $LOG_FILE 2>&1

echo "remove unused volumes"
docker volume prune -f >> $LOG_FILE 2>&1

#Show disk usage after cleanup
echo "[$DATE] Disk usage after cleanup.." >> $LOG_FILE
docker system df >> $LOG_FILE 2>&1

echo "[$DATE] Docker cleanup completed" >> $LOG_FILE
