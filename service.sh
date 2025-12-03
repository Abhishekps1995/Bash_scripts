#!/bin/bash
#
#
read -p "enter the service name: " service

systemctl status "$service" > /dev/null

if [ $? -ne 0 ]; then
	echo "error: Service "$service" is not running!!!"

else
	echo "success: service "$service" is runing"

fi
