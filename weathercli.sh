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

if [[ -z "$GEO_RESPONSE" ]]; then
	echo "Error: Could not reach API." >&2
		exit 1
fi

LAT=$(echo "$GEO_RESPONSE" | jq -r '.results[0].latitude')
LON=$(echo "$GEO_RESPONSE" | jq -r '.results[0].longitude')
FOUND_NAME=$(echo "$GEO_RESPONSE" | jq -r '.results[0].name')

if [[ "$LAT" == "null" || -z "$LAT" ]]; then
	echo "Error: Could not find ''$CITY'." >&2
	exit 1
fi

read -rp "Unit (C/F) [default: C]: " UNIT < /dev/tty

WEATHER_RESPONSE=$(curl -sf "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current=temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code")
COUNTRY=$(echo "$GEO_RESPONSE" | jq -r '.results[0].country // empty')
ADMIN1=$(echo "$GEO_RESPONSE" | jq -r '.results[0].admin1 // empty')
TEMP=$(echo "$WEATHER_RESPONSE" | jq -r '.current.temperature_2m')
HUMIDITY=$(echo "$WEATHER_RESPONSE" | jq -r '.current.relative_humidity_2m')
WIND_KMH=$(echo "$WEATHER_RESPONSE" | jq -r '.current.wind_speed_10m')
CODE=$(echo "$WEATHER_RESPONSE" | jq -r '.current.weather_code')
TEMP_F=$(awk "BEGIN {printf \"%.1f\", ($TEMP * 9 /5) + 32}")
WIND_MPH=$(awk "BEGIN {printf \"%.1f\", $WIND_KMH * 0.621371}")

LOCATION_LABEL="$FOUND_NAME"

if [[ -n "$ADMIN1" && "$ADMIN1" != "$FOUND_NAME" ]]; then
	LOCATION_LABEL="${LOCATION_LABEL}, ${ADMIN1}"
fi

if [[ -n "$COUNTRY" && "$COUNTRY" != "$FOUND_NAME" ]]; then
	LOCATION_LABEL="${LOCATION_LABEL}, ${COUNTRY}"
fi


case "$CODE" in
	0) CONDITION="Clear sky" ;;
	1|2|3) CONDITION="Partly cloudy" ;;
	45|48) CONDITION="Foggy" ;;
	51|53|55) CONDITION="Drizzle" ;;
	61|63|65) CONDITION="Rain" ;;
	71|73|75|77|85|86) CONDITION="Snow" ;;
	80|81|82) CONDITION="Rain showers" ;;
	95|96|99) CONDITION="THUNDERSTORM" ;;
	*) CONDITION="Not In Database, WEATHER_CODE is $CODE" ;;
esac

if [[ "$UNIT" == "f" || "$UNIT" == "F" ]]; then
	TEMP_OUT="${TEMP_F}°F"
	WIND_OUT="${WIND_MPH} mph"
else
	TEMP_OUT="${TEMP}°C"
	WIND_OUT="${WIND_KMH} km/h"
fi

echo "--------Weather CLI--------"
echo "Weather for: $LOCATION_LABEL"
echo "Condition: $CONDITION"
echo "Temperature: $TEMP_OUT"
echo "Humidity: ${HUMIDITY}%"
echo "Wind Speed: $WIND_OUT"
echo "---------------------------"
