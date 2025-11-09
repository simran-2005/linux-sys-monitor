#!/bin/bash

#==========CONFIG===========

log_dir="/home/simran/project/system-monitor/logs"
log_file="$log_dir/system-log_$(date +'%Y-%m-%d').txt"

CPU_Threshold=80
MEM_Threshold=80
DISK_Threshold=80

mkdir -p "$log_dir"

#=======FUNCTIONS===========

log() {
	echo "[$(date +'%Y-%m-%d %H:%M:%S')] $1" >> "$log_file"
}


check_cpu(){
	cpu_usage=$(top -bn1 | grep "Cpu(s)"| awk '{print 100 - $8}')
	log "CPU usage: ${cpu_usage}%"

	if ((${cpu_usage%.*}>CPU_Threshold)); then
	       log "High CPU usage"	
	fi
}


check_mem(){
	mem_usage=$(free|grep Mem| awk '{print $3/$2 * 100.0}')
	log "Memory Usage: ${mem_usage}%"
	if (( ${mem_usage%.*} > MEM_Threshold)); then
		log "High MEMORY usage"
	fi
}


check_disk(){
	disk_usage=$(df / | grep / | awk '{print $5}' | sed 's/%//g')
	log "Disk Usage: ${disk_usage}%"
	if ((disk_usage > DISK_Threshold)); then
		log "High Disk Usage"
	fi
}

check_uptime(){
	uptime=$(uptime -p)
	log "System uptime: $uptime"
}



#======RUN CHECKs=======

log "=====System Monitoring Started====="

check_cpu
check_mem
check_disk
check_uptime

log "=====Completed====="

echo "monitoring complete. logs saved to $log_file"

