#!/bin/bash

THRESHOLD=80

df -hP -x iso9660 -x udf | grep -vE '^Filesystem|tmpfs|cdrom|loop|udev' | awk '{ print $5 " " $6 }' | while read -r output; do
	usage=$(echo "$output" | awk '{print $1}' | tr -d '%')
	mount_point=$(echo "$output" | awk '{print $2}')

	if [ "$usage" -gt "$THRESHOLD" ]; then
		echo "ATTENTION: The '$mount_point' partition is ${usage}% full (threshold: ${THRESHOLD}%)!"
	fi
done
