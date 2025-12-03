#!/bin/bash
#
#
#set -x

dir="/home/ubuntu/test-dir"

if [ -d $dir ]; then

	echo " success: directory exists"
else
	echo "error: Directory does not exists, creating directory"
	mkdir -p $dir
	cd $dir
	pwd

fi

