#!/bin/bash
#
usage=$(df -h / | awk 'NR==2 {print $5}')
usage=${usage%\%}
if [[ $usage -gt 80 ]]; then
	echo "Warning: Disk usage is high ($usage%)"
else
    echo "Disk usage normal ($usage%)"
fi
