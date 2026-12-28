# Map vote for CS 1.6

Players vote for the next map near the end of the current one, or earlier with `!rtv`. For CS 1.6 community servers (ReHLDS, AMX Mod X 1.9 or newer) run from the 5stack panel.

This is [Galileo](https://github.com/fysiks1/amxx-galileo) 3.1.0 by Brad Jones and Fysiks, with changes. GPLv3, see `LICENSE`.

## In the game

| Chat | What it does |
| --- | --- |
| `!rtv` or `rtv` | ask for a map vote now |
| `!nominate` or `nominate` | choose a map for the vote from a menu |
| `!nominate de_nuke` or `!nominate nuke` | put that map in the vote; `cancel de_nuke` takes it out |
| `!noms` | maps in the vote so far |
| `nextmap`, `recentmaps` | next map, maps played before |

`/` works in place of `!`. Admins with the map right: `gal_startvote` in the console starts a vote.

The maps are the ones chosen for the server in the panel (`mapcycle.txt`).

## What is changed

- Settings come from `addons/amxmodx/configs/map_vote.json`, the file the panel's form writes.
- AMX Mod X's own `mapchooser` and `nextmap` are paused, they would vote and change the map a second time.
- `!` and `/` before a command, and a menu for `nominate` without a map.
- A short map list keeps up to three maps in the vote, whatever the number of recent maps to leave out is.
- Until a vote decides, the next map is the next one in the list, so a server with only bots moves on.
- The game ends the map when the time is up. Before, a lone player lost the last two minutes, and the time limit was switched off to wait for a new round, which Deathmatch never has.
- After `!rtv` players may also vote to stay, and a second `!rtv` cannot restart a running vote.
- Nominations can no longer run out of slots, and a leaving player's nomination is announced with the right map.

## Build

`scripts/build-release.sh <5stack game server image> <version> <output folder>`
