#!/usr/bin/env bash

for cmd in curl jq; do
	if ! command -v "$cmd" >/dev/null 2>&1; then
		echo "Error: '$cmd' is not installed. Please install it with your systems package manager, then try again"
		exit 1
	fi
done


read -rp "Enter location: " CITY < /dev/tty
if [[ -z "$CITY" ]]; then
	echo "Error: You must enter a location" >&2
	exit 1
fi

echo "Searching for $CITY..."


echo "CODE COMPLETE(WIP MESSAGE)"
