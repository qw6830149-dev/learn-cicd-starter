# Last Location Resource

This FiveM resource stores a player's last known position and spawns them there when they reconnect.

## Installation

1. Copy the `last_location` folder into your server's `resources` directory.
2. Add the resource to your `server.cfg`:

```
ensure last_location
```

## Configuration

Update `shared.lua` if you want to change the save interval:

- `SaveIntervalMs`: how often the client reports its position to the server (in milliseconds).

## Notes

- Data is stored using resource KVPs keyed by the player's license identifier.
- The player will only be teleported once per session to avoid repeated warps.
