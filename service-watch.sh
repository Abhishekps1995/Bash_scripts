#!/bin/bash
#
service=$1
status=$(systemctl is-active "$service")
if [[ -z "$1" ]]; then
	echo "Usage: $0 <service name>"
	exit 1
fi

if [[ $status == "active" ]]; then
	echo "Service $service is running"
	exit 0
else
	echo "Service $service is not running, Attempting to restart..."
	sudo systemctl restart "$service"

	if [[ $? -eq 0 ]]; then
	echo "Service restarted successfully"
	else
	echo "Failed to restart $service."
        fi
fi
