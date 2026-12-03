#!/usr/bin/env bash

for cmd in curl jq; do
	if ! command -v "$cmd" >/dev/null 2>&1; then
		echo "Error: '$cmd' is not installed. Please install it with your systems package manager, then try again"
		exit 1
	fi
done

echo "CODE COMPLETE(WIP MESSAGE)"
