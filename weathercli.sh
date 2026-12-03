#!/usr/bin/env bash

for cmd in curl jq; do
	if ! command -v "$cmd" >/dev/null 2>&1; then
		echo "Error: '$cmd' is not installed. Please install it with your systems package manager, then try again"
		exit 1
	fi
done


read -rp "Enter city: " CITY < /dev/tty
if [[ -z "$CITY" ]]; then
	echo "Error: You must enter a city" >&2
	exit 1
fi

echo "Searching for $CITY..."
GEO_RESPONSE=$(curl -sf --get --data-urlencode "name=$CITY" --data-urlencode "count=1" "https://open-meteo.com")

LAT=$(echo "$GEO_RESPONSE" | jq -r '.results[0].latitude')
LON=$(echo "$GEO_RESPONSE" | jq -r '.results[0].longitude')
FOUND_NAME=$(echo "$GEO_RESPONSE" | jq -r '.results[0].name')

WEATHER_RESPONSE=$(curl -sf "https://open-meteo.com{LAT}&longitude=${LON}&current=temperature_2m")

TEMP=$(echo "$WEATHER_RESPONSE" | jq -r '.current.temperature_2m')

echo "The current temperature in $FOUND_NAME is ${temp} degrees celsius"

echo "CODE COMPLETE"
