# Slither & Climb — YouTube Playable

An original snakes-and-ladders style board game: you against 1–3 bots, on 3 boards (Jungle, Desert, Night).
Single file: `index.html` (~30 KB, no assets, no build step). Zip the folder contents and upload.

## Rules
- Tap the die (or the board, or press Space/Enter) to roll.
- Ladders climb, snakes slide down. Exactly 100 wins; overshooting bounces back.
- Rolling a 6 gives another roll (up to 2 extra in a row).
- Win: 100 points + 5 per roll under 40. Loss: 10 points. Points add up across games.

## Saving and resume
Save JSON: `{v:2, wins, games, points, best, opp, board, match}`; `match` = `{board, pos:[...], rolls:[...], turn, six, roll}` or `null`.
- Saved through `ytgame.game.saveData()` at the start of every turn, right after every die roll (before the token moves), and on `onPause`.
- Because the roll is saved before moving, closing the app can't be used to re-roll: on return the saved roll is replayed.
- On launch `loadData()` is awaited and the match is validated; the menu then shows **Continue** (plus New game). The ↺ button keeps the match, so it can be continued from the menu.
- `match` is cleared when someone wins. Saves from version 1 (no `match`) load fine.

## Playables SDK checklist
| Requirement | How it is met |
|---|---|
| SDK loaded first | `<script src="https://www.youtube.com/game_api/v1">` in `<head>` before game code |
| `firstFrameReady()` | Called right after the first board frame renders |
| `gameReady()` | Called once save data and language are loaded and the menu is interactive |
| `onPause` / `onResume` | Game clock, bot turns, input, rendering, CSS animations and audio all stop; progress saved on pause. Page Visibility API is used **only** outside YouTube |
| Audio | Initialised from `isAudioEnabled()`, updated by `onAudioEnabledChange`; starts only after a tap; no master mute. A "Sound effects" volume slider (settings button, saved as `vol`) scales effects only; YouTube's mute always wins |
| Cloud save | `loadData()` awaited before any `saveData()`; mid-match resume (see above); old/corrupt saves tolerated; < 1 KiB; localStorage only when outside YouTube |
| Score | `engagement.sendScore({value})` = total points, the same number stored in the save |
| Localisation | `system.getLanguage()` only (never `navigator.language`) → English, Spanish, Portuguese, Hindi |
| Error reporting | `health.logError()` on uncaught errors, `logWarning()` on recoverable ones |
| No external requests | All graphics drawn on canvas, all sounds synthesised, system fonts only |
| No external links / popups / ads / share prompts / exit button | None; in-game buttons are ↺ (new game) and a sliders icon (sound settings), not look-alikes of YouTube's close/mute/menu icons |
| Responsive | Tested 9:32 → 32:9 (320×568 up to 1280×360); panel measured, board gets the rest; HiDPI canvas; state kept on resize |
| Input | Touch + mouse for everything; Space/Enter roll; Esc closes the result dialog (never preventDefault on Esc) |
| Works outside YouTube | All SDK calls guarded by `ytgame.IN_PLAYABLES_ENV` |

## Test locally
Open `index.html` in a browser. To test inside the Playables test suite, upload via the YouTube Playables developer portal.
