# YouTube Playables

Three small HTML5 games built for [YouTube Playables](https://developers.google.com/youtube/gaming/playables).
Each game is a single `index.html` with no assets and no build step: graphics are drawn on canvas and sounds are synthesised.

| Game | Folder | What it is |
|---|---|---|
| Clear the Way | [`clear-the-way/`](clear-the-way/) | Arrow puzzle: tap a tile to slide it off the board if its path is clear. Endless, always-solvable levels. |
| Slither & Climb | [`slither-and-climb/`](slither-and-climb/) | Snakes-and-ladders style board game against 1–3 bots on 3 boards. |
| Tube Sort | [`tube-sort/`](tube-sort/) | Colour-sorting tube puzzle with a built-in solver for par, hints, undo. |

All three use the Playables SDK for cloud save (resume mid-level), pause/resume, audio, language
(English, Spanish, Portuguese, Hindi) and score, and work at any aspect ratio with touch, mouse or keyboard.
Each folder's README has the details.

## Check and package a game
```bash
bash check-bundle.sh tube-sort      # size, file names, external URLs, SDK calls
```
To upload, zip the contents of the game folder (`index.html` at the root of the zip).
