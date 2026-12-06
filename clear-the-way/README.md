# Clear the Way — YouTube Playable

Arrow puzzle. Tap a tile and its arrow slides it off the board, but only if nothing stands in the way.
Hitting another tile costs a heart; lose 3 and the level restarts. Clear every tile to finish the level.
Single file `index.html` (~25 KB, no assets). Zip the folder contents and upload.

## Levels
- Endless, generated from the level number (same board for everyone, every time).
- Grows from 4×4 to 11×11; from level 4 boards take shapes: square, diamond, circle, ring, cross.
- Always solvable: each arrow is placed with a clear path past all earlier ones, so removing in reverse order always works, and a valid tap never makes the board unsolvable. Verified for levels 1–300.
- Stars: 3 minus mistakes (minimum 1). 3 hints per level (button or `H`).

## Saving and resume
Save JSON: `{level, best, stars, removed:[tile indices], hearts, mistakes, hints}`.
Saved via `ytgame.game.saveData()` after every tap, every heart lost, every hint and on `onPause`.
On launch `loadData()` is awaited, the level is regenerated from its number, the removed tiles are taken away again,
and the menu shows **Continue · Level N**. Close the YouTube app mid-level and you return to the exact same board.

## Playables checklist
| Requirement | How it is met |
|---|---|
| SDK first | `game_api/v1` script in `<head>` before game code |
| `firstFrameReady()` → `gameReady()` | First board frame drawn → after save + language load, menu interactive |
| Pause/resume | Only `onPause`/`onResume` inside YouTube; loop, input, animations and audio stop; saves on pause |
| Audio | `isAudioEnabled()` + `onAudioEnabledChange`; starts after a tap; no master mute. A "Sound effects" volume slider (settings button, saved in the save as `vol`) scales effects only; YouTube's mute always wins |
| Save | `loadData()` before any `saveData()`; old/corrupt saves tolerated; < 1 KiB |
| Score | `sendScore` = best level cleared, the same `best` stored in the save |
| Language | `system.getLanguage()` only → English, Spanish, Portuguese, Hindi |
| Errors | `health.logError()` / `logWarning()` |
| Network | None; everything drawn in canvas/SVG, sounds synthesised, system fonts |
| Aspect ratios | HUD above the board (portrait) or beside it (wide); tested 360×640 to 1280×360 |
| Input | Touch + mouse; keyboard: arrow keys move a cursor, Space/Enter taps, H = hint, Esc closes dialogs (never prevented) |
| Policy | No links, ads, share prompts, logins, exit button, or icons copying YouTube's own controls |
