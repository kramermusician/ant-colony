# Ant Colony

A tank of soil with a living ant colony in it, played in the browser. Drop things on it, change the weather, stack objects, speed up time. Built 2026-12-22.

Run: `./run.sh` (port 8784, this machine only; `NO_OPEN=1` starts it without a browser window).

Done when Kramer can start a colony, drop objects and substances on it, change heat and weather, watch the ants react at any speed, and come back later to find the colony has aged from its start time.

Play it online: https://kramermusician.github.io/lens101/gallery/ant-colony/ (each browser keeps its own colony).

## How time works
- `colony.start` is set once, when a colony is founded, and never changes. Colony time = real time + `offset`; faster speeds and skips only grow the offset. Pausing holds it.
- The save is in this browser's localStorage (`ant-colony-v1`), written every 8 seconds and on close. Clearing site data, another browser, or another address means a separate colony. Past colonies are listed in `ant-colony-past`.
- On reload, or when a tab wakes up, the missed time is simulated coarsely at real speed (`catchUp` in `js/main.js`). If the colony was paused, nothing is missed.
- Every colony begins at 10:00 on day 1, whatever the wall clock says.

## Files
- `js/world.js` ground, water flow, chemistry, climate. `js/nest.js` digging. `js/colony.js` species, brood, food, deaths. `js/ants.js` individual ants. None of these four import graphics, so they run in Node.
- `js/things.js` objects (Rapier physics). `js/view.js` rendering (Three.js). `js/ui.js` panels, `DROPS` (substances) and `TOOLS`. `js/main.js` loop, save, catch-up.
- New substance: add a row to `DROPS`, and a field in `FIELDS` if it is a new chemical. New object: add an entry to `KINDS`.
- `vendor/`: three 0.188 (one import path edited in `OrbitControls.js`), Rapier 0.21. Works offline.

## Notes
- Up to 750 ants are drawn; past that each one stands for more than one worker.
- Above 12x, ants walk at 12x and each trip counts for more, so they stay visible. Above about 1 hour a second the light holds steady so days do not flicker. Lightning is a slow glow. Nothing strobes.
- Real: trail and alarm pheromones, oleic acid and the graveyard, dye showing through abdomens, brood moved to follow warmth, development time by temperature. Simplified: amounts, trip loads, flooding, and nobody raids the nest.
- `window.ANT` in the console holds the live state.
