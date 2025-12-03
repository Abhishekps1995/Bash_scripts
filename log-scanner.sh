#!/bin/bash

read -p "Enter the log file name: " logfile

if [[ ! -f $logfile ]]; then
    echo "Log file not found"
    exit 1
fi

errors=$(grep -ciw "error" "$logfile")
warnings=$(grep -ciw "warning" "$logfile")
criticals=$(grep -ciw "critical" "$logfile")

echo "Errors: $errors"
echo "Warnings: $warnings"
echo "Critical: $criticals"

