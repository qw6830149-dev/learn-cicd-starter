# FiveM Weather Lock

This resource forces ExtraSunny weather and locks the in-game time to 11:00 AM for every client as soon as they join.

## Install

1. Copy the `fivem-weather` folder into your server's `resources` directory.
2. Add the following to your `server.cfg`:

```
ensure fivem-weather
```

## Notes

- The script reapplies weather and time every 10 seconds to keep it locked.
