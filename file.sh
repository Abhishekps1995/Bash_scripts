#!/bin/bash
#

set -x
file="/home/ubuntu/test.txt"

if [ -f $file ]; then
       echo "Success: FIle exist"
else
       echo "error: file does not exist!"	
fi

