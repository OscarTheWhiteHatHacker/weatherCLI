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
GEO_RESPONSE=$(curl -sf --get --data-urlencode "name=$CITY" --data-urlencode "count=1" "https://geocoding-api.open-meteo.com/v1/search")

LAT=$(echo "$GEO_RESPONSE" | jq -r '.results[0].latitude')
LON=$(echo "$GEO_RESPONSE" | jq -r '.results[0].longitude')
FOUND_NAME=$(echo "$GEO_RESPONSE" | jq -r '.results[0].name')

if [[ "$LAT" == "null" || -z "$LAT" ]]; then
	echo "Error: Could not find ''$CITY'." >&2
	exit 1
fi

read -rp "Unit (C/F) [default: C]: " UNIT < /dev/tty

WEATHER_RESPONSE=$(curl -sf "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current=temperature_2m")

TEMP=$(echo "$WEATHER_RESPONSE" | jq -r '.current.temperature_2m')
TEMP_F=$(awk "BEGIN {printf \"%.1f\", ($TEMP * 9 /5) + 32}")

if [[ "$UNIT" == "f" || "$UNIT" == "F" ]]; then
	echo "The current temperature in $FOUND_NAME is ${TEMP_F}°F"
else
	echo "The current temperature in $FOUND_NAME is ${TEMP}°C"
fi


echo "Thank you for using WeatherCLI, a project made by OscarTheWhiteHatHacker at github.com/oscarthewhitehathacker"
echo "Credit to open-meteo for the life weather updates"
