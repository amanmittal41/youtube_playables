# Tube Sort — YouTube Playable

Colour-sorting tube puzzle. Tap a tube, then tap another to pour. Rules (capacity 4):
- You may pour onto the same colour or into an empty tube.
- The whole top run of one colour moves, as much as fits.
- Solved when every non-empty tube holds 4 of one colour.

Each colour also carries a symbol (circle, triangle, square, ...) so the game is playable with colour blindness.
Single file `index.html`, no assets.

## Levels, par and hints
- Endless, seeded levels: 3 colours (5 tubes) growing to 12 colours (14 tubes), always 2 empty tubes, no tube starts finished.
- A built-in solver runs breadth-first search over positions (tube order ignored, empties interchangeable), so the first solution it finds
  has the **fewest possible moves**. That number is the level's **par**.
- For big levels (around 9+ colours) the search is capped so generation stays fast (<0.4 s on desktop); if the cap is hit,
  a depth-first search finds a solution and its length is used as par (then par is a target, not a proven minimum).
  Levels 1-12 were all proven optimal in testing.
- Stars: at or under par = 3, within 30% = 2, otherwise 1.
- **Hint** (button or H) runs the solver from your current position and highlights the next pour.
- **Undo** (Z/Backspace) and **Restart** (R) are unlimited.

## Saving and resume
Save JSON: `{level, best, stars, moves:[[from,to],...]}`. Every pour, undo and restart is saved with `ytgame.game.saveData()`,
and on `onPause`. On return the level is regenerated from its number and the moves are replayed, giving the exact same board.
`sendScore` = best level cleared, the same `best` stored in the save.

## Playables checklist
SDK first; `firstFrameReady` then `gameReady`; only `onPause`/`onResume` inside YouTube; `isAudioEnabled` + `onAudioEnabledChange`,
no master mute, only a "Sound effects" volume slider (saved as `vol`) that YouTube's mute overrides; `loadData` before any `saveData`; `getLanguage` only (English, Spanish, Portuguese, Hindi); `health.logError`;
no network, links, ads or exit button. Touch + mouse; keys: arrows move, Space/Enter select and pour, Z undo, R restart, H hint, Esc closes dialog.
Run `bash ../check-bundle.sh tube-sort` before uploading.
