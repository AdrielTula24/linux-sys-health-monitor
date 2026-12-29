#!/bin/bash 
timestamp=$(date +'%d-%m-%Y %H:%M:%S')
hostname=$(hostname)
disk_usg=$(df -h / | awk 'NR==2{printf "%s/%s (%s)", $3, $2, $5}')
mem_usg=$(free -m | awk 'NR==2{printf "%s/%sMB (%.2f%%)", $3, $2, $3*100/$2}')
uptime_info=$(uptime -p)
loadtime=$(uptime | awk -F'load average: ' '{print $2}')

echo "The command was executed at: $timestamp for host: $hostname"
echo "The disk usage is: $disk_usg and the memory usage is: $mem_usg"
echo "The machine is: $uptime_info and the load time is: $loadtime"