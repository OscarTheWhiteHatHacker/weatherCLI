# WeatherCLI

WeatherCLI is a bash script i wrote that uses the Open-Meteo api to display the current temperature in any location across the globe.

## Why I made it

I built WeatherCLI to help strengthen my pre-existing knowledge of bash scripting. I learnt how to take a JSON API response and parse it using `jq`

## Requirements

* Operating System: Linux or MacOS or Windows(WSL) (Tested on Ubuntu server)
* Required Packages: `bash`, `curl`, and `jq` (note: The script will present an error if you are missing these packages)
* Active Internet Connection

## Installation

Install WeatherCLI to your local bin folder and make it executable:

```bash
sudo curl -fsSL "https://raw.githubusercontent.com/OscarTheWhiteHatHacker/weatherCLI/main/weathercli.sh" -o /usr/local/bin/weathercli
sudo chmod +x /usr/local/bin/weathercli
```

After installation, run it anywhere in your terminal by typing:

```bash
weathercli
```

### Run Without Install

To run without saving the file to your machine, simply run:

```bash
curl -fsSL "https://raw.githubusercontent.com/OscarTheWhiteHatHacker/weatherCLI/main/weathercli.sh" | bash
```

## Future Plans

In the future I plan to add support for other units of temperature and eventually expand the program to give a detailed weather report, not just temperature.

## Credits

OscarTheWhiteHatHacker -Dev
Weather data provided by [Open-Meteo](https://open-meteo.com) under the CC BY 4.0 licence.


